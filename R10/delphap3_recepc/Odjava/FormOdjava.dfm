object frmOdjava: TfrmOdjava
  Left = 480
  Top = 300
  ActiveControl = pnl_avans
  Caption = 'Odjava'
  ClientHeight = 697
  ClientWidth = 1256
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Menu = MenuRacuni
  Position = poScreenCenter
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 16
  object Splitter1: TSplitter
    Left = 1239
    Top = 0
    Width = 5
    Height = 678
    Align = alRight
    ExplicitLeft = 1254
    ExplicitTop = -87
    ExplicitHeight = 796
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 678
    Width = 1256
    Height = 19
    Panels = <>
  end
  object SV: TSplitView
    Left = 0
    Top = 0
    Width = 200
    Height = 678
    AnimationDelay = 0
    AnimationStep = 0
    Color = clBlack
    Enabled = False
    OpenedWidth = 200
    Placement = svpLeft
    TabOrder = 1
    UseAnimation = False
    Visible = False
    object catMenuItems: TCategoryButtons
      Left = 0
      Top = 0
      Width = 200
      Height = 678
      Align = alClient
      BorderStyle = bsNone
      ButtonFlow = cbfVertical
      ButtonHeight = 40
      ButtonWidth = 100
      ButtonOptions = [boFullSize, boShowCaptions, boCaptionOnlyBorder]
      Categories = <
        item
          Caption = 'Sestava'
          Color = 16771818
          Collapsed = False
          Items = <
            item
              Caption = '  Zapri'
            end
            item
              Action = actPosobi
            end
            item
              Action = actPoimenugosta
            end>
        end
        item
          Caption = 'Storniranje'
          Color = 16777194
          Collapsed = False
          Items = <
            item
            end>
        end
        item
          Caption = 'Obdelava'
          Color = 15395839
          Collapsed = False
          Items = <
            item
            end>
        end
        item
          Color = 15466474
          Collapsed = False
          Items = <
            item
              Action = actClose
            end>
        end>
      Color = 4868682
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      HotButtonColor = 12477460
      RegularButtonColor = clNone
      SelectedButtonColor = clNone
      ShowHint = True
      TabOrder = 0
    end
  end
  object pnlMain: TPanel
    Left = 200
    Top = 0
    Width = 1039
    Height = 678
    Align = alClient
    TabOrder = 2
    object pnlGumbi: TPanel
      Left = 1
      Top = 1
      Width = 1037
      Height = 70
      Align = alTop
      Color = 12477460
      ParentBackground = False
      TabOrder = 0
      object GPGumbi: TGridPanel
        Left = 1
        Top = 1
        Width = 1035
        Height = 68
        Align = alClient
        ColumnCollection = <
          item
            Value = 7.922908135743151000
          end
          item
            Value = 7.880861971799569000
          end
          item
            Value = 7.838467637344427000
          end
          item
            Value = 7.796133078740959000
          end
          item
            Value = 7.754326477412050000
          end
          item
            Value = 7.713582691802483000
          end
          item
            Value = 7.674510306079137000
          end
          item
            Value = 7.637799338967683000
          end
          item
            Value = 7.604229670625285000
          end
          item
            Value = 7.574680250310932000
          end
          item
            Value = 7.550139152874720000
          end
          item
            Value = 7.531714557778782000
          end
          item
            Value = 7.520646730520825000
          end
          item
            SizeStyle = ssAbsolute
            Value = 2.000000000000000000
          end>
        ControlCollection = <
          item
            Column = 0
            Control = btnEscape
            Row = 0
          end
          item
            Column = 1
            Control = btnDevizF
            Row = 0
          end
          item
            Column = 2
            Control = btnPTT
            Row = 0
          end
          item
            Column = 3
            Control = btnPrijave
            Row = 0
          end
          item
            Column = 4
            Control = btnZapored
            Row = 0
          end
          item
            Column = 5
            Control = btnPlacila
            Row = 0
          end
          item
            Column = 6
            Control = btnIzpis
            Row = 0
          end
          item
            Column = 7
            Control = btnDelitev
            Row = 0
          end
          item
            Column = 8
            Control = btnNosilec
            Row = 0
          end
          item
            Column = 9
            Control = btnPreracun
            Row = 0
          end
          item
            Column = 10
            Control = btnInfo
            Row = 0
          end
          item
            Column = 12
            Control = btnUpd_SG
            Row = 0
          end
          item
            Column = 0
            ColumnSpan = 2
            Control = cbObrat
            Row = 1
          end
          item
            Column = 2
            Control = btnLyoness
            Row = 1
          end
          item
            Column = 3
            Control = btnOpomba
            Row = 1
          end
          item
            Column = 4
            Control = btnMirovanje
            Row = 1
          end
          item
            Column = 5
            Control = btnRacuniSobe
            Row = 1
          end
          item
            Column = 6
            Control = SpeedButton3
            Row = 1
          end
          item
            Column = 7
            Control = SpeedButton5
            Row = 1
          end
          item
            Column = 8
            Control = btnRazdeliRac
            Row = 1
          end
          item
            Column = 9
            Control = btn_Opomba
            Row = 1
          end
          item
            Column = 10
            Control = btnVKR
            Row = 1
          end
          item
            Column = 11
            Control = btnInfo1
            Row = 1
          end
          item
            Column = 11
            Control = btnUpd_TG
            Row = 0
          end
          item
            Column = 12
            Control = btnAvansi
            Row = 1
          end>
        RowCollection = <
          item
            Value = 50.000000000000000000
          end
          item
            Value = 50.000000000000000000
          end>
        TabOrder = 0
        object btnEscape: TSpeedButton
          AlignWithMargins = True
          Left = 4
          Top = 4
          Width = 76
          Height = 27
          Hint = 'Prekinitev obdelave ra'#269'una'
          Align = alClient
          Caption = 'Esc'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnEscapeClick
          ExplicitLeft = 31
          ExplicitTop = 1
          ExplicitWidth = 23
          ExplicitHeight = 19
        end
        object btnDevizF: TSpeedButton
          AlignWithMargins = True
          Left = 86
          Top = 4
          Width = 75
          Height = 27
          Hint = 'Oblika fakture   ( doma'#269'a, tuja )'
          Align = alClient
          Caption = 'F1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnDevizFClick
          ExplicitLeft = 114
          ExplicitTop = 1
          ExplicitWidth = 23
          ExplicitHeight = 19
        end
        object btnPTT: TSpeedButton
          AlignWithMargins = True
          Left = 167
          Top = 4
          Width = 75
          Height = 27
          Hint = 'Seznam telefonskih impulzov'
          Align = alClient
          Caption = 'F2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnPTTClick
          ExplicitLeft = 198
          ExplicitTop = 1
          ExplicitWidth = 23
          ExplicitHeight = 19
        end
        object btnPrijave: TSpeedButton
          AlignWithMargins = True
          Left = 248
          Top = 4
          Width = 74
          Height = 27
          Hint = 'Povezane prijave'
          Align = alClient
          Caption = 'F3'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnPrijaveClick
          ExplicitLeft = 283
          ExplicitTop = 1
          ExplicitWidth = 23
          ExplicitHeight = 19
        end
        object btnZapored: TSpeedButton
          AlignWithMargins = True
          Left = 328
          Top = 4
          Width = 74
          Height = 27
          Hint = 'Zaporednost ra'#269'una'
          Align = alClient
          Caption = 'F4'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnZaporedClick
          ExplicitLeft = 368
          ExplicitTop = 1
          ExplicitWidth = 23
          ExplicitHeight = 19
        end
        object btnPlacila: TSpeedButton
          AlignWithMargins = True
          Left = 408
          Top = 4
          Width = 74
          Height = 27
          Hint = 'Pla'#269'ilo ra'#269'una'
          Align = alClient
          Caption = 'F5'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnPlacilaClick
          ExplicitLeft = 453
          ExplicitTop = 1
          ExplicitWidth = 23
          ExplicitHeight = 19
        end
        object btnIzpis: TSpeedButton
          AlignWithMargins = True
          Left = 488
          Top = 4
          Width = 73
          Height = 27
          Hint = 'Izpis ra'#269'una in odjava gosta (kon'#269'ni ra'#269'un)'
          Align = alClient
          Caption = 'F6'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnIzpisClick
          ExplicitLeft = 539
          ExplicitTop = 1
          ExplicitWidth = 23
          ExplicitHeight = 19
        end
        object btnDelitev: TSpeedButton
          AlignWithMargins = True
          Left = 567
          Top = 4
          Width = 72
          Height = 27
          Hint = 'Delitev ra'#269'una'
          Align = alClient
          Caption = 'F7'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnDelitevClick
          ExplicitLeft = 626
          ExplicitTop = 1
          ExplicitWidth = 23
          ExplicitHeight = 19
        end
        object btnNosilec: TSpeedButton
          AlignWithMargins = True
          Left = 645
          Top = 4
          Width = 73
          Height = 27
          Hint = 'Nosilec ra'#269'una'
          Align = alClient
          Caption = 'F8'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnNosilecClick
          ExplicitLeft = 713
          ExplicitTop = 1
          ExplicitWidth = 23
          ExplicitHeight = 19
        end
        object btnPreracun: TSpeedButton
          AlignWithMargins = True
          Left = 724
          Top = 4
          Width = 72
          Height = 27
          Hint = 'Prera'#269'un v tujo valuto'
          Align = alClient
          Caption = 'F9'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnPreracunClick
          ExplicitLeft = 800
          ExplicitTop = 1
          ExplicitWidth = 23
          ExplicitHeight = 19
        end
        object btnInfo: TSpeedButton
          AlignWithMargins = True
          Left = 802
          Top = 4
          Width = 72
          Height = 27
          Hint = 'Izpis informativnega ra'#269'una'
          Align = alClient
          Caption = 'F10'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnInfoClick
          ExplicitLeft = 888
          ExplicitTop = 1
          ExplicitWidth = 23
          ExplicitHeight = 19
        end
        object btnUpd_SG: TSpeedButton
          AlignWithMargins = True
          Left = 957
          Top = 4
          Width = 72
          Height = 27
          Hint = 'Sprememba statusa gosta'
          Align = alClient
          Caption = 'F12'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnUpd_SGClick
          ExplicitLeft = 1069
          ExplicitTop = 1
          ExplicitWidth = 23
          ExplicitHeight = 19
        end
        object cbObrat: TComboBox
          AlignWithMargins = True
          Left = 4
          Top = 37
          Width = 157
          Height = 24
          Align = alClient
          Style = csDropDownList
          DropDownCount = 45
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnChange = cbObratChange
        end
        object btnLyoness: TSpeedButton
          AlignWithMargins = True
          Left = 167
          Top = 37
          Width = 75
          Height = 27
          Hint = 'Vpis Lyoness '#353'tevilke'
          Align = alClient
          Caption = 'Lyoness'
          ImageIndex = 427
          Images = frmStylesRcp.IkoneRcp
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnLyonessClick
          ExplicitLeft = 31
          ExplicitTop = 20
          ExplicitWidth = 23
          ExplicitHeight = 20
        end
        object btnOpomba: TSpeedButton
          AlignWithMargins = True
          Left = 248
          Top = 37
          Width = 74
          Height = 27
          Hint = 'Vpis in spreminjanje opombe ra'#269'una'
          Align = alClient
          Caption = '&Opomba'
          ImageIndex = 123
          Images = frmStylesRcp.IkoneRcp
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          NumGlyphs = 2
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnOpombaClick
          ExplicitLeft = 113
          ExplicitTop = 20
          ExplicitWidth = 23
          ExplicitHeight = 20
        end
        object btnMirovanje: TSpeedButton
          AlignWithMargins = True
          Left = 328
          Top = 37
          Width = 74
          Height = 27
          Hint = 'Postavitev ra'#269'una v mirovanje'
          Align = alClient
          Caption = '&Mirovanje'
          ImageIndex = 426
          Images = frmStylesRcp.IkoneRcp
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          NumGlyphs = 2
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnMirovanjeClick
          ExplicitLeft = 195
          ExplicitTop = 20
          ExplicitWidth = 23
          ExplicitHeight = 20
        end
        object btnRacuniSobe: TBitBtn
          AlignWithMargins = True
          Left = 408
          Top = 37
          Width = 74
          Height = 27
          Align = alClient
          Caption = 'Gast. ra'#269'.'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ImageIndex = 428
          Images = frmStylesRcp.IkoneRcp
          NumGlyphs = 2
          ParentFont = False
          TabOrder = 1
          OnClick = btnRacuniSobeClick
        end
        object SpeedButton3: TSpeedButton
          AlignWithMargins = True
          Left = 488
          Top = 37
          Width = 73
          Height = 27
          Align = alClient
          Caption = 'CRM GOST'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          NumGlyphs = 2
          ParentFont = False
          OnClick = SpeedButton3Click
          ExplicitLeft = 358
          ExplicitTop = 20
          ExplicitWidth = 23
          ExplicitHeight = 20
        end
        object SpeedButton5: TSpeedButton
          AlignWithMargins = True
          Left = 567
          Top = 37
          Width = 72
          Height = 27
          Align = alClient
          Caption = 'PZ-opomba'
          ImageIndex = 123
          Images = frmStylesRcp.IkoneRcp
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          NumGlyphs = 2
          ParentFont = False
          OnClick = SpeedButton5Click
          ExplicitLeft = 438
          ExplicitTop = 20
          ExplicitWidth = 23
          ExplicitHeight = 20
        end
        object btnRazdeliRac: TSpeedButton
          AlignWithMargins = True
          Left = 645
          Top = 37
          Width = 73
          Height = 27
          Hint = 'Razdelitev ra'#269'una'
          Align = alClient
          Caption = '&Razdeli'
          ImageIndex = 390
          Images = frmStylesRcp.IkoneRcp
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          NumGlyphs = 2
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnRazdeliRacClick
          ExplicitLeft = 518
          ExplicitTop = 20
          ExplicitWidth = 23
          ExplicitHeight = 20
        end
        object btn_Opomba: TSpeedButton
          AlignWithMargins = True
          Left = 724
          Top = 37
          Width = 72
          Height = 27
          Align = alClient
          Caption = 'Opomba'
          ImageIndex = 123
          Images = frmStylesRcp.IkoneRcp
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          OnClick = btn_OpombaClick
          ExplicitLeft = 598
          ExplicitTop = 20
          ExplicitWidth = 23
          ExplicitHeight = 20
        end
        object btnVKR: TSpeedButton
          AlignWithMargins = True
          Left = 802
          Top = 37
          Width = 72
          Height = 27
          Hint = 'Vezan knjiga ra'#269'unov'
          Align = alClient
          Caption = 'VKR'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnVKRClick
          ExplicitLeft = 678
          ExplicitTop = 20
          ExplicitWidth = 23
          ExplicitHeight = 20
        end
        object btnInfo1: TSpeedButton
          AlignWithMargins = True
          Left = 880
          Top = 37
          Width = 71
          Height = 27
          Hint = 'Izpis informativnega ra'#269'una'
          Align = alClient
          Caption = 'Info R'
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Visible = False
          OnClick = btnInfo1Click
          ExplicitLeft = 757
          ExplicitTop = 20
          ExplicitWidth = 23
          ExplicitHeight = 20
        end
        object btnUpd_TG: TSpeedButton
          AlignWithMargins = True
          Left = 880
          Top = 4
          Width = 71
          Height = 27
          Hint = 'Sprememba tipa gosta'
          Align = alClient
          Caption = 'F11'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = btnUpd_TGClick
          ExplicitLeft = 977
          ExplicitTop = 1
          ExplicitWidth = 23
          ExplicitHeight = 19
        end
        object btnAvansi: TSpeedButton
          AlignWithMargins = True
          Left = 957
          Top = 37
          Width = 72
          Height = 27
          Hint = 'Kori'#353#269'enje avansvega ra'#269'una'
          Align = alClient
          Caption = 'Avans'
          ParentShowHint = False
          ShowHint = True
          OnClick = btnAvansiClick
          ExplicitLeft = 1053
          ExplicitTop = 6
          ExplicitWidth = 2
          ExplicitHeight = 22
        end
      end
    end
    object pnlGlava: TPanel
      Left = 1
      Top = 71
      Width = 1037
      Height = 105
      Align = alTop
      Color = 15330795
      Ctl3D = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 1
      object Label2: TLabel
        Left = 626
        Top = 63
        Width = 59
        Height = 16
        Caption = #352't. prijave'
        FocusControl = DBEditPRIJAVA_ID
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 593
        Top = 38
        Width = 91
        Height = 16
        Caption = 'Obdobje ra'#269'una'
        FocusControl = DBEditDATUM_OD
      end
      object Label4: TLabel
        Left = 619
        Top = 10
        Width = 66
        Height = 16
        Caption = #268'as bivanja'
        FocusControl = DBEditDATUM_DO
      end
      object Label13: TLabel
        Left = 8
        Top = 38
        Width = 57
        Height = 16
        Caption = 'Ime gosta'
        FocusControl = DBEditPRIJAVA_ID
      end
      object Label19: TLabel
        Left = 8
        Top = 10
        Width = 29
        Height = 16
        Caption = 'Soba'
        FocusControl = DBEditPRIJAVA_ID
      end
      object Label21: TLabel
        Left = 767
        Top = 38
        Width = 15
        Height = 16
        Caption = '---'
        FocusControl = DBEditDATUM_DO
      end
      object Label22: TLabel
        Left = 767
        Top = 10
        Width = 15
        Height = 16
        Caption = '---'
        FocusControl = DBEditDATUM_DO
      end
      object DBTextOpisGosta: TDBText
        Left = 20
        Top = 65
        Width = 98
        Height = 13
        AutoSize = True
        DataField = 'OpisGosta'
        DataSource = dmOdjava.dsRacuni
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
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
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DBTextOpombaGosta: TDBText
        Left = 20
        Top = 83
        Width = 121
        Height = 13
        AutoSize = True
        DataField = 'OpombaGosta'
        DataSource = dmOdjava.dsRacuni
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblBallyStat: TLabel
        Left = 280
        Top = 37
        Width = 45
        Height = 16
        Caption = 'SILVER'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object OpisR_D: TDBEdit
        Left = 173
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
        Left = 349
        Top = 6
        Width = 60
        Height = 24
        DataField = 'RACUN_ID'
        DataSource = dmOdjava.dsRacuni
        TabOrder = 3
      end
      object DBEditPRIJAVA_ID: TDBEdit
        Left = 694
        Top = 59
        Width = 70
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
        Left = 785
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
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
      object DBEditSoba: TDBEdit
        Left = 72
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
        Left = 785
        Top = 6
        Width = 70
        Height = 24
        DataField = 'BivaDo'
        DataSource = dmOdjava.dsRacuni
        TabOrder = 5
      end
      object EditZapored: TEdit
        Left = 411
        Top = 6
        Width = 71
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 8
      end
      object EditSoba: TEdit
        Left = 72
        Top = 6
        Width = 65
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 9
        Visible = False
        OnExit = EditSobaExit
        OnKeyDown = DBEditDATUM_DOKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBEdit2: TDBEdit
        Left = 286
        Top = 6
        Width = 60
        Height = 24
        DataField = 'DOKUMENT_ID'
        DataSource = dmOdjava.dsRacuni
        TabOrder = 11
      end
      object pnlPZ: TPanel
        Left = 839
        Top = 1
        Width = 197
        Height = 103
        Align = alRight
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
      object DBEdit1: TDBEdit
        Left = 487
        Top = 9
        Width = 74
        Height = 22
        BorderStyle = bsNone
        Color = clBtnFace
        Ctl3D = False
        DataField = 'OpisH_P'
        DataSource = dmOdjava.dsRacuni
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 13
      end
    end
    object ScrolVsebina: TScrollBox
      Left = 1
      Top = 176
      Width = 1037
      Height = 501
      Align = alClient
      Color = 15987181
      ParentColor = False
      TabOrder = 2
      object pnlStoritve: TPanel
        Left = 0
        Top = 0
        Width = 1033
        Height = 497
        Align = alClient
        TabOrder = 0
        object pnlGridHeader: TPanel
          Left = 1
          Top = 1
          Width = 1031
          Height = 24
          Align = alTop
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          Visible = False
          object Label15: TLabel
            Left = 40
            Top = 3
            Width = 76
            Height = 16
            Caption = 'Naziv storitev'
          end
          object Label16: TLabel
            Left = 298
            Top = 3
            Width = 43
            Height = 16
            Caption = 'Koli'#269'ina'
          end
          object Label17: TLabel
            Left = 390
            Top = 3
            Width = 29
            Height = 16
            Caption = 'Cena'
          end
          object Label18: TLabel
            Left = 473
            Top = 3
            Width = 40
            Height = 16
            Caption = 'Znesek'
          end
          object lblDatum: TLabel
            Left = 674
            Top = 3
            Width = 37
            Height = 16
            Caption = 'Datum'
          end
        end
        object GPStoritve: TGridPanel
          Left = 1
          Top = 25
          Width = 1031
          Height = 471
          Align = alClient
          Color = 15330795
          ColumnCollection = <
            item
              Value = 100.000000000000000000
            end
            item
              SizeStyle = ssAbsolute
              Value = 100.000000000000000000
            end
            item
              SizeStyle = ssAbsolute
              Value = 100.000000000000000000
            end>
          ControlCollection = <
            item
              Column = 1
              Control = pnlPreklop
              Row = 0
            end
            item
              Column = 2
              Control = pnlKor_CRM
              Row = 0
            end
            item
              Column = 0
              Control = pnlPopusti
              Row = 1
            end
            item
              Column = 0
              Control = grdStoritev
              Row = 0
            end
            item
              Column = 0
              Control = pnlRekapitulacija
              Row = 2
            end>
          ParentBackground = False
          RowCollection = <
            item
              Value = 100.000000000000000000
            end
            item
              SizeStyle = ssAbsolute
              Value = 140.000000000000000000
            end
            item
              SizeStyle = ssAbsolute
              Value = 75.000000000000000000
            end>
          TabOrder = 1
          object pnlPreklop: TPanel
            Left = 830
            Top = 1
            Width = 100
            Height = 254
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object btnRacun_1: TSpeedButton
              Left = 10
              Top = 32
              Width = 80
              Height = 25
              GroupIndex = 2
              Down = True
              Caption = 'Hotelski'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnRacun_1Click
            end
            object btnRacun_2: TSpeedButton
              Left = 10
              Top = 80
              Width = 80
              Height = 25
              GroupIndex = 2
              Caption = 'Dodatni'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnRacun_2Click
            end
          end
          object pnlKor_CRM: TPanel
            Left = 930
            Top = 1
            Width = 100
            Height = 254
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object btnKoristiPZ: TSpeedButton
              Left = 10
              Top = 32
              Width = 80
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
              OnClick = btnKoristiPZClick
            end
            object btnZmanjsajPZ: TSpeedButton
              Left = 10
              Top = 80
              Width = 80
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
              OnClick = btnZmanjsajPZClick
            end
            object cbMultiCRM: TcxDBCheckBox
              Left = 1
              Top = 173
              TabStop = False
              Align = alBottom
              AutoSize = False
              Caption = 'Razdeli nove to'#269'ke med '#269'lane'
              DataBinding.DataField = 'CRM_DELITEV_TOCK'
              DataBinding.DataSource = dmOdjava.dsRacuni
              ParentBackground = False
              ParentColor = False
              Properties.Alignment = taLeftJustify
              Properties.DisplayChecked = '1'
              Properties.DisplayUnchecked = '0'
              Properties.DisplayGrayed = '0'
              Properties.MultiLine = True
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 1
              Properties.ValueGrayed = 0
              Properties.ValueUnchecked = 0
              Properties.OnChange = cbMultiCRMPropertiesChange
              Style.Color = 14079702
              Style.TransparentBorder = False
              TabOrder = 0
              Height = 80
              Width = 98
            end
            object cbZmenjajCRM: TcxCheckBox
              Left = 1
              Top = 93
              Align = alBottom
              AutoSize = False
              Caption = 'Zamenjaj PZ gosta'
              ParentBackground = False
              ParentColor = False
              Properties.MultiLine = True
              Properties.OnChange = cbZmenjajCRMPropertiesChange
              Style.Color = 14079702
              Style.TransparentBorder = False
              TabOrder = 1
              Height = 80
              Width = 98
            end
          end
          object pnlPopusti: TPanel
            Left = 1
            Top = 255
            Width = 829
            Height = 140
            Align = alClient
            Color = 15330795
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentBackground = False
            ParentFont = False
            TabOrder = 2
            object Label5: TLabel
              Left = 18
              Top = 28
              Width = 79
              Height = 16
              Caption = 'Vrsta popusta'
              FocusControl = DBEditPOPUST_ID_1
            end
            object Label6: TLabel
              Left = 282
              Top = 28
              Width = 43
              Height = 16
              Caption = 'Procent'
              FocusControl = DBEditPROC_POP_1
            end
            object Label8: TLabel
              Left = 368
              Top = 30
              Width = 60
              Height = 16
              Caption = 'Zneskovno'
              FocusControl = DBEditZNES_POP_1
            end
            object Label9: TLabel
              Left = 2
              Top = 52
              Width = 11
              Height = 16
              Caption = '1.'
              FocusControl = DBEditPROC_POP_2
            end
            object Label7: TLabel
              Left = 2
              Top = 73
              Width = 11
              Height = 16
              Caption = '2.'
              FocusControl = DBEditZNES_POP_2
            end
            object Label10: TLabel
              Left = 2
              Top = 95
              Width = 11
              Height = 16
              Caption = '3.'
              FocusControl = DBEditPOPUST_ID_3
            end
            object Label11: TLabel
              Left = 2
              Top = 116
              Width = 11
              Height = 16
              Caption = '4.'
              FocusControl = DBEditPROC_POP_3
            end
            object Label20: TLabel
              Left = 490
              Top = 28
              Width = 40
              Height = 16
              Caption = 'Znesek'
              FocusControl = DBEditVmesZn_Pop_2
            end
            object DBEditPOPUST_ID_1: TDBEdit
              Left = 18
              Top = 48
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
              Left = 282
              Top = 48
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
              Left = 338
              Top = 48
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
              Left = 18
              Top = 69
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
              Left = 282
              Top = 69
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
              Left = 338
              Top = 69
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
              Left = 18
              Top = 91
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
              Left = 282
              Top = 91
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
              Left = 338
              Top = 91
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
              Left = 18
              Top = 112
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
              Left = 282
              Top = 112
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
              Left = 338
              Top = 112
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
              Left = 442
              Top = 48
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
              Left = 442
              Top = 69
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
              Left = 442
              Top = 91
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
              Left = 442
              Top = 112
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
              Left = 58
              Top = 48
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
              Left = 58
              Top = 69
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
              Left = 58
              Top = 91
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
              Left = 58
              Top = 112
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
            object DBEditSkupajStoritve: TDBEdit
              Left = 442
              Top = 1
              Width = 90
              Height = 24
              DataField = 'SkupajStoritve'
              DataSource = dmOdjava.dsRacuni
              Enabled = False
              TabOrder = 20
              OnKeyDown = pnlRacunKeyDown
            end
          end
          object grdStoritev: TDBGrid
            AlignWithMargins = True
            Left = 7
            Top = 3
            Width = 822
            Height = 250
            Margins.Left = 6
            Margins.Top = 2
            Margins.Right = 1
            Margins.Bottom = 2
            Align = alClient
            BorderStyle = bsNone
            DataSource = dmOdjava.dsRacuni_stor
            DrawingStyle = gdsClassic
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
            ParentFont = False
            TabOrder = 3
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -13
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
            OnDrawColumnCell = grdStoritevDrawColumnCell
            OnDblClick = grdStoritevDblClick
            OnEnter = grdStoritevEnter
            OnKeyDown = pnlRacunKeyDown
            Columns = <
              item
                Expanded = False
                FieldName = 'NazivStoritve'
                Title.Caption = 'Naziv'
                Width = 266
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'KOLICINA'
                Title.Caption = 'Kol.'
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
                Title.Caption = 'Znesek'
                Width = 90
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
                Title.Caption = 'Strm'
                Width = 200
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'VRED_CRM'
                Title.Caption = 'Vred. kapljic'
                Width = 90
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'KORISTI_CRM'
                Title.Caption = 'Kori'#353#269'eno'
                Width = 90
                Visible = True
              end>
          end
          object pnlRekapitulacija: TPanel
            Left = 1
            Top = 395
            Width = 829
            Height = 75
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            object Label1: TLabel
              Left = 609
              Top = 1
              Width = 25
              Height = 16
              Caption = 'Dolg'
              FocusControl = DBEditSTARI_DOLG
            end
            object Label12: TLabel
              Left = 356
              Top = 0
              Width = 71
              Height = 16
              Caption = 'Prej'#353'nji dolg'
              FocusControl = DBEditSTARI_DOLG
            end
            object Label14: TLabel
              Left = 450
              Top = 0
              Width = 81
              Height = 16
              Caption = 'Znesek skupaj'
              FocusControl = DBEditZNES_RAC
            end
            object Label24: TLabel
              Left = 19
              Top = 55
              Width = 129
              Height = 16
              Caption = 'Informativni znesek BB'
              Visible = False
            end
            object Label25: TLabel
              Left = 262
              Top = 55
              Width = 74
              Height = 16
              Caption = 'Brez popusta'
              FocusControl = DBEditSTARI_DOLG
              Visible = False
            end
            object dbDolg: TDBEdit
              Left = 544
              Top = 17
              Width = 90
              Height = 24
              TabStop = False
              DataField = 'DOLG_RACUNA'
              DataSource = dmOdjava.dsRacuni
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ReadOnly = True
              TabOrder = 0
              OnChange = dbDolgChange
              OnKeyDown = pnlRacunKeyDown
            end
            object DBEditSTARI_DOLG: TDBEdit
              Left = 338
              Top = 17
              Width = 90
              Height = 24
              DataField = 'STARI_DOLG'
              DataSource = dmOdjava.dsRacuni
              Enabled = False
              TabOrder = 1
              OnKeyDown = pnlRacunKeyDown
            end
            object DBEditZNES_RAC: TDBEdit
              Left = 442
              Top = 17
              Width = 90
              Height = 24
              TabStop = False
              DataField = 'ZNESEK_RACUNA'
              DataSource = dmOdjava.dsRacuni
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ReadOnly = True
              TabOrder = 2
              OnKeyDown = pnlRacunKeyDown
            end
            object DeviznaVrednost: TEdit
              Left = 442
              Top = 47
              Width = 90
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
              TabOrder = 3
              Visible = False
            end
            object edVR_BB: TEdit
              Left = 169
              Top = 47
              Width = 90
              Height = 24
              TabStop = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ReadOnly = True
              TabOrder = 4
              Visible = False
            end
            object edN_VR_BB: TEdit
              Left = 346
              Top = 47
              Width = 90
              Height = 24
              TabStop = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ReadOnly = True
              TabOrder = 5
              Visible = False
            end
          end
        end
      end
      object pnl_VKR: TROS_L_okno
        Left = 288
        Top = 133
        Width = 351
        Height = 200
        OnShow = pnl_VKRShow
        Caption = 'Vezana knjiga ra'#269'unov'
        TabOrder = 1
        object Panel1: TPanel
          Left = 1
          Top = 141
          Width = 345
          Height = 38
          Align = alBottom
          TabOrder = 0
          object btn_zapripaketinfo: TcxButton
            Left = 264
            Top = 6
            Width = 76
            Height = 25
            Caption = 'Zapri'
            OptionsImage.ImageIndex = 4
            OptionsImage.Images = frmStylesRcp.IkoneRcp
            TabOrder = 0
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            OnClick = btn_zapripaketinfoClick
          end
        end
        object Panel8: TPanel
          Left = 1
          Top = 1
          Width = 345
          Height = 140
          Align = alClient
          TabOrder = 1
          object Label27: TLabel
            Left = 17
            Top = 12
            Width = 81
            Height = 16
            Alignment = taRightJustify
            Caption = 'Datum izdaje:'
            FocusControl = cxDBDateEdit1
          end
          object Label28: TLabel
            Left = 48
            Top = 43
            Width = 51
            Height = 16
            Alignment = taRightJustify
            Caption = #352'tevilka:'
            FocusControl = cxDBTextEdit1
          end
          object Label29: TLabel
            Left = 75
            Top = 72
            Width = 23
            Height = 16
            Alignment = taRightJustify
            Caption = 'Set:'
            FocusControl = cxDBTextEdit2
          end
          object Label30: TLabel
            Left = 63
            Top = 98
            Width = 35
            Height = 16
            Alignment = taRightJustify
            Caption = 'Seria:'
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
      object pnl_avans: TROS_L_okno
        Left = 174
        Top = 125
        Width = 547
        Height = 146
        OnShow = pnl_avansShow
        Caption = 'Kori'#353#269'enje avansa'
        TabOrder = 2
        object Label26: TLabel
          Left = 31
          Top = 20
          Width = 75
          Height = 16
          Caption = 'Rezervacija:'
        end
        object Panel2: TPanel
          Left = 1
          Top = 87
          Width = 541
          Height = 38
          Align = alBottom
          TabOrder = 0
          DesignSize = (
            541
            38)
          object BtnOK: TBitBtn
            Left = 376
            Top = 6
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
            Left = 457
            Top = 6
            Width = 75
            Height = 25
            Anchors = [akRight, akBottom]
            Caption = 'Prekli'#269'i'
            ImageIndex = 4
            Images = frmStylesRcp.IkoneRcp
            Kind = bkCancel
            NumGlyphs = 2
            TabOrder = 1
            OnClick = BtnCancelClick
          end
        end
        object edAvans: TcxTextEdit
          Left = 112
          Top = 16
          TabOrder = 1
          OnExit = edAvansExit
          Width = 121
        end
        object TekstAvans: TcxLabel
          Left = 24
          Top = 42
          Caption = 'TekstAvans'
        end
      end
    end
    object pnlOpomba: TPanel
      Left = 276
      Top = 176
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
  end
  object pnlOpombeRacun: TPanel
    Left = 1244
    Top = 0
    Width = 12
    Height = 678
    Align = alRight
    TabOrder = 3
  end
  object MenuRacuni: TMainMenu
    Left = 492
    Top = 166
    object SestavaRacuna: TMenuItem
      Caption = '  Sestava &ra'#269'una  '
      object Posobi1: TMenuItem
        Action = actPosobi
      end
      object Poimenugosta1: TMenuItem
        Action = actPoimenugosta
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Predpl_PoSobi: TMenuItem
        Action = actPredpl_PoSobi
      end
      object Predpl_PoGostu: TMenuItem
        Action = actPredpl_PoGostu
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object Deljeni_poSobi: TMenuItem
        Action = actDeljeni_poSobi
      end
      object Deljeni_poGostu: TMenuItem
        Action = actDeljeni_poGostu
      end
      object N8: TMenuItem
        Caption = '-'
      end
      object Predplailadeljeniposobi1: TMenuItem
        Action = actPredplaciladeljeniposobi
      end
      object Predplailadeljenipogostu1: TMenuItem
        Action = actPredplailadeljenipogostu
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object Odjavagostainprenos1: TMenuItem
        Action = actOdjavagostainprenos
      end
      object Odjavagosta1: TMenuItem
        Action = actOdjavagosta
      end
      object Automatskaodjava1: TMenuItem
        Action = actAutomatskaodjava
      end
      object Samodejnaodjavaagencij1: TMenuItem
        Action = actSamodejnaodjavaagencij
      end
      object N5: TMenuItem
        Caption = '-'
      end
      object Plailoposameznestoritve1: TMenuItem
        Action = actPlaciloposameznestoritve
      end
      object Posameznestoritvepogostu1: TMenuItem
        Action = actPosameznestoritvepogostu
      end
      object N7: TMenuItem
        Caption = '-'
      end
      object ProstiHotel_soba: TMenuItem
        Action = actProstiHotel_soba
      end
      object ProstiHotel_gost: TMenuItem
        Action = actProstiHotel_gost
      end
      object ProstiZunanji: TMenuItem
        Action = actProstiZunanji
      end
      object N11: TMenuItem
        Caption = '-'
      end
      object Saodejnasestavapavalov1: TMenuItem
        Action = actSamodejnasestavapavsalov
      end
      object Samodejnasestavastacionarjev1: TMenuItem
        Action = actSamodejnasestavastacionarjev
      end
      object Paval1: TMenuItem
        Action = actPavsal
      end
      object N9: TMenuItem
        Caption = '-'
      end
      object Prostiraunpogostu1: TMenuItem
        Caption = 'Hotelski ra'#269'un - po gostu'
      end
    end
    object StornoRacuna: TMenuItem
      Caption = '  &Storniranje  '
      object Stornijanjerauna1: TMenuItem
        Action = actStornijanjeracuna
      end
      object Spremembaplaila1: TMenuItem
        Action = actSpremembaplacila
      end
      object N10: TMenuItem
        Caption = '-'
      end
      object Storniranjezakljuenegarauna1: TMenuItem
        Action = actStorniranjezakljucenegaracuna
      end
    end
    object ObdelavaRacuna: TMenuItem
      Caption = '  &Obdelava ra'#269'una  '
      object Potevilkirauna1: TMenuItem
        Action = actOPostevilkiracuna
      end
      object Poimenugosta2: TMenuItem
        Action = actOPoimenugosta
      end
      object Dananjirauni1: TMenuItem
        Action = actODanasnjiracuni
      end
      object N6: TMenuItem
        Caption = '-'
      end
      object Raunivmirovanju1: TMenuItem
        Action = actORacunivmirovanju1
      end
      object Raunivmirovanju2: TMenuItem
        Action = actORacunivmirovanju2
      end
      object N4: TMenuItem
        Caption = '-'
      end
      object Osveitevraunov1: TMenuItem
        Action = actOOsvezitevracunov
      end
      object PrenosraunovRETA1: TMenuItem
        Action = actOPrenosraunovRETA1
      end
      object N12: TMenuItem
        Caption = '-'
      end
      object GostispodanoKK1: TMenuItem
        Action = actOGostispodanoKK
      end
    end
  end
  object tocke: TFDStoredProc
    ConnectionName = 'DBRECEPC'
    StoredProcName = 'CRM_TOCKE'
    Left = 984
    Top = 190
    ParamData = <
      item
        Name = 'Result'
        DataType = ftFloat
        ParamType = ptResult
        Value = 0.000000000000000000
      end
      item
        Name = 'CRMID'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'ZNESEK'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'STR_MESTO_ID'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'PODROCJE'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'RACUN_ID'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'DATUM_RACUNA'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'STORITEV_ID'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'VRSTA_STORITVE'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'RACUN_ZAP'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'SIMULACIJA'
        DataType = ftFloat
        ParamType = ptInput
      end>
  end
  object tocke_kor: TFDStoredProc
    ConnectionName = 'DBRECEPC'
    StoredProcName = 'CRM_TOCKE_KORISCENO'
    Left = 942
    Top = 174
    ParamData = <
      item
        Name = 'Result'
        DataType = ftFloat
        ParamType = ptResult
      end
      item
        Name = 'CRMID'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'ZNESEK'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'STR_MESTO_ID'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'PODROCJE'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'RACUN_ID'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'DATUM_RACUNA'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'STORITEV_ID'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'VRSTA_STORITVE'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'RACUN_ZAP'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'SIMULACIJA'
        DataType = ftFloat
        ParamType = ptInput
      end>
  end
  object ActionList1: TActionList
    Left = 88
    Top = 328
    object actPosobi: TAction
      Category = 'Sestava'
      Caption = 'Po '#353'tevilki sobe'
      GroupIndex = 2
      OnExecute = actPosobiExecute
    end
    object actPoimenugosta: TAction
      Category = 'Sestava'
      Caption = 'Po imenu gosta'
      GroupIndex = 2
      OnExecute = actPoimenugostaExecute
    end
    object actClose: TAction
      Caption = 'Zapri'
      OnExecute = actCloseExecute
    end
    object actPredpl_PoSobi: TAction
      Category = 'Sestava'
      Caption = 'Predpla'#269'ila - po sobi'
      GroupIndex = 2
      OnExecute = actPredpl_PoSobiExecute
    end
    object actPredpl_PoGostu: TAction
      Category = 'Sestava'
      Caption = 'Predpla'#269'ila - po gostu'
      GroupIndex = 2
      OnExecute = actPredpl_PoGostuExecute
    end
    object actDeljeni_poSobi: TAction
      Category = 'Sestava'
      Caption = 'Deljeni ra'#269'un - po sobi'
      GroupIndex = 2
      OnExecute = actDeljeni_poSobiExecute
    end
    object actDeljeni_poGostu: TAction
      Category = 'Sestava'
      Caption = 'Deljeni ra'#269'un - po gostu'
      GroupIndex = 2
      OnExecute = actDeljeni_poGostuExecute
    end
    object actPredplaciladeljeniposobi: TAction
      Category = 'Sestava'
      Caption = 'Predpla'#269'ila, deljeni - po sobi'
      GroupIndex = 2
      OnExecute = actPredplaciladeljeniposobiExecute
    end
    object actPredplailadeljenipogostu: TAction
      Category = 'Sestava'
      Caption = 'Predpla'#269'ila, deljeni - po gostu'
      GroupIndex = 2
      OnExecute = actPredplailadeljenipogostuExecute
    end
    object actOdjavagostainprenos: TAction
      Category = 'Sestava'
      Caption = 'Odjava gosta in prenos stro'#353'kov'
      GroupIndex = 2
      OnExecute = actOdjavagostainprenosExecute
    end
    object actOdjavagosta: TAction
      Category = 'Sestava'
      Caption = 'Odjava gosta'
      GroupIndex = 2
      OnExecute = actOdjavagostaExecute
    end
    object actAutomatskaodjava: TAction
      Category = 'Sestava'
      Caption = 'Samodejna odjava gostov'
      GroupIndex = 2
      OnExecute = actAutomatskaodjavaExecute
    end
    object actSamodejnaodjavaagencij: TAction
      Category = 'Sestava'
      Caption = 'Samodejna odjava agencij'
      GroupIndex = 2
      OnExecute = actSamodejnaodjavaagencijExecute
    end
    object actPlaciloposameznestoritve: TAction
      Category = 'Sestava'
      Caption = 'Posamezne storitve - po sobi'
      GroupIndex = 2
      OnExecute = actPlaciloposameznestoritveExecute
    end
    object actPosameznestoritvepogostu: TAction
      Category = 'Sestava'
      Caption = 'Posamezne storitve - po gostu'
      GroupIndex = 2
      OnExecute = actPosameznestoritvepogostuExecute
    end
    object actProstiHotel_soba: TAction
      Category = 'Sestava'
      Caption = 'Prosti ra'#269'un - po sobi'
      GroupIndex = 2
      OnExecute = actProstiHotel_sobaExecute
    end
    object actProstiHotel_gost: TAction
      Category = 'Sestava'
      Caption = 'Prosti ra'#269'un - po gostu'
      GroupIndex = 2
      OnExecute = actProstiHotel_gostExecute
    end
    object actProstiZunanji: TAction
      Category = 'Sestava'
      Caption = 'Prosti ra'#269'un - zunanji gost'
      GroupIndex = 2
      OnExecute = actProstiZunanjiExecute
    end
    object actSamodejnasestavapavsalov: TAction
      Category = 'Sestava'
      Caption = 'Samodejna sestava pav'#353'alov'
      GroupIndex = 2
      OnExecute = actSamodejnasestavapavsalovExecute
    end
    object actSamodejnasestavastacionarjev: TAction
      Category = 'Sestava'
      Caption = 'Samodejna sestava stojnin'
      GroupIndex = 2
      OnExecute = actSamodejnasestavastacionarjevExecute
    end
    object actPavsal: TAction
      Category = 'Sestava'
      Caption = 'Pav'#353'al'
      GroupIndex = 2
      OnExecute = actPavsalExecute
    end
    object actProstiracunpogostu: TAction
      Category = 'Sestava'
      Caption = 'Hotelski ra'#269'un - po gostu'
      GroupIndex = 2
      OnExecute = actProstiracunpogostuExecute
    end
    object actStornijanjeracuna: TAction
      Category = 'Storniranje'
      Caption = 'Storniranje ra'#269'una'
      GroupIndex = 3
      OnExecute = actStornijanjeracunaExecute
    end
    object actSpremembaplacila: TAction
      Category = 'Storniranje'
      Caption = 'Sprememba pla'#269'ila'
      GroupIndex = 3
      OnExecute = actSpremembaplacilaExecute
    end
    object actStorniranjezakljucenegaracuna: TAction
      Category = 'Storniranje'
      Caption = 'Storniranje zaklju'#269'enega ra'#269'una'
      GroupIndex = 3
      OnExecute = actStorniranjezakljucenegaracunaExecute
    end
    object actOPostevilkiracuna: TAction
      Category = 'Obdelava'
      Caption = 'Po '#353'tevilki ra'#269'una'
      GroupIndex = 1
      OnExecute = actOPostevilkiracunaExecute
    end
    object actOPoimenugosta: TAction
      Category = 'Obdelava'
      Caption = 'Po imenu gosta'
      GroupIndex = 1
      OnExecute = actOPoimenugostaExecute
    end
    object actODanasnjiracuni: TAction
      Category = 'Obdelava'
      Caption = 'Dana'#353'nji ra'#269'uni'
      GroupIndex = 1
      OnExecute = actODanasnjiracuniExecute
    end
    object actORacunivmirovanju1: TAction
      Category = 'Obdelava'
      Caption = 'Ra'#269'uni v mirovanju - po '#353'tevilki'
      GroupIndex = 1
      OnExecute = actORacunivmirovanju1Execute
    end
    object actORacunivmirovanju2: TAction
      Category = 'Obdelava'
      Caption = 'Ra'#269'uni v mirovanju - po imenu'
      GroupIndex = 1
      OnExecute = actORacunivmirovanju2Execute
    end
    object actOOsvezitevracunov: TAction
      Category = 'Obdelava'
      Caption = 'Osve'#382'itev ra'#269'unov'
      GroupIndex = 1
    end
    object actOPrenosraunovRETA1: TAction
      Category = 'Obdelava'
      Caption = 'Prenos ra'#269'unov --> RETA'
      GroupIndex = 1
      OnExecute = actOPrenosraunovRETA1Execute
    end
    object actOGostispodanoKK: TAction
      Category = 'Obdelava'
      Caption = 'Gosti s podano KK'
      GroupIndex = 1
      OnExecute = actOGostispodanoKKExecute
    end
  end
  object sqlVR_BB: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select sum(VR) VR,'
      '       sum(N_VR) N_VR'
      'from ('
      '--'
      'select B.RACUN_ID, B.RACUN_ZAP,'
      '       B.VRSTA_STORITVE, B.STORITEV_ID,'
      '       S.NAZIV,'
      '       sum(B.KOLICINA) KOLICINA,'
      '       sum(B.KOLICINA * B.CENA) VR,'
      '       sum(B.KOLICINA * B.N_CENA) N_VR'
      'from ('
      'select A.RACUN_ID, A.RACUN_ZAP,'
      '       A.VRSTA_STORITVE, A.STORITEV_ID, A.CENA_BIV,'
      '       A.KOLICINA, A.DATUM,'
      '       sum(A.CENA) CENA,'
      '       sum(A.CENA *'
      
        '           (100-(P1 + (P2*(100-P1)/100) + (P3*(100-P1)/100*(100-' +
        'P2)/100) + (P4*(100-P3)/100*(100-P2)/100*(100-P1)/100))) / 100) ' +
        'as N_CENA'
      'from ('
      
        'select RS.RACUN_ID, RS.RACUN_ZAP, RS.VRSTA_STORITVE, RS.STORITEV' +
        '_ID, RS.KOLICINA, RS.CENA_SIT CENA_BIV, RS.DATUM,'
      '       CS.KOLICINA CS_KOL,'
      '       CSVR.CENA,'
      
        '       case when P1.STATUS is not null then R.PROC_POPUST_1 else' +
        ' 0 end P1,'
      
        '       case when P2.STATUS is not null then R.PROC_POPUST_2 else' +
        ' 0 end P2,'
      
        '       case when P3.STATUS is not null then R.PROC_POPUST_3 else' +
        ' 0 end P3,'
      
        '       case when P4.STATUS is not null then R.PROC_POPUST_4 else' +
        ' 0 end P4'
      'from RACUN_STORITVE RS'
      '     inner join CENIK_SEST CS on CS.CENIK_AI = RS.CENIK_AI'
      '                             and CS.VRSTA_STORITVE in (1,2)'
      
        '     inner join CENIK_SESTAV_VR CSVR on CSVR.SES_CENIK_AI = CS.S' +
        'ES_CENIK_AI'
      
        '     inner join STORITEV S on S.VRSTA_STORITVE = CS.VRSTA_STORIT' +
        'VE and S.STORITEV_ID = CS.STORITEV_ID'
      '                          and ((S.VRSTA_STORITVE = 1) OR'
      
        '                               (S.VRSTA_STORITVE = 2 and S.TIP_O' +
        'BROK = '#39'Z'#39'))'
      
        '     left outer join RACUNI R on R.RACUN_ID = RS.RACUN_ID AND R.' +
        'RACUN_ZAP = RS.RACUN_ZAP'
      '     left outer join POPUST P1 on P1.POPUST_ID = R.POPUST_ID_1'
      '                              and P1.STATUS = 3'
      '     left outer join POPUST P2 on P2.POPUST_ID = R.POPUST_ID_2'
      '                              and P2.STATUS = 3'
      '     left outer join POPUST P3 on P3.POPUST_ID = R.POPUST_ID_3'
      '                              and P3.STATUS = 3'
      '     left outer join POPUST P4 on P4.POPUST_ID = R.POPUST_ID_4'
      '                              and P4.STATUS = 3'
      'where RS.RACUN_ID = :Rac and RS.RACUN_ZAP = :Zap'
      '  and RS.VRSTA_STORITVE=3'
      ') A'
      'group by A.RACUN_ID, A.RACUN_ZAP,'
      
        '       A.VRSTA_STORITVE, A.STORITEV_ID, A.CENA_BIV, A.KOLICINA, ' +
        'A.DATUM'
      
        ') B left outer join STORITEV S on S.STORITEV_ID = B.STORITEV_ID ' +
        'AND S.VRSTA_STORITVE = B.VRSTA_STORITVE'
      'group by B.RACUN_ID, B.RACUN_ZAP,'
      '         B.VRSTA_STORITVE, B.STORITEV_ID, S.NAZIV'
      ') C')
    Left = 1190
    Top = 494
    ParamData = <
      item
        Name = 'RAC'
        ParamType = ptInput
      end
      item
        Name = 'ZAP'
        ParamType = ptInput
      end>
    object sqlVR_BBVR: TFloatField
      FieldName = 'VR'
      Origin = 'VR'
    end
    object sqlVR_BBN_VR: TFloatField
      FieldName = 'N_VR'
      Origin = 'N_VR'
    end
  end
end
