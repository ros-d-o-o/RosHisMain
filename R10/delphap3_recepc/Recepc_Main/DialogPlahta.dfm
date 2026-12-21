object dlgPlahta: TdlgPlahta
  Left = 0
  Top = 173
  ActiveControl = pnl_zasedenost
  Caption = 'Plahta'
  ClientHeight = 720
  ClientWidth = 1291
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu1
  Position = poScreenCenter
  WindowState = wsMaximized
  StyleElements = []
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnDeactivate = FormDeactivate
  OnResize = FormResize
  OnShow = FormShow
  TextHeight = 13
  object StatusBar: TStatusBar
    Left = 0
    Top = 701
    Width = 1291
    Height = 19
    Panels = <
      item
        Width = 250
      end
      item
        Width = 250
      end
      item
        Width = 50
      end>
    SizeGrip = False
  end
  object Mreza: TStringGrid
    Left = 0
    Top = 70
    Width = 1271
    Height = 581
    Margins.Left = 0
    Margins.Top = 0
    Margins.Right = 0
    Margins.Bottom = 0
    ParentCustomHint = False
    Align = alClient
    BevelInner = bvNone
    BevelOuter = bvNone
    BiDiMode = bdLeftToRight
    Color = 2894892
    Ctl3D = False
    DefaultColWidth = 42
    DefaultRowHeight = 17
    DoubleBuffered = True
    DrawingStyle = gdsClassic
    FixedColor = 14079702
    FixedRows = 2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
    ParentBiDiMode = False
    ParentCtl3D = False
    ParentDoubleBuffered = False
    ParentFont = False
    ParentShowHint = False
    ShowHint = False
    TabOrder = 1
    StyleElements = []
    OnClick = MrezaClick
    OnDblClick = MrezaDblClick
    OnDrawCell = MrezaDrawCell
    OnKeyDown = MrezaKeyDown
    OnKeyPress = MrezaKeyPress
    OnMouseDown = MrezaMouseDown
    OnMouseMove = MrezaMouseMove
    OnMouseUp = MrezaMouseUp
    OnSelectCell = MrezaSelectCell
    OnTopLeftChanged = MrezaTopLeftChanged
    ColWidths = (
      42
      42
      42
      42
      42)
    RowHeights = (
      17
      17
      17
      17
      17)
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 671
    Width = 1291
    Height = 30
    Align = alBottom
    TabOrder = 2
    DesignSize = (
      1291
      30)
    object BitBtn1: TBitBtn
      Left = 1211
      Top = 3
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      Kind = bkClose
      Margin = 5
      NumGlyphs = 2
      Spacing = 6
      TabOrder = 1
    end
    object Panel4: TPanel
      Left = 146
      Top = 1
      Width = 633
      Height = 28
      TabOrder = 2
      OnClick = Panel4Click
      object Label5: TLabel
        Left = 8
        Top = 7
        Width = 88
        Height = 13
        ParentCustomHint = False
        Alignment = taCenter
        AutoSize = False
        BiDiMode = bdLeftToRight
        Caption = 'Zasedena soba'
        Color = clRed
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentBiDiMode = False
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Transparent = False
        StyleElements = []
      end
      object Label6: TLabel
        Left = 360
        Top = 7
        Width = 88
        Height = 13
        ParentCustomHint = False
        Alignment = taCenter
        AutoSize = False
        BiDiMode = bdLeftToRight
        Caption = 'Nepotrjena fiksna'
        Color = clLime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentBiDiMode = False
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Transparent = False
        StyleElements = []
      end
      object Label7: TLabel
        Left = 98
        Top = 7
        Width = 88
        Height = 13
        ParentCustomHint = False
        Alignment = taCenter
        AutoSize = False
        BiDiMode = bdLeftToRight
        Caption = 'Potrjena rezerv.'
        Color = clYellow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentBiDiMode = False
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Transparent = False
        StyleElements = []
      end
      object Label8: TLabel
        Left = 184
        Top = 7
        Width = 88
        Height = 13
        ParentCustomHint = False
        Alignment = taCenter
        AutoSize = False
        BiDiMode = bdLeftToRight
        Caption = 'Potrjena fiksna'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentBiDiMode = False
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Transparent = False
        StyleElements = []
      end
      object Label9: TLabel
        Left = 272
        Top = 7
        Width = 88
        Height = 13
        ParentCustomHint = False
        Alignment = taCenter
        AutoSize = False
        BiDiMode = bdLeftToRight
        Caption = 'Nepotrjena rezerv.'
        Color = clGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentBiDiMode = False
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Transparent = False
        StyleElements = []
      end
      object Label11: TLabel
        Left = 448
        Top = 7
        Width = 88
        Height = 13
        ParentCustomHint = False
        Alignment = taCenter
        AutoSize = False
        BiDiMode = bdLeftToRight
        Caption = 'Blokirana soba'
        Color = clOlive
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentBiDiMode = False
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Transparent = False
        StyleElements = []
      end
      object Label12: TLabel
        Left = 536
        Top = 7
        Width = 88
        Height = 13
        ParentCustomHint = False
        Alignment = taCenter
        AutoSize = False
        BiDiMode = bdLeftToRight
        Caption = 'Zakupljena soba'
        Color = clBlue
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentBiDiMode = False
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Transparent = False
        StyleElements = []
      end
    end
    object Panel5: TPanel
      Left = 2
      Top = 1
      Width = 143
      Height = 28
      TabOrder = 3
      object Label10: TLabel
        Left = 6
        Top = 7
        Width = 34
        Height = 13
        Caption = 'Iskanje'
      end
      object edSearch: TEdit
        Left = 44
        Top = 3
        Width = 93
        Height = 21
        Enabled = False
        TabOrder = 0
      end
    end
    object btnTiskaj: TBitBtn
      Left = 784
      Top = 3
      Width = 75
      Height = 25
      Caption = 'Tiskaj'
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000848484FF848484FF848484FF848484FF848484FF8484
        84FF848484FF848484FF00000000000000000000000000000000000000000000
        00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF848484FF000000000000000000000000000000002626264A8484
        84FF848484FF848484FF848484FFFFFFFFFFB8824DFFB8824DFFB8824DFFB882
        4DFFFFFFFFFF848484FF848484FF848484FF848484FF2626264A848484FF8484
        84FF848484FF848484FF848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF848484FF848484FF848484FF848484FF848484FF848484FF8484
        84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
        84FF848484FF848484FF848484FF0000000000000000848484FF848484FF8484
        84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
        84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
        84FF848484FF0000000000000000000000000000000000000000000000000000
        0000000000000000000000000000848484FF848484FF848484FF767676E68484
        84FF848484FF00000000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFF00000000848484FF848484FF767676E6262626498484
        84FF848484FF00000000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFF00000000848484FF848484FF26262649000000000000
        00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF848484FF00000000000000000000000000000000000000000000
        00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF848484FF00000000000000000000000000000000000000000000
        00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF848484FF00000000000000000000000000000000000000000000
        00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF848484FF00000000000000000000000000000000000000000000
        00000000000000000000848484FF848484FF848484FF848484FF848484FF8484
        84FF848484FF848484FF00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
      Margin = 5
      Spacing = 10
      TabOrder = 0
      OnClick = btnTiskajClick
    end
  end
  object Panel16: TPanel
    Left = 0
    Top = 651
    Width = 1291
    Height = 20
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 3
    object Panel19: TPanel
      Left = 0
      Top = 0
      Width = 574
      Height = 20
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 0
      object tabMeseci: TTabControl
        Left = 0
        Top = 0
        Width = 571
        Height = 22
        TabOrder = 0
        Tabs.Strings = (
          'januar'
          'februar'
          'marec'
          'april'
          'maj'
          'junij'
          'julij'
          'avgust'
          'september'
          'oktober'
          'november'
          'december')
        TabIndex = 0
        TabStop = False
        OnChange = tabMeseciChange
      end
    end
    object Panel20: TPanel
      Left = 574
      Top = 0
      Width = 717
      Height = 20
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 1
      object sbL1: TSpeedButton
        Left = 47
        Top = 0
        Width = 79
        Height = 20
        ImageIndex = 75
        Images = frmStylesRcp.IkoneRcp
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        Layout = blGlyphRight
        NumGlyphs = 2
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        Spacing = 0
        OnClick = sbL1Click
      end
      object sbL: TSpeedButton
        Left = 127
        Top = 0
        Width = 79
        Height = 20
        Caption = '20'
        ImageIndex = 80
        Images = frmStylesRcp.IkoneRcp
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        NumGlyphs = 2
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        Spacing = 0
        OnClick = sbLClick
      end
      object sbR: TSpeedButton
        Left = 226
        Top = 0
        Width = 79
        Height = 20
        Caption = '20'
        ImageIndex = 79
        Images = frmStylesRcp.IkoneRcp
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        Layout = blGlyphRight
        NumGlyphs = 2
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        Spacing = 0
        OnClick = Speedutton1Click
      end
      object sbR1: TSpeedButton
        Left = 306
        Top = 0
        Width = 79
        Height = 20
        ImageIndex = 76
        Images = frmStylesRcp.IkoneRcp
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        NumGlyphs = 2
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        Spacing = 1
        OnClick = sbR1Click
      end
    end
  end
  object Panel17: TPanel
    Left = 1271
    Top = 70
    Width = 20
    Height = 581
    Align = alRight
    BevelOuter = bvNone
    TabOrder = 4
    object sbU1: TSpeedButton
      Left = 0
      Top = 5
      Width = 20
      Height = 40
      ImageIndex = 423
      Images = frmStylesRcp.IkoneRcp
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Layout = blGlyphBottom
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Spacing = 0
      OnClick = sbU1Click
    end
    object sbU: TSpeedButton
      Left = 0
      Top = 47
      Width = 20
      Height = 40
      Caption = '20'
      ImageIndex = 422
      Images = frmStylesRcp.IkoneRcp
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Layout = blGlyphTop
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Spacing = 0
      OnClick = sbUClick
    end
    object sbD: TSpeedButton
      Left = 0
      Top = 103
      Width = 20
      Height = 40
      Caption = '20'
      ImageIndex = 420
      Images = frmStylesRcp.IkoneRcp
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Layout = blGlyphBottom
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Spacing = 0
      OnClick = sbDClick
    end
    object sbD1: TSpeedButton
      Left = 0
      Top = 147
      Width = 20
      Height = 40
      ImageIndex = 421
      Images = frmStylesRcp.IkoneRcp
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Layout = blGlyphTop
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Spacing = 0
      OnClick = sbD1Click
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 0
    Width = 1291
    Height = 70
    Align = alTop
    ParentBackground = False
    TabOrder = 5
    object gpMain: TGridPanel
      Left = 1
      Top = 1
      Width = 1289
      Height = 68
      Align = alClient
      ColumnCollection = <
        item
          Value = 3.469303298216007000
        end
        item
          Value = 3.469387207784993000
        end
        item
          Value = 3.458481322867780000
        end
        item
          Value = 3.447780994509122000
        end
        item
          Value = 3.437310437930547000
        end
        item
          Value = 3.427094636001399000
        end
        item
          Value = 3.417159281945628000
        end
        item
          Value = 3.407530713134026000
        end
        item
          Value = 3.398235835220345000
        end
        item
          Value = 3.389302035831105000
        end
        item
          Value = 3.380757086967499000
        end
        item
          Value = 3.372629035223452000
        end
        item
          Value = 3.364946078866558000
        end
        item
          Value = 3.357736430767905000
        end
        item
          Value = 3.351028166102942000
        end
        item
          Value = 3.344849053677792000
        end
        item
          Value = 3.339226369664404000
        end
        item
          Value = 3.334186692452493000
        end
        item
          Value = 3.329757683781160000
        end
        item
          Value = 3.325967506945303000
        end
        item
          Value = 3.322844184563948000
        end
        item
          Value = 2.931239290225292000
        end
        item
          Value = 3.318705750515881000
        end
        item
          Value = 3.317741004986869000
        end
        item
          Value = 3.317543136376345000
        end
        item
          Value = 3.318132300449625000
        end
        item
          Value = 3.319525994359045000
        end
        item
          Value = 3.321738647852261000
        end
        item
          Value = 3.000000007078969000
        end
        item
          Value = 3.009859815701323000
        end>
      ControlCollection = <
        item
          Column = 0
          Control = Label14
          Row = 0
        end
        item
          Column = 1
          ColumnSpan = 3
          Control = cbDestinac
          Row = 0
        end
        item
          Column = 4
          Control = Label13
          Row = 0
        end
        item
          Column = 5
          ColumnSpan = 4
          Control = cbObrat
          Row = 0
        end
        item
          Column = 9
          Control = Label1
          Row = 0
        end
        item
          Column = 10
          ColumnSpan = 3
          Control = cbKategorija
          Row = 0
        end
        item
          Column = 13
          Control = Label2
          Row = 0
        end
        item
          Column = 14
          ColumnSpan = 2
          Control = DatumOd
          Row = 0
        end
        item
          Column = 16
          ColumnSpan = 2
          Control = DatumDo
          Row = 0
        end
        item
          Column = 18
          Control = Label3
          Row = 0
        end
        item
          Column = 19
          ColumnSpan = 5
          Control = rgSort
          Row = 0
        end
        item
          Column = 25
          Control = btnRefresh
          Row = 0
        end
        item
          Column = 27
          ColumnSpan = 2
          Control = cbLezisca
          Row = 0
        end
        item
          Column = 29
          Control = cbZakup
          Row = 0
        end
        item
          Column = 0
          Control = btnNovi
          Row = 1
        end
        item
          Column = 1
          Control = btnPrij_rez
          Row = 1
        end
        item
          Column = 2
          Control = btnPremesti
          Row = 1
        end
        item
          Column = 3
          Control = btnDodatne
          Row = 1
        end
        item
          Column = 4
          Control = btnObroki
          Row = 1
        end
        item
          Column = 5
          Control = btnOdjava
          Row = 1
        end
        item
          Column = 6
          Control = btnProsti
          Row = 1
        end
        item
          Column = 7
          Control = btnOdjavaModul
          Row = 1
        end
        item
          Column = 8
          Control = btnZasedenost
          Row = 1
        end
        item
          Column = 9
          Control = btnGibanje
          Row = 1
        end
        item
          Column = 10
          Control = btnProsteSobe
          Row = 1
        end
        item
          Column = 11
          Control = btnSeznamG
          Row = 1
        end
        item
          Column = 12
          Control = btnOdhodSaldo
          Row = 1
        end
        item
          Column = 13
          Control = btnPrispeli
          Row = 1
        end
        item
          Column = 14
          Control = btnSeznamRez
          Row = 1
        end
        item
          Column = 15
          Control = SpeedButton4
          Row = 1
        end
        item
          Column = 16
          Control = btnLista_KK
          Row = 1
        end
        item
          Column = 17
          Control = btnNovaRez
          Row = 1
        end
        item
          Column = 18
          Control = btnNovaHitra
          Row = 1
        end
        item
          Column = 19
          Control = btnListaRez
          Row = 1
        end
        item
          Column = 20
          Control = btnPrihodiSkupin
          Row = 1
        end
        item
          Column = 21
          Control = btnBlok
          Row = 1
        end
        item
          Column = 22
          Control = btnStatuSobe
          Row = 1
        end
        item
          Column = 23
          Control = btnZasedenostSobe
          Row = 1
        end
        item
          Column = 24
          Control = btnRez_prod
          Row = 1
        end
        item
          Column = 25
          Control = btn_DP
          Row = 1
        end
        item
          Column = 26
          Control = SpeedButton1
          Row = 1
        end
        item
          Column = 27
          ColumnSpan = 2
          Control = cbPosebni
          Row = 1
        end
        item
          Column = 29
          Control = cbOdmakniZ
          Row = 1
        end
        item
          Column = 26
          Control = SpeedButton2
          Row = 0
        end
        item
          Column = 24
          Control = btnSortRez
          Row = 0
        end>
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      RowCollection = <
        item
          Value = 50.000000000000000000
        end
        item
          Value = 50.000000000000000000
        end>
      TabOrder = 0
      object Label14: TLabel
        AlignWithMargins = True
        Left = 4
        Top = 11
        Width = 39
        Height = 20
        Margins.Top = 10
        Align = alClient
        Caption = 'Dest.:'
        ExplicitWidth = 30
        ExplicitHeight = 13
      end
      object cbDestinac: TComboBox
        AlignWithMargins = True
        Left = 49
        Top = 7
        Width = 127
        Height = 24
        Margins.Top = 6
        Align = alClient
        Style = csDropDownList
        DropDownCount = 10
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnChange = cbDestinacChange
      end
      object Label13: TLabel
        AlignWithMargins = True
        Left = 182
        Top = 11
        Width = 38
        Height = 20
        Margins.Top = 10
        Align = alClient
        Caption = 'Obrat:'
        ExplicitWidth = 32
        ExplicitHeight = 13
      end
      object cbObrat: TComboBox
        AlignWithMargins = True
        Left = 226
        Top = 7
        Width = 170
        Height = 24
        Margins.Top = 6
        Align = alClient
        Style = csDropDownList
        DropDownCount = 45
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnChange = cbObratChange
      end
      object Label1: TLabel
        AlignWithMargins = True
        Left = 402
        Top = 11
        Width = 38
        Height = 20
        Margins.Top = 10
        Align = alClient
        Caption = 'Kateg.:'
        ExplicitWidth = 36
        ExplicitHeight = 13
      end
      object cbKategorija: TComboBox
        AlignWithMargins = True
        Left = 446
        Top = 7
        Width = 124
        Height = 24
        Margins.Top = 6
        Align = alClient
        Style = csDropDownList
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnChange = cbKategorijaChange
      end
      object Label2: TLabel
        AlignWithMargins = True
        Left = 576
        Top = 11
        Width = 37
        Height = 20
        Margins.Top = 10
        Align = alClient
        Caption = 'Od - do:'
        ExplicitWidth = 40
        ExplicitHeight = 13
      end
      object DatumOd: TwwDBDateTimePicker
        AlignWithMargins = True
        Left = 619
        Top = 7
        Width = 80
        Height = 24
        Margins.Top = 6
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'Tahoma'
        CalendarAttributes.Font.Style = []
        Date = 43366.000000000000000000
        Epoch = 1950
        ShowButton = True
        TabOrder = 3
        DisplayFormat = 'dd.mm.yyyy'
        OnExit = DatumOdExit
        Align = alClient
        ExplicitHeight = 21
      end
      object DatumDo: TwwDBDateTimePicker
        AlignWithMargins = True
        Left = 705
        Top = 7
        Width = 80
        Height = 24
        Margins.Top = 6
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'Tahoma'
        CalendarAttributes.Font.Style = []
        Date = 43366.000000000000000000
        Epoch = 1950
        ShowButton = True
        TabOrder = 4
        DisplayFormat = 'dd.mm.yyyy'
        OnExit = DatumDoExit
        Align = alClient
        ExplicitHeight = 21
      end
      object Label3: TLabel
        AlignWithMargins = True
        Left = 791
        Top = 11
        Width = 37
        Height = 20
        Margins.Top = 10
        Align = alClient
        Alignment = taRightJustify
        Caption = 'Po :'
        ExplicitLeft = 809
        ExplicitWidth = 19
        ExplicitHeight = 13
      end
      object rgSort: TRadioGroup
        AlignWithMargins = True
        Left = 834
        Top = 1
        Width = 203
        Height = 30
        Margins.Top = 0
        Align = alClient
        Columns = 4
        Ctl3D = True
        DefaultHeaderFont = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        HeaderFont.Charset = DEFAULT_CHARSET
        HeaderFont.Color = clWhite
        HeaderFont.Height = 3
        HeaderFont.Name = 'Tahoma'
        HeaderFont.Style = []
        ItemIndex = 0
        Items.Strings = (
          'SOBAH'
          'TIPIH'
          'RAJON'
          'PROSTO')
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 5
        OnClick = rgSortClick
      end
      object btnRefresh: TSpeedButton
        AlignWithMargins = True
        Left = 1085
        Top = 4
        Width = 37
        Height = 27
        Hint = 'Osve'#382'i pregled zasedenosti po tipih prostorov'
        Align = alClient
        ImageIndex = 22
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRefreshClick
        ExplicitLeft = 1155
        ExplicitTop = 9
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object cbLezisca: TCheckBox
        AlignWithMargins = True
        Left = 1171
        Top = 7
        Width = 75
        Height = 24
        Margins.Top = 6
        Align = alClient
        Caption = 'Le'#382'i'#353#269'a'
        TabOrder = 6
        OnClick = cbLeziscaClick
      end
      object cbZakup: TCheckBox
        AlignWithMargins = True
        Left = 1252
        Top = 7
        Width = 33
        Height = 24
        Margins.Top = 6
        Align = alClient
        Caption = 'Zakupi'
        TabOrder = 7
        OnClick = cbZakupClick
      end
      object btnNovi: TSpeedButton
        AlignWithMargins = True
        Left = 4
        Top = 37
        Width = 39
        Height = 27
        Hint = 'Prijava novega gosta'
        Align = alClient
        ImageIndex = 371
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = Prijavanovegagosta1Click
        ExplicitLeft = 14
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnPrij_rez: TSpeedButton
        AlignWithMargins = True
        Left = 49
        Top = 37
        Width = 38
        Height = 27
        Hint = 'Prijava gostov preko rezervacije'
        Align = alClient
        ImageIndex = 405
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = Prijavaprekorezervacije1Click
        ExplicitLeft = 62
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnPremesti: TSpeedButton
        AlignWithMargins = True
        Left = 93
        Top = 37
        Width = 39
        Height = 27
        Hint = 'Premestitev gosta'
        Align = alClient
        ImageIndex = 406
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = Premestitevgosta1Click
        ExplicitLeft = 110
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnDodatne: TSpeedButton
        AlignWithMargins = True
        Left = 138
        Top = 37
        Width = 38
        Height = 27
        Hint = 'Dodatne storitve gosta'
        Align = alClient
        ImageIndex = 17
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = Dodatnestoritve1Click
        ExplicitLeft = 158
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnObroki: TSpeedButton
        AlignWithMargins = True
        Left = 182
        Top = 37
        Width = 38
        Height = 27
        Hint = 'Dodatni in storno obroki gosta'
        Align = alClient
        ImageIndex = 375
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = Obroki1Click
        ExplicitLeft = 205
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnOdjava: TSpeedButton
        AlignWithMargins = True
        Left = 226
        Top = 37
        Width = 39
        Height = 27
        Hint = 'Odjava gostov iz sobe'
        Align = alClient
        ImageIndex = 407
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = Odjavagostovsobe1Click
        ExplicitLeft = 251
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnProsti: TSpeedButton
        AlignWithMargins = True
        Left = 271
        Top = 37
        Width = 38
        Height = 27
        Hint = 'Prosti ra'#269'un po sobi (dodatne storitve)'
        Align = alClient
        ImageIndex = 392
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnProstiClick
        ExplicitLeft = 297
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnOdjavaModul: TSpeedButton
        AlignWithMargins = True
        Left = 315
        Top = 37
        Width = 37
        Height = 27
        Hint = 'Vhod v modul odjava gosta'
        Align = alClient
        ImageIndex = 408
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = Modulodjava1Click
        ExplicitLeft = 343
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnZasedenost: TSpeedButton
        AlignWithMargins = True
        Left = 358
        Top = 37
        Width = 38
        Height = 27
        Hint = 'Pregled zasedenosti po tipih prostorov'
        Align = alClient
        ImageIndex = 82
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = Zasedenostpotipihprostorov1Click
        ExplicitLeft = 389
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnGibanje: TSpeedButton
        AlignWithMargins = True
        Left = 402
        Top = 37
        Width = 38
        Height = 27
        Hint = 'Gibanje zasedenosti kapacitet'
        Align = alClient
        ImageIndex = 98
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = Gibanjezasedenosti1Click
        ExplicitLeft = 434
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnProsteSobe: TSpeedButton
        AlignWithMargins = True
        Left = 446
        Top = 37
        Width = 37
        Height = 27
        Hint = 'Seznam prostih sob - menkoran'
        Align = alClient
        ImageIndex = 409
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = Listaprostihsob1Click
        ExplicitLeft = 478
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnSeznamG: TSpeedButton
        AlignWithMargins = True
        Left = 489
        Top = 37
        Width = 38
        Height = 27
        Hint = 'Seznam gostov v hotelu'
        Align = alClient
        ImageIndex = 410
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = Seznamgostov1Click
        ExplicitLeft = 522
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnOdhodSaldo: TSpeedButton
        AlignWithMargins = True
        Left = 533
        Top = 37
        Width = 37
        Height = 27
        Hint = 'Saldo gostov v odhodu'
        Align = alClient
        ImageIndex = 411
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = Saldogostovvodhodu1Click
        ExplicitLeft = 566
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnPrispeli: TSpeedButton
        AlignWithMargins = True
        Left = 576
        Top = 37
        Width = 37
        Height = 27
        Hint = 'Seznam prispelih gostov'
        Align = alClient
        ImageIndex = 412
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = Prispeligostje1Click
        ExplicitLeft = 610
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnSeznamRez: TSpeedButton
        AlignWithMargins = True
        Left = 619
        Top = 37
        Width = 37
        Height = 27
        Hint = 'Seznam prihodov preko rezervacij'
        Align = alClient
        ImageIndex = 413
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = Listaprihodov1Click
        ExplicitLeft = 656
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object SpeedButton4: TSpeedButton
        AlignWithMargins = True
        Left = 662
        Top = 37
        Width = 37
        Height = 27
        Hint = 'Zgodovina gosta'
        Align = alClient
        ImageIndex = 385
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = SpeedButton4Click
        ExplicitLeft = 706
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnLista_KK: TSpeedButton
        AlignWithMargins = True
        Left = 705
        Top = 37
        Width = 37
        Height = 27
        Hint = 'Seznam gosto s podano KK'
        Align = alClient
        ImageIndex = 369
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        OnClick = btnLista_KKClick
        ExplicitLeft = 756
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnNovaRez: TSpeedButton
        AlignWithMargins = True
        Left = 748
        Top = 37
        Width = 37
        Height = 27
        Hint = 'Nova rezervacija'
        Align = alClient
        ImageIndex = 2
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = Novarezervacije1Click
        ExplicitLeft = 806
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnNovaHitra: TSpeedButton
        AlignWithMargins = True
        Left = 791
        Top = 37
        Width = 37
        Height = 27
        Hint = 'Hitra rezervacija'
        Align = alClient
        ImageIndex = 1
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = Hitrarezervacija1Click
        ExplicitLeft = 846
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnListaRez: TSpeedButton
        AlignWithMargins = True
        Left = 834
        Top = 37
        Width = 37
        Height = 27
        Hint = 'Seznam rezervacij'
        Align = alClient
        ImageIndex = 70
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = Seznamrezervacij1Click
        ExplicitLeft = 831
        ExplicitTop = 39
        ExplicitWidth = 35
      end
      object btnPrihodiSkupin: TSpeedButton
        AlignWithMargins = True
        Left = 877
        Top = 37
        Width = 37
        Height = 27
        Hint = 'Prihodi skupin po dnevih'
        Align = alClient
        ImageIndex = 425
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnPrihodiSkupinClick
        ExplicitLeft = 922
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnBlok: TSpeedButton
        AlignWithMargins = True
        Left = 920
        Top = 37
        Width = 31
        Height = 27
        Hint = 'Blokiranje sob brez rezervacij'
        Align = alClient
        ImageIndex = 414
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnBlokClick
        ExplicitLeft = 962
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnStatuSobe: TSpeedButton
        AlignWithMargins = True
        Left = 957
        Top = 37
        Width = 37
        Height = 27
        Hint = 'Sprememba statusa sobe'
        Align = alClient
        ImageIndex = 415
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnStatuSobeClick
        ExplicitLeft = 1002
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnZasedenostSobe: TSpeedButton
        AlignWithMargins = True
        Left = 1000
        Top = 37
        Width = 37
        Height = 27
        Hint = 'Prikaz '#353'tevila prostih sob v izbranem obdobju'
        Align = alClient
        ImageIndex = 82
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnZasedenostSobeClick
        ExplicitLeft = 1042
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnRez_prod: TSpeedButton
        AlignWithMargins = True
        Left = 1043
        Top = 37
        Width = 36
        Height = 27
        Hint = 'Preklop oblike prikaza'
        Align = alClient
        AllowAllUp = True
        GroupIndex = 1
        ImageIndex = 424
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRez_prodClick
        ExplicitLeft = 1081
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btn_DP: TSpeedButton
        AlignWithMargins = True
        Left = 1085
        Top = 37
        Width = 37
        Height = 27
        Hint = 'Dodatni podatki nastavitev'
        Align = alClient
        ImageIndex = 334
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btn_DPClick
        ExplicitLeft = 1120
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object SpeedButton1: TSpeedButton
        AlignWithMargins = True
        Left = 1128
        Top = 37
        Width = 37
        Height = 27
        Hint = 'Ponudbe'
        Align = alClient
        ImageIndex = 304
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = SpeedButton1Click
        ExplicitLeft = 1158
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object cbPosebni: TCheckBox
        AlignWithMargins = True
        Left = 1171
        Top = 37
        Width = 75
        Height = 27
        Align = alClient
        Caption = 'Posebni prostori'
        TabOrder = 8
        WordWrap = True
        OnClick = cbLeziscaClick
      end
      object cbOdmakniZ: TCheckBox
        AlignWithMargins = True
        Left = 1252
        Top = 37
        Width = 33
        Height = 27
        Align = alClient
        Caption = 'Najem'
        TabOrder = 9
        OnClick = cbLeziscaClick
      end
      object SpeedButton2: TSpeedButton
        AlignWithMargins = True
        Left = 1128
        Top = 4
        Width = 37
        Height = 27
        Hint = 'Zakupi kreditorja'
        Align = alClient
        ImageIndex = 305
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        OnClick = SpeedButton2Click
        ExplicitLeft = 1158
        ExplicitTop = 39
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnSortRez: TSpeedButton
        AlignWithMargins = True
        Left = 1043
        Top = 4
        Width = 36
        Height = 27
        Hint = 'Razvrsti nerazporejene rezervacije'
        Align = alClient
        AllowAllUp = True
        GroupIndex = 2
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Glyph.Data = {
          36100000424D3610000000000000360000002800000040000000100000000100
          2000000000000010000000000000000000000000000000000000000000000000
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
          000000000000000000000000000000000000000000003827174D000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000787878FF787878FF787878FF7878
          78FF787878FF0000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000A6703BFFA6703BFFA6703BFFA670
          3BFFA6703BFF0000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000B8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFF0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000003827174DB8824DFF3827174D0000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000787878FF787878FF787878FF7878
          78FF787878FF0000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000A6703BFFA6703BFFA6703BFFA670
          3BFFA6703BFF0000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000B8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFF0000000000000000000000000000000000000000000000000000
          00000000000000000000000000003827174DB8824DFFB8824DFFB8824DFF3827
          174D000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000787878FF787878FF787878FF7878
          78FF787878FF0000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000A6703BFFA6703BFFA6703BFFA670
          3BFFA6703BFF0000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000B8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFF0000000000000000000000000000000000000000000000000000
          000000000000000000003827174DB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFF3827174D0000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000787878FF787878FF787878FF7878
          78FF787878FF0000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000A6703BFFA6703BFFA6703BFFA670
          3BFFA6703BFF0000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000B8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFF0000000000000000000000000000000000000000000000000000
          0000000000003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFF3827174D00000000000000000000000000000000000000002424
          244D787878FF787878FF787878FF787878FF787878FF787878FF787878FF7878
          78FF787878FF787878FF787878FF787878FF787878FF2424244D000000003221
          114DA6703BFFA6703BFFA6703BFFA6703BFFA6703BFFA6703BFFA6703BFFA670
          3BFFA6703BFFA6703BFFA6703BFFA6703BFFA6703BFF3221114D000000003827
          174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF3827174D000000000000
          00003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFF3827174D000000000000000000000000000000000000
          00002424244D787878FF787878FF787878FF787878FF787878FF787878FF7878
          78FF787878FF787878FF787878FF787878FF2424244D00000000000000000000
          00003221114DA6703BFFA6703BFFA6703BFFA6703BFFA6703BFFA6703BFFA670
          3BFFA6703BFFA6703BFFA6703BFFA6703BFF3221114D00000000000000000000
          00003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFF3827174D00000000000000003827
          174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFF3827174D0000000000000000000000000000
          0000000000002424244D787878FF787878FF787878FF787878FF787878FF7878
          78FF787878FF787878FF787878FF2424244D0000000000000000000000000000
          0000000000003221114DA6703BFFA6703BFFA6703BFFA6703BFFA6703BFFA670
          3BFFA6703BFFA6703BFFA6703BFF3221114D0000000000000000000000000000
          0000000000003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFF3827174D00000000000000003827174DB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFF3827174D00000000000000000000
          000000000000000000002424244D787878FF787878FF787878FF787878FF7878
          78FF787878FF787878FF2424244D000000000000000000000000000000000000
          000000000000000000003221114DA6703BFFA6703BFFA6703BFFA6703BFFA670
          3BFFA6703BFFA6703BFF3221114D000000000000000000000000000000000000
          000000000000000000003827174DB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFF3827174D000000000000000000000000000000000000
          0000000000000000000000000000B8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFF000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000002424244D787878FF787878FF787878FF7878
          78FF787878FF2424244D00000000000000000000000000000000000000000000
          00000000000000000000000000003221114DA6703BFFA6703BFFA6703BFFA670
          3BFFA6703BFF3221114D00000000000000000000000000000000000000000000
          00000000000000000000000000003827174DB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFF3827174D00000000000000000000000000000000000000000000
          0000000000000000000000000000B8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFF000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000002424244D787878FF787878FF7878
          78FF2424244D0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000003221114DA6703BFFA6703BFFA670
          3BFF3221114D0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000003827174DB8824DFFB8824DFFB882
          4DFF3827174D0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000B8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFF000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000002424244D787878FF2424
          244D000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000003221114DA6703BFF3221
          114D000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000003827174DB8824DFF3827
          174D000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000B8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFF000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000000000002424244D0000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000000000003221114D0000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000000000003827174D0000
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
          0000000000000000000000000000000000000000000000000000}
        NumGlyphs = 4
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSortRezClick
        ExplicitLeft = 1065
        ExplicitTop = 2
        ExplicitWidth = 32
        ExplicitHeight = 22
      end
    end
  end
  object pnlHint: TPanel
    Left = 70
    Top = 380
    Width = 530
    Height = 220
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    TabOrder = 7
    Visible = False
    object grdHint: TcxGrid
      Left = 0
      Top = 0
      Width = 530
      Height = 220
      Align = alClient
      BevelInner = bvNone
      BevelOuter = bvNone
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object grdHint_tv1: TcxGridDBBandedTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsHint
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.BandMoving = False
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.CellSelect = False
        OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
        OptionsView.GroupByBox = False
        Bands = <
          item
            Caption = 'Stanje na dan: '
            Options.Moving = False
          end>
        object grdHint_tv1NAZIV_KAT: TcxGridDBBandedColumn
          Caption = 'Kategorija'
          DataBinding.FieldName = 'NAZIV_KAT'
          Position.BandIndex = 0
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object grdHint_tv1TIP_PROSTOR_ID: TcxGridDBBandedColumn
          DataBinding.FieldName = 'TIP_PROSTOR_ID'
          Visible = False
          Position.BandIndex = 0
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object grdHint_tv1NAZIV_TIP: TcxGridDBBandedColumn
          Caption = 'Tip prostora'
          DataBinding.FieldName = 'NAZIV_TIP'
          Width = 111
          Position.BandIndex = 0
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object grdHint_tv1KAPACITETA: TcxGridDBBandedColumn
          Caption = 'Kapaciteta'
          DataBinding.FieldName = 'KAPACITETA'
          Width = 65
          Position.BandIndex = 0
          Position.ColIndex = 3
          Position.RowIndex = 0
        end
        object grdHint_tv1PROSTO: TcxGridDBBandedColumn
          Caption = 'Prosto'
          DataBinding.FieldName = 'PROSTO'
          Width = 65
          Position.BandIndex = 0
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
        object grdHint_tv1NERAZPOREJENO: TcxGridDBBandedColumn
          Caption = 'Nerazporejeno'
          DataBinding.FieldName = 'NERAZPOREJENO'
          Width = 80
          Position.BandIndex = 0
          Position.ColIndex = 5
          Position.RowIndex = 0
        end
      end
      object grdHint_lv1: TcxGridLevel
        GridView = grdHint_tv1
      end
    end
  end
  object pnl_zasedenost: TROS_L_okno
    Left = 137
    Top = 263
    Width = 1158
    Height = 346
    Caption = 'Zasedenost po tipih prostorov'
    TabOrder = 6
    object cxDBPivotGrid1: TcxDBPivotGrid
      Left = 1
      Top = 27
      Width = 1152
      Height = 298
      Align = alClient
      DataSource = dmZasedenost.dsZasedenost
      Groups = <
        item
          IsCaptionAssigned = True
          Caption = 'FieldGroup 1'
          UniqueName = ''
        end
        item
          IsCaptionAssigned = True
          Caption = 'FieldGroup 2'
          UniqueName = ''
        end
        item
          IsCaptionAssigned = True
          Caption = 'FieldGroup 3'
          UniqueName = ''
        end>
      LookAndFeel.NativeStyle = False
      OptionsDataField.Width = 100
      OptionsPrefilter.Visible = pfvNever
      OptionsView.ColumnFields = False
      OptionsView.ColumnGrandTotals = False
      OptionsView.ColumnTotals = False
      OptionsView.DataFields = False
      OptionsView.RowGrandTotalWidth = 203
      TabOrder = 0
      OnCustomDrawCell = cxDBPivotGrid1CustomDrawCell
      object cxDBPivotGrid1NAZIV_HOT: TcxDBPivotGridField
        Area = faRow
        AreaIndex = 0
        IsCaptionAssigned = True
        Caption = 'Obrat'
        DataBinding.FieldName = 'NAZIV_HOT'
        GroupIndex = 0
        GroupExpanded = False
        Visible = True
        Width = 200
        UniqueName = 'Obrat'
      end
      object cxDBPivotGrid1NAZIV_KAT: TcxDBPivotGridField
        AreaIndex = 0
        IsCaptionAssigned = True
        Caption = 'Hotel'
        DataBinding.FieldName = 'NAZIV_KAT'
        GroupIndex = 1
        GroupExpanded = False
        Visible = True
        Width = 125
        UniqueName = 'Hotel'
      end
      object cxDBPivotGrid1NAZIV_TIP: TcxDBPivotGridField
        Area = faRow
        AreaIndex = 1
        IsCaptionAssigned = True
        Caption = 'Tip prostora'
        DataBinding.FieldName = 'NAZIV_TIP'
        GroupIndex = 2
        GroupExpanded = False
        Visible = True
        Width = 136
        UniqueName = 'Tip prostora'
      end
      object cxDBPivotGrid1DATUM: TcxDBPivotGridField
        Area = faColumn
        AreaIndex = 0
        IsCaptionAssigned = True
        Caption = 'Datum'
        DataBinding.FieldName = 'DATUM'
        DisplayFormat = 'ddd dd.mm'
        Visible = True
        Width = 59
        UniqueName = 'Datum'
      end
      object cxDBPivotGrid1PROSTO: TcxDBPivotGridField
        Area = faData
        AreaIndex = 0
        IsCaptionAssigned = True
        Caption = 'Prosto'
        DataBinding.FieldName = 'PROSTO'
        DisplayFormat = '0.##'
        Visible = True
        UniqueName = 'Prosto'
      end
    end
    object Panel10: TPanel
      Left = 1
      Top = 1
      Width = 1152
      Height = 26
      Align = alTop
      TabOrder = 1
      object Label4: TLabel
        Left = 17
        Top = 5
        Width = 55
        Height = 13
        Caption = 'Od datuma:'
        Color = clBtnFace
        ParentColor = False
      end
      object Label15: TLabel
        Left = 222
        Top = 5
        Width = 55
        Height = 13
        Caption = 'Do datuma:'
      end
      object SpeedButton3: TSpeedButton
        Left = 421
        Top = 2
        Width = 21
        Height = 22
        Hint = 'Osve'#382'i pregled zasedenosti po tipih prostorov'
        ImageIndex = 22
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = SpeedButton3Click
      end
      object cxDateEdit1: TcxDateEdit
        Left = 78
        Top = 2
        Properties.OnEditValueChanged = cxDateEdit1PropertiesEditValueChanged
        TabOrder = 0
        Width = 121
      end
      object cxDateEdit2: TcxDateEdit
        Left = 283
        Top = 2
        Properties.OnEditValueChanged = cxDateEdit1PropertiesEditValueChanged
        TabOrder = 1
        Width = 121
      end
      object cxButton8: TcxButton
        Left = 1068
        Top = 1
        Width = 83
        Height = 24
        Align = alRight
        Cancel = True
        Caption = 'Zapri'
        OptionsImage.ImageIndex = 4
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        OptionsImage.Spacing = 6
        TabOrder = 2
        OnClick = cxButton8Click
      end
    end
  end
  object sqlsobe: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select   PROSTOR.TIP_PROSTOR_ID, PROSTOR.PROSTOR_ID, PROSTOR.STA' +
        'TUS_PROSTOR,'
      
        '         PROSTOR.NADSTROPJE, PROSTOR.OZNAKA,PROSTOR.OZNAKA_PLAHT' +
        'A, TIP_PROSTOR.KATEGORIJA_ID, TIP_PROSTOR.NAZIV, TIP_PROSTOR.SOR' +
        'T_ID,'
      
        '         TIP_PROSTOR.VRSTA_PROSTORA, PROSTOR.OPIS_LEGE,PROSTOR.O' +
        'PREMA'
      '    from PROSTOR, TIP_PROSTOR'
      '   where (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat)'
      '     and PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      '     and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '     and PROSTOR.OBRAT_ID = :OBRAT'
      '     and PROSTOR.VRSTA_PROSTORA = 0'
      'order by PROSTOR.TIP_PROSTOR_ID, PROSTOR.PROSTOR_ID')
    Left = 600
    Top = 168
    ParamData = <
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlsobeTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlsobePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlsobeSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'
    end
    object sqlsobeNADSTROPJE: TFloatField
      FieldName = 'NADSTROPJE'
    end
    object sqlsobeOZNAKA: TStringField
      FieldName = 'OZNAKA'
    end
    object sqlsobeKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
    object sqlsobeNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlsobeSORT_ID: TFloatField
      FieldName = 'SORT_ID'
    end
    object sqlsobeVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
      Origin = 'VRSTA_PROSTORA'
      Required = True
    end
    object sqlsobeOZNAKA_PLAHTA: TStringField
      FieldName = 'OZNAKA_PLAHTA'
      Origin = 'OZNAKA_PLAHTA'
      Size = 50
    end
    object sqlsobeOPIS_LEGE: TStringField
      FieldName = 'OPIS_LEGE'
      Origin = 'OPIS_LEGE'
      Size = 30
    end
    object sqlsobeOPREMA: TStringField
      FieldName = 'OPREMA'
      Origin = 'OPREMA'
      Size = 30
    end
  end
  object sqlPrijave: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT PRIJAVA.PRIJAVA_ID, GOST.NAZIV as IMEGOSTA, TIP_PROSTOR.K' +
        'ATEGORIJA_ID,'
      '       PREMESTITEV.TIP_PROSTOR_ID,PREMESTITEV.PROSTOR_ID,'
      
        '       Decode(STATUS,'#39'B'#39',PREMESTITEV.DAT_ZAC,PRIJAVA.DAT_PRI) as' +
        ' DAT_PRI,'
      
        '       PREMESTITEV.DAT_KON as DAT_ODH, PRIJAVA.REZERVACIJA_ID, P' +
        'RIJAVA.POSTAVKA_ID,'
      '       PREMESTITEV.PRIJAVLJEN,PRIJAVA.ALI_ZASEDA_LEZ,GOST.SPOL'
      'FROM PRIJAVA,PREMESTITEV,TIP_PROSTOR,GOST'
      'WHERE PRIJAVA.GOST_ID = GOST.GOST_ID(+) AND'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      
        '      PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AN' +
        'D'
      
        '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AN' +
        'D'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3 AND'
      '      (PREMESTITEV.STATUS = '#39'A'#39' OR PREMESTITEV.STATUS = '#39'B'#39')AND'
      '      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID AND'
      '      PRIJAVA.PRIJAVLJEN = '#39'D'#39' AND'
      '      PRIJAVA.OBRAT_ID = :Obrat'
      
        'ORDER BY PREMESTITEV.TIP_PROSTOR_ID,PREMESTITEV.PROSTOR_ID,PRIJA' +
        'VA.PRIJAVA_ID'
      '')
    Left = 656
    Top = 160
    ParamData = <
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlPrijavePRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlPrijaveIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object sqlPrijaveTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlPrijavePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlPrijaveDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
    end
    object sqlPrijaveDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
    end
    object sqlPrijavePRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object sqlPrijaveREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlPrijavePOSTAVKA_ID: TFloatField
      FieldName = 'POSTAVKA_ID'
    end
    object sqlPrijaveALI_ZASEDA_LEZ: TStringField
      FieldName = 'ALI_ZASEDA_LEZ'
      Size = 1
    end
    object sqlPrijaveSPOL: TStringField
      FieldName = 'SPOL'
      Size = 1
    end
    object sqlPrijaveKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
  end
  object sqlFizicRezerv: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_I' +
        'D,'
      
        '       REZERVACIJA.STATUS, REZERV_DOLOCILA.ALI_ZASEDA_LEZ, REZER' +
        'V_DOLOCILA.SPOL,'
      '       REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_PROSTORI.NAZIV_OSEBA,'
      
        '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, TIP_' +
        'PROSTOR.KATEGORIJA_ID,'
      '       REZERV_DOLOCILA.TIP_PROSTORA,REZERV_PROSTORI.PROSTOR_ID,'
      
        '       REZERV_PROSTORI.KOLIKO_OSEB,REZERV_PROSTORI.KORISTI_OSEB,' +
        'REZERV_PROSTORI.FIKSIRANA,'
      '       REZERVACIJA.BARVA, REZERVACIJA.POGODBA_ID'
      'from REZERV_DOLOCILA,REZERV_PROSTORI,TIP_PROSTOR,REZERVACIJA'
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID=REZERV_PROSTORI.REZERVACIJA' +
        '_ID and'
      
        '      REZERV_DOLOCILA.DOLOCILO_ID=REZERV_PROSTORI.DOLOCILO_ID an' +
        'd'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID(' +
        '+) and'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      '      (TIP_PROSTOR.VRSTA_PROSTORA = :VP OR 1 = :VP) AND'
      
        '      REZERV_PROSTORI.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTOR' +
        'A AND'
      
        '      REZERV_PROSTORI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_I' +
        'D AND'
      '      REZERV_PROSTORI.KORISTI_OSEB=0 and'
      
        '      REZERV_PROSTORI.KOLIKO_OSEB>REZERV_PROSTORI.KORISTI_OSEB a' +
        'nd'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39')<>'#39'S'#39' and'
      '      REZERV_DOLOCILA.OBRAT_ID=:Obrat and'
      '      REZERV_DOLOCILA.DATUM_ZAC>=:Datum and'
      '      REZERV_DOLOCILA.DATUM_ZAC<=:DatumDo'
      
        'order by REZERV_DOLOCILA.TIP_PROSTORA,REZERV_PROSTORI.PROSTOR_ID' +
        ',REZERV_DOLOCILA.DATUM_ZAC'
      '')
    Left = 576
    Top = 116
    ParamData = <
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VP'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end>
    object sqlFizicRezervREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlFizicRezervDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
    end
    object sqlFizicRezervSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlFizicRezervNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlFizicRezervNAZIV_OSEBA_1: TStringField
      FieldName = 'NAZIV_OSEBA_1'
      Size = 50
    end
    object sqlFizicRezervDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object sqlFizicRezervDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'
    end
    object sqlFizicRezervTIP_PROSTORA: TFloatField
      FieldName = 'TIP_PROSTORA'
    end
    object sqlFizicRezervPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlFizicRezervKOLIKO_OSEB: TFloatField
      FieldName = 'KOLIKO_OSEB'
    end
    object sqlFizicRezervKORISTI_OSEB: TFloatField
      FieldName = 'KORISTI_OSEB'
    end
    object sqlFizicRezervALI_ZASEDA_LEZ: TStringField
      FieldName = 'ALI_ZASEDA_LEZ'
      Size = 1
    end
    object sqlFizicRezervSPOL: TStringField
      FieldName = 'SPOL'
      Size = 1
    end
    object sqlFizicRezervFIKSIRANA: TFloatField
      FieldName = 'FIKSIRANA'
    end
    object sqlFizicRezervBARVA: TFloatField
      FieldName = 'BARVA'
    end
    object sqlFizicRezervKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
    object sqlFizicRezervPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
  end
  object sqlRezervacije: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select REZERVACIJA_ID,DOLOCILO_ID,STATUS,NAZIV_OSEBA,DATUM_ZAC,D' +
        'ATUM_KON,'
      
        '       KATEGORIJA_ID,TIP_PROSTORA,ALI_ZASEDA_LEZ,SPOL,KOLIKO, ro' +
        'und(KOLIKO_O/KOLIKO) as KOLIKO_O, BARVA'
      'from ('
      
        'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_I' +
        'D,'
      '       REZERVACIJA.STATUS,REZERV_DOLOCILA.NAZIV_OSEBA,'
      
        '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,TIP_P' +
        'ROSTOR.KATEGORIJA_ID,'
      
        '       REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.ALI_ZASEDA_L' +
        'EZ,REZERV_DOLOCILA.SPOL,'
      #9'   round( (REZERV_DOLOCILA.KOLIKO_OSEB -'
      
        '   '#9'           (REZERV_DOLOCILA.KORISTI_OSEB + sum(nvl(REZERV_PR' +
        'OSTORI.KOLIKO_OSEB,0)-nvl(REZERV_PROSTORI.KORISTI_OSEB,0))'
      '                    )'
      '                   )'
      '                   * REZERV_DOLOCILA.KOLIKO_SOB'
      
        '                   / case when REZERV_DOLOCILA.KOLIKO_OSEB=0 the' +
        'n 1 else REZERV_DOLOCILA.KOLIKO_OSEB end'
      #9'   '#9' ) as Koliko,'
      '       round( REZERV_DOLOCILA.KOLIKO_OSEB -'
      
        '                  (REZERV_DOLOCILA.KORISTI_OSEB + sum(nvl(REZERV' +
        '_PROSTORI.KOLIKO_OSEB,0)-nvl(REZERV_PROSTORI.KORISTI_OSEB,0)))'
      '            ) as Koliko_O,'
      '       REZERVACIJA.BARVA'
      'from REZERV_DOLOCILA,TIP_PROSTOR,REZERV_PROSTORI,REZERVACIJA'
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID=REZERV_PROSTORI.REZERVACIJA' +
        '_ID(+) and'
      
        '      REZERV_DOLOCILA.DOLOCILO_ID=REZERV_PROSTORI.DOLOCILO_ID(+)' +
        ' and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID(' +
        '+) and'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39')<>'#39'S'#39' and'
      '      REZERV_DOLOCILA.OBRAT_ID=:Obrat and'
      '      REZERV_DOLOCILA.DATUM_ZAC>=:Datum and'
      '      REZERV_DOLOCILA.DATUM_ZAC<=:DatumDo'
      
        'group by REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO' +
        '_ID,'
      '         REZERVACIJA.STATUS,REZERV_DOLOCILA.NAZIV_OSEBA,'
      
        '         REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,TIP' +
        '_PROSTOR.KATEGORIJA_ID,'
      
        '         REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.ALI_ZASEDA' +
        '_LEZ,REZERV_DOLOCILA.SPOL,'
      
        '         REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,' +
        'REZERV_DOLOCILA.KORISTI_OSEB,'
      '         REZERVACIJA.BARVA'
      #9#9' ) Tabela'
      'where KOLIKO > 0'
      
        'order by ALI_ZASEDA_LEZ desc,TIP_PROSTORA,STATUS desc,SPOL,DATUM' +
        '_ZAC,REZERVACIJA_ID,DOLOCILO_ID')
    Left = 668
    Top = 106
    ParamData = <
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end>
    object sqlRezervacijeREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlRezervacijeDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
    end
    object sqlRezervacijeSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlRezervacijeNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlRezervacijeDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object sqlRezervacijeDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'
    end
    object sqlRezervacijeTIP_PROSTORA: TFloatField
      FieldName = 'TIP_PROSTORA'
    end
    object sqlRezervacijeKOLIKO: TFloatField
      FieldName = 'KOLIKO'
    end
    object sqlRezervacijeKOLIKO_O: TFloatField
      FieldName = 'KOLIKO_O'
    end
    object sqlRezervacijeALI_ZASEDA_LEZ: TStringField
      FieldName = 'ALI_ZASEDA_LEZ'
      Size = 1
    end
    object sqlRezervacijeSPOL: TStringField
      FieldName = 'SPOL'
      Size = 1
    end
    object sqlRezervacijeBARVA: TFloatField
      FieldName = 'BARVA'
    end
    object sqlRezervacijeKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
  end
  object MainMenu1: TMainMenu
    Left = 442
    Top = 95
    object Prijava1: TMenuItem
      Caption = 'Prijava gostov'
      object Prijavanovegagosta1: TMenuItem
        Caption = 'Prijava novega gosta'
        OnClick = Prijavanovegagosta1Click
      end
      object Ohranitevprijave1: TMenuItem
        Caption = 'Ohranitev prijave'
        OnClick = Ohranitevprijave1Click
      end
      object Prijavaprekorezervacije1: TMenuItem
        Caption = 'Prijava preko rezervacije'
        OnClick = Prijavaprekorezervacije1Click
      end
      object Ponovnaprijavagosta1: TMenuItem
        Caption = 'Ponovna prijava gosta'
        OnClick = Ponovnaprijavagosta1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Premestitevgosta1: TMenuItem
        Caption = 'Premestitev gosta'
        OnClick = Premestitevgosta1Click
      end
      object Dodatnestoritve1: TMenuItem
        Caption = 'Dodatne storitve'
        OnClick = Dodatnestoritve1Click
      end
      object Obroki1: TMenuItem
        Caption = 'Obroki'
        OnClick = Obroki1Click
      end
      object Selitevmedobrati1: TMenuItem
        Caption = 'Selitev med obrati'
        OnClick = Selitevmedobrati1Click
      end
    end
    object Odjava1: TMenuItem
      Caption = 'Odjava gostov'
      object Odjavagostovsobe1: TMenuItem
        Caption = 'Odjava gostov sobe'
        OnClick = Odjavagostovsobe1Click
      end
      object Deljeniraunposobi1: TMenuItem
        Caption = 'Deljeni ra'#269'un po sobi'
        OnClick = Deljeniraunposobi1Click
      end
      object Prostiraunposobi1: TMenuItem
        Caption = 'Prosti ra'#269'un po sobi'
        OnClick = btnProstiClick
      end
      object Posameznestoritveposobi1: TMenuItem
        Caption = 'Posamezne storitve po sobi'
        OnClick = Posameznestoritveposobi1Click
      end
      object Modulodjava1: TMenuItem
        Caption = 'Modul odjava'
        OnClick = Modulodjava1Click
      end
    end
    object Liste1: TMenuItem
      Caption = 'Liste'
      object Zasedenost1: TMenuItem
        Caption = 'Zasedenost'
        OnClick = Zasedenost1Click
      end
      object Zasedenostpotipihprostorov1: TMenuItem
        Caption = 'Zasedenost po tipih'
        OnClick = Zasedenostpotipihprostorov1Click
      end
      object Gibanjezasedenosti1: TMenuItem
        Caption = 'Gibanje zasedenosti'
        OnClick = Gibanjezasedenosti1Click
      end
      object Listaprostihsob1: TMenuItem
        Caption = 'Lista prostih sob'
        OnClick = Listaprostihsob1Click
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object Seznamgostov1: TMenuItem
        Caption = 'Seznam gostov'
        OnClick = Seznamgostov1Click
      end
      object Saldogostovvodhodu1: TMenuItem
        Caption = 'Saldo gostov v odhodu'
        OnClick = Saldogostovvodhodu1Click
      end
      object Prispeligostje1: TMenuItem
        Caption = 'Prispeli gostje'
        OnClick = Prispeligostje1Click
      end
      object Listaprihodov1: TMenuItem
        Caption = 'Lista prihodov'
        OnClick = Listaprihodov1Click
      end
      object Statusgostov1: TMenuItem
        Caption = 'Statusi gostov'
        OnClick = Statusgostov1Click
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object Zgodovinagosta1: TMenuItem
        Caption = 'Zgodovina gosta'
        OnClick = Zgodovinagosta1Click
      end
      object GostispodanoKK1: TMenuItem
        Caption = 'Gosti s podano KK'
        OnClick = GostispodanoKK1Click
      end
    end
    object Rezervacije1: TMenuItem
      Caption = 'Rezervacije'
      object Novarezervacije1: TMenuItem
        Caption = 'Nova rezervacije'
        OnClick = Novarezervacije1Click
      end
      object Hitrarezervacija1: TMenuItem
        Caption = 'Hitra rezervacija'
        OnClick = Hitrarezervacija1Click
      end
      object Seznamrezervacij1: TMenuItem
        Caption = 'Seznam rezervacij'
        OnClick = Seznamrezervacij1Click
      end
    end
  end
  object sqlRez_MsSQL: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select REZERVACIJA_ID,DOLOCILO_ID,STATUS,NAZIV_OSEBA,DATUM_ZAC,D' +
        'ATUM_KON,'
      
        '       KATEGORIJA_ID,TIP_PROSTORA,ALI_ZASEDA_LEZ,SPOL,KOLIKO,rou' +
        'nd(KOLIKO_O/KOLIKO,0) as KOLIKO_O, BARVA'
      'from ('
      
        'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_I' +
        'D,'
      '       REZERVACIJA.STATUS,REZERV_DOLOCILA.NAZIV_OSEBA,'
      
        '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, TIP_' +
        'PROSTOR.KATEGORIJA_ID,'
      
        '       REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.ALI_ZASEDA_L' +
        'EZ,REZERV_DOLOCILA.SPOL,'
      '       CAST(ROUND( ((REZERV_DOLOCILA.KOLIKO_OSEB -'
      
        '                      (REZERV_DOLOCILA.KORISTI_OSEB + ISNULL(sum' +
        '(REZERV_PROSTORI.KOLIKO_OSEB-REZERV_PROSTORI.KORISTI_OSEB),0))) ' +
        '/'
      
        '                   (CAST(ROUND(REZERV_DOLOCILA.KOLIKO_OSEB/REZER' +
        'V_DOLOCILA.KOLIKO_SOB,0,1) as decimal)))'
      '              ,0,1) as DECIMAL) as Koliko,'
      '       CAST(ROUND( ((REZERV_DOLOCILA.KOLIKO_OSEB -'
      
        '                      (REZERV_DOLOCILA.KORISTI_OSEB + ISNULL(sum' +
        '(REZERV_PROSTORI.KOLIKO_OSEB-REZERV_PROSTORI.KORISTI_OSEB),0)))'
      '                   )'
      '              ,0,1) as DECIMAL) as Koliko_O,'
      '       REZERVACIJA.BARVA'
      'from  TIP_PROSTOR, REZERV_DOLOCILA'
      'LEFT OUTER JOIN REZERV_PROSTORI'
      
        'ON (REZERV_DOLOCILA.REZERVACIJA_ID=REZERV_PROSTORI.REZERVACIJA_I' +
        'D'
      'AND REZERV_DOLOCILA.DOLOCILO_ID=REZERV_PROSTORI.DOLOCILO_ID)'
      'LEFT OUTER JOIN REZERVACIJA'
      'ON REZERV_DOLOCILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID'
      'WHERE (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'AND'
      '      ISNULL(REZERV_DOLOCILA.STATUS,'#39' '#39')<>'#39'S'#39' and'
      '      REZERV_DOLOCILA.OBRAT_ID=:Obrat and'
      '      REZERV_DOLOCILA.DATUM_ZAC>=:Datum and'
      '      REZERV_DOLOCILA.DATUM_ZAC<=:DatumDo'
      
        'group by REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO' +
        '_ID,'
      '         REZERVACIJA.STATUS,REZERV_DOLOCILA.NAZIV_OSEBA,'
      
        '         REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, TI' +
        'P_PROSTOR.KATEGORIJA_ID,'
      
        '         REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.ALI_ZASEDA' +
        '_LEZ,REZERV_DOLOCILA.SPOL,'
      
        '         REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,' +
        'REZERV_DOLOCILA.KORISTI_OSEB,'
      '         REZERVACIJA.BARVA'
      ') c'
      'where C.KOLIKO > 0'
      '')
    Left = 758
    Top = 104
    ParamData = <
      item
        Name = 'Kat'
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end>
    object FloatField1: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object FloatField2: TFloatField
      FieldName = 'DOLOCILO_ID'
    end
    object StringField1: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object StringField2: TStringField
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object DateTimeField2: TDateTimeField
      FieldName = 'DATUM_KON'
    end
    object FloatField3: TFloatField
      FieldName = 'TIP_PROSTORA'
    end
    object FloatField4: TFloatField
      FieldName = 'KOLIKO'
    end
  end
  object sqlBlokirane: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select BLOKIRANE_SOBE.PROSTOR_ID,BLOKIRANE_SOBE.DATUM_ZAC,BLOKIR' +
        'ANE_SOBE.DATUM_KON,'
      '       BLOKIRANE_SOBE.NAZIV_OSEBA,BLOKIRANE_SOBE.BLOKIRANA_AI'
      'from BLOKIRANE_SOBE,TIP_PROSTOR'
      'where (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat)'
      '  and BLOKIRANE_SOBE.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      '  and BLOKIRANE_SOBE.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and BLOKIRANE_SOBE.OBRAT_ID = :Obrat'
      '  and BLOKIRANE_SOBE.DATUM_ZAC <= :DatumDo'
      
        '  and ( (BLOKIRANE_SOBE.OBLIKA=0 AND BLOKIRANE_SOBE.DATUM_ZAC >=' +
        ' :Datum) OR'
      
        '        (BLOKIRANE_SOBE.OBLIKA=1 AND BLOKIRANE_SOBE.DATUM_KON > ' +
        ':Datum) )'
      'order by BLOKIRANE_SOBE.PROSTOR_ID,BLOKIRANE_SOBE.DATUM_ZAC')
    Left = 768
    Top = 148
    ParamData = <
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end>
    object sqlBlokiranePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlBlokiraneDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object sqlBlokiraneDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'
    end
    object sqlBlokiraneNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlBlokiraneBLOKIRANA_AI: TFloatField
      FieldName = 'BLOKIRANA_AI'
    end
  end
  object sqlZakupSobe: TFDQuery
    OnCalcFields = sqlZakupSobeCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select ZAKUP.POGODBA_ID, ZAKUP.PARTNER_ID, PARTNER.NAZIV, TIP_PR' +
        'OSTOR.KATEGORIJA_ID,'
      '       ZAKUP.TIP_PROSTOR_ID, ZAKUP.PROSTOR_ID,'
      '       ZAKUP.DATUM_OD,ZAKUP.DATUM_DO, ZAKUP.OPCIJA'
      'from ZAKUP,TIP_PROSTOR,PARTNER'
      'where ZAKUP.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      ZAKUP.STEVILO = 1 and'
      '      nvl(ZAKUP.PROSTOR_ID,0) <> 0 and'
      '      ZAKUP.DATUM_DO > :Datum and'
      '      ZAKUP.DATUM_OD <= :DatumDo and'
      '      ZAKUP.OBRAT_ID = :Obrat'
      'order by ZAKUP.TIP_PROSTOR_ID,ZAKUP.PROSTOR_ID,ZAKUP.DATUM_OD')
    Left = 648
    Top = 338
    ParamData = <
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlZakupSobePOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object sqlZakupSobePARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlZakupSobeNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 80
    end
    object sqlZakupSobeTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlZakupSobePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlZakupSobeDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
    end
    object sqlZakupSobeDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
    end
    object sqlZakupSobeOPCIJA: TFloatField
      FieldName = 'OPCIJA'
    end
    object sqlZakupSobeDatumOpcije: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'DatumOpcije'
      Calculated = True
    end
    object sqlZakupSobeKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
  end
  object sqlZakup: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select ZAK.*,PARTNER.NAZIV from ('
      
        'select DATUM, PARTNER_ID, TIP_PROSTOR_ID, KATEGORIJA_ID, sum(KOL' +
        'IKO_S) KOLIKO_S from ( '
      'select * from ( '
      
        'select DATUM.DATUM, ZAKUP.POGODBA_ID, ZAKUP.PARTNER_ID, ZAKUP.TI' +
        'P_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID, '
      
        '       sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) - ZAKUP.OPCI' +
        'JA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '
      'from ZAKUP,TIP_PROSTOR,DATUM '
      'where DATUM.DATUM >= :Datum AND '
      '      DATUM.DATUM <= :DatumDo AND '
      
        '      DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 AN' +
        'D '
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND '
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '
      '      ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '
      '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '
      '      ZAKUP.DATUM_DO > :Datum AND '
      '      ZAKUP.DATUM_OD <= :DatumDo AND '
      '      ZAKUP.OBRAT_ID = :Obrat '
      
        'group by ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID,ZAKUP.TIP_PROSTOR_ID,' +
        'TIP_PROSTOR.KATEGORIJA_ID,DATUM.DATUM '
      ') where KOLIKO_S>0 '
      'union all '
      
        'SELECT I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGO' +
        'RIJA_ID,SUM(R.KOLIKO_S) KOLIKO_S '
      'FROM ( '
      'select POGODBA_ID,PARTNER_ID, TIP_PROSTORA, KATEGORIJA_ID, '
      '       DATUM_ZAC,DATUM_KON, '
      '       -sum(KOLIKO_S) as KOLIKO_S '
      'from ( '
      
        'select REZERVACIJA.POGODBA_ID,REZERV_DOLOCILA.PARTNER_ID, REZERV' +
        '_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID, '
      '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, '
      
        '       trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KOR' +
        'ISTI_OSEB) * '
      
        '                   REZERV_DOLOCILA.KOLIKO_SOB / case when REZERV' +
        '_DOLOCILA.KOLIKO_OSEB=0 then 1 else REZERV_DOLOCILA.KOLIKO_OSEB ' +
        'end'
      '                  ) as KOLIKO_S '
      'from TIP_PROSTOR,REZERVACIJA,REZERV_DOLOCILA '
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and '
      '      REZERVACIJA.POGODBA_ID<>0 and '
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND '
      
        '      REZERV_DOLOCILA.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTOR' +
        'A AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'AND '
      '      REZERV_DOLOCILA.DATUM_KON > :Datum AND '
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo AND '
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes and '
      '      REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' '
      ') '
      'where KOLIKO_S>0 '
      
        'group by POGODBA_ID,PARTNER_ID,TIP_PROSTORA,KATEGORIJA_ID,DATUM_' +
        'ZAC,DATUM_KON'
      'union all'
      
        'select PRIJAVA.POGODBA_ID,PRIJAVA.SKUPINA_ID PARTNER_ID, TIP_PRO' +
        'STOR.TIP_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID,'
      
        '       trunc(PREMESTITEV.DAT_ZAC) DATUM_ZAC,PREMESTITEV.DAT_KON ' +
        'DATUM_KON,'
      '       -count(distinct PREMESTITEV.PROSTOR_ID) as KOLIKO_S'
      'from PREMESTITEV'
      
        '        inner join PRIJAVA on PREMESTITEV.PRIJAVA_ID = PRIJAVA.P' +
        'RIJAVA_ID'
      
        '        left outer join REZERVACIJA on PRIJAVA.REZERVACIJA_ID = ' +
        'REZERVACIJA.REZERVACIJA_ID'
      
        '        left outer join REZERV_DOLOCILA on PRIJAVA.REZERVACIJA_I' +
        'D = REZERV_DOLOCILA.REZERVACIJA_ID and'
      
        '                                           PRIJAVA.POSTAVKA_ID =' +
        ' REZERV_DOLOCILA.DOLOCILO_ID'
      
        '        left outer join TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_I' +
        'D = coalesce(REZERV_DOLOCILA.TIP_PROSTORA, PREMESTITEV.TIP_PROST' +
        'OR_ID) and    '
      
        '                                       TIP_PROSTOR.VRSTA_PROSTOR' +
        'A = 0                                    '
      'where PRIJAVA.POGODBA_ID<>0 and'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 AND'
      '      PREMESTITEV.DAT_KON > :Datum AND'
      '      trunc(PREMESTITEV.DAT_ZAC) <= :DatumDo AND'
      '      PREMESTITEV.VRSTA_STORITVE=3 AND'
      '      PREMESTITEV.STATUS='#39'A'#39' AND'
      '      PREMESTITEV.OBRAT_ID = :Obrat AND'
      '      PREMESTITEV.PRIJAVLJEN='#39'D'#39
      
        'group by PRIJAVA.POGODBA_ID,PRIJAVA.SKUPINA_ID, TIP_PROSTOR.TIP_' +
        'PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID,'
      '       trunc(PREMESTITEV.DAT_ZAC),PREMESTITEV.DAT_KON'
      ') R, ('
      'SELECT DATUM'
      'FROM DATUM'
      'where DATUM >= :Datum AND'
      '      DATUM <= :DatumDo'
      ') I '
      'WHERE I.DATUM BETWEEN R.DATUM_ZAC AND R.DATUM_KON-1 '
      
        'GROUP BY I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATE' +
        'GORIJA_ID '
      ') '
      
        'group by DATUM, POGODBA_ID, PARTNER_ID, TIP_PROSTOR_ID, KATEGORI' +
        'JA_ID) ZAK,PARTNER '
      'where ZAK.KOLIKO_S>0 '
      '  and ZAK.PARTNER_ID = PARTNER.PARTNER_ID '
      'order by ZAK.TIP_PROSTOR_ID,ZAK.PARTNER_ID,ZAK.DATUM')
    Left = 754
    Top = 338
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Danes'
        ParamType = ptInput
      end>
    object sqlZakupDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlZakupPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlZakupTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlZakupKOLIKO_S: TFloatField
      FieldName = 'KOLIKO_S'
    end
    object sqlZakupNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 80
    end
    object sqlZakupKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
  end
  object sqlZak_MsSQL: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select ZAK.*,PARTNER.NAZIV from ('
      
        'select DATUM, PARTNER_ID, TIP_PROSTOR_ID, KATEGORIJA_ID, sum(KOL' +
        'IKO_S) KOLIKO_S from ('
      'select * from ('
      
        'select INVERTI.DATUM, ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID, TI' +
        'P_PROSTOR.KATEGORIJA_ID,'
      
        '       sum( CASE Sign(CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(' +
        'GETDATE() AS FLOAT),0,1) - ZAKUP.OPCIJA + 1) WHEN 1 THEN ZAKUP.S' +
        'TEVILO ELSE 0 END)  AS KOLIKO_S'
      'from ZAKUP,TIP_PROSTOR,INVERTI'
      
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and ' +
        'inverti.OBRAT_ID = :Obrat AND'
      '      inverti.datum >= :Datum AND'
      '      inverti.datum <= :DatumDo AND'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      ISNULL(ZAKUP.PROSTOR_ID,0) = 0 and'
      '      ZAKUP.DATUM_DO >= :Datum AND'
      '      ZAKUP.DATUM_OD <= :DatumDo AND'
      '      ZAKUP.OBRAT_ID = :Obrat AND'
      '      INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1'
      
        'group by ZAKUP.PARTNER_ID,ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.KATEG' +
        'ORIJA_ID,INVERTI.DATUM'
      ') Z where KOLIKO_S>0'
      'union all'
      
        'select INVERTI.DATUM, REZERV_DOLOCILA.PARTNER_ID, REZERV_DOLOCIL' +
        'A.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID,'
      '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S'
      'from REZERV_DOLOCILA,TIP_PROSTOR,REZERVACIJA,INVERTI'
      
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and ' +
        'inverti.OBRAT_ID = :Obrat AND'
      '      inverti.datum >= :Datum AND'
      '      inverti.datum <= :DatumDo AND'
      
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID' +
        ' from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      
        '      ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRS' +
        'TA_PROSTORA AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'AND'
      '      REZERV_DOLOCILA.DATUM_KON >= :Datum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo AND'
      '      REZERV_DOLOCILA.OBRAT_ID = :Obrat AND'
      '      ISNULL(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV' +
        '_DOLOCILA.DATUM_KON-1'
      
        'group by REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA' +
        ',TIP_PROSTOR.KATEGORIJA_ID,INVERTI.DATUM'
      ') R'
      
        'group by DATUM, PARTNER_ID, TIP_PROSTOR_ID, KATEGORIJA_ID) ZAK,P' +
        'ARTNER'
      'where ZAK.KOLIKO_S>0'
      '  and ZAK.PARTNER_ID = PARTNER.PARTNER_ID'
      '')
    Left = 924
    Top = 340
    ParamData = <
      item
        Name = 'TipP'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Kat'
        ParamType = ptInput
      end>
  end
  object Timer1: TTimer
    OnTimer = Timer1Timer
    Left = 350
    Top = 168
  end
  object sqlNeuporab: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PROSTOR.PROSTOR_ID,'
      '       nvl(PROSTOR.DAT_NEUPORAB_OD,:Datum) as DATUM_ZAC,'
      '       PROSTOR.DAT_NEUPORAB_DO as DATUM_KON,'
      '       '#39'Neuporabna'#39' as NAZIV_OSEBA'
      'from PROSTOR,TIP_PROSTOR'
      'where (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat)'
      '  and PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and PROSTOR.VRSTA_PROSTORA = 0'
      '  and PROSTOR.OBRAT_ID = :Obrat'
      '  and PROSTOR.STATUS_N = 3'
      '  and PROSTOR.DAT_NEUPORAB_DO > :Datum'
      'order by PROSTOR.PROSTOR_ID'
      '')
    Left = 720
    Top = 202
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlNeuporabPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlNeuporabDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object sqlNeuporabDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'
    end
    object sqlNeuporabNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
  end
  object sqlTipi: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select TIP_PROSTOR_ID,NAZIV from TIP_PROSTOR')
    Left = 864
    Top = 210
    object sqlTipiTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlTipiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
  end
  object sqlPrijave_nazaj: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT PRIJAVA.PRIJAVA_ID, GOST.NAZIV as IMEGOSTA, TIP_PROSTOR.K' +
        'ATEGORIJA_ID,'
      '       PREMESTITEV.TIP_PROSTOR_ID,PREMESTITEV.PROSTOR_ID,'
      '       PREMESTITEV.DAT_ZAC as DAT_PRI,'
      
        '       PREMESTITEV.DAT_KON as DAT_ODH, PRIJAVA.REZERVACIJA_ID, P' +
        'RIJAVA.POSTAVKA_ID,'
      '       PREMESTITEV.PRIJAVLJEN,PRIJAVA.ALI_ZASEDA_LEZ,GOST.SPOL'
      'FROM PREMESTITEV'
      
        '     inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJ' +
        'AVA_ID'
      
        '     inner join TIP_PROSTOR on TIP_PROSTOR.VRSTA_PROSTORA = PREM' +
        'ESTITEV.VRSTA_PROSTORA'
      
        '                           and TIP_PROSTOR.TIP_PROSTOR_ID =PREME' +
        'STITEV.TIP_PROSTOR_ID'
      
        '                           and (TIP_PROSTOR.KATEGORIJA_ID = :Kat' +
        ' OR 0 = :Kat)'
      
        '                           and (TIP_PROSTOR.VRSTA_PROSTORA = :VP' +
        ' OR 1 = :VP)'
      '     left outer join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      'WHERE PREMESTITEV.PRIJAVLJEN <> '#39'S'#39' AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3 AND'
      '      PREMESTITEV.DAT_ZAC < PREMESTITEV.DAT_KON AND'
      '      PREMESTITEV.DAT_KON >= :Datum AND'
      '      PREMESTITEV.DAT_ZAC <= :DatumDo AND'
      '      PREMESTITEV.OBRAT_ID = :Obrat'
      
        'ORDER BY PRIJAVA.ALI_ZASEDA_LEZ desc, PRIJAVA.PRIJAVA_ID, PREMES' +
        'TITEV.DAT_ZAC')
    Left = 654
    Top = 262
    ParamData = <
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VP'
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object FloatField5: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object StringField3: TStringField
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object FloatField6: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object FloatField7: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object DateTimeField3: TDateTimeField
      FieldName = 'DAT_PRI'
    end
    object DateTimeField4: TDateTimeField
      FieldName = 'DAT_ODH'
    end
    object StringField4: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object FloatField8: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object FloatField9: TFloatField
      FieldName = 'POSTAVKA_ID'
    end
    object StringField5: TStringField
      FieldName = 'ALI_ZASEDA_LEZ'
      Size = 1
    end
    object StringField6: TStringField
      FieldName = 'SPOL'
      Size = 1
    end
    object FloatField10: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
  end
  object sqlPrijave_naprej: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT PRIJAVA.PRIJAVA_ID, GOST.NAZIV as IMEGOSTA, TIP_PROSTOR.K' +
        'ATEGORIJA_ID,'
      '       PREMESTITEV.TIP_PROSTOR_ID,PREMESTITEV.PROSTOR_ID,'
      '       PREMESTITEV.DAT_ZAC as DAT_PRI,'
      
        '       PREMESTITEV.DAT_KON as DAT_ODH, PRIJAVA.REZERVACIJA_ID, P' +
        'RIJAVA.POSTAVKA_ID,'
      '       PREMESTITEV.PRIJAVLJEN,PRIJAVA.ALI_ZASEDA_LEZ,GOST.SPOL'
      'FROM PREMESTITEV'
      
        '     inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJ' +
        'AVA_ID'
      
        '     inner join TIP_PROSTOR on TIP_PROSTOR.VRSTA_PROSTORA = PREM' +
        'ESTITEV.VRSTA_PROSTORA'
      
        '                           and TIP_PROSTOR.TIP_PROSTOR_ID =PREME' +
        'STITEV.TIP_PROSTOR_ID'
      
        '                           and (TIP_PROSTOR.KATEGORIJA_ID = :Kat' +
        ' OR 0 = :Kat)'
      
        '                           and (TIP_PROSTOR.VRSTA_PROSTORA = :VP' +
        ' OR 1 = :VP)'
      '     left outer join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      'WHERE PREMESTITEV.PRIJAVLJEN = '#39'D'#39' AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3 AND'
      '      PREMESTITEV.DAT_ZAC < PREMESTITEV.DAT_KON AND'
      '      PREMESTITEV.DAT_KON >= :Datum AND'
      '      PREMESTITEV.DAT_ZAC <= :DatumDo AND'
      '      PREMESTITEV.OBRAT_ID = :Obrat'
      
        'ORDER BY PRIJAVA.ALI_ZASEDA_LEZ desc, PRIJAVA.PRIJAVA_ID, PREMES' +
        'TITEV.DAT_ZAC')
    Left = 550
    Top = 206
    ParamData = <
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VP'
        ParamType = ptInput
      end
      item
        Name = 'DATUM'
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object FloatField11: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object StringField7: TStringField
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object FloatField12: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object FloatField13: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object DateTimeField5: TDateTimeField
      FieldName = 'DAT_PRI'
    end
    object DateTimeField6: TDateTimeField
      FieldName = 'DAT_ODH'
    end
    object StringField8: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object FloatField14: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object FloatField15: TFloatField
      FieldName = 'POSTAVKA_ID'
    end
    object StringField9: TStringField
      FieldName = 'ALI_ZASEDA_LEZ'
      Size = 1
    end
    object StringField10: TStringField
      FieldName = 'SPOL'
      Size = 1
    end
    object FloatField16: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
  end
  object sqlOpomnik: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select DATUM.DATUM, OBRAT_ZAPRT.RAZLOG as OPIS, OBRAT_ZAPRT.BARV' +
        'A  '
      'from OBRAT_ZAPRT, DATUM'
      
        'where DATUM.DATUM between OBRAT_ZAPRT.ZAPRTO_OD and OBRAT_ZAPRT.' +
        'ZAPRTO_DO '
      '  and datum >= :Datum '
      '  and datum <= :DatumDo'
      '  and (OBRAT_ID is null OR OBRAT_ID=:Obrat)'
      
        '  and not exists (select null from PRAZNIKI P where P.DATUM = DA' +
        'TUM.DATUM and (OBRAT_ID is null OR OBRAT_ID=:Obrat))'
      '  and OBRAT_ZAPRT.PRIKAZ_NA_PLAHTI=1'
      'union all'
      'select DATUM, OPIS, BARVA from prazniki'
      'where datum >= :Datum '
      '  and datum <= :DatumDo'
      '  and (OBRAT_ID is null OR OBRAT_ID=:Obrat) ')
    Left = 866
    Top = 272
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlOpomnikDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlOpomnikOPIS: TStringField
      FieldName = 'OPIS'
      Size = 40
    end
    object sqlOpomnikBARVA: TFloatField
      FieldName = 'BARVA'
    end
  end
  object sqlNeociscen: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PROSTOR.PROSTOR_ID, :Datum as DATUM_ZAC, :Datum + 1 as DA' +
        'TUM_KON,'
      '       cast('#39'Neo'#269'i'#353#269'ena'#39' as char(20)) as NAZIV_OSEBA'
      'from PROSTOR,TIP_PROSTOR'
      'where (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat)'
      '  and PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and PROSTOR.VRSTA_PROSTORA=0'
      '  and PROSTOR.OBRAT_ID=:Obrat'
      '  and PROSTOR.STATUS_PROSTOR=2'
      'order by PROSTOR.PROSTOR_ID')
    Left = 770
    Top = 268
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlNeociscenPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlNeociscenDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object sqlNeociscenDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'
    end
    object sqlNeociscenNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
    end
  end
  object sqlRezervacije_kred_xx: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select A.OBRAT_ID,'
      '       A.PARTNER_ID,'
      
        '       SUBSTR(nvl(PARTNER.NAZIV,A.NAZIV_OSEBA),1,40) as NazivPar' +
        'tner,'
      '       A.POGODBA_ID,'
      '       A.REZERVACIJA_ID,'
      '       A.STATUS,'
      '       POGODBA.KON_OSEBA as POGODBA_OPIS,'
      '       A.TIP_GOST_ID, A.NAZIV,'
      '       A.DATUM,'
      '       SUM(A.KOLIKO_S) as KOLIKO_S,'
      '       SUM(A.KOLIKO_Z) as KOLIKO_Z,'
      '       SUM(A.KOLIKO_S)+SUM(A.KOLIKO_Z)/1000 as KOLIKO'
      'from ('
      
        '  SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_ID' +
        ', NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, SUM(KOLIKO_S) KOLIKO_' +
        'S, SUM(KOLIKO_Z) KOLIKO_Z'
      '  FROM ('
      '    select DATUM.DATUM, ZAKUP.OBRAT_ID,'
      
        '           case when TIP_GOST.SUMIRAJ >= 2 then nvl(ZAKUP.PARTNE' +
        'R_ID,0) else 0 end PARTNER_ID,'
      
        '           case when TIP_GOST.SUMIRAJ >= 2 then nvl(ZAKUP.POGODB' +
        'A_ID,0) else 0 end POGODBA_ID,'
      '           0.0 as REZERVACIJA_ID,'
      '           '#39#39' as NAZIV_OSEBA,'
      
        '           case when TIP_GOST.SUMIRAJ >= 3 then '#39'Z'#39' else '#39#39' end ' +
        'as STATUS,'
      
        '           nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_GOS' +
        'T_ID,'
      
        '           decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.' +
        'OPIS) as NAZIV,'
      '           0.0 AS KOLIKO_S,'
      
        '           sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) - ZAKUP.' +
        'OPCIJA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_Z'
      '    from ZAKUP,POGODBA,DATUM,TIP_GOST'
      '    where POGODBA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '          nvl(POGODBA.STATUS,'#39'P'#39') not in ('#39'L'#39','#39'C'#39') and'
      '          ZAKUP.POGODBA_ID = POGODBA.POGODBA_ID and'
      '          ZAKUP.OBRAT_ID between :OdObr AND :DoObr and'
      
        '          DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-' +
        '1 and'
      '          ZAKUP.DATUM_DO >= :DOd and'
      '          ZAKUP.DATUM_OD <= :DDo and'
      '          DATUM.datum >= :DOd and'
      '          DATUM.datum <= :DDo'
      '    group by DATUM.DATUM, ZAKUP.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(ZAKUP.PART' +
        'NER_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(ZAKUP.POGO' +
        'DBA_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 3 then '#39'Z'#39' else '#39#39' en' +
        'd,'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '  union all'
      
        '    SELECT R.DATUM, R.OBRAT_ID, R.PARTNER_ID, R.POGODBA_ID, R.RE' +
        'ZERVACIJA_ID, R.NAZIV_OSEBA, R.STATUS, R.TIP_GOST_ID, R.NAZIV,'
      '           SUM(R.KOLIKO_S) KOLIKO_S,'
      
        '           SUM(case when POGODBA.STATUS in ('#39'K'#39','#39'A'#39') then R.KOLI' +
        'KO_R else 0.0 end)as KOLIKO_Z'
      '    FROM ('
      '      select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERV_DOL' +
        'OCILA.PARTNER_ID,0) else 0 end as PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end as POGODBA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERV_DOLOCILA.REZ' +
        'ERVACIJA_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_O' +
        'SEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.STATUS ' +
        'else '#39#39' end as STATUS,'
      
        '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_G' +
        'OST_ID,'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS) as NAZIV,'
      
        '             sum(REZERV_DOLOCILA.KOLIKO_SOB - round (decode(sign' +
        '(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ),'
      
        '                                                                ' +
        ' -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )'
      
        '                                                      / (REZERV_' +
        'DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) ) ) KOLIKO_S,'
      '             sum(case when REZERVACIJA.STATUS <> '#39'I'#39' then'
      
        '                 REZERV_DOLOCILA.KOLIKO_SOB - round (decode(sign' +
        '(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ),'
      
        '                                                                ' +
        ' -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )'
      
        '                                                      / (REZERV_' +
        'DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) )'
      '                 else 0 end) KOLIKO_R'
      '      from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_GOST'
      
        '      where REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+' +
        ') and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      '            REZERVACIJA.STATUS <> '#39'W'#39' and'
      
        '            REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :DoObr a' +
        'nd'
      '            nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 and'
      '            nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 and'
      '            REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '            REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and'
      '            DATUM.datum >= :DOd and'
      '            DATUM.datum <= :DDo'
      '      group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERV_DOL' +
        'OCILA.PARTNER_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERV_DOLOCILA.REZ' +
        'ERVACIJA_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_O' +
        'SEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.STATUS ' +
        'else '#39#39' end,'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '    union all'
      '      select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(PRIJAVA.SK' +
        'UPINA_ID,0) else 0 end as PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end as POGODBA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then PRIJAVA.REZERVACIJA' +
        '_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_O' +
        'SEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then nvl(REZERVACIJA.STA' +
        'TUS,'#39'P'#39') else '#39#39' end as STATUS,'
      
        '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_G' +
        'OST_ID,'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS) as NAZIV,'
      
        '             count(distinct case when DATUM.DATUM - PRIJAVA.DAT_' +
        'ODH <> 0 then PREMESTITEV.PROSTOR_ID else NULL end) as KOLIKO_S,'
      
        '             count(distinct case when (REZERVACIJA.STATUS <> '#39'I'#39 +
        ') AND (DATUM.DATUM - PRIJAVA.DAT_ODH <> 0) then PREMESTITEV.PROS' +
        'TOR_ID else NULL end) as KOLIKO_R'
      '        from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_GOST'
      '       where PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      
        '         and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID' +
        '(+)'
      '         and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '         and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON - 1  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                  and (DATUM.DATUM between   TRUNC (PREMESTITEV.' +
        'DAT_ZAC) + 1'
      '                              and PREMESTITEV.DAT_KON  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON  )  )  )'
      '         and PREMESTITEV.DAT_KON >= :DOd'
      '         and TRUNC (PREMESTITEV.DAT_ZAC) <= :DDo'
      '         and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '         and PREMESTITEV.VRSTA_PROSTORA = 0'
      '         and PREMESTITEV.VRSTA_STORITVE = 3'
      '         and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr'
      '         and DATUM.DATUM >= :DOd'
      '         and DATUM.DATUM <= :DDo'
      '      group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(PRIJAVA.SK' +
        'UPINA_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then PRIJAVA.REZERVACIJA' +
        '_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_O' +
        'SEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then nvl(REZERVACIJA.STA' +
        'TUS,'#39'P'#39') else '#39#39' end,'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '     ) R, POGODBA'
      '    WHERE R.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      
        '    GROUP BY R.DATUM, R.OBRAT_ID, R.PARTNER_ID, R.POGODBA_ID, R.' +
        'REZERVACIJA_ID, R.NAZIV_OSEBA, R.STATUS, R.TIP_GOST_ID, R.NAZIV'
      '  )'
      
        '  GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      '  union all'
      
        '    SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, SUM(KOLIKO_S) KOLIK' +
        'O_S, 0.0 as KOLIKO_Z'
      '    FROM ('
      '      select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERV_DOL' +
        'OCILA.PARTNER_ID,0) else 0 end as PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end as POGODBA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERV_DOLOCILA.REZ' +
        'ERVACIJA_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_O' +
        'SEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.STATUS ' +
        'else '#39#39' end as STATUS,'
      '             REZERV_PROSTORI.PROSTOR_ID as TIP_GOST_ID,'
      '             PROSTOR.OPIS_LEGE as NAZIV,'
      '             count(REZERV_PROSTORI.PROSTOR_ID) as  KOLIKO_S'
      
        '      from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_GOST, REZERV_PR' +
        'OSTORI, PROSTOR'
      '      where REZERV_PROSTORI.PROSTOR_ID = PROSTOR.PROSTOR_ID and'
      '            REZERV_DOLOCILA.OBRAT_ID = PROSTOR.OBRAT_ID and'
      
        '            REZERV_PROSTORI.KOLIKO_OSEB > REZERV_PROSTORI.KORIST' +
        'I_OSEB and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_PROSTORI.REZ' +
        'ERVACIJA_ID and'
      
        '            REZERV_DOLOCILA.DOLOCILO_ID = REZERV_PROSTORI.DOLOCI' +
        'LO_ID and'
      
        '            REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+' +
        ') and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      '            REZERVACIJA.STATUS <> '#39'W'#39' and'
      
        '            REZERV_DOLOCILA.OBRAT_ID between :OdObrPP AND :DoObr' +
        'PP and'
      
        '            nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 1 AND 1 = :V' +
        'P and'
      '            nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 and'
      '            REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '            REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and'
      '            DATUM.datum >= :DOd and'
      '            DATUM.datum <= :DDo'
      '      group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERV_DOL' +
        'OCILA.PARTNER_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERV_DOLOCILA.REZ' +
        'ERVACIJA_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_O' +
        'SEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.STATUS ' +
        'else '#39#39' end,'
      '             REZERV_PROSTORI.PROSTOR_ID, PROSTOR.OPIS_LEGE'
      '    union all'
      '      select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(PRIJAVA.SK' +
        'UPINA_ID,0) else 0 end as PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then PRIJAVA.REZERVACIJA' +
        '_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_O' +
        'SEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then nvl(REZERVACIJA.STA' +
        'TUS,'#39'P'#39') else '#39#39' end as STATUS,'
      '             PREMESTITEV.PROSTOR_ID as TIP_GOST_ID,'
      '             PROSTOR.OPIS_LEGE as NAZIV,'
      
        '             count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH' +
        ', 0, NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S'
      
        '        from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_GOST, PRO' +
        'STOR'
      '       where PREMESTITEV.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '         and PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID'
      '         and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      
        '         and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID' +
        '(+)'
      '         and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '         and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON - 1  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                  and (DATUM.DATUM between   TRUNC (PREMESTITEV.' +
        'DAT_ZAC) + 1'
      '                              and PREMESTITEV.DAT_KON  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON  )  )  )'
      '         and PREMESTITEV.DAT_KON >= :DOd'
      '         and TRUNC (PREMESTITEV.DAT_ZAC) <= :DDo'
      '         and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '         and PREMESTITEV.VRSTA_PROSTORA = 1 AND 1 = :VP'
      '         and PREMESTITEV.VRSTA_STORITVE = 3'
      '         and PREMESTITEV.OBRAT_ID between :OdObrPP AND :DoObrPP'
      '         and DATUM.DATUM >= :DOd'
      '         and DATUM.DATUM <= :DDo'
      '      group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(PRIJAVA.SK' +
        'UPINA_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then PRIJAVA.REZERVACIJA' +
        '_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_O' +
        'SEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then nvl(REZERVACIJA.STA' +
        'TUS,'#39'P'#39') else '#39#39' end,'
      '             PREMESTITEV.PROSTOR_ID, PROSTOR.OPIS_LEGE'
      '    )'
      
        '    GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJ' +
        'A_ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      ') A, PARTNER, POGODBA'
      'where'
      '  A.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      '  A.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      'group by A.OBRAT_ID,'
      '       A.PARTNER_ID,'
      '       SUBSTR(nvl(PARTNER.NAZIV,A.NAZIV_OSEBA),1,40),'
      '       A.POGODBA_ID,'
      '       A.REZERVACIJA_ID,'
      '       A.STATUS,'
      '       POGODBA.KON_OSEBA,'
      '       A.TIP_GOST_ID, A.NAZIV,'
      '       A.DATUM'
      'having SUM(A.KOLIKO_S) <> 0 or SUM(A.KOLIKO_Z) <> 0'
      
        'order by A.TIP_GOST_ID, A.OBRAT_ID, A.PARTNER_ID, A.POGODBA_ID, ' +
        'A.REZERVACIJA_ID, A.STATUS desc,'
      '         A.DATUM'
      '')
    Left = 254
    Top = 128
    ParamData = <
      item
        Name = 'OdObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOd'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DDo'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'OdObrPP'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObrPP'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VP'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlKapaciteta: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select I.OBRAT_ID,'
      '       I.DATUM,'
      '       I.KAPACITETA,'
      '       I.PROSTO,'
      '       BLOK.KOLIKO_S AS Blok,'
      '       PONUD.KOLIKO_PONUDB as PONUDBE,'
      '       PONUD.KOLIKO_S_OPCIJ as S_OPCIJE'
      'from ('
      'select INVERTI.OBRAT_ID, INVERTI.DATUM,'
      '       sum(INVERTI.KAPACITETA) KAPACITETA,'
      '       sum(trunc(INVERTI.KAPACITETA -'
      
        '           ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.Z' +
        'ASEDENO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '            (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INV' +
        'ERTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '            (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.P' +
        'OTRJENO_Z) / INVERTI.KAPACITETA_L))))) AS PROSTO'
      'from INVERTI'
      'where INVERTI.PROSTOR_ID = 0'
      '  and INVERTI.OBRAT_ID between :OdObr and :DoObr'
      '  and INVERTI.DATUM >= :DOd'
      '  and INVERTI.DATUM <= :DDo'
      'group by INVERTI.OBRAT_ID, INVERTI.DATUM'
      ') I  LEFT OUTER JOIN ('
      '                    select BS.OBRAT_ID,'
      '                           DATUM.DATUM,'
      '                           COUNT(BS.PROSTOR_ID) KOLIKO_S'
      '                    from DATUM, BLOKIRANE_SOBE BS'
      '                    where BS.VRSTA_PROSTORA = 0'
      '                      and BS.OBRAT_ID between :OdObr and :DoObr'
      '                      and BS.DATUM_KON >= :DOd'
      '                      and BS.DATUM_ZAC <= :DDo'
      
        '                      and ((BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUN' +
        'C(SYSDATE)) OR (BS.OBLIKA=1))'
      
        '                      and DATUM.DATUM between BS.DATUM_ZAC AND B' +
        'S.DATUM_KON-1'
      '                      and DATUM.DATUM between :DOd and :DDo'
      
        '                      and not exists (select null from PROSTOR P' +
        ' where P.STATUS_N=3 and P.DAT_NEUPORAB_OD<=DATUM.DATUM and P.DAT' +
        '_NEUPORAB_DO>DATUM.DATUM and P.PROSTOR_ID=BS.PROSTOR_ID)'
      '                    group by BS.OBRAT_ID, DATUM.DATUM'
      '                      ) BLOK on BLOK.OBRAT_ID = I.OBRAT_ID'
      '                            AND BLOK.DATUM = I.DATUM'
      '     LEFT OUTER JOIN ('
      '                    select RD.OBRAT_ID,'
      '                           DATUM.DATUM,'
      '                           sum(case when R.STATUS = '#39'U'#39' then'
      '                               RD.KOLIKO_SOB'
      
        '                               - round (case when RD.KORISTI_OSE' +
        'B > RD.KOLIKO_OSEB then RD.KOLIKO_OSEB else RD.KORISTI_OSEB end'
      
        '                                        / (RD.KOLIKO_OSEB / RD.K' +
        'OLIKO_SOB)'
      '                                       )'
      '                               else 0 end) KOLIKO_PONUDB,'
      '                           sum(case when R.STATUS = '#39'V'#39' then'
      '                               RD.KOLIKO_SOB'
      
        '                               - round (case when RD.KORISTI_OSE' +
        'B > RD.KOLIKO_OSEB then RD.KOLIKO_OSEB else RD.KORISTI_OSEB end'
      
        '                                        / (RD.KOLIKO_OSEB / RD.K' +
        'OLIKO_SOB)'
      '                                       )'
      '                               else 0 end) KOLIKO_S_OPCIJ'
      '                    from DATUM,'
      '                         REZERV_DOLOCILA RD'
      
        '                         inner join REZERVACIJA R on R.REZERVACI' +
        'JA_ID = RD.REZERVACIJA_ID'
      
        '                                                 and R.STATUS in' +
        ' ('#39'U'#39','#39'V'#39')'
      '                    where coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      '                      and RD.VRSTA_PROSTORA = 0'
      '                      and RD.OBRAT_ID between :OdObr and :DoObr'
      '                      and RD.DATUM_KON >= :DOd'
      '                      and RD.DATUM_ZAC <= :DDo'
      '                      and RD.DATUM_ZAC >= TRUNC(SYSDATE)'
      
        '                      and DATUM.DATUM between RD.DATUM_ZAC AND R' +
        'D.DATUM_KON-1'
      '                      and DATUM.DATUM between :DOd and :DDo'
      '                    group by RD.OBRAT_ID, DATUM.DATUM'
      
        '                             ) PONUD on PONUD.OBRAT_ID = I.OBRAT' +
        '_ID'
      '                                    AND PONUD.DATUM = I.DATUM')
    Left = 920
    Top = 212
    ParamData = <
      item
        Name = 'OdObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOd'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DDo'
        DataType = ftDate
        ParamType = ptInput
      end>
    object sqlKapacitetaDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlKapacitetaKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
    end
    object sqlKapacitetaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlKapacitetaPROSTO: TFloatField
      FieldName = 'PROSTO'
    end
    object sqlKapacitetaBLOK: TFloatField
      FieldName = 'BLOK'
      Origin = 'BLOK'
    end
    object sqlKapacitetaPONUDBE: TFloatField
      FieldName = 'PONUDBE'
      Origin = 'PONUDBE'
    end
    object sqlKapacitetaS_OPCIJE: TFloatField
      FieldName = 'S_OPCIJE'
      Origin = 'S_OPCIJE'
    end
  end
  object sqlRez_kred_MsSQL: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select A.OBRAT_ID,'
      '       A.PARTNER_ID,'
      
        '       SUBSTRING(case when ((RTrim(LTrim(A.NAZIV_OSEBA))=RTrim(L' +
        'Trim(IsNull(PARTNER.NAZIV,'#39#39')))) OR (IsNull(PARTNER.NAZIV,'#39#39') = ' +
        #39#39'))'
      '                      then RTrim(LTrim(A.NAZIV_OSEBA))'
      
        '                      else RTrim(LTrim(A.NAZIV_OSEBA))+'#39' / '#39'+RTr' +
        'im(LTrim(IsNull(PARTNER.NAZIV,'#39#39'))) end,1,40) as NazivPartner,'
      '       A.POGODBA_ID,'
      '       A.REZERVACIJA_ID,'
      '       A.STATUS,'
      '       POGODBA.KON_OSEBA as POGODBA_OPIS,'
      '       A.TIP_GOST_ID, A.NAZIV,'
      '       A.DATUM,'
      '       SUM(A.KOLIKO_S) as KOLIKO_S,'
      '       0.0 as KOLIKO_Z,'
      '       0.0 as KOLIKO'
      'from ('
      
        '  SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_ID' +
        ', NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, MAX(KOLIKO_S) KOLIKO_' +
        'S'
      '  FROM ('
      
        '    SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, SUM(KOLIKO_S) KOLIK' +
        'O_S'
      '    FROM ('
      '      select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull(REZ' +
        'ERV_DOLOCILA.PARTNER_ID,0) end as PARTNER_ID,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull(REZ' +
        'ERVACIJA.POGODBA_ID,0) end as POGODBA_ID,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else case TIP_G' +
        'OST.SORT_ID when 2 then REZERV_DOLOCILA.REZERVACIJA_ID else 0 en' +
        'd end as REZERVACIJA_ID,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case TIP_' +
        'GOST.SORT_ID when 2 then REZERVACIJA.NAZIV_OSEBA else '#39#39' end end' +
        ' as NAZIV_OSEBA,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case TIP_' +
        'GOST.SORT_ID when 2 then REZERVACIJA.STATUS else '#39#39' end end as S' +
        'TATUS,'
      
        '             IsNull(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TI' +
        'P_GOST_ID,'
      
        '             case TIP_GOST.SORT_ID when null then TIP_GOST.NAZIV' +
        ' else TIP_GOST.OPIS end as NAZIV,'
      '             round('
      
        '                sum(case REZERV_DOLOCILA.ALI_ZASEDA_LEZ when '#39'D'#39 +
        ' then'
      
        #9#9'      (REZERV_DOLOCILA.KOLIKO_SOB - round(REZERV_DOLOCILA.KORI' +
        'STI_OSEB / (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_S' +
        'OB),0) ) /'
      
        '                      TIP_PROSTOR.ST_LEZISC * (REZERV_DOLOCILA.K' +
        'OLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB)'
      '                    else'
      
        '                       REZERV_DOLOCILA.KOLIKO_SOB - round(REZERV' +
        '_DOLOCILA.KORISTI_OSEB / (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOL' +
        'OCILA.KOLIKO_SOB),0)'
      '                 end),0) KOLIKO_S'
      
        '      from REZERVACIJA, DATUM, TIP_PROSTOR, REZERV_DOLOCILA LEFT' +
        ' OUTER JOIN TIP_GOST ON REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.T' +
        'IP_GOST_ID'
      '      where (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      '            TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      
        '            REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROST' +
        'OR_ID AND'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      
        '            REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :DoObr a' +
        'nd'
      '            IsNull(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 and'
      '            REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      
        '            REZERV_DOLOCILA.DATUM_ZAC >= ROUND(CAST(GETDATE() AS' +
        ' FLOAT),0,1) and'
      '            DATUM.datum >= :DOd and'
      '            DATUM.datum <= :DDo'
      '      group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull(REZ' +
        'ERV_DOLOCILA.PARTNER_ID,0) end,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull(REZ' +
        'ERVACIJA.POGODBA_ID,0) end,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else case TIP_G' +
        'OST.SORT_ID when 2 then REZERV_DOLOCILA.REZERVACIJA_ID else 0 en' +
        'd end,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case TIP_' +
        'GOST.SORT_ID when 2 then REZERVACIJA.NAZIV_OSEBA else '#39#39' end end' +
        ','
      
        '             case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case TIP_' +
        'GOST.SORT_ID when 2 then REZERVACIJA.STATUS else '#39#39' end end,'
      '             IsNull(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             case TIP_GOST.SORT_ID when null then TIP_GOST.NAZIV' +
        ' else TIP_GOST.OPIS end'
      '    union all'
      '      select DATUM, OBRAT_ID,'
      
        '             PARTNER_ID, POGODBA_ID, REZERVACIJA_ID, NAZIV_OSEBA' +
        ', STATUS, TIP_GOST_ID, NAZIV,'
      '             round(sum(KOLIKO_S),0) as KOLIKO_S'
      '      from ('
      #9'select A.DATUM, A.OBRAT_ID,'
      
        '               A.PARTNER_ID, A.POGODBA_ID, A.REZERVACIJA_ID, A.N' +
        'AZIV_OSEBA, A.STATUS, A.TIP_GOST_ID, A.NAZIV,'
      '               A.PROSTOR_ID,'
      '               case ALI_ZASEDA_LEZ when '#39'D'#39' then'
      '                 (A.OSEB*1.0) / (ST_LEZISC*1.0)'
      '               else'
      '                 (A.OSEB*1.0) / (B.OSEB*1.0)'
      '               end  as KOLIKO_S'
      #9'from'
      '         (select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull' +
        '(PRIJAVA.SKUPINA_ID,0) end as PARTNER_ID,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull' +
        '(REZERVACIJA.POGODBA_ID,0) end as POGODBA_ID,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else case T' +
        'IP_GOST.SORT_ID when 2 then PRIJAVA.REZERVACIJA_ID else 0 end en' +
        'd as REZERVACIJA_ID,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case ' +
        'TIP_GOST.SORT_ID when 2 then REZERVACIJA.NAZIV_OSEBA else '#39#39' end' +
        ' end as NAZIV_OSEBA,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case ' +
        'TIP_GOST.SORT_ID when 2 then IsNull(REZERVACIJA.STATUS,'#39'P'#39') else' +
        ' '#39#39' end end as STATUS,'
      
        '                 IsNull(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) a' +
        's TIP_GOST_ID,'
      
        '                 case TIP_GOST.SORT_ID when null then TIP_GOST.N' +
        'AZIV else TIP_GOST.OPIS end as NAZIV,'
      '                 PRIJAVA.ALI_ZASEDA_LEZ,TIP_PROSTOR.ST_LEZISC,'
      '                 PREMESTITEV.PROSTOR_ID, count(1) OSEB'
      
        '            from DATUM,TIP_PROSTOR, PREMESTITEV,PRIJAVA LEFT OUT' +
        'ER JOIN TIP_GOST ON PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID'
      
        '                                                        LEFT OUT' +
        'ER JOIN REZERVACIJA ON PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZE' +
        'RVACIJA_ID'
      '           where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '             and PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID'
      
        '             and DATUM.DATUM between CAST(ROUND(CAST(PREMESTITEV' +
        '.DAT_ZAC AS FLOAT),0,1) AS DATETIME) and PREMESTITEV.DAT_KON - 1'
      '             and PREMESTITEV.DAT_KON >= :DOd'
      
        '             and CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0' +
        ',1) AS DATETIME) <= :DDo'
      '             and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '             and (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat)'
      
        '             and PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_' +
        'PROSTORA'
      
        '             and PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PR' +
        'OSTOR_ID'
      '             and PREMESTITEV.VRSTA_PROSTORA = 0'
      '             and PREMESTITEV.VRSTA_STORITVE = 3'
      '             and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr'
      '             and DATUM.DATUM >= :DOd'
      '             and DATUM.DATUM <= :DDo'
      '          group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull' +
        '(PRIJAVA.SKUPINA_ID,0) end,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull' +
        '(REZERVACIJA.POGODBA_ID,0) end,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else case T' +
        'IP_GOST.SORT_ID when 2 then PRIJAVA.REZERVACIJA_ID else 0 end en' +
        'd,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case ' +
        'TIP_GOST.SORT_ID when 2 then REZERVACIJA.NAZIV_OSEBA else '#39#39' end' +
        ' end,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case ' +
        'TIP_GOST.SORT_ID when 2 then IsNull(REZERVACIJA.STATUS,'#39'P'#39') else' +
        ' '#39#39' end end,'
      '                 IsNull(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '                 case TIP_GOST.SORT_ID when null then TIP_GOST.N' +
        'AZIV else TIP_GOST.OPIS end,'
      '                 PRIJAVA.ALI_ZASEDA_LEZ,TIP_PROSTOR.ST_LEZISC,'
      '                 PREMESTITEV.PROSTOR_ID'
      '          ) A,'
      '         (select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      '                 PREMESTITEV.PROSTOR_ID, count(1) OSEB'
      '            from DATUM,TIP_PROSTOR, PREMESTITEV'
      
        '           where DATUM.DATUM between CAST(ROUND(CAST(PREMESTITEV' +
        '.DAT_ZAC AS FLOAT),0,1) AS DATETIME) and PREMESTITEV.DAT_KON - 1'
      '             and PREMESTITEV.DAT_KON >= :DOd'
      
        '             and CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0' +
        ',1) AS DATETIME) <= :DDo'
      '             and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '             and (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat)'
      
        '             and PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_' +
        'PROSTORA'
      
        '             and PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PR' +
        'OSTOR_ID'
      '             and PREMESTITEV.VRSTA_PROSTORA = 0'
      '             and PREMESTITEV.VRSTA_STORITVE = 3'
      '             and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr'
      '             and DATUM.DATUM >= :DOd'
      '             and DATUM.DATUM <= :DDo'
      
        '          group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, PREMESTITE' +
        'V.PROSTOR_ID'
      '          ) B'
      #9'where A.DATUM = B.DATUM'
      #9'  and A.OBRAT_ID = B.OBRAT_ID'
      #9'  and A.PROSTOR_ID = B.PROSTOR_ID'
      #9') P'
      #9'group by DATUM, OBRAT_ID,'
      
        #9#9'   PARTNER_ID, POGODBA_ID, REZERVACIJA_ID, NAZIV_OSEBA, STATUS' +
        ', TIP_GOST_ID, NAZIV'
      '    ) p'
      
        '    GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJ' +
        'A_ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      '  ) p'
      
        '  GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      ') A LEFT OUTER JOIN PARTNER on A.PARTNER_ID = PARTNER.PARTNER_ID'
      '    LEFT OUTER JOIN POGODBA on A.POGODBA_ID = POGODBA.POGODBA_ID'
      'group by A.OBRAT_ID,'
      '       A.PARTNER_ID,'
      
        '       SUBSTRING(case when ((RTrim(LTrim(A.NAZIV_OSEBA))=RTrim(L' +
        'Trim(IsNull(PARTNER.NAZIV,'#39#39')))) OR (IsNull(PARTNER.NAZIV,'#39#39') = ' +
        #39#39'))'
      '                      then RTrim(LTrim(A.NAZIV_OSEBA))'
      
        '                      else RTrim(LTrim(A.NAZIV_OSEBA))+'#39' / '#39'+RTr' +
        'im(LTrim(IsNull(PARTNER.NAZIV,'#39#39'))) end,1,40),'
      '       A.POGODBA_ID,'
      '       A.REZERVACIJA_ID,'
      '       A.STATUS,'
      '       POGODBA.KON_OSEBA,'
      '       A.TIP_GOST_ID, A.NAZIV,'
      '       A.DATUM'
      'having SUM(A.KOLIKO_S) <> 0'
      'order by A.OBRAT_ID,'
      
        '         A.TIP_GOST_ID, A.PARTNER_ID, A.POGODBA_ID, A.REZERVACIJ' +
        'A_ID, A.STATUS desc,'
      '         A.DATUM'
      '')
    Left = 266
    Top = 280
    ParamData = <
      item
        Name = 'Kat'
        ParamType = ptInput
      end
      item
        Name = 'OdObr'
        ParamType = ptInput
      end
      item
        Name = 'DoObr'
        ParamType = ptInput
      end
      item
        Name = 'DOd'
        ParamType = ptInput
      end
      item
        Name = 'DDo'
        ParamType = ptInput
      end>
  end
  object sqlZakup_AllTP: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select ZAK.*,PARTNER.NAZIV from ('
      
        'select DATUM, PARTNER_ID, 0 as TIP_PROSTOR_ID, 1.0 as KATEGORIJA' +
        '_ID, sum(KOLIKO_S) KOLIKO_S from ('
      'select * from ('
      
        'select DATUM.DATUM, ZAKUP.POGODBA_ID, ZAKUP.PARTNER_ID, ZAKUP.TI' +
        'P_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID,'
      
        '       sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) - ZAKUP.OPCI' +
        'JA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S'
      'from ZAKUP,TIP_PROSTOR,DATUM'
      'where DATUM.DATUM >= :Datum AND'
      '      DATUM.DATUM <= :DatumDo AND'
      
        '      DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 AN' +
        'D'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and'
      '      ZAKUP.DATUM_DO > :Datum AND'
      '      ZAKUP.DATUM_OD <= :DatumDo AND'
      '      ZAKUP.OBRAT_ID = :Obrat'
      
        'group by ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID,ZAKUP.TIP_PROSTOR_ID,' +
        'TIP_PROSTOR.KATEGORIJA_ID,DATUM.DATUM'
      ') where KOLIKO_S>0'
      'union all'
      
        'SELECT I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGO' +
        'RIJA_ID,SUM(R.KOLIKO_S) KOLIKO_S'
      'FROM ('
      'select POGODBA_ID,PARTNER_ID, TIP_PROSTORA, KATEGORIJA_ID,'
      '       DATUM_ZAC,DATUM_KON,'
      '       -sum(KOLIKO_S) as KOLIKO_S'
      'from ('
      
        'select REZERVACIJA.POGODBA_ID,REZERV_DOLOCILA.PARTNER_ID, REZERV' +
        '_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID,'
      '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,'
      
        '       trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KOR' +
        'ISTI_OSEB) *'
      
        '                   REZERV_DOLOCILA.KOLIKO_SOB / case when REZERV' +
        '_DOLOCILA.KOLIKO_OSEB=0 then 1 else REZERV_DOLOCILA.KOLIKO_OSEB ' +
        'end'
      '                  ) as KOLIKO_S'
      'from TIP_PROSTOR,REZERVACIJA,REZERV_DOLOCILA'
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      REZERVACIJA.POGODBA_ID<>0 and'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      
        '      REZERV_DOLOCILA.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTOR' +
        'A AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'AND'
      '      REZERV_DOLOCILA.DATUM_KON > :Datum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes and'
      '      REZERV_DOLOCILA.OBRAT_ID = :Obrat AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39
      
        '      and exists (select null from zakup where ZAKUP.POGODBA_ID=' +
        'REZERVACIJA.POGODBA_ID)'
      ')'
      'where KOLIKO_S>0'
      
        'group by POGODBA_ID,PARTNER_ID,TIP_PROSTORA,KATEGORIJA_ID,DATUM_' +
        'ZAC,DATUM_KON'
      'union all'
      
        'select PRIJAVA.POGODBA_ID,PRIJAVA.SKUPINA_ID PARTNER_ID, TIP_PRO' +
        'STOR.TIP_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID,'
      
        '       trunc(PREMESTITEV.DAT_ZAC) DATUM_ZAC,PREMESTITEV.DAT_KON ' +
        'DATUM_KON,'
      '       -count(distinct PREMESTITEV.PROSTOR_ID) as KOLIKO_S'
      'from PREMESTITEV'
      
        '        inner join PRIJAVA on PREMESTITEV.PRIJAVA_ID = PRIJAVA.P' +
        'RIJAVA_ID'
      
        '        left outer join REZERVACIJA on PRIJAVA.REZERVACIJA_ID = ' +
        'REZERVACIJA.REZERVACIJA_ID'
      
        '        left outer join REZERV_DOLOCILA on PRIJAVA.REZERVACIJA_I' +
        'D = REZERV_DOLOCILA.REZERVACIJA_ID and'
      
        '                                           PRIJAVA.POSTAVKA_ID =' +
        ' REZERV_DOLOCILA.DOLOCILO_ID'
      
        '        left outer join TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_I' +
        'D = coalesce(REZERV_DOLOCILA.TIP_PROSTORA, PREMESTITEV.TIP_PROST' +
        'OR_ID) and    '
      
        '                                       TIP_PROSTOR.VRSTA_PROSTOR' +
        'A = 0                                    '
      'where PRIJAVA.POGODBA_ID<>0 and'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 AND'
      '      PREMESTITEV.DAT_KON > :Datum AND'
      '      trunc(PREMESTITEV.DAT_ZAC) <= :DatumDo AND'
      '      PREMESTITEV.VRSTA_STORITVE=3 AND'
      '      PREMESTITEV.STATUS='#39'A'#39' AND'
      '      PREMESTITEV.OBRAT_ID = :Obrat AND'
      '      PREMESTITEV.PRIJAVLJEN='#39'D'#39
      
        '      and exists (select null from zakup where ZAKUP.POGODBA_ID=' +
        'REZERVACIJA.POGODBA_ID)'
      
        'group by PRIJAVA.POGODBA_ID,PRIJAVA.SKUPINA_ID, TIP_PROSTOR.TIP_' +
        'PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID,'
      '       trunc(PREMESTITEV.DAT_ZAC),PREMESTITEV.DAT_KON'
      
        ') R inner join DATUM I on I.DATUM BETWEEN R.DATUM_ZAC AND R.DATU' +
        'M_KON-1'
      '                      and I.DATUM >= :Datum'
      '                      and I.DATUM <= :DatumDo'
      
        'GROUP BY I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATE' +
        'GORIJA_ID'
      ')'
      'group by DATUM, POGODBA_ID, PARTNER_ID) ZAK,PARTNER'
      'where ZAK.KOLIKO_S>0'
      '  and ZAK.PARTNER_ID = PARTNER.PARTNER_ID'
      'order by ZAK.PARTNER_ID,ZAK.DATUM')
    Left = 842
    Top = 344
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Danes'
        ParamType = ptInput
      end>
  end
  object sqlRezervacije_kred_SAVE: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select A.OBRAT_ID,'
      '       A.PARTNER_ID,'
      
        '       SUBSTR(nvl(PARTNER.NAZIV,A.NAZIV_OSEBA),1,40) as NazivPar' +
        'tner,'
      '       A.POGODBA_ID,'
      '       A.REZERVACIJA_ID,'
      '       A.STATUS,'
      '       POGODBA.KON_OSEBA as POGODBA_OPIS,'
      '       A.TIP_GOST_ID, A.NAZIV,'
      '       A.DATUM,'
      '       SUM(A.KOLIKO_S) as KOLIKO_S,'
      '       SUM(A.KOLIKO_Z) as KOLIKO_Z,'
      '       SUM(A.KOLIKO_S)+SUM(A.KOLIKO_Z)/1000 as KOLIKO'
      'from ('
      
        '  SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_ID' +
        ', NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, SUM(KOLIKO_S) KOLIKO_' +
        'S, SUM(KOLIKO_Z) KOLIKO_Z'
      '  FROM ('
      '    select DATUM.DATUM, ZAKUP.OBRAT_ID,'
      
        '           case when TIP_GOST.SUMIRAJ >= 2 then nvl(ZAKUP.PARTNE' +
        'R_ID,0) else 0 end PARTNER_ID,'
      
        '           case when TIP_GOST.SUMIRAJ >= 2 then nvl(ZAKUP.POGODB' +
        'A_ID,0) else 0 end POGODBA_ID,'
      '           0.0 as REZERVACIJA_ID,'
      '           '#39#39' as NAZIV_OSEBA,'
      
        '           case when TIP_GOST.SUMIRAJ >= 3 then '#39'Z'#39' else '#39#39' end ' +
        'as STATUS,'
      
        '           nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_GOS' +
        'T_ID,'
      
        '           decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.' +
        'OPIS) as NAZIV,'
      '           0.0 AS KOLIKO_S,'
      
        '           sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) - ZAKUP.' +
        'OPCIJA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_Z'
      '    from ZAKUP,POGODBA,DATUM,TIP_GOST'
      '    where POGODBA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '          nvl(POGODBA.STATUS,'#39'P'#39') not in ('#39'L'#39','#39'C'#39') and'
      '          ZAKUP.POGODBA_ID = POGODBA.POGODBA_ID and'
      '          ZAKUP.OBRAT_ID between :OdObr AND :DoObr and'
      
        '          DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-' +
        '1 and'
      '          ZAKUP.DATUM_DO >= :DOd and'
      '          ZAKUP.DATUM_OD <= :DDo and'
      '          DATUM.datum >= :DOd and'
      '          DATUM.datum <= :DDo'
      '    group by DATUM.DATUM, ZAKUP.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(ZAKUP.PART' +
        'NER_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(ZAKUP.POGO' +
        'DBA_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 3 then '#39'Z'#39' else '#39#39' en' +
        'd,'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '  union all'
      '    select D.DATUM, PB.OBRAT_ID,'
      '           0.0 PARTNER_ID, 0.0 POGODBA_ID,'
      '           0.0 as REZERVACIJA_ID,'
      '           '#39#39' as NAZIV_OSEBA,'
      '           '#39#39' as STATUS,'
      
        '           nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_GOS' +
        'T_ID,'
      
        '           decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.' +
        'OPIS) as NAZIV,'
      '           0.0 AS KOLIKO_S,'
      '           sum(KAP.KAPACITETA-PB.PROCENT) AS KOLIKO_Z'
      '    from DATUM D, OVERBOOKING PB,'
      
        '                   (select PB.OBRAT_ID, D.DATUM, MAX(PB.NIVO) NI' +
        'VO'
      '                    from DATUM D, OVERBOOKING PB'
      
        '                    where D.DATUM between PB.DATUM_OD and PB.DAT' +
        'UM_DO'
      '                      and D.DATUM between :DOd and :DDo'
      '                      and OBRAT_ID between :OdObr AND :DoObr'
      '                    group by PB.OBRAT_ID, D.DATUM) NIVO,'
      
        '                    (select OBRAT_ID, DATUM, sum(KAPACITETA) KAP' +
        'ACITETA from INVERTI'
      '                      where OBRAT_ID between :OdObr AND :DoObr'
      '                        and DATUM between :DOd and :DDo'
      '                        and PROSTOR_ID=0'
      '                    group by DATUM, OBRAT_ID'
      '                    ) KAP,'
      '                    TIP_GOST'
      '    where D.DATUM = KAP.DATUM'
      '      and PB.OBRAT_ID = KAP.OBRAT_ID'
      '      and PB.NIVO = NIVO.NIVO'
      '      and PB.OBRAT_ID = NIVO.OBRAT_ID'
      '      and PB.TIP_GOST_ID <> :TG_Individual'
      '      and D.DATUM = NIVO.DATUM'
      '      and D.DATUM between PB.DATUM_OD and PB.DATUM_DO'
      '      and TIP_GOST.TIP_GOST_ID = :TG_Individual'
      '    group by D.DATUM, PB.OBRAT_ID,'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '  union all'
      
        '    SELECT R.DATUM, R.OBRAT_ID, R.PARTNER_ID, R.POGODBA_ID, R.RE' +
        'ZERVACIJA_ID, R.NAZIV_OSEBA, R.STATUS, R.TIP_GOST_ID, R.NAZIV,'
      '           SUM(R.KOLIKO_S) KOLIKO_S,'
      
        '           SUM(case when POGODBA.STATUS in ('#39'K'#39','#39'A'#39') then R.KOLI' +
        'KO_R else 0.0 end)as KOLIKO_Z'
      '    FROM ('
      '      select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 OR POGODBA.STATUS i' +
        'n ('#39'K'#39','#39'A'#39') then nvl(REZERV_DOLOCILA.PARTNER_ID,0) else 0 end as' +
        ' PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 OR POGODBA.STATUS i' +
        'n ('#39'K'#39','#39'A'#39') then nvl(REZERVACIJA.POGODBA_ID,0) else 0 end as POG' +
        'ODBA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERV_DOLOCILA.REZ' +
        'ERVACIJA_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_O' +
        'SEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.STATUS ' +
        'else '#39#39' end as STATUS,'
      
        '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_G' +
        'OST_ID,'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS) as NAZIV,'
      
        '             sum(REZERV_DOLOCILA.KOLIKO_SOB - round (decode(sign' +
        '(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ),'
      
        '                                                                ' +
        ' -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )'
      
        '                                                      / (REZERV_' +
        'DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) ) ) KOLIKO_S,'
      '             sum(case when REZERVACIJA.STATUS <> '#39'I'#39' then'
      
        '                 REZERV_DOLOCILA.KOLIKO_SOB - round (decode(sign' +
        '(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ),'
      
        '                                                                ' +
        ' -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )'
      
        '                                                      / (REZERV_' +
        'DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) )'
      '                 else 0 end) KOLIKO_R'
      '      from REZERV_DOLOCILA,REZERVACIJA,POGODBA,DATUM,TIP_GOST'
      
        '      where REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+' +
        ') and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      '            REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      '            REZERVACIJA.STATUS not in ('#39'W'#39','#39'X'#39') and'
      
        '            REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :DoObr a' +
        'nd'
      '            nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 and'
      '            nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 and'
      '            REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '            REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and'
      '            DATUM.datum >= :DOd and'
      '            DATUM.datum <= :DDo'
      '      group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 OR POGODBA.STATUS i' +
        'n ('#39'K'#39','#39'A'#39') then nvl(REZERV_DOLOCILA.PARTNER_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 OR POGODBA.STATUS i' +
        'n ('#39'K'#39','#39'A'#39') then nvl(REZERVACIJA.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERV_DOLOCILA.RE' +
        'ZERVACIJA_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.STATUS' +
        ' else '#39#39' end,'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '    union all'
      '      select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 OR POGODBA.STATUS i' +
        'n ('#39'K'#39','#39'A'#39') then nvl(PRIJAVA.SKUPINA_ID,0) else 0 end as PARTNER' +
        '_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 OR POGODBA.STATUS i' +
        'n ('#39'K'#39','#39'A'#39') then nvl(REZERVACIJA.POGODBA_ID,0) else 0 end as POG' +
        'ODBA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then PRIJAVA.REZERVACIJ' +
        'A_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then nvl(REZERVACIJA.ST' +
        'ATUS,'#39'P'#39') else '#39#39' end as STATUS,'
      
        '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_G' +
        'OST_ID,'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS) as NAZIV,'
      
        '             count(distinct case when DATUM.DATUM - PRIJAVA.DAT_' +
        'ODH <> 0 then PREMESTITEV.PROSTOR_ID else NULL end) as KOLIKO_S,'
      
        '             count(distinct case when (REZERVACIJA.STATUS <> '#39'I'#39 +
        ') AND (DATUM.DATUM - PRIJAVA.DAT_ODH <> 0) then PREMESTITEV.PROS' +
        'TOR_ID else NULL end) as KOLIKO_R'
      
        '        from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,POGODBA,TIP_G' +
        'OST'
      '       where PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      
        '         and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID' +
        '(+)'
      '         and REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      '         and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '         and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON - 1  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                  and (DATUM.DATUM between   TRUNC (PREMESTITEV.' +
        'DAT_ZAC) + 1'
      '                              and PREMESTITEV.DAT_KON  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON  )  )  )'
      '         and PREMESTITEV.DAT_KON >= :DOd'
      '         and TRUNC (PREMESTITEV.DAT_ZAC) <= :DDo'
      '         and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '         and PREMESTITEV.VRSTA_PROSTORA = 0'
      '         and PREMESTITEV.VRSTA_STORITVE = 3'
      '         and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr'
      '         and DATUM.DATUM >= :DOd'
      '         and DATUM.DATUM <= :DDo'
      '      group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 OR POGODBA.STATUS i' +
        'n ('#39'K'#39','#39'A'#39') then nvl(PRIJAVA.SKUPINA_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 OR POGODBA.STATUS i' +
        'n ('#39'K'#39','#39'A'#39') then nvl(REZERVACIJA.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then PRIJAVA.REZERVACIJ' +
        'A_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then nvl(REZERVACIJA.ST' +
        'ATUS,'#39'P'#39') else '#39#39' end,'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '     ) R, POGODBA'
      '    WHERE R.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      
        '    GROUP BY R.DATUM, R.OBRAT_ID, R.PARTNER_ID, R.POGODBA_ID, R.' +
        'REZERVACIJA_ID, R.NAZIV_OSEBA, R.STATUS, R.TIP_GOST_ID, R.NAZIV'
      '  )'
      
        '  GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      '  union all'
      
        '    SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, SUM(KOLIKO_S) KOLIK' +
        'O_S, 0.0 as KOLIKO_Z'
      '    FROM ('
      '      select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERV_DOL' +
        'OCILA.PARTNER_ID,0) else 0 end as PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end as POGODBA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERV_DOLOCILA.RE' +
        'ZERVACIJA_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.STATUS' +
        ' else '#39#39' end as STATUS,'
      '             REZERV_PROSTORI.PROSTOR_ID as TIP_GOST_ID,'
      '             PROSTOR.OPIS_LEGE as NAZIV,'
      '             count(REZERV_PROSTORI.PROSTOR_ID) as  KOLIKO_S'
      
        '      from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_GOST, REZERV_PR' +
        'OSTORI, PROSTOR'
      '      where REZERV_PROSTORI.PROSTOR_ID = PROSTOR.PROSTOR_ID and'
      '            REZERV_DOLOCILA.OBRAT_ID = PROSTOR.OBRAT_ID and'
      
        '            REZERV_PROSTORI.KOLIKO_OSEB > REZERV_PROSTORI.KORIST' +
        'I_OSEB and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_PROSTORI.REZ' +
        'ERVACIJA_ID and'
      
        '            REZERV_DOLOCILA.DOLOCILO_ID = REZERV_PROSTORI.DOLOCI' +
        'LO_ID and'
      
        '            REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+' +
        ') and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      '            REZERVACIJA.STATUS not in ('#39'W'#39','#39'X'#39') and'
      
        '            REZERV_DOLOCILA.OBRAT_ID between :OdObrPP AND :DoObr' +
        'PP and'
      
        '            nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 1 AND 1 = :V' +
        'P and'
      '            nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 and'
      '            REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '            REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and'
      '            DATUM.datum >= :DOd and'
      '            DATUM.datum <= :DDo'
      '      group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERV_DOL' +
        'OCILA.PARTNER_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERV_DOLOCILA.RE' +
        'ZERVACIJA_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.STATUS' +
        ' else '#39#39' end,'
      '             REZERV_PROSTORI.PROSTOR_ID, PROSTOR.OPIS_LEGE'
      '    union all'
      '      select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(PRIJAVA.SK' +
        'UPINA_ID,0) else 0 end as PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then PRIJAVA.REZERVACIJ' +
        'A_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then nvl(REZERVACIJA.ST' +
        'ATUS,'#39'P'#39') else '#39#39' end as STATUS,'
      '             PREMESTITEV.PROSTOR_ID as TIP_GOST_ID,'
      '             PROSTOR.OPIS_LEGE as NAZIV,'
      
        '             count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH' +
        ', 0, NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S'
      
        '        from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_GOST, PRO' +
        'STOR'
      '       where PREMESTITEV.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '         and PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID'
      '         and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      
        '         and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID' +
        '(+)'
      '         and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '         and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON - 1  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                  and (DATUM.DATUM between   TRUNC (PREMESTITEV.' +
        'DAT_ZAC) + 1'
      '                              and PREMESTITEV.DAT_KON  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON  )  )  )'
      '         and PREMESTITEV.DAT_KON >= :DOd'
      '         and TRUNC (PREMESTITEV.DAT_ZAC) <= :DDo'
      '         and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '         and PREMESTITEV.VRSTA_PROSTORA = 1 AND 1 = :VP'
      '         and PREMESTITEV.VRSTA_STORITVE = 3'
      '         and PREMESTITEV.OBRAT_ID between :OdObrPP AND :DoObrPP'
      '         and DATUM.DATUM >= :DOd'
      '         and DATUM.DATUM <= :DDo'
      '      group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(PRIJAVA.SK' +
        'UPINA_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then PRIJAVA.REZERVACIJ' +
        'A_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then nvl(REZERVACIJA.ST' +
        'ATUS,'#39'P'#39') else '#39#39' end,'
      '             PREMESTITEV.PROSTOR_ID, PROSTOR.OPIS_LEGE'
      '    )'
      
        '    GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJ' +
        'A_ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      ') A, PARTNER, POGODBA'
      'where'
      '  A.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      '  A.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      'group by A.OBRAT_ID,'
      '       A.PARTNER_ID,'
      '       SUBSTR(nvl(PARTNER.NAZIV,A.NAZIV_OSEBA),1,40),'
      '       A.POGODBA_ID,'
      '       A.REZERVACIJA_ID,'
      '       A.STATUS,'
      '       POGODBA.KON_OSEBA,'
      '       A.TIP_GOST_ID, A.NAZIV,'
      '       A.DATUM'
      'having SUM(A.KOLIKO_S) <> 0 or SUM(A.KOLIKO_Z) <> 0'
      
        'order by A.TIP_GOST_ID, A.OBRAT_ID, A.PARTNER_ID, A.POGODBA_ID, ' +
        'A.REZERVACIJA_ID, A.STATUS desc,'
      '         A.DATUM')
    Left = 422
    Top = 226
    ParamData = <
      item
        Name = 'OdObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOd'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DDo'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'TG_INDIVIDUAL'
        ParamType = ptInput
      end
      item
        Name = 'ODOBRPP'
        ParamType = ptInput
      end
      item
        Name = 'DOOBRPP'
        ParamType = ptInput
      end
      item
        Name = 'VP'
        ParamType = ptInput
      end>
  end
  object sqlKapaciteta_kat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select I.OBRAT_ID,'
      '       I.DATUM,'
      '       I.KAPACITETA,'
      '       I.PROSTO,'
      '       BLOK.KOLIKO_S AS Blok,'
      '       PONUD.KOLIKO_PONUDB as PONUDBE,'
      '       PONUD.KOLIKO_S_OPCIJ as S_OPCIJE'
      'from ('
      'select INVERTI.OBRAT_ID, INVERTI.DATUM,'
      '       sum(INVERTI.KAPACITETA) KAPACITETA,'
      '       sum(INVERTI.KAPACITETA -'
      
        '           ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.Z' +
        'ASEDENO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '            (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INV' +
        'ERTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '            (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.P' +
        'OTRJENO_Z) / INVERTI.KAPACITETA_L)))) AS PROSTO'
      'from INVERTI'
      
        '     inner join TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = INVE' +
        'RTI.TIP_PROSTOR_ID'
      '                           and TIP_PROSTOR.VRSTA_PROSTORA = 0'
      '                           and TIP_PROSTOR.KATEGORIJA_ID = :Kat'
      'where INVERTI.PROSTOR_ID = 0'
      '  and INVERTI.OBRAT_ID between :OdObr and :DoObr'
      '  and INVERTI.DATUM >= :DOd'
      '  and INVERTI.DATUM <= :DDo'
      'group by INVERTI.OBRAT_ID, INVERTI.DATUM'
      ') I  LEFT OUTER JOIN ('
      '                    select BS.OBRAT_ID,'
      '                           DATUM.DATUM,'
      '                           COUNT(BS.PROSTOR_ID) KOLIKO_S'
      '                    from DATUM, BLOKIRANE_SOBE BS'
      
        '                         inner join TIP_PROSTOR on TIP_PROSTOR.T' +
        'IP_PROSTOR_ID = BS.TIP_PROSTOR_ID'
      
        '                                               and TIP_PROSTOR.V' +
        'RSTA_PROSTORA = 0'
      
        '                                               and TIP_PROSTOR.K' +
        'ATEGORIJA_ID = :Kat'
      '                    where BS.VRSTA_PROSTORA = 0'
      '                      and BS.OBRAT_ID between :OdObr and :DoObr'
      '                      and BS.DATUM_KON >= :DOd'
      '                      and BS.DATUM_ZAC <= :DDo'
      
        '                      and ((BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUN' +
        'C(SYSDATE)) OR (BS.OBLIKA=1))'
      
        '                      and DATUM.DATUM between BS.DATUM_ZAC AND B' +
        'S.DATUM_KON-1'
      '                      and DATUM.DATUM between :DOd and :DDo'
      
        '                      and not exists (select null from PROSTOR P' +
        ' where P.STATUS_N=3 and P.DAT_NEUPORAB_OD<=DATUM.DATUM and P.DAT' +
        '_NEUPORAB_DO>DATUM.DATUM and P.PROSTOR_ID=BS.PROSTOR_ID and P.OB' +
        'RAT_ID=BS.OBRAT_ID)'
      '                    group by BS.OBRAT_ID, DATUM.DATUM'
      '                      ) BLOK on BLOK.OBRAT_ID = I.OBRAT_ID'
      '                            AND BLOK.DATUM = I.DATUM'
      '     LEFT OUTER JOIN ('
      '                    select RD.OBRAT_ID,'
      '                           DATUM.DATUM,'
      '                           sum(case when R.STATUS = '#39'U'#39' then'
      '                               RD.KOLIKO_SOB'
      
        '                               - round (case when RD.KORISTI_OSE' +
        'B > RD.KOLIKO_OSEB then RD.KOLIKO_OSEB else RD.KORISTI_OSEB end'
      
        '                                        / (RD.KOLIKO_OSEB / RD.K' +
        'OLIKO_SOB)'
      '                                       )'
      '                               else 0 end) KOLIKO_PONUDB,'
      '                           sum(case when R.STATUS = '#39'V'#39' then'
      '                               RD.KOLIKO_SOB'
      
        '                               - round (case when RD.KORISTI_OSE' +
        'B > RD.KOLIKO_OSEB then RD.KOLIKO_OSEB else RD.KORISTI_OSEB end'
      
        '                                        / (RD.KOLIKO_OSEB / RD.K' +
        'OLIKO_SOB)'
      '                                       )'
      '                               else 0 end) KOLIKO_S_OPCIJ'
      '                    from DATUM,'
      '                         REZERV_DOLOCILA RD'
      
        '                         inner join REZERVACIJA R on R.REZERVACI' +
        'JA_ID = RD.REZERVACIJA_ID'
      
        '                                                 and R.STATUS in' +
        ' ('#39'U'#39','#39'V'#39')'
      
        '                         inner join TIP_PROSTOR on TIP_PROSTOR.T' +
        'IP_PROSTOR_ID = RD.TIP_PROSTORa'
      
        '                                               and TIP_PROSTOR.V' +
        'RSTA_PROSTORA = 0'
      
        '                                               and TIP_PROSTOR.K' +
        'ATEGORIJA_ID = :Kat'
      '                    where coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      '                      and RD.OBRAT_ID between :OdObr and :DoObr'
      '                      and RD.DATUM_KON >= :DOd'
      '                      and RD.DATUM_ZAC <= :DDo'
      '                      and RD.DATUM_ZAC >= TRUNC(SYSDATE)'
      
        '                      and DATUM.DATUM between RD.DATUM_ZAC AND R' +
        'D.DATUM_KON-1'
      '                      and DATUM.DATUM between :DOd and :DDo'
      '                    group by RD.OBRAT_ID, DATUM.DATUM'
      
        '                             ) PONUD on PONUD.OBRAT_ID = I.OBRAT' +
        '_ID'
      '                                    AND PONUD.DATUM = I.DATUM')
    Left = 1022
    Top = 260
    ParamData = <
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOd'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DDo'
        DataType = ftDate
        ParamType = ptInput
      end>
  end
  object sqlKapaciteta_obr: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select I.OBRAT_ID,'
      '       I.DATUM,'
      '       I.KAPACITETA,'
      '       I.PROSTO,'
      '       BLOK.KOLIKO_S AS Blok,'
      '       PONUD.KOLIKO_PONUDB as PONUDBE,'
      '       PONUD.KOLIKO_S_OPCIJ as S_OPCIJE'
      'from ('
      'select INVERTI.OBRAT_ID, INVERTI.DATUM,'
      '       sum(INVERTI.KAPACITETA) KAPACITETA,'
      '       sum(trunc(INVERTI.KAPACITETA -'
      
        '           ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.Z' +
        'ASEDENO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '            (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INV' +
        'ERTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '            (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.P' +
        'OTRJENO_Z) / INVERTI.KAPACITETA_L))))) AS PROSTO'
      'from INVERTI'
      'where INVERTI.PROSTOR_ID = 0'
      '  and INVERTI.OBRAT_ID between :OdObr and :DoObr'
      '  and INVERTI.DATUM >= :DOd'
      '  and INVERTI.DATUM <= :DDo'
      'group by INVERTI.OBRAT_ID, INVERTI.DATUM'
      ') I  LEFT OUTER JOIN ('
      '                    select BS.OBRAT_ID,'
      '                           DATUM.DATUM,'
      '                           COUNT(BS.PROSTOR_ID) KOLIKO_S'
      '                    from DATUM, BLOKIRANE_SOBE BS'
      '                    where BS.VRSTA_PROSTORA = 0'
      '                      and BS.OBRAT_ID between :OdObr and :DoObr'
      '                      and BS.DATUM_KON >= :DOd'
      '                      and BS.DATUM_ZAC <= :DDo'
      
        '                      and ((BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUN' +
        'C(SYSDATE)) OR (BS.OBLIKA=1))'
      
        '                      and DATUM.DATUM between BS.DATUM_ZAC AND B' +
        'S.DATUM_KON-1'
      '                      and DATUM.DATUM between :DOd and :DDo'
      
        '                      and not exists (select null from PROSTOR P' +
        ' where P.STATUS_N=3 and P.DAT_NEUPORAB_OD<=DATUM.DATUM and P.DAT' +
        '_NEUPORAB_DO>DATUM.DATUM and P.PROSTOR_ID=BS.PROSTOR_ID and P.OB' +
        'RAT_ID=BS.OBRAT_ID)'
      '                    group by BS.OBRAT_ID, DATUM.DATUM'
      '                      ) BLOK on BLOK.OBRAT_ID = I.OBRAT_ID'
      '                            AND BLOK.DATUM = I.DATUM'
      '     LEFT OUTER JOIN ('
      '                    select RD.OBRAT_ID,'
      '                           DATUM.DATUM,'
      '                           sum(case when R.STATUS = '#39'U'#39' then'
      '                               RD.KOLIKO_SOB'
      
        '                               - round (case when RD.KORISTI_OSE' +
        'B > RD.KOLIKO_OSEB then RD.KOLIKO_OSEB else RD.KORISTI_OSEB end'
      
        '                                        / (RD.KOLIKO_OSEB / RD.K' +
        'OLIKO_SOB)'
      '                                       )'
      '                               else 0 end) KOLIKO_PONUDB,'
      '                           sum(case when R.STATUS = '#39'V'#39' then'
      '                               RD.KOLIKO_SOB'
      
        '                               - round (case when RD.KORISTI_OSE' +
        'B > RD.KOLIKO_OSEB then RD.KOLIKO_OSEB else RD.KORISTI_OSEB end'
      
        '                                        / (RD.KOLIKO_OSEB / RD.K' +
        'OLIKO_SOB)'
      '                                       )'
      '                               else 0 end) KOLIKO_S_OPCIJ'
      '                    from DATUM,'
      '                         REZERV_DOLOCILA RD'
      
        '                         inner join REZERVACIJA R on R.REZERVACI' +
        'JA_ID = RD.REZERVACIJA_ID'
      
        '                                                 and R.STATUS in' +
        ' ('#39'U'#39','#39'V'#39')'
      '                    where coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      '                      and RD.VRSTA_PROSTORA = 0'
      '                      and RD.OBRAT_ID between :OdObr and :DoObr'
      '                      and RD.DATUM_KON >= :DOd'
      '                      and RD.DATUM_ZAC <= :DDo'
      '                      and RD.DATUM_ZAC >= TRUNC(SYSDATE)'
      
        '                      and DATUM.DATUM between RD.DATUM_ZAC AND R' +
        'D.DATUM_KON-1'
      '                      and DATUM.DATUM between :DOd and :DDo'
      '                    group by RD.OBRAT_ID, DATUM.DATUM'
      
        '                             ) PONUD on PONUD.OBRAT_ID = I.OBRAT' +
        '_ID'
      '                                    AND PONUD.DATUM = I.DATUM')
    Left = 1022
    Top = 212
    ParamData = <
      item
        Name = 'OdObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOd'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DDo'
        DataType = ftDate
        ParamType = ptInput
      end>
  end
  object sqlRezervacije_kred_OLD: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select A.OBRAT_ID,'
      '       A.PARTNER_ID,'
      
        '       SUBSTR(nvl(PARTNER.NAZIV,A.NAZIV_OSEBA),1,40) as NazivPar' +
        'tner,'
      '       A.POGODBA_ID,'
      '       A.REZERVACIJA_ID,'
      '       A.STATUS,'
      '       POGODBA.KON_OSEBA as POGODBA_OPIS,'
      '       A.TIP_GOST_ID, A.NAZIV,'
      '       A.DATUM,'
      '       SUM(A.KOLIKO_S) as KOLIKO_S'
      'from ('
      
        '  SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_ID' +
        ', NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, MAX(KOLIKO_S) KOLIKO_' +
        'S'
      '  FROM ('
      '    select DATUM.DATUM, ZAKUP.OBRAT_ID,'
      
        '           decode(TIP_GOST.SUMIRAJ,1,0,nvl(ZAKUP.PARTNER_ID,0)) ' +
        'as PARTNER_ID,'
      
        '           decode(TIP_GOST.SUMIRAJ,1,0,nvl(ZAKUP.POGODBA_ID,0)) ' +
        'as POGODBA_ID,'
      '           0.0 as REZERVACIJA_ID, '#39#39' as NAZIV_OSEBA,'
      
        '           decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_ID,' +
        '2,'#39'Z'#39','#39#39')) as STATUS,'
      
        '           nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_GOS' +
        'T_ID,'
      
        '           decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.' +
        'OPIS) as NAZIV,'
      
        '           sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) - ZAKUP.' +
        'OPCIJA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S'
      '    from ZAKUP,POGODBA,DATUM,TIP_GOST'
      '    where POGODBA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '          nvl(POGODBA.STATUS,'#39'P'#39') = '#39'P'#39' and'
      '          ZAKUP.POGODBA_ID = POGODBA.POGODBA_ID and'
      '          ZAKUP.OBRAT_ID between :OdObr AND :DoObr and'
      
        '          DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-' +
        '1 and'
      '          ZAKUP.DATUM_DO >= :DOd and'
      '          ZAKUP.DATUM_OD <= :DDo and'
      '          DATUM.datum >= :DOd and'
      '          DATUM.datum <= :DDo'
      '    group by DATUM.DATUM, ZAKUP.OBRAT_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(ZAKUP.PARTNER_ID,0)' +
        '),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(ZAKUP.POGODBA_ID,0)' +
        '),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_I' +
        'D,2,'#39'Z'#39','#39#39')),'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '  union all'
      
        '    SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, SUM(KOLIKO_S) KOLIK' +
        'O_S'
      '    FROM ('
      '      select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERV_DOLOCILA.PAR' +
        'TNER_ID,0)) as PARTNER_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA' +
        '_ID,0)) as POGODBA_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID' +
        ',2,REZERV_DOLOCILA.REZERVACIJA_ID,0)) as REZERVACIJA_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_I' +
        'D,2,REZERVACIJA.NAZIV_OSEBA,'#39#39' )) as NAZIV_OSEBA,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_I' +
        'D,2,REZERVACIJA.STATUS,'#39#39' )) as STATUS,'
      
        '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_G' +
        'OST_ID,'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS) as NAZIV,'
      
        '             sum(REZERV_DOLOCILA.KOLIKO_SOB - round (decode(sign' +
        '(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ),'
      
        '                                                                ' +
        ' -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )'
      
        '                                                      / (REZERV_' +
        'DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) ) ) KOLIKO_S'
      '      from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_GOST'
      
        '      where REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+' +
        ') and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      '            REZERVACIJA.STATUS <> '#39'W'#39' and'
      
        '            REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :DoObr a' +
        'nd'
      '            nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 and'
      '            nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 and'
      '            REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '            REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and'
      '            DATUM.datum >= :DOd and'
      '            DATUM.datum <= :DDo'
      '      group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERV_DOLOCILA.PAR' +
        'TNER_ID,0)),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA' +
        '_ID,0)),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID' +
        ',2,REZERV_DOLOCILA.REZERVACIJA_ID,0)),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_I' +
        'D,2,REZERVACIJA.NAZIV_OSEBA,'#39#39' )),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_I' +
        'D,2,REZERVACIJA.STATUS,'#39#39' )),'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '    union all'
      '      select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(PRIJAVA.SKUPINA_ID,' +
        '0)) as PARTNER_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA' +
        '_ID,0)) as POGODBA_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID' +
        ',2,PRIJAVA.REZERVACIJA_ID,0)) as REZERVACIJA_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_I' +
        'D,2,REZERVACIJA.NAZIV_OSEBA,'#39#39' )) as NAZIV_OSEBA,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_I' +
        'D,2,nvl(REZERVACIJA.STATUS,'#39'P'#39'),'#39#39' )) as STATUS,'
      
        '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_G' +
        'OST_ID,'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS) as NAZIV,'
      
        '             count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH' +
        ', 0, NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S'
      '        from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_GOST'
      '       where PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      
        '         and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID' +
        '(+)'
      '         and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '         and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON - 1  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                  and (DATUM.DATUM between   TRUNC (PREMESTITEV.' +
        'DAT_ZAC) + 1'
      '                              and PREMESTITEV.DAT_KON  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON  )  )  )'
      '         and PREMESTITEV.DAT_KON >= :DOd'
      '         and TRUNC (PREMESTITEV.DAT_ZAC) <= :DDo'
      '         and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '         and PREMESTITEV.VRSTA_PROSTORA = 0'
      '         and PREMESTITEV.VRSTA_STORITVE = 3'
      '         and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr'
      '         and DATUM.DATUM >= :DOd'
      '         and DATUM.DATUM <= :DDo'
      '      group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(PRIJAVA.SKUPINA_ID,' +
        '0)),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA' +
        '_ID,0)),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID' +
        ',2,PRIJAVA.REZERVACIJA_ID,0)),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_I' +
        'D,2,REZERVACIJA.NAZIV_OSEBA,'#39#39' )),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_I' +
        'D,2,nvl(REZERVACIJA.STATUS,'#39'P'#39'),'#39#39' )),'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '    )'
      
        '    GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJ' +
        'A_ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      '  )'
      
        '  GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      ' union all'
      
        '  SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, 1.0 as REZERVA' +
        'CIJA_ID, NAZIV_OSEBA, '#39'X'#39' as STATUS, TIP_GOST_ID, NAZIV, SUM(KOL' +
        'IKO_S) KOLIKO_S'
      '  FROM ('
      '    select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '           decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERV_DOLOCILA.PARTN' +
        'ER_ID,0)) as PARTNER_ID,'
      
        '           decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA_I' +
        'D,0)) as POGODBA_ID,'
      
        '           decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID,2' +
        ',REZERV_DOLOCILA.REZERVACIJA_ID,0)) as REZERVACIJA_ID,'
      
        '           decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_ID,' +
        '2,REZERVACIJA.NAZIV_OSEBA,'#39#39' )) as NAZIV_OSEBA,'
      
        '           decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_ID,' +
        '2,REZERVACIJA.STATUS,'#39#39' )) as STATUS,'
      
        '           nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_GOS' +
        'T_ID,'
      
        '           decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.' +
        'OPIS) as NAZIV,'
      
        '           sum(REZERV_DOLOCILA.KOLIKO_SOB - round (decode(sign(R' +
        'EZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ),'
      
        '                                                               -' +
        '1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )'
      
        '                                                    / (REZERV_DO' +
        'LOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) ) ) KOLIKO_S'
      '    from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_GOST'
      
        '    where REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) ' +
        'and'
      
        '          REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACI' +
        'JA_ID and'
      '          REZERVACIJA.STATUS <> '#39'W'#39' and'
      '          REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :DoObr and'
      '          nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 and'
      '          nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '          DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZE' +
        'RV_DOLOCILA.DATUM_KON-1 and'
      '          REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '          REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '          REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and'
      '          DATUM.datum >= :DOd and'
      '          DATUM.datum <= :DDo'
      '    group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '           decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERV_DOLOCILA.PARTN' +
        'ER_ID,0)),'
      
        '           decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA_I' +
        'D,0)),'
      
        '           decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID,2' +
        ',REZERV_DOLOCILA.REZERVACIJA_ID,0)),'
      
        '           decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_ID,' +
        '2,REZERVACIJA.NAZIV_OSEBA,'#39#39' )),'
      
        '           decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_ID,' +
        '2,REZERVACIJA.STATUS,'#39#39' )),'
      '           nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '           decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.' +
        'OPIS)'
      '  union all'
      '    select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '           decode(TIP_GOST.SUMIRAJ,1,0,nvl(PRIJAVA.SKUPINA_ID,0)' +
        ') as PARTNER_ID,'
      
        '           decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA_I' +
        'D,0)) as POGODBA_ID,'
      
        '           decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID,2' +
        ',PRIJAVA.REZERVACIJA_ID,0)) as REZERVACIJA_ID,'
      
        '           decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_ID,' +
        '2,REZERVACIJA.NAZIV_OSEBA,'#39#39' )) as NAZIV_OSEBA,'
      
        '           decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_ID,' +
        '2,nvl(REZERVACIJA.STATUS,'#39'P'#39'),'#39#39' )) as STATUS,'
      
        '           nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_GOS' +
        'T_ID,'
      
        '           decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.' +
        'OPIS) as NAZIV,'
      
        '           count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH, ' +
        '0, NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S'
      '      from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_GOST'
      '     where PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      
        '       and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+' +
        ')'
      '       and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '       and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_' +
        'ZAC)'
      '                            and PREMESTITEV.DAT_KON - 1  )  )'
      '            or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                and (DATUM.DATUM between   TRUNC (PREMESTITEV.DA' +
        'T_ZAC) + 1'
      '                            and PREMESTITEV.DAT_KON  )  )'
      '            or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_' +
        'ZAC)'
      '                            and PREMESTITEV.DAT_KON  )  )  )'
      '       and PREMESTITEV.DAT_KON >= :DOd'
      '       and TRUNC (PREMESTITEV.DAT_ZAC) <= :DDo'
      '       and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '       and PREMESTITEV.VRSTA_PROSTORA = 0'
      '       and PREMESTITEV.VRSTA_STORITVE = 3'
      '       and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr'
      '       and DATUM.DATUM >= :DOd'
      '       and DATUM.DATUM <= :DDo'
      '    group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '           decode(TIP_GOST.SUMIRAJ,1,0,nvl(PRIJAVA.SKUPINA_ID,0)' +
        '),'
      
        '           decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA_I' +
        'D,0)),'
      
        '           decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID,2' +
        ',PRIJAVA.REZERVACIJA_ID,0)),'
      
        '           decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_ID,' +
        '2,REZERVACIJA.NAZIV_OSEBA,'#39#39' )),'
      
        '           decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_ID,' +
        '2,nvl(REZERVACIJA.STATUS,'#39'P'#39'),'#39#39' )),'
      '           nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '           decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.' +
        'OPIS)'
      '  )'
      '  where TIP_GOST_ID in (3)--(2,3)'
      
        '  GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      '  union all'
      
        '    SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, SUM(KOLIKO_S) KOLIK' +
        'O_S'
      '    FROM ('
      '      select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERV_DOLOCILA.PAR' +
        'TNER_ID,0)) as PARTNER_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA' +
        '_ID,0)) as POGODBA_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID' +
        ',2,REZERV_DOLOCILA.REZERVACIJA_ID,0)) as REZERVACIJA_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_I' +
        'D,2,REZERVACIJA.NAZIV_OSEBA,'#39#39' )) as NAZIV_OSEBA,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_I' +
        'D,2,REZERVACIJA.STATUS,'#39#39' )) as STATUS,'
      '             REZERV_PROSTORI.PROSTOR_ID as TIP_GOST_ID,'
      '             PROSTOR.OPIS_LEGE as NAZIV,'
      '             count(REZERV_PROSTORI.PROSTOR_ID) as  KOLIKO_S'
      
        '      from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_GOST, REZERV_PR' +
        'OSTORI, PROSTOR'
      '      where REZERV_PROSTORI.PROSTOR_ID = PROSTOR.PROSTOR_ID and'
      '            REZERV_DOLOCILA.OBRAT_ID = PROSTOR.OBRAT_ID and'
      
        '            REZERV_PROSTORI.KOLIKO_OSEB > REZERV_PROSTORI.KORIST' +
        'I_OSEB and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_PROSTORI.REZ' +
        'ERVACIJA_ID and'
      
        '            REZERV_DOLOCILA.DOLOCILO_ID = REZERV_PROSTORI.DOLOCI' +
        'LO_ID and'
      
        '            REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+' +
        ') and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      '            REZERVACIJA.STATUS <> '#39'W'#39' and'
      
        '            REZERV_DOLOCILA.OBRAT_ID between :OdObrPP AND :DoObr' +
        'PP and'
      
        '            nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 1 AND 1 = :V' +
        'P and'
      '            nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 and'
      '            REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '            REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and'
      '            DATUM.datum >= :DOd and'
      '            DATUM.datum <= :DDo'
      '      group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERV_DOLOCILA.PAR' +
        'TNER_ID,0)),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA' +
        '_ID,0)),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID' +
        ',2,REZERV_DOLOCILA.REZERVACIJA_ID,0)),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_I' +
        'D,2,REZERVACIJA.NAZIV_OSEBA,'#39#39' )),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_I' +
        'D,2,REZERVACIJA.STATUS,'#39#39' )),'
      #9#9#9' REZERV_PROSTORI.PROSTOR_ID, PROSTOR.OPIS_LEGE'
      '    union all'
      '      select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(PRIJAVA.SKUPINA_ID,' +
        '0)) as PARTNER_ID, '
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA' +
        '_ID,0)) as POGODBA_ID, '
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID' +
        ',2,PRIJAVA.REZERVACIJA_ID,0)) as REZERVACIJA_ID,'
      
        '             decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_I' +
        'D,2,REZERVACIJA.NAZIV_OSEBA,'#39#39' )) as NAZIV_OSEBA, '
      
        '             decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_I' +
        'D,2,nvl(REZERVACIJA.STATUS,'#39'P'#39'),'#39#39' )) as STATUS,'
      '             PREMESTITEV.PROSTOR_ID as TIP_GOST_ID,'
      '             PROSTOR.OPIS_LEGE as NAZIV,'
      
        '             count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH' +
        ', 0, NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S'
      
        '        from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_GOST, PRO' +
        'STOR'
      '       where PREMESTITEV.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      #9'     and PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID'
      #9'     and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      
        '         and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID' +
        '(+)'
      '         and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '         and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON - 1  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'B'#39' '
      
        '                  and (DATUM.DATUM between   TRUNC (PREMESTITEV.' +
        'DAT_ZAC) + 1 '
      '                              and PREMESTITEV.DAT_KON  )  ) '
      '              or (    PREMESTITEV.STATUS = '#39'A'#39' '
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC) '
      '                              and PREMESTITEV.DAT_KON  )  )  ) '
      '         and PREMESTITEV.DAT_KON >= :DOd '
      '         and TRUNC (PREMESTITEV.DAT_ZAC) <= :DDo '
      '         and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39') '
      '         and PREMESTITEV.VRSTA_PROSTORA = 1 AND 1 = :VP '
      '         and PREMESTITEV.VRSTA_STORITVE = 3 '
      '         and PREMESTITEV.OBRAT_ID between :OdObrPP AND :DoObrPP'
      '         and DATUM.DATUM >= :DOd '
      '         and DATUM.DATUM <= :DDo '
      '      group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, '
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(PRIJAVA.SKUPINA_ID,' +
        '0)),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA' +
        '_ID,0)),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID' +
        ',2,PRIJAVA.REZERVACIJA_ID,0)),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_I' +
        'D,2,REZERVACIJA.NAZIV_OSEBA,'#39#39' )),'
      
        '             decode(TIP_GOST.SUMIRAJ,1,'#39#39',decode(TIP_GOST.SORT_I' +
        'D,2,nvl(REZERVACIJA.STATUS,'#39'P'#39'),'#39#39' )),'
      #9#9#9' PREMESTITEV.PROSTOR_ID, PROSTOR.OPIS_LEGE'
      '    )'
      
        '    GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJ' +
        'A_ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      ') A, PARTNER, POGODBA'
      'where'
      '  A.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      '  A.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      'group by A.OBRAT_ID,'
      '       A.PARTNER_ID,'
      '       SUBSTR(nvl(PARTNER.NAZIV,A.NAZIV_OSEBA),1,40),'
      '       A.POGODBA_ID,'
      '       A.REZERVACIJA_ID,'
      '       A.STATUS,'
      '       POGODBA.KON_OSEBA,'
      '       A.TIP_GOST_ID, A.NAZIV,'
      '       A.DATUM'
      'having SUM(A.KOLIKO_S) <> 0'
      
        'order by A.TIP_GOST_ID, A.OBRAT_ID, A.PARTNER_ID, A.POGODBA_ID, ' +
        'A.REZERVACIJA_ID, A.STATUS desc,'
      '         A.DATUM'
      '')
    Left = 408
    Top = 176
    ParamData = <
      item
        Name = 'OdObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOd'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DDo'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'OdObrPP'
        ParamType = ptInput
      end
      item
        Name = 'DoObrPP'
        ParamType = ptInput
      end
      item
        Name = 'VP'
        ParamType = ptInput
      end>
  end
  object sqlRezervacije_kred_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select A.OBRAT_ID,'
      '       A.PARTNER_ID,'
      
        '       SUBSTR(nvl(PARTNER.NAZIV,A.NAZIV_OSEBA),1,40) as NazivPar' +
        'tner,'
      '       A.POGODBA_ID,'
      '       A.REZERVACIJA_ID,'
      '       A.STATUS,'
      '       POGODBA.KON_OSEBA as POGODBA_OPIS,'
      '       A.TIP_GOST_ID, A.NAZIV,'
      '       A.DATUM,'
      '       SUM(A.KOLIKO_S) as KOLIKO_S,'
      '       SUM(A.KOLIKO_Z) as KOLIKO_Z,'
      '       SUM(A.KOLIKO) as KOLIKO'
      'from ('
      
        '  SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_ID' +
        ', NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, SUM(KOLIKO_S) KOLIKO_' +
        'S, SUM(KOLIKO_Z) KOLIKO_Z, SUM(KOLIKO) KOLIKO'
      '  FROM ('
      '    select DATUM.DATUM, ZAKUP.OBRAT_ID,'
      
        '           case when TIP_GOST.SUMIRAJ >= 2 then nvl(ZAKUP.PARTNE' +
        'R_ID,0) else 0 end PARTNER_ID,'
      
        '           case when TIP_GOST.SUMIRAJ >= 2 then nvl(ZAKUP.POGODB' +
        'A_ID,0) else 0 end POGODBA_ID,'
      '           0.0 as REZERVACIJA_ID,'
      '           '#39#39' as NAZIV_OSEBA,'
      
        '           case when TIP_GOST.SUMIRAJ >= 3 then '#39'Z'#39' else '#39#39' end ' +
        'as STATUS,'
      
        '           nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_GOS' +
        'T_ID,'
      
        '           decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.' +
        'OPIS) as NAZIV,'
      '           0.0 AS KOLIKO_S,'
      '           sum(case when :CheckOpcija = 1'
      
        '                    then case when Sign(DATUM.DATUM - Trunc(SysD' +
        'ate) - ZAKUP.OPCIJA + 1) >= 1 then ZAKUP.STEVILO else 0 end'
      '                    else ZAKUP.STEVILO end) AS KOLIKO_Z,'
      '           0.0 AS KOLIKO'
      '    from ZAKUP,POGODBA,DATUM,TIP_GOST'
      '    where POGODBA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '          nvl(POGODBA.STATUS,'#39'P'#39') not in ('#39'L'#39','#39'C'#39') and'
      '          ZAKUP.POGODBA_ID = POGODBA.POGODBA_ID and'
      '          ZAKUP.OBRAT_ID between :OdObr AND :DoObr and'
      
        '          DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-' +
        '1 and'
      '          ZAKUP.DATUM_DO >= :DOd and'
      '          ZAKUP.DATUM_OD <= :DDo and'
      '          DATUM.datum >= :DOd and'
      '          DATUM.datum <= :DDo'
      '    group by DATUM.DATUM, ZAKUP.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(ZAKUP.PART' +
        'NER_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(ZAKUP.POGO' +
        'DBA_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 3 then '#39'Z'#39' else '#39#39' en' +
        'd,'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '  union all'
      '    select D.DATUM, PB.OBRAT_ID,'
      '           0.0 PARTNER_ID, 0.0 POGODBA_ID,'
      '           0.0 as REZERVACIJA_ID,'
      '           '#39#39' as NAZIV_OSEBA,'
      '           '#39#39' as STATUS,'
      
        '           nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_GOS' +
        'T_ID,'
      
        '           decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.' +
        'OPIS) as NAZIV,'
      '           0.0 AS KOLIKO_S,'
      '           sum(KAP.KAPACITETA-PB.PROCENT) AS KOLIKO_Z,'
      '           0.0 AS KOLIKO'
      '    from DATUM D, OVERBOOKING PB,'
      
        '                   (select PB.OBRAT_ID, D.DATUM, MAX(PB.NIVO) NI' +
        'VO'
      '                    from DATUM D, OVERBOOKING PB'
      
        '                    where D.DATUM between PB.DATUM_OD and PB.DAT' +
        'UM_DO'
      '                      and D.DATUM between :DOd and :DDo'
      '                      and OBRAT_ID between :OdObr AND :DoObr'
      '                    group by PB.OBRAT_ID, D.DATUM) NIVO,'
      
        '                    (select OBRAT_ID, DATUM, sum(KAPACITETA) KAP' +
        'ACITETA from INVERTI'
      '                      where OBRAT_ID between :OdObr AND :DoObr'
      '                        and DATUM between :DOd and :DDo'
      '                        and PROSTOR_ID=0'
      '                    group by DATUM, OBRAT_ID'
      '                    ) KAP,'
      '                    TIP_GOST'
      '    where D.DATUM = KAP.DATUM'
      '      and PB.OBRAT_ID = KAP.OBRAT_ID'
      '      and PB.NIVO = NIVO.NIVO'
      '      and PB.OBRAT_ID = NIVO.OBRAT_ID'
      '      and PB.TIP_GOST_ID <> :TG_Individual'
      '      and D.DATUM = NIVO.DATUM'
      '      and D.DATUM between PB.DATUM_OD and PB.DATUM_DO'
      '      and TIP_GOST.TIP_GOST_ID = :TG_Individual'
      '    group by D.DATUM, PB.OBRAT_ID,'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '  union all'
      
        '    SELECT R.DATUM, R.OBRAT_ID, R.PARTNER_ID, R.POGODBA_ID, R.RE' +
        'ZERVACIJA_ID, R.NAZIV_OSEBA, R.STATUS, R.TIP_GOST_ID, R.NAZIV,'
      
        '           SUM(case when POGODBA.STATUS in ('#39'K'#39','#39'A'#39','#39'G'#39') then R.' +
        'KOLIKO_R else R.KOLIKO_S end) as KOLIKO_S,'
      
        '           SUM(case when POGODBA.STATUS in ('#39'K'#39','#39'A'#39','#39'G'#39') and R.K' +
        'OLIKO_I<>0 then R.KOLIKO_S else 0.0 end) as KOLIKO_Z,'
      '           SUM(R.KOLIKO_S) as KOLIKO'
      '    FROM ('
      '      select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 OR POGODBA.STATUS i' +
        'n ('#39'K'#39','#39'A'#39','#39'G'#39') then nvl(REZERV_DOLOCILA.PARTNER_ID,0) else 0 en' +
        'd as PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 OR POGODBA.STATUS i' +
        'n ('#39'K'#39','#39'A'#39','#39'G'#39') then nvl(REZERVACIJA.POGODBA_ID,0) else 0 end as' +
        ' POGODBA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERV_DOLOCILA.REZ' +
        'ERVACIJA_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_O' +
        'SEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.STATUS ' +
        'else '#39#39' end as STATUS,'
      
        '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_G' +
        'OST_ID,'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS) as NAZIV,'
      
        '             round(sum((REZERV_DOLOCILA.KOLIKO_SOB - round (deco' +
        'de(sign(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OS' +
        'EB ),'
      
        '                                                                ' +
        ' -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )'
      
        '                                                      / (REZERV_' +
        'DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) ))'
      
        '                 / case when REZERV_DOLOCILA.ALI_ZASEDA_LEZ='#39'D'#39' ' +
        'and nvl(tip_prostor.ST_LEZISC,0)<>0 then tip_prostor.ST_LEZISC e' +
        'lse 1 end'
      '                 )) KOLIKO_S,'
      '             round(sum(case when REZERVACIJA.STATUS <> '#39'I'#39' then'
      
        '                 (REZERV_DOLOCILA.KOLIKO_SOB - round (decode(sig' +
        'n(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ),'
      
        '                                                                ' +
        ' -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )'
      
        '                                                      / (REZERV_' +
        'DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) ))'
      
        '                 / case when REZERV_DOLOCILA.ALI_ZASEDA_LEZ='#39'D'#39' ' +
        'and nvl(tip_prostor.ST_LEZISC,0)<>0 then tip_prostor.ST_LEZISC e' +
        'lse 1 end'
      '                 else 0 end)) KOLIKO_R,'
      '             round(sum(case when REZERVACIJA.STATUS = '#39'I'#39' then'
      
        '                 (REZERV_DOLOCILA.KOLIKO_SOB - round (decode(sig' +
        'n(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ),'
      
        '                                                                ' +
        ' -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )'
      
        '                                                      / (REZERV_' +
        'DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) ))'
      
        '                 / case when REZERV_DOLOCILA.ALI_ZASEDA_LEZ='#39'D'#39' ' +
        'and nvl(tip_prostor.ST_LEZISC,0)<>0 then tip_prostor.ST_LEZISC e' +
        'lse 1 end'
      '                 else 0 end)) KOLIKO_I'
      
        '      from REZERV_DOLOCILA,REZERVACIJA,POGODBA,DATUM,TIP_GOST, T' +
        'IP_PROSTOR'
      
        '      where REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+' +
        ') and'
      
        '            REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROST' +
        'OR_ID(+) and'
      
        '            REZERV_DOLOCILA.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_P' +
        'ROSTORA(+) and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      '            REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      '            REZERVACIJA.STATUS not in :Status_rez and'
      
        '            REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :DoObr a' +
        'nd'
      '            nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 and'
      '            nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 and'
      '            REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '            REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and'
      '            DATUM.datum >= :DOd and'
      '            DATUM.datum <= :DDo'
      '      group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 OR POGODBA.STATUS i' +
        'n ('#39'K'#39','#39'A'#39','#39'G'#39') then nvl(REZERV_DOLOCILA.PARTNER_ID,0) else 0 en' +
        'd,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 OR POGODBA.STATUS i' +
        'n ('#39'K'#39','#39'A'#39','#39'G'#39') then nvl(REZERVACIJA.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERV_DOLOCILA.RE' +
        'ZERVACIJA_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.STATUS' +
        ' else '#39#39' end,'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '    union all'
      '      select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 OR POGODBA.STATUS i' +
        'n ('#39'K'#39','#39'A'#39','#39'G'#39') then nvl(PRIJAVA.SKUPINA_ID,0) else 0 end as PAR' +
        'TNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 OR POGODBA.STATUS i' +
        'n ('#39'K'#39','#39'A'#39','#39'G'#39') then nvl(REZERVACIJA.POGODBA_ID,0) else 0 end as' +
        ' POGODBA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then PRIJAVA.REZERVACIJ' +
        'A_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then nvl(REZERVACIJA.ST' +
        'ATUS,'#39'P'#39') else '#39#39' end as STATUS,'
      
        '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_G' +
        'OST_ID,'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS) as NAZIV,'
      
        '             count(distinct case when DATUM.DATUM - PRIJAVA.DAT_' +
        'ODH <> 0 then PREMESTITEV.PROSTOR_ID else NULL end) as KOLIKO_S,'
      
        '             count(distinct case when (REZERVACIJA.STATUS <> '#39'I'#39 +
        ') AND (DATUM.DATUM - PRIJAVA.DAT_ODH <> 0) then PREMESTITEV.PROS' +
        'TOR_ID else NULL end) as KOLIKO_R,'
      
        '             count(distinct case when (REZERVACIJA.STATUS = '#39'I'#39')' +
        ' AND (DATUM.DATUM - PRIJAVA.DAT_ODH <> 0) then PREMESTITEV.PROST' +
        'OR_ID else NULL end) as KOLIKO_I'
      
        '        from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,POGODBA,TIP_G' +
        'OST'
      '       where PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      
        '         and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID' +
        '(+)'
      '         and REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      '         and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '         and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON - 1  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                  and (DATUM.DATUM between   TRUNC (PREMESTITEV.' +
        'DAT_ZAC) + 1'
      '                              and PREMESTITEV.DAT_KON  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON  )  )  )'
      '         and PREMESTITEV.DAT_KON >= :DOd'
      '         and TRUNC (PREMESTITEV.DAT_ZAC) <= :DDo'
      '         and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '         and PREMESTITEV.VRSTA_PROSTORA = 0'
      '         and PREMESTITEV.VRSTA_STORITVE = 3'
      '         and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr'
      '         and DATUM.DATUM >= :DOd'
      '         and DATUM.DATUM <= :DDo'
      '      group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 OR POGODBA.STATUS i' +
        'n ('#39'K'#39','#39'A'#39','#39'G'#39') then nvl(PRIJAVA.SKUPINA_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 OR POGODBA.STATUS i' +
        'n ('#39'K'#39','#39'A'#39','#39'G'#39') then nvl(REZERVACIJA.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then PRIJAVA.REZERVACIJ' +
        'A_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then nvl(REZERVACIJA.ST' +
        'ATUS,'#39'P'#39') else '#39#39' end,'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '     ) R, POGODBA'
      '    WHERE R.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      
        '    GROUP BY R.DATUM, R.OBRAT_ID, R.PARTNER_ID, R.POGODBA_ID, R.' +
        'REZERVACIJA_ID, R.NAZIV_OSEBA, R.STATUS, R.TIP_GOST_ID, R.NAZIV'
      '  )'
      
        '  GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      '  union all'
      
        '    SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, SUM(KOLIKO_S) KOLIK' +
        'O_S, 0.0 as KOLIKO_Z,SUM(KOLIKO_S) KOLIKO'
      '    FROM ('
      '      select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERV_DOL' +
        'OCILA.PARTNER_ID,0) else 0 end as PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end as POGODBA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERV_DOLOCILA.RE' +
        'ZERVACIJA_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.STATUS' +
        ' else '#39#39' end as STATUS,'
      '             REZERV_PROSTORI.PROSTOR_ID as TIP_GOST_ID,'
      '             PROSTOR.OPIS_LEGE as NAZIV,'
      '             count(REZERV_PROSTORI.PROSTOR_ID) as  KOLIKO_S'
      
        '      from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_GOST, REZERV_PR' +
        'OSTORI, PROSTOR'
      '      where REZERV_PROSTORI.PROSTOR_ID = PROSTOR.PROSTOR_ID and'
      '            REZERV_DOLOCILA.OBRAT_ID = PROSTOR.OBRAT_ID and'
      
        '            REZERV_PROSTORI.KOLIKO_OSEB > REZERV_PROSTORI.KORIST' +
        'I_OSEB and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_PROSTORI.REZ' +
        'ERVACIJA_ID and'
      
        '            REZERV_DOLOCILA.DOLOCILO_ID = REZERV_PROSTORI.DOLOCI' +
        'LO_ID and'
      
        '            REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+' +
        ') and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      '            REZERVACIJA.STATUS not in :Status_rez and'
      
        '            REZERV_DOLOCILA.OBRAT_ID between :OdObrPP AND :DoObr' +
        'PP and'
      
        '            nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 1 AND 1 = :V' +
        'P and'
      '            nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 and'
      '            REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '            REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and'
      '            DATUM.datum >= :DOd and'
      '            DATUM.datum <= :DDo'
      '      group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERV_DOL' +
        'OCILA.PARTNER_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERV_DOLOCILA.RE' +
        'ZERVACIJA_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.STATUS' +
        ' else '#39#39' end,'
      '             REZERV_PROSTORI.PROSTOR_ID, PROSTOR.OPIS_LEGE'
      '    union all'
      '      select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(PRIJAVA.SK' +
        'UPINA_ID,0) else 0 end as PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then PRIJAVA.REZERVACIJ' +
        'A_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then nvl(REZERVACIJA.ST' +
        'ATUS,'#39'P'#39') else '#39#39' end as STATUS,'
      '             PREMESTITEV.PROSTOR_ID as TIP_GOST_ID,'
      '             PROSTOR.OPIS_LEGE as NAZIV,'
      
        '             count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH' +
        ', 0, NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S'
      
        '        from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_GOST, PRO' +
        'STOR'
      '       where PREMESTITEV.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '         and PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID'
      '         and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      
        '         and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID' +
        '(+)'
      '         and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '         and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON - 1  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                  and (DATUM.DATUM between   TRUNC (PREMESTITEV.' +
        'DAT_ZAC) + 1'
      '                              and PREMESTITEV.DAT_KON  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON  )  )  )'
      '         and PREMESTITEV.DAT_KON >= :DOd'
      '         and TRUNC (PREMESTITEV.DAT_ZAC) <= :DDo'
      '         and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '         and PREMESTITEV.VRSTA_PROSTORA = 1 AND 1 = :VP'
      '         and PREMESTITEV.VRSTA_STORITVE = 3'
      '         and PREMESTITEV.OBRAT_ID between :OdObrPP AND :DoObrPP'
      '         and DATUM.DATUM >= :DOd'
      '         and DATUM.DATUM <= :DDo'
      '      group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(PRIJAVA.SK' +
        'UPINA_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then PRIJAVA.REZERVACIJ' +
        'A_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then nvl(REZERVACIJA.ST' +
        'ATUS,'#39'P'#39') else '#39#39' end,'
      '             PREMESTITEV.PROSTOR_ID, PROSTOR.OPIS_LEGE'
      '    )'
      
        '    GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJ' +
        'A_ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      ') A, PARTNER, POGODBA'
      'where'
      '  A.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      '  A.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      'group by A.OBRAT_ID,'
      '       A.PARTNER_ID,'
      '       SUBSTR(nvl(PARTNER.NAZIV,A.NAZIV_OSEBA),1,40),'
      '       A.POGODBA_ID,'
      '       A.REZERVACIJA_ID,'
      '       A.STATUS,'
      '       POGODBA.KON_OSEBA,'
      '       A.TIP_GOST_ID, A.NAZIV,'
      '       A.DATUM'
      'having SUM(A.KOLIKO_S) <> 0 or SUM(A.KOLIKO_Z) <> 0'
      
        'order by A.TIP_GOST_ID, A.OBRAT_ID, A.PARTNER_ID, A.POGODBA_ID, ' +
        'A.REZERVACIJA_ID, A.STATUS desc,'
      '         A.DATUM')
    Left = 244
    Top = 178
    ParamData = <
      item
        Name = 'CHECKOPCIJA'
        ParamType = ptInput
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOd'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DDo'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'TG_INDIVIDUAL'
        ParamType = ptInput
      end
      item
        Name = 'STATUS_REZ'
        ParamType = ptInput
      end
      item
        Name = 'OdObrPP'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObrPP'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VP'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlRezervacije_kred_osn1: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select A.OBRAT_ID,'
      '       A.PARTNER_ID,'
      
        '       SUBSTR(nvl(PARTNER.NAZIV,A.NAZIV_OSEBA),1,40) as NazivPar' +
        'tner,'
      '       A.POGODBA_ID,'
      '       A.REZERVACIJA_ID,'
      '       A.STATUS,'
      '       POGODBA.KON_OSEBA as POGODBA_OPIS,'
      '       A.TIP_GOST_ID, A.NAZIV,'
      '       A.DATUM,'
      '       SUM(A.KOLIKO_S) as KOLIKO_S,'
      '       SUM(A.KOLIKO_Z) as KOLIKO_Z,'
      '       SUM(A.KOLIKO_S)+SUM(A.KOLIKO_Z)/1000 as KOLIKO'
      'from ('
      
        '  SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_ID' +
        ', NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, SUM(KOLIKO_S) KOLIKO_' +
        'S, SUM(KOLIKO_Z) KOLIKO_Z'
      '  FROM ('
      
        '    SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, SUM(KOLIKO_S) KOLIK' +
        'O_S, SUM(KOLIKO_Z) KOLIKO_Z'
      '    FROM ('
      '      select DATUM.DATUM, ZAKUP.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(ZAKUP.PA' +
        'RTNER_ID,0) else 0 end PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(ZAKUP.PO' +
        'GODBA_ID,0) else 0 end POGODBA_ID,'
      '             0.0 as REZERVACIJA_ID,'
      '             '#39#39' as NAZIV_OSEBA,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 3 then '#39'Z'#39' else '#39#39' ' +
        'end as STATUS,'
      
        '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_G' +
        'OST_ID,'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS) as NAZIV,'
      '             sum(case when TIP_GOST.SUMIRAJ+1>=3'
      '                      then case when :CheckOpcija = 1'
      
        '                                then case when Sign(DATUM.DATUM ' +
        '- Trunc(SysDate) - ZAKUP.OPCIJA + 1) >= 1 then ZAKUP.STEVILO els' +
        'e 0 end'
      '                                else ZAKUP.STEVILO end'
      '                      else 0 end'
      '                      ) AS KOLIKO_S,'
      '             sum(case when :CheckOpcija = 1'
      
        '                      then case when Sign(DATUM.DATUM - Trunc(Sy' +
        'sDate) - ZAKUP.OPCIJA + 1) >= 1 then ZAKUP.STEVILO else 0 end'
      '                      else ZAKUP.STEVILO end) AS KOLIKO_Z'
      '      from ZAKUP,POGODBA,DATUM,TIP_GOST'
      '      where POGODBA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '            nvl(POGODBA.STATUS,'#39'P'#39') not in ('#39'L'#39','#39'C'#39') and'
      '            ZAKUP.POGODBA_ID = POGODBA.POGODBA_ID and'
      '            ZAKUP.OBRAT_ID between :OdObr AND :DoObr and'
      
        '            DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_D' +
        'O-1 and'
      '            ZAKUP.DATUM_DO >= :DOd and'
      '            ZAKUP.DATUM_OD <= :DDo and'
      '            DATUM.datum >= :DOd and'
      '            DATUM.datum <= :DDo'
      '      group by DATUM.DATUM, ZAKUP.OBRAT_ID,'
      
        '               case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(ZAKUP.' +
        'PARTNER_ID,0) else 0 end,'
      
        '               case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(ZAKUP.' +
        'POGODBA_ID,0) else 0 end,'
      
        '               case when TIP_GOST.SUMIRAJ+1 >= 3 then '#39'Z'#39' else '#39 +
        #39' end,'
      '               nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '               decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_G' +
        'OST.OPIS)'
      '    union all'
      '      select D.DATUM, PB.OBRAT_ID,'
      '             0.0 PARTNER_ID, 0.0 POGODBA_ID,'
      '             0.0 as REZERVACIJA_ID,'
      '             '#39#39' as NAZIV_OSEBA,'
      '             '#39#39' as STATUS,'
      
        '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_G' +
        'OST_ID,'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS) as NAZIV,'
      '             0.0 AS KOLIKO_S,'
      '             sum(KAP.KAPACITETA-PB.PROCENT) AS KOLIKO_Z'
      '      from DATUM D, OVERBOOKING PB,'
      
        '                     (select PB.OBRAT_ID, D.DATUM, MAX(PB.NIVO) ' +
        'NIVO'
      '                      from DATUM D, OVERBOOKING PB'
      
        '                      where D.DATUM between PB.DATUM_OD and PB.D' +
        'ATUM_DO'
      '                        and D.DATUM between :DOd and :DDo'
      '                        and OBRAT_ID between :OdObr AND :DoObr'
      '                      group by PB.OBRAT_ID, D.DATUM) NIVO,'
      
        '                      (select OBRAT_ID, DATUM, sum(KAPACITETA) K' +
        'APACITETA from INVERTI'
      '                        where OBRAT_ID between :OdObr AND :DoObr'
      '                          and DATUM between :DOd and :DDo'
      '                          and PROSTOR_ID=0'
      '                      group by DATUM, OBRAT_ID'
      '                      ) KAP,'
      '                      TIP_GOST'
      '      where D.DATUM = KAP.DATUM'
      '        and PB.OBRAT_ID = KAP.OBRAT_ID'
      '        and PB.NIVO = NIVO.NIVO'
      '        and PB.OBRAT_ID = NIVO.OBRAT_ID'
      '        and PB.TIP_GOST_ID <> :TG_Individual'
      '        and D.DATUM = NIVO.DATUM'
      '        and D.DATUM between PB.DATUM_OD and PB.DATUM_DO'
      '        and TIP_GOST.TIP_GOST_ID = :TG_Individual'
      '      group by D.DATUM, PB.OBRAT_ID,'
      '               nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '               decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_G' +
        'OST.OPIS)'
      '    union all'
      
        '      SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, 0.0 as REZ' +
        'ERVACIJA_ID, '#39#39' as NAZIV_OSEBA, '#39'Z'#39' as STATUS, TIP_GOST_ID, NAZI' +
        'V,'
      '             -SUM(KOLIKO_S) KOLIKO_S,'
      '             0.0 as KOLIKO_Z'
      '      FROM ('
      '        select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '               case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(REZERV' +
        '_DOLOCILA.PARTNER_ID,0) else 0 end as PARTNER_ID,'
      
        '               case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(REZERV' +
        'ACIJA.POGODBA_ID,0) else 0 end as POGODBA_ID,'
      
        '               case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJ' +
        'A.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then REZERV_DOLOCILA' +
        '.REZERVACIJA_ID else 0 end as REZERVACIJA_ID,'
      
        '               case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJ' +
        'A.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then REZERVACIJA.NAZ' +
        'IV_OSEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '               case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJ' +
        'A.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then REZERVACIJA.STA' +
        'TUS else '#39#39' end as STATUS,'
      
        '               nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP' +
        '_GOST_ID,'
      
        '               decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_G' +
        'OST.OPIS) as NAZIV,'
      
        '               round(sum((REZERV_DOLOCILA.KOLIKO_SOB - round (de' +
        'code(sign(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_' +
        'OSEB ),'
      
        '                                                                ' +
        '   -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB' +
        ' )'
      
        '                                                        / (REZER' +
        'V_DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) ))'
      
        '                   / case when REZERV_DOLOCILA.ALI_ZASEDA_LEZ='#39'D' +
        #39' and nvl(tip_prostor.ST_LEZISC,0)<>0 then tip_prostor.ST_LEZISC' +
        ' else 1 end'
      '                   )) KOLIKO_S'
      
        '        from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_GOST, TIP_PRO' +
        'STOR'
      
        '        where REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID' +
        '(+) and'
      
        '              REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PRO' +
        'STOR_ID(+) and'
      
        '              REZERV_DOLOCILA.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA' +
        '_PROSTORA(+) and'
      '              TIP_GOST.SUMIRAJ = 2 and'
      '              REZERVACIJA.POGODBA_ID <> 0 and'
      
        '              REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZER' +
        'VACIJA_ID and'
      '              REZERVACIJA.STATUS not in :Status_rez and'
      
        '              REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :DoObr' +
        ' and'
      '              nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 and'
      '              nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '              DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND ' +
        'REZERV_DOLOCILA.DATUM_KON-1 and'
      '              REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '              REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '              REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and'
      '              DATUM.datum >= :DOd and'
      '              DATUM.datum <= :DDo'
      '        group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '               case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(REZERV' +
        '_DOLOCILA.PARTNER_ID,0) else 0 end,'
      
        '               case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(REZERV' +
        'ACIJA.POGODBA_ID,0) else 0 end,'
      
        '               case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJ' +
        'A.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then REZERV_DOLOCILA' +
        '.REZERVACIJA_ID else 0 end,'
      
        '               case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJ' +
        'A.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then REZERVACIJA.NAZ' +
        'IV_OSEBA else '#39#39' end,'
      
        '               case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJ' +
        'A.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then REZERVACIJA.STA' +
        'TUS else '#39#39' end,'
      '               nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '               decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_G' +
        'OST.OPIS)'
      '      union all'
      '        select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '               case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(PRIJAV' +
        'A.SKUPINA_ID,0) else 0 end as PARTNER_ID,'
      
        '               case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(REZERV' +
        'ACIJA.POGODBA_ID,0) else 0 end as POGODBA_ID,'
      
        '               case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJ' +
        'A.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then PRIJAVA.REZERVA' +
        'CIJA_ID else 0 end as REZERVACIJA_ID,'
      
        '               case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJ' +
        'A.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then REZERVACIJA.NAZ' +
        'IV_OSEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '               case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJ' +
        'A.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then nvl(REZERVACIJA' +
        '.STATUS,'#39'P'#39') else '#39#39' end as STATUS,'
      
        '               nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP' +
        '_GOST_ID,'
      
        '               decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_G' +
        'OST.OPIS) as NAZIV,'
      
        '               count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_O' +
        'DH, 0, NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S'
      '          from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_GOST'
      '         where PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      '           and TIP_GOST.SUMIRAJ = 2'
      '           and REZERVACIJA.POGODBA_ID <> 0'
      
        '           and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_' +
        'ID(+)'
      '           and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '           and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                    and (DATUM.DATUM between TRUNC (PREMESTITEV.' +
        'DAT_ZAC)'
      
        '                                and PREMESTITEV.DAT_KON - 1  )  ' +
        ')'
      '                or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                    and (DATUM.DATUM between   TRUNC (PREMESTITE' +
        'V.DAT_ZAC) + 1'
      '                                and PREMESTITEV.DAT_KON  )  )'
      '                or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                    and (DATUM.DATUM between TRUNC (PREMESTITEV.' +
        'DAT_ZAC)'
      '                                and PREMESTITEV.DAT_KON  )  )  )'
      '           and PREMESTITEV.DAT_KON >= :DOd'
      '           and TRUNC (PREMESTITEV.DAT_ZAC) <= :DDo'
      '           and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '           and PREMESTITEV.VRSTA_PROSTORA = 0'
      '           and PREMESTITEV.VRSTA_STORITVE = 3'
      '           and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr'
      '           and DATUM.DATUM >= :DOd'
      '           and DATUM.DATUM <= :DDo'
      '        group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '               case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(PRIJAV' +
        'A.SKUPINA_ID,0) else 0 end,'
      
        '               case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(REZERV' +
        'ACIJA.POGODBA_ID,0) else 0 end,'
      
        '               case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJ' +
        'A.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then PRIJAVA.REZERVA' +
        'CIJA_ID else 0 end,'
      
        '               case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJ' +
        'A.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then REZERVACIJA.NAZ' +
        'IV_OSEBA else '#39#39' end,'
      
        '               case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJ' +
        'A.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then nvl(REZERVACIJA' +
        '.STATUS,'#39'P'#39') else '#39#39' end,'
      '               nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '               decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_G' +
        'OST.OPIS)'
      '       )'
      
        '      GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVAC' +
        'IJA_ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      '     )'
      
        '    GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJ' +
        'A_ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      '    having sum(koliko_z) <> 0'
      '  union all'
      
        '    SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, SUM(KOLIKO_S) KOLIK' +
        'O_S, 0.0 as KOLIKO_Z'
      '    FROM ('
      '      select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 OR POGODBA.STATUS' +
        ' in ('#39'K'#39','#39'A'#39','#39'G'#39') then nvl(REZERV_DOLOCILA.PARTNER_ID,0) else 0 ' +
        'end as PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 OR POGODBA.STATUS' +
        ' in ('#39'K'#39','#39'A'#39','#39'G'#39') then nvl(REZERVACIJA.POGODBA_ID,0) else 0 end ' +
        'as POGODBA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR POGODBA.STATUS in ('#39'K'#39','#39'A'#39','#39'G'#39') OR TIP_GOST.' +
        'SUMIRAJ+1>=3 then REZERV_DOLOCILA.REZERVACIJA_ID else 0 end as R' +
        'EZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR POGODBA.STATUS in ('#39'K'#39','#39'A'#39','#39'G'#39') OR TIP_GOST.' +
        'SUMIRAJ+1>=3 then REZERVACIJA.NAZIV_OSEBA else '#39#39' end as NAZIV_O' +
        'SEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR POGODBA.STATUS in ('#39'K'#39','#39'A'#39','#39'G'#39') OR TIP_GOST.' +
        'SUMIRAJ+1>=3 then REZERVACIJA.STATUS else '#39#39' end as STATUS,'
      
        '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_G' +
        'OST_ID,'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS) as NAZIV,'
      
        '             round(sum((REZERV_DOLOCILA.KOLIKO_SOB - round (deco' +
        'de(sign(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OS' +
        'EB ),'
      
        '                                                                ' +
        ' -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )'
      
        '                                                      / (REZERV_' +
        'DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) ))'
      
        '                 / case when REZERV_DOLOCILA.ALI_ZASEDA_LEZ='#39'D'#39' ' +
        'and nvl(tip_prostor.ST_LEZISC,0)<>0 then tip_prostor.ST_LEZISC e' +
        'lse 1 end'
      '                 )) KOLIKO_S'
      
        '      from REZERV_DOLOCILA,REZERVACIJA,POGODBA,DATUM,TIP_GOST, T' +
        'IP_PROSTOR'
      
        '      where REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+' +
        ') and'
      
        '            REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROST' +
        'OR_ID(+) and'
      
        '            REZERV_DOLOCILA.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_P' +
        'ROSTORA(+) and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      '            REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      '            REZERVACIJA.STATUS not in :Status_rez and'
      
        '            REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :DoObr a' +
        'nd'
      '            nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 and'
      '            nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 and'
      '            REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '            REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and'
      '            DATUM.datum >= :DOd and'
      '            DATUM.datum <= :DDo'
      '      group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 OR POGODBA.STATUS' +
        ' in ('#39'K'#39','#39'A'#39','#39'G'#39') then nvl(REZERV_DOLOCILA.PARTNER_ID,0) else 0 ' +
        'end,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 OR POGODBA.STATUS' +
        ' in ('#39'K'#39','#39'A'#39','#39'G'#39') then nvl(REZERVACIJA.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR POGODBA.STATUS in ('#39'K'#39','#39'A'#39','#39'G'#39') OR TIP_GOST.' +
        'SUMIRAJ+1>=3 then REZERV_DOLOCILA.REZERVACIJA_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR POGODBA.STATUS in ('#39'K'#39','#39'A'#39','#39'G'#39') OR TIP_GOST.' +
        'SUMIRAJ+1>=3 then REZERVACIJA.NAZIV_OSEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR POGODBA.STATUS in ('#39'K'#39','#39'A'#39','#39'G'#39') OR TIP_GOST.' +
        'SUMIRAJ+1>=3 then REZERVACIJA.STATUS else '#39#39' end,'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '    union all'
      '      select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 OR POGODBA.STATUS' +
        ' in ('#39'K'#39','#39'A'#39','#39'G'#39') then nvl(PRIJAVA.SKUPINA_ID,0) else 0 end as P' +
        'ARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 OR POGODBA.STATUS' +
        ' in ('#39'K'#39','#39'A'#39','#39'G'#39') then nvl(REZERVACIJA.POGODBA_ID,0) else 0 end ' +
        'as POGODBA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR POGODBA.STATUS in ('#39'K'#39','#39'A'#39','#39'G'#39') OR TIP_GOST.' +
        'SUMIRAJ+1>=3 then PRIJAVA.REZERVACIJA_ID else 0 end as REZERVACI' +
        'JA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR POGODBA.STATUS in ('#39'K'#39','#39'A'#39','#39'G'#39') OR TIP_GOST.' +
        'SUMIRAJ+1>=3 then REZERVACIJA.NAZIV_OSEBA else '#39#39' end as NAZIV_O' +
        'SEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR POGODBA.STATUS in ('#39'K'#39','#39'A'#39','#39'G'#39') OR TIP_GOST.' +
        'SUMIRAJ+1>=3 then nvl(REZERVACIJA.STATUS,'#39'P'#39') else '#39#39' end as STA' +
        'TUS,'
      
        '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_G' +
        'OST_ID,'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS) as NAZIV,'
      
        '             count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH' +
        ', 0, NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S'
      
        '        from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,POGODBA,TIP_G' +
        'OST'
      '       where PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      
        '         and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID' +
        '(+)'
      '         and REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      '         and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '         and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON - 1  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                  and (DATUM.DATUM between   TRUNC (PREMESTITEV.' +
        'DAT_ZAC) + 1'
      '                              and PREMESTITEV.DAT_KON  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON  )  )  )'
      '         and PREMESTITEV.DAT_KON >= :DOd'
      '         and TRUNC (PREMESTITEV.DAT_ZAC) <= :DDo'
      '         and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '         and PREMESTITEV.VRSTA_PROSTORA = 0'
      '         and PREMESTITEV.VRSTA_STORITVE = 3'
      '         and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr'
      '         and DATUM.DATUM >= :DOd'
      '         and DATUM.DATUM <= :DDo'
      '      group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 OR POGODBA.STATUS' +
        ' in ('#39'K'#39','#39'A'#39','#39'G'#39') then nvl(PRIJAVA.SKUPINA_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 OR POGODBA.STATUS' +
        ' in ('#39'K'#39','#39'A'#39','#39'G'#39') then nvl(REZERVACIJA.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR POGODBA.STATUS in ('#39'K'#39','#39'A'#39','#39'G'#39') OR TIP_GOST.' +
        'SUMIRAJ+1>=3 then PRIJAVA.REZERVACIJA_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR POGODBA.STATUS in ('#39'K'#39','#39'A'#39','#39'G'#39') OR TIP_GOST.' +
        'SUMIRAJ+1>=3 then REZERVACIJA.NAZIV_OSEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR POGODBA.STATUS in ('#39'K'#39','#39'A'#39','#39'G'#39') OR TIP_GOST.' +
        'SUMIRAJ+1>=3 then nvl(REZERVACIJA.STATUS,'#39'P'#39') else '#39#39' end,'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '     )'
      
        '    GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJ' +
        'A_ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      '  )'
      
        '  GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      '  union all'
      
        '    SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, SUM(KOLIKO_S) KOLIK' +
        'O_S, 0.0 as KOLIKO_Z'
      '    FROM ('
      '      select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(REZERV_D' +
        'OLOCILA.PARTNER_ID,0) else 0 end as PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(REZERVAC' +
        'IJA.POGODBA_ID,0) else 0 end as POGODBA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then REZERV_DOLOCILA.R' +
        'EZERVACIJA_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then REZERVACIJA.NAZIV' +
        '_OSEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then REZERVACIJA.STATU' +
        'S else '#39#39' end as STATUS,'
      '             REZERV_PROSTORI.PROSTOR_ID as TIP_GOST_ID,'
      '             PROSTOR.OPIS_LEGE as NAZIV,'
      '             count(REZERV_PROSTORI.PROSTOR_ID) as  KOLIKO_S'
      
        '      from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_GOST, REZERV_PR' +
        'OSTORI, PROSTOR'
      '      where REZERV_PROSTORI.PROSTOR_ID = PROSTOR.PROSTOR_ID and'
      '            REZERV_DOLOCILA.OBRAT_ID = PROSTOR.OBRAT_ID and'
      
        '            REZERV_PROSTORI.KOLIKO_OSEB > REZERV_PROSTORI.KORIST' +
        'I_OSEB and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_PROSTORI.REZ' +
        'ERVACIJA_ID and'
      
        '            REZERV_DOLOCILA.DOLOCILO_ID = REZERV_PROSTORI.DOLOCI' +
        'LO_ID and'
      
        '            REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+' +
        ') and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      '            REZERVACIJA.STATUS not in ('#39'W'#39','#39'X'#39')and'
      
        '            REZERV_DOLOCILA.OBRAT_ID between :OdObrPP AND :DoObr' +
        'PP and'
      
        '            nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 1 AND 1 = :V' +
        'P and'
      '            nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 and'
      '            REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '            REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and'
      '            DATUM.datum >= :DOd and'
      '            DATUM.datum <= :DDo'
      '      group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(REZERV_D' +
        'OLOCILA.PARTNER_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(REZERVAC' +
        'IJA.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then REZERV_DOLOCILA.R' +
        'EZERVACIJA_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then REZERVACIJA.NAZIV' +
        '_OSEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then REZERVACIJA.STATU' +
        'S else '#39#39' end,'
      '             REZERV_PROSTORI.PROSTOR_ID, PROSTOR.OPIS_LEGE'
      '    union all'
      '      select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(PRIJAVA.' +
        'SKUPINA_ID,0) else 0 end as PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(REZERVAC' +
        'IJA.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then PRIJAVA.REZERVACI' +
        'JA_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then REZERVACIJA.NAZIV' +
        '_OSEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then nvl(REZERVACIJA.S' +
        'TATUS,'#39'P'#39') else '#39#39' end as STATUS,'
      '             PREMESTITEV.PROSTOR_ID as TIP_GOST_ID,'
      '             PROSTOR.OPIS_LEGE as NAZIV,'
      
        '             count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH' +
        ', 0, NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S'
      
        '        from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_GOST, PRO' +
        'STOR'
      '       where PREMESTITEV.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '         and PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID'
      '         and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      
        '         and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID' +
        '(+)'
      '         and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '         and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON - 1  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'B'#39' '
      
        '                  and (DATUM.DATUM between   TRUNC (PREMESTITEV.' +
        'DAT_ZAC) + 1 '
      '                              and PREMESTITEV.DAT_KON  )  ) '
      '              or (    PREMESTITEV.STATUS = '#39'A'#39' '
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC) '
      '                              and PREMESTITEV.DAT_KON  )  )  ) '
      '         and PREMESTITEV.DAT_KON >= :DOd '
      '         and TRUNC (PREMESTITEV.DAT_ZAC) <= :DDo '
      '         and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39') '
      '         and PREMESTITEV.VRSTA_PROSTORA = 1 AND 1 = :VP '
      '         and PREMESTITEV.VRSTA_STORITVE = 3 '
      '         and PREMESTITEV.OBRAT_ID between :OdObrPP AND :DoObrPP'
      '         and DATUM.DATUM >= :DOd '
      '         and DATUM.DATUM <= :DDo '
      '      group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, '
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(PRIJAVA.' +
        'SKUPINA_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ+1 >= 2 then nvl(REZERVAC' +
        'IJA.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then PRIJAVA.REZERVACI' +
        'JA_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then REZERVACIJA.NAZIV' +
        '_OSEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ+1>=3 then nvl(REZERVACIJA.S' +
        'TATUS,'#39'P'#39') else '#39#39' end,'
      '             PREMESTITEV.PROSTOR_ID, PROSTOR.OPIS_LEGE'
      '    )  '
      
        '    GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJ' +
        'A_ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV   '
      ') A, PARTNER, POGODBA'
      'where'
      '  A.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      '  A.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      'group by A.OBRAT_ID,'
      '       A.PARTNER_ID,'
      '       SUBSTR(nvl(PARTNER.NAZIV,A.NAZIV_OSEBA),1,40),'
      '       A.POGODBA_ID,'
      '       A.REZERVACIJA_ID,'
      '       A.STATUS,'
      '       POGODBA.KON_OSEBA,'
      '       A.TIP_GOST_ID, A.NAZIV,'
      '       A.DATUM'
      'having SUM(A.KOLIKO_S) <> 0 or SUM(A.KOLIKO_Z) <> 0'
      
        'order by A.TIP_GOST_ID, A.OBRAT_ID, A.PARTNER_ID, A.POGODBA_ID, ' +
        'A.REZERVACIJA_ID, A.STATUS desc,'
      '         A.DATUM')
    Left = 254
    Top = 226
    ParamData = <
      item
        Name = 'CHECKOPCIJA'
        ParamType = ptInput
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOd'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DDo'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'TG_INDIVIDUAL'
        ParamType = ptInput
      end
      item
        Name = 'STATUS_REZ'
        ParamType = ptInput
      end
      item
        Name = 'OdObrPP'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObrPP'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VP'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlRez_kred_MsSQL_OLD: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select A.OBRAT_ID,'
      '       A.PARTNER_ID,'
      
        '       SUBSTRING(case when ((RTrim(LTrim(A.NAZIV_OSEBA))=RTrim(L' +
        'Trim(IsNull(PARTNER.NAZIV,'#39#39')))) OR (IsNull(PARTNER.NAZIV,'#39#39') = ' +
        #39#39'))'
      '                      then RTrim(LTrim(A.NAZIV_OSEBA))'
      
        '                      else RTrim(LTrim(A.NAZIV_OSEBA))+'#39' / '#39'+RTr' +
        'im(LTrim(IsNull(PARTNER.NAZIV,'#39#39'))) end,1,40) as NazivPartner,'
      '       A.POGODBA_ID,'
      '       A.REZERVACIJA_ID,'
      '       A.STATUS,'
      '       POGODBA.KON_OSEBA as POGODBA_OPIS,'
      '       A.TIP_GOST_ID, A.NAZIV,'
      '       A.DATUM,'
      '       SUM(A.KOLIKO_S) as KOLIKO_S,'
      '       0.0 as KOLIKO_Z'
      'from ('
      
        '  SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_ID' +
        ', NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, MAX(KOLIKO_S) KOLIKO_' +
        'S'
      '  FROM ('
      '    select DATUM.DATUM, ZAKUP.OBRAT_ID,'
      
        '           case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull(ZAKUP' +
        '.PARTNER_ID,0) end as PARTNER_ID,'
      
        '           case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull(ZAKUP' +
        '.POGODBA_ID,0) end as POGODBA_ID,'
      
        '           0.0 as REZERVACIJA_ID, '#39#39' as NAZIV_OSEBA, '#39#39' as STATU' +
        'S,'
      
        '           IsNull(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_' +
        'GOST_ID,'
      
        '           case TIP_GOST.SORT_ID when null then TIP_GOST.NAZIV e' +
        'lse TIP_GOST.OPIS end as NAZIV,'
      
        '           sum( CASE Sign(CAST(DATUM.DATUM AS FLOAT) - ROUND(CAS' +
        'T(GETDATE() AS FLOAT),0,1) - ZAKUP.OPCIJA + 1) WHEN 1 THEN ZAKUP' +
        '.STEVILO ELSE 0 END)  AS KOLIKO_S'
      
        '    from ZAKUP, TIP_PROSTOR, DATUM, POGODBA LEFT OUTER JOIN TIP_' +
        'GOST ON POGODBA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID'
      '    where (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      '          TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '          ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '          IsNull(POGODBA.STATUS,'#39'P'#39') = '#39'P'#39' and'
      '          ZAKUP.POGODBA_ID = POGODBA.POGODBA_ID and'
      '          ZAKUP.OBRAT_ID between :OdObr AND :DoObr and'
      
        '          DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-' +
        '1 and'
      '          ZAKUP.DATUM_DO >= :DOd and'
      '          ZAKUP.DATUM_OD <= :DDo and'
      '          DATUM.datum >= :DOd and'
      '          DATUM.datum <= :DDo'
      '    group by DATUM.DATUM, ZAKUP.OBRAT_ID,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull(ZAK' +
        'UP.PARTNER_ID,0) end,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull(ZAK' +
        'UP.POGODBA_ID,0) end,'
      '             IsNull(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             case TIP_GOST.SORT_ID when null then TIP_GOST.NAZIV' +
        ' else TIP_GOST.OPIS end'
      '  union all'
      
        '    SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, SUM(KOLIKO_S) KOLIK' +
        'O_S'
      '    FROM ('
      '      select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull(REZ' +
        'ERV_DOLOCILA.PARTNER_ID,0) end as PARTNER_ID,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull(REZ' +
        'ERVACIJA.POGODBA_ID,0) end as POGODBA_ID,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else case TIP_G' +
        'OST.SORT_ID when 2 then REZERV_DOLOCILA.REZERVACIJA_ID else 0 en' +
        'd end as REZERVACIJA_ID,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case TIP_' +
        'GOST.SORT_ID when 2 then REZERVACIJA.NAZIV_OSEBA else '#39#39' end end' +
        ' as NAZIV_OSEBA,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case TIP_' +
        'GOST.SORT_ID when 2 then REZERVACIJA.STATUS else '#39#39' end end as S' +
        'TATUS,'
      
        '             IsNull(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TI' +
        'P_GOST_ID,'
      
        '             case TIP_GOST.SORT_ID when null then TIP_GOST.NAZIV' +
        ' else TIP_GOST.OPIS end as NAZIV,'
      '             round('
      
        '                sum(case REZERV_DOLOCILA.ALI_ZASEDA_LEZ when '#39'D'#39 +
        ' then'
      
        #9#9'      (REZERV_DOLOCILA.KOLIKO_SOB - round(REZERV_DOLOCILA.KORI' +
        'STI_OSEB / (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_S' +
        'OB),0) ) /'
      
        '                      TIP_PROSTOR.ST_LEZISC * (REZERV_DOLOCILA.K' +
        'OLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB)'
      '                    else'
      
        '                       REZERV_DOLOCILA.KOLIKO_SOB - round(REZERV' +
        '_DOLOCILA.KORISTI_OSEB / (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOL' +
        'OCILA.KOLIKO_SOB),0)'
      '                 end),0) KOLIKO_S'
      
        '      from REZERVACIJA, DATUM, TIP_PROSTOR, REZERV_DOLOCILA LEFT' +
        ' OUTER JOIN TIP_GOST ON REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.T' +
        'IP_GOST_ID'
      '      where (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      '            TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      
        '            REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROST' +
        'OR_ID AND'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      
        '            REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :DoObr a' +
        'nd'
      '            IsNull(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 and'
      '            REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      
        '            REZERV_DOLOCILA.DATUM_ZAC >= ROUND(CAST(GETDATE() AS' +
        ' FLOAT),0,1) and'
      '            DATUM.datum >= :DOd and'
      '            DATUM.datum <= :DDo'
      '      group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull(REZ' +
        'ERV_DOLOCILA.PARTNER_ID,0) end,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull(REZ' +
        'ERVACIJA.POGODBA_ID,0) end,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else case TIP_G' +
        'OST.SORT_ID when 2 then REZERV_DOLOCILA.REZERVACIJA_ID else 0 en' +
        'd end,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case TIP_' +
        'GOST.SORT_ID when 2 then REZERVACIJA.NAZIV_OSEBA else '#39#39' end end' +
        ','
      
        '             case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case TIP_' +
        'GOST.SORT_ID when 2 then REZERVACIJA.STATUS else '#39#39' end end,'
      '             IsNull(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             case TIP_GOST.SORT_ID when null then TIP_GOST.NAZIV' +
        ' else TIP_GOST.OPIS end'
      '    union all'
      '      select DATUM, OBRAT_ID,'
      
        '             PARTNER_ID, POGODBA_ID, REZERVACIJA_ID, NAZIV_OSEBA' +
        ', STATUS, TIP_GOST_ID, NAZIV,'
      '             round(sum(KOLIKO_S),0) as KOLIKO_S'
      '      from ('
      #9'select A.DATUM, A.OBRAT_ID,'
      
        '               A.PARTNER_ID, A.POGODBA_ID, A.REZERVACIJA_ID, A.N' +
        'AZIV_OSEBA, A.STATUS, A.TIP_GOST_ID, A.NAZIV,'
      '               A.PROSTOR_ID,'
      '               case ALI_ZASEDA_LEZ when '#39'D'#39' then'
      '                 (A.OSEB*1.0) / (ST_LEZISC*1.0)'
      '               else'
      '                 (A.OSEB*1.0) / (B.OSEB*1.0)'
      '               end  as KOLIKO_S'
      #9'from'
      '         (select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull' +
        '(PRIJAVA.SKUPINA_ID,0) end as PARTNER_ID,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull' +
        '(REZERVACIJA.POGODBA_ID,0) end as POGODBA_ID,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else case T' +
        'IP_GOST.SORT_ID when 2 then PRIJAVA.REZERVACIJA_ID else 0 end en' +
        'd as REZERVACIJA_ID,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case ' +
        'TIP_GOST.SORT_ID when 2 then REZERVACIJA.NAZIV_OSEBA else '#39#39' end' +
        ' end as NAZIV_OSEBA,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case ' +
        'TIP_GOST.SORT_ID when 2 then IsNull(REZERVACIJA.STATUS,'#39'P'#39') else' +
        ' '#39#39' end end as STATUS,'
      
        '                 IsNull(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) a' +
        's TIP_GOST_ID,'
      
        '                 case TIP_GOST.SORT_ID when null then TIP_GOST.N' +
        'AZIV else TIP_GOST.OPIS end as NAZIV,'
      '                 PRIJAVA.ALI_ZASEDA_LEZ,TIP_PROSTOR.ST_LEZISC,'
      '                 PREMESTITEV.PROSTOR_ID, count(1) OSEB'
      
        '            from DATUM,TIP_PROSTOR, PREMESTITEV,PRIJAVA LEFT OUT' +
        'ER JOIN TIP_GOST ON PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID'
      
        '                                                        LEFT OUT' +
        'ER JOIN REZERVACIJA ON PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZE' +
        'RVACIJA_ID'
      '           where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      
        '             and DATUM.DATUM between CAST(ROUND(CAST(PREMESTITEV' +
        '.DAT_ZAC AS FLOAT),0,1) AS DATETIME) and PREMESTITEV.DAT_KON - 1'
      '             and PREMESTITEV.DAT_KON >= :DOd'
      
        '             and CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0' +
        ',1) AS DATETIME) <= :DDo'
      '             and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '             and (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat)'
      
        '             and PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_' +
        'PROSTORA'
      
        '             and PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PR' +
        'OSTOR_ID'
      '             and PREMESTITEV.VRSTA_PROSTORA = 0'
      '             and PREMESTITEV.VRSTA_STORITVE = 3'
      '             and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr'
      '             and DATUM.DATUM >= :DOd'
      '             and DATUM.DATUM <= :DDo'
      '          group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull' +
        '(PRIJAVA.SKUPINA_ID,0) end,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull' +
        '(REZERVACIJA.POGODBA_ID,0) end,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else case T' +
        'IP_GOST.SORT_ID when 2 then PRIJAVA.REZERVACIJA_ID else 0 end en' +
        'd,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case ' +
        'TIP_GOST.SORT_ID when 2 then REZERVACIJA.NAZIV_OSEBA else '#39#39' end' +
        ' end,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case ' +
        'TIP_GOST.SORT_ID when 2 then IsNull(REZERVACIJA.STATUS,'#39'P'#39') else' +
        ' '#39#39' end end,'
      '                 IsNull(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '                 case TIP_GOST.SORT_ID when null then TIP_GOST.N' +
        'AZIV else TIP_GOST.OPIS end,'
      '                 PRIJAVA.ALI_ZASEDA_LEZ,TIP_PROSTOR.ST_LEZISC,'
      '                 PREMESTITEV.PROSTOR_ID'
      '          ) A,'
      '         (select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      '                 PREMESTITEV.PROSTOR_ID, count(1) OSEB'
      '            from DATUM,TIP_PROSTOR, PREMESTITEV,PRIJAVA'
      '           where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      
        '             and DATUM.DATUM between CAST(ROUND(CAST(PREMESTITEV' +
        '.DAT_ZAC AS FLOAT),0,1) AS DATETIME) and PREMESTITEV.DAT_KON - 1'
      '             and PREMESTITEV.DAT_KON >= :DOd'
      
        '             and CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0' +
        ',1) AS DATETIME) <= :DDo'
      '             and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '             and (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat)'
      
        '             and PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_' +
        'PROSTORA'
      
        '             and PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PR' +
        'OSTOR_ID'
      '             and PREMESTITEV.VRSTA_PROSTORA = 0'
      '             and PREMESTITEV.VRSTA_STORITVE = 3'
      '             and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr'
      '             and DATUM.DATUM >= :DOd'
      '             and DATUM.DATUM <= :DDo'
      
        '          group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, PREMESTITE' +
        'V.PROSTOR_ID'
      '          ) B'
      #9'where A.DATUM = B.DATUM'
      #9'  and A.OBRAT_ID = B.OBRAT_ID'
      #9'  and A.PROSTOR_ID = B.PROSTOR_ID'
      #9') P'
      #9'group by DATUM, OBRAT_ID,'
      
        #9#9'   PARTNER_ID, POGODBA_ID, REZERVACIJA_ID, NAZIV_OSEBA, STATUS' +
        ', TIP_GOST_ID, NAZIV'
      '    ) p'
      
        '    GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJ' +
        'A_ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      '  ) p'
      
        '  GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      ' union all'
      
        '  SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, 1.0 as REZERVA' +
        'CIJA_ID, NAZIV_OSEBA, '#39'X'#39' as STATUS, TIP_GOST_ID, NAZIV, SUM(KOL' +
        'IKO_S) KOLIKO_S'
      '  FROM ('
      '      select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull(REZ' +
        'ERV_DOLOCILA.PARTNER_ID,0) end as PARTNER_ID,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull(REZ' +
        'ERVACIJA.POGODBA_ID,0) end as POGODBA_ID,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else case TIP_G' +
        'OST.SORT_ID when 2 then REZERV_DOLOCILA.REZERVACIJA_ID else 0 en' +
        'd end as REZERVACIJA_ID,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case TIP_' +
        'GOST.SORT_ID when 2 then REZERVACIJA.NAZIV_OSEBA else '#39#39' end end' +
        ' as NAZIV_OSEBA,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case TIP_' +
        'GOST.SORT_ID when 2 then REZERVACIJA.STATUS else '#39#39' end end as S' +
        'TATUS,'
      
        '             IsNull(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TI' +
        'P_GOST_ID,'
      
        '             case TIP_GOST.SORT_ID when null then TIP_GOST.NAZIV' +
        ' else TIP_GOST.OPIS end as NAZIV,'
      '             round('
      
        '                sum(case REZERV_DOLOCILA.ALI_ZASEDA_LEZ when '#39'D'#39 +
        ' then'
      
        #9#9'      (REZERV_DOLOCILA.KOLIKO_SOB - round(REZERV_DOLOCILA.KORI' +
        'STI_OSEB / (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_S' +
        'OB),0) ) /'
      
        '                      TIP_PROSTOR.ST_LEZISC * (REZERV_DOLOCILA.K' +
        'OLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB)'
      '                    else'
      
        '                       REZERV_DOLOCILA.KOLIKO_SOB - round(REZERV' +
        '_DOLOCILA.KORISTI_OSEB / (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOL' +
        'OCILA.KOLIKO_SOB),0)'
      '                 end),0) KOLIKO_S'
      
        '      from REZERVACIJA, DATUM, TIP_PROSTOR, REZERV_DOLOCILA LEFT' +
        ' OUTER JOIN TIP_GOST ON REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.T' +
        'IP_GOST_ID'
      '      where (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      '            TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      
        '            REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROST' +
        'OR_ID AND'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      
        '            REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :DoObr a' +
        'nd'
      '            IsNull(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 and'
      '            REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      
        '            REZERV_DOLOCILA.DATUM_ZAC >= ROUND(CAST(GETDATE() AS' +
        ' FLOAT),0,1) and'
      '            DATUM.datum >= :DOd and'
      '            DATUM.datum <= :DDo'
      '      group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull(REZ' +
        'ERV_DOLOCILA.PARTNER_ID,0) end,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull(REZ' +
        'ERVACIJA.POGODBA_ID,0) end,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then 0 else case TIP_G' +
        'OST.SORT_ID when 2 then REZERV_DOLOCILA.REZERVACIJA_ID else 0 en' +
        'd end,'
      
        '             case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case TIP_' +
        'GOST.SORT_ID when 2 then REZERVACIJA.NAZIV_OSEBA else '#39#39' end end' +
        ','
      
        '             case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case TIP_' +
        'GOST.SORT_ID when 2 then REZERVACIJA.STATUS else '#39#39' end end,'
      '             IsNull(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             case TIP_GOST.SORT_ID when null then TIP_GOST.NAZIV' +
        ' else TIP_GOST.OPIS end'
      '    union all'
      '      select DATUM, OBRAT_ID,'
      
        '             PARTNER_ID, POGODBA_ID, REZERVACIJA_ID, NAZIV_OSEBA' +
        ', STATUS, TIP_GOST_ID, NAZIV,'
      '             round(sum(KOLIKO_S),0) as KOLIKO_S'
      '      from ('
      #9'select A.DATUM, A.OBRAT_ID,'
      
        '               A.PARTNER_ID, A.POGODBA_ID, A.REZERVACIJA_ID, A.N' +
        'AZIV_OSEBA, A.STATUS, A.TIP_GOST_ID, A.NAZIV,'
      '               A.PROSTOR_ID,'
      '               case ALI_ZASEDA_LEZ when '#39'D'#39' then'
      '                 (A.OSEB*1.0) / (ST_LEZISC*1.0)'
      '               else'
      '                 (A.OSEB*1.0) / (B.OSEB*1.0)'
      '               end  as KOLIKO_S'
      #9'from'
      '         (select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull' +
        '(PRIJAVA.SKUPINA_ID,0) end as PARTNER_ID,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull' +
        '(REZERVACIJA.POGODBA_ID,0) end as POGODBA_ID,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else case T' +
        'IP_GOST.SORT_ID when 2 then PRIJAVA.REZERVACIJA_ID else 0 end en' +
        'd as REZERVACIJA_ID,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case ' +
        'TIP_GOST.SORT_ID when 2 then REZERVACIJA.NAZIV_OSEBA else '#39#39' end' +
        ' end as NAZIV_OSEBA,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case ' +
        'TIP_GOST.SORT_ID when 2 then IsNull(REZERVACIJA.STATUS,'#39'P'#39') else' +
        ' '#39#39' end end as STATUS,'
      
        '                 IsNull(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) a' +
        's TIP_GOST_ID,'
      
        '                 case TIP_GOST.SORT_ID when null then TIP_GOST.N' +
        'AZIV else TIP_GOST.OPIS end as NAZIV,'
      '                 PRIJAVA.ALI_ZASEDA_LEZ,TIP_PROSTOR.ST_LEZISC,'
      '                 PREMESTITEV.PROSTOR_ID, count(1) OSEB'
      
        '            from DATUM,TIP_PROSTOR, PREMESTITEV,PRIJAVA LEFT OUT' +
        'ER JOIN TIP_GOST ON PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID'
      
        '                                                        LEFT OUT' +
        'ER JOIN REZERVACIJA ON PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZE' +
        'RVACIJA_ID'
      '           where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      
        '             and DATUM.DATUM between CAST(ROUND(CAST(PREMESTITEV' +
        '.DAT_ZAC AS FLOAT),0,1) AS DATETIME) and PREMESTITEV.DAT_KON - 1'
      '             and PREMESTITEV.DAT_KON >= :DOd'
      
        '             and CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0' +
        ',1) AS DATETIME) <= :DDo'
      '             and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '             and (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat)'
      
        '             and PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_' +
        'PROSTORA'
      
        '             and PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PR' +
        'OSTOR_ID'
      '             and PREMESTITEV.VRSTA_PROSTORA = 0'
      '             and PREMESTITEV.VRSTA_STORITVE = 3'
      '             and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr'
      '             and DATUM.DATUM >= :DOd'
      '             and DATUM.DATUM <= :DDo'
      '          group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull' +
        '(PRIJAVA.SKUPINA_ID,0) end,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else IsNull' +
        '(REZERVACIJA.POGODBA_ID,0) end,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then 0 else case T' +
        'IP_GOST.SORT_ID when 2 then PRIJAVA.REZERVACIJA_ID else 0 end en' +
        'd,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case ' +
        'TIP_GOST.SORT_ID when 2 then REZERVACIJA.NAZIV_OSEBA else '#39#39' end' +
        ' end,'
      
        '                 case TIP_GOST.SUMIRAJ when 1 then '#39#39' else case ' +
        'TIP_GOST.SORT_ID when 2 then IsNull(REZERVACIJA.STATUS,'#39'P'#39') else' +
        ' '#39#39' end end,'
      '                 IsNull(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '                 case TIP_GOST.SORT_ID when null then TIP_GOST.N' +
        'AZIV else TIP_GOST.OPIS end,'
      '                 PRIJAVA.ALI_ZASEDA_LEZ,TIP_PROSTOR.ST_LEZISC,'
      '                 PREMESTITEV.PROSTOR_ID'
      '          ) A,'
      '         (select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      '                 PREMESTITEV.PROSTOR_ID, count(1) OSEB'
      '            from DATUM,TIP_PROSTOR, PREMESTITEV,PRIJAVA'
      '           where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      
        '             and DATUM.DATUM between CAST(ROUND(CAST(PREMESTITEV' +
        '.DAT_ZAC AS FLOAT),0,1) AS DATETIME) and PREMESTITEV.DAT_KON - 1'
      '             and PREMESTITEV.DAT_KON >= :DOd'
      
        '             and CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0' +
        ',1) AS DATETIME) <= :DDo'
      '             and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '             and (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat)'
      
        '             and PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_' +
        'PROSTORA'
      
        '             and PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PR' +
        'OSTOR_ID'
      '             and PREMESTITEV.VRSTA_PROSTORA = 0'
      '             and PREMESTITEV.VRSTA_STORITVE = 3'
      '             and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr'
      '             and DATUM.DATUM >= :DOd'
      '             and DATUM.DATUM <= :DDo'
      
        '          group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, PREMESTITE' +
        'V.PROSTOR_ID'
      '          ) B'
      #9'where A.DATUM = B.DATUM'
      #9'  and A.OBRAT_ID = B.OBRAT_ID'
      #9'  and A.PROSTOR_ID = B.PROSTOR_ID'
      #9') P'
      #9'group by DATUM, OBRAT_ID,'
      
        #9#9'   PARTNER_ID, POGODBA_ID, REZERVACIJA_ID, NAZIV_OSEBA, STATUS' +
        ', TIP_GOST_ID, NAZIV'
      '  ) p'
      '  where TIP_GOST_ID=3'
      
        '  GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      ') A LEFT OUTER JOIN PARTNER on A.PARTNER_ID = PARTNER.PARTNER_ID'
      '    LEFT OUTER JOIN POGODBA on A.POGODBA_ID = POGODBA.POGODBA_ID'
      'group by A.OBRAT_ID,'
      '       A.PARTNER_ID,'
      
        '       SUBSTRING(case when ((RTrim(LTrim(A.NAZIV_OSEBA))=RTrim(L' +
        'Trim(IsNull(PARTNER.NAZIV,'#39#39')))) OR (IsNull(PARTNER.NAZIV,'#39#39') = ' +
        #39#39'))'
      '                      then RTrim(LTrim(A.NAZIV_OSEBA))'
      
        '                      else RTrim(LTrim(A.NAZIV_OSEBA))+'#39' / '#39'+RTr' +
        'im(LTrim(IsNull(PARTNER.NAZIV,'#39#39'))) end,1,40),'
      '       A.POGODBA_ID,'
      '       A.REZERVACIJA_ID,'
      '       A.STATUS,'
      '       POGODBA.KON_OSEBA,'
      '       A.TIP_GOST_ID, A.NAZIV,'
      '       A.DATUM'
      'having SUM(A.KOLIKO_S) <> 0'
      'order by A.OBRAT_ID,'
      
        '         A.TIP_GOST_ID, A.PARTNER_ID, A.POGODBA_ID, A.REZERVACIJ' +
        'A_ID, A.STATUS desc,'
      '         A.DATUM'
      '')
    Left = 410
    Top = 298
    ParamData = <
      item
        Name = 'Kat'
        ParamType = ptInput
      end
      item
        Name = 'OdObr'
        ParamType = ptInput
      end
      item
        Name = 'DoObr'
        ParamType = ptInput
      end
      item
        Name = 'DOd'
        ParamType = ptInput
      end
      item
        Name = 'DDo'
        ParamType = ptInput
      end>
  end
  object sqlObratiKap: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with SM as'
      '('
      'select SM.STR_MESTO_ID, SM.NAZIV'
      ' from STR_MESTO SM, STR_MESTO T_SM'
      'where T_SM.TIP_STR_MESTO = SM.TIP_STR_MESTO'
      '  and T_SM.FIRMA = SM.FIRMA'
      '  and T_SM.STR_MESTO_ID = :Obrat'
      ')'
      'select SM.STR_MESTO_ID, SM.NAZIV, SM_OD.SM_OD, SM_DO.SM_DO'
      'from SM'
      '     ,(select min(STR_MESTO_ID) SM_OD from SM) SM_OD'
      '     ,(select max(STR_MESTO_ID) SM_DO from SM) SM_DO'
      'order by case when SM.STR_MESTO_ID=:Obrat then 1 else 0 end,'
      '         SM.STR_MESTO_ID'
      '')
    Left = 964
    Top = 110
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlObratiKapSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'
    end
    object sqlObratiKapNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlObratiKapSM_OD: TFloatField
      FieldName = 'SM_OD'
      Origin = 'SM_OD'
    end
    object sqlObratiKapSM_DO: TFloatField
      FieldName = 'SM_DO'
      Origin = 'SM_DO'
    end
  end
  object sqlZakup_old: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select ZAK.*,PARTNER.NAZIV from ('
      
        'select DATUM, PARTNER_ID, TIP_PROSTOR_ID, KATEGORIJA_ID, sum(KOL' +
        'IKO_S) KOLIKO_S from ( '
      'select * from ( '
      
        'select DATUM.DATUM, ZAKUP.POGODBA_ID, ZAKUP.PARTNER_ID, ZAKUP.TI' +
        'P_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID, '
      
        '       sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) - ZAKUP.OPCI' +
        'JA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '
      'from ZAKUP,TIP_PROSTOR,DATUM '
      'where DATUM.DATUM >= :Datum AND '
      '      DATUM.DATUM <= :DatumDo AND '
      
        '      DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 AN' +
        'D '
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND '
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '
      '      ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '
      '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '
      '      ZAKUP.DATUM_DO > :Datum AND '
      '      ZAKUP.DATUM_OD <= :DatumDo AND '
      '      ZAKUP.OBRAT_ID = :Obrat '
      
        'group by ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID,ZAKUP.TIP_PROSTOR_ID,' +
        'TIP_PROSTOR.KATEGORIJA_ID,DATUM.DATUM '
      ') where KOLIKO_S>0 '
      'union all '
      
        'SELECT I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGO' +
        'RIJA_ID,SUM(R.KOLIKO_S) KOLIKO_S '
      'FROM ( '
      'select POGODBA_ID,PARTNER_ID, TIP_PROSTORA, KATEGORIJA_ID, '
      '       DATUM_ZAC,DATUM_KON, '
      '       -sum(KOLIKO_S) as KOLIKO_S '
      'from ( '
      
        'select REZERVACIJA.POGODBA_ID,REZERV_DOLOCILA.PARTNER_ID, REZERV' +
        '_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID, '
      '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, '
      
        '       trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KOR' +
        'ISTI_OSEB) * '
      
        '                   REZERV_DOLOCILA.KOLIKO_SOB / REZERV_DOLOCILA.' +
        'KOLIKO_OSEB '
      '                  ) as KOLIKO_S '
      'from TIP_PROSTOR,REZERVACIJA,REZERV_DOLOCILA '
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and '
      '      REZERVACIJA.POGODBA_ID<>0 and '
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND '
      
        '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_' +
        'PROSTORA AND '
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'AND '
      '      REZERV_DOLOCILA.DATUM_KON > :Datum AND '
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo AND '
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes and '
      '      REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' '
      ') '
      'where KOLIKO_S>0 '
      
        'group by POGODBA_ID,PARTNER_ID,TIP_PROSTORA,KATEGORIJA_ID,DATUM_' +
        'ZAC,DATUM_KON'
      'union all'
      
        'select REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID PARTNER_ID, REZ' +
        'ERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID,'
      
        '       trunc(PREMESTITEV.DAT_ZAC) DATUM_ZAC,PREMESTITEV.DAT_KON ' +
        'DATUM_KON,'
      '       -count(distinct PROSTOR_ID) as KOLIKO_S'
      'from TIP_PROSTOR,PRIJAVA,PREMESTITEV,REZERVACIJA,REZERV_DOLOCILA'
      'where REZERVACIJA.POGODBA_ID<>0 and'
      '      PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      
        '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_' +
        'PROSTORA AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'AND'
      
        '      PRIJAVA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID an' +
        'd'
      '      PRIJAVA.POSTAVKA_ID = REZERV_DOLOCILA.DOLOCILO_ID and'
      '      PREMESTITEV.DAT_KON > :Datum AND'
      '      trunc(PREMESTITEV.DAT_ZAC) <= :DatumDo AND'
      '      PREMESTITEV.VRSTA_STORITVE=3 AND'
      '      PREMESTITEV.STATUS='#39'A'#39' AND'
      '      PREMESTITEV.OBRAT_ID = :Obrat AND'
      '      PREMESTITEV.PRIJAVLJEN='#39'D'#39
      
        'group by REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID, REZERV_DOLOC' +
        'ILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID,'
      '       trunc(PREMESTITEV.DAT_ZAC),PREMESTITEV.DAT_KON'
      ') R, ('
      'SELECT DATUM'
      'FROM DATUM'
      'where DATUM >= :Datum AND'
      '      DATUM <= :DatumDo'
      ') I '
      'WHERE I.DATUM BETWEEN R.DATUM_ZAC AND R.DATUM_KON-1 '
      
        'GROUP BY I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATE' +
        'GORIJA_ID '
      ') '
      
        'group by DATUM, POGODBA_ID, PARTNER_ID, TIP_PROSTOR_ID, KATEGORI' +
        'JA_ID) ZAK,PARTNER '
      'where ZAK.KOLIKO_S>0 '
      '  and ZAK.PARTNER_ID = PARTNER.PARTNER_ID '
      'order by ZAK.TIP_PROSTOR_ID,ZAK.PARTNER_ID,ZAK.DATUM'
      '')
    Left = 1020
    Top = 342
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Danes'
        ParamType = ptInput
      end>
  end
  object sqlRezervacije_kred: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select A.OBRAT_ID,'
      '       A.PARTNER_ID,'
      
        '       SUBSTR(nvl(PARTNER.NAZIV,A.NAZIV_OSEBA),1,40) as NazivPar' +
        'tner,'
      '       A.POGODBA_ID,'
      '       A.REZERVACIJA_ID,'
      '       A.STATUS,'
      '       POGODBA.KON_OSEBA as POGODBA_OPIS,'
      '       A.TIP_GOST_ID, A.NAZIV,'
      '       A.DATUM,'
      '       SUM(A.KOLIKO_S) as KOLIKO_S,'
      '       SUM(A.KOLIKO_Z) as KOLIKO_Z,'
      '       SUM(A.KOLIKO_S)+SUM(A.KOLIKO_Z)/1000 as KOLIKO'
      'from ('
      
        '  SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_ID' +
        ', NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, SUM(KOLIKO_S) KOLIKO_' +
        'S, SUM(KOLIKO_Z) KOLIKO_Z'
      '  FROM ('
      '    select DATUM.DATUM, ZAKUP.OBRAT_ID,'
      
        '           case when TIP_GOST.SUMIRAJ >= 2 then nvl(ZAKUP.PARTNE' +
        'R_ID,0) else 0 end PARTNER_ID,'
      
        '           case when TIP_GOST.SUMIRAJ >= 2 then nvl(ZAKUP.POGODB' +
        'A_ID,0) else 0 end POGODBA_ID,'
      '           0.0 as REZERVACIJA_ID,'
      '           '#39#39' as NAZIV_OSEBA,'
      
        '           case when TIP_GOST.SUMIRAJ >= 3 then '#39'Z'#39' else '#39#39' end ' +
        'as STATUS,'
      
        '           nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_GOS' +
        'T_ID,'
      
        '           decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.' +
        'OPIS) as NAZIV,'
      '           0.0 AS KOLIKO_S,'
      
        '           sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) - ZAKUP.' +
        'OPCIJA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_Z'
      '    from ZAKUP,POGODBA,DATUM,TIP_GOST'
      '    where POGODBA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '          nvl(POGODBA.STATUS,'#39'P'#39') not in ('#39'L'#39','#39'C'#39') and'
      '          ZAKUP.POGODBA_ID = POGODBA.POGODBA_ID and'
      '          ZAKUP.OBRAT_ID between :OdObr AND :DoObr and'
      
        '          DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-' +
        '1 and'
      '          ZAKUP.DATUM_DO >= :DOd and'
      '          ZAKUP.DATUM_OD <= :DDo and'
      '          DATUM.datum >= :DOd and'
      '          DATUM.datum <= :DDo'
      '    group by DATUM.DATUM, ZAKUP.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(ZAKUP.PART' +
        'NER_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(ZAKUP.POGO' +
        'DBA_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 3 then '#39'Z'#39' else '#39#39' en' +
        'd,'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '  union all'
      
        '    SELECT R.DATUM, R.OBRAT_ID, R.PARTNER_ID, R.POGODBA_ID, R.RE' +
        'ZERVACIJA_ID, R.NAZIV_OSEBA, R.STATUS, R.TIP_GOST_ID, R.NAZIV,'
      '           SUM(R.KOLIKO_S) KOLIKO_S,'
      
        '           SUM(case when POGODBA.STATUS in ('#39'K'#39','#39'A'#39') then R.KOLI' +
        'KO_R else 0.0 end)as KOLIKO_Z'
      '    FROM ('
      '      select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERV_DOL' +
        'OCILA.PARTNER_ID,0) else 0 end as PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end as POGODBA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERV_DOLOCILA.REZ' +
        'ERVACIJA_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_O' +
        'SEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>=2 AND nvl(REZERVACIJA.' +
        'POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.STATUS ' +
        'else '#39#39' end as STATUS,'
      
        '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_G' +
        'OST_ID,'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS) as NAZIV,'
      
        '             sum(REZERV_DOLOCILA.KOLIKO_SOB - round (decode(sign' +
        '(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ),'
      
        '                                                                ' +
        ' -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )'
      
        '                                                      / (REZERV_' +
        'DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) ) ) KOLIKO_S,'
      '             sum(case when REZERVACIJA.STATUS <> '#39'I'#39' then'
      
        '                 REZERV_DOLOCILA.KOLIKO_SOB - round (decode(sign' +
        '(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ),'
      
        '                                                                ' +
        ' -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )'
      
        '                                                      / (REZERV_' +
        'DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) )'
      '                 else 0 end) KOLIKO_R'
      '      from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_GOST'
      
        '      where REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+' +
        ') and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      '            REZERVACIJA.STATUS <> '#39'W'#39' and'
      
        '            REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :DoObr a' +
        'nd'
      '            nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 and'
      '            nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 and'
      '            REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '            REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and'
      '            DATUM.datum >= :DOd and'
      '            DATUM.datum <= :DDo'
      '      group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERV_DOL' +
        'OCILA.PARTNER_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERV_DOLOCILA.RE' +
        'ZERVACIJA_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.STATUS' +
        ' else '#39#39' end,'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '    union all'
      '      select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(PRIJAVA.SK' +
        'UPINA_ID,0) else 0 end as PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end as POGODBA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then PRIJAVA.REZERVACIJ' +
        'A_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then nvl(REZERVACIJA.ST' +
        'ATUS,'#39'P'#39') else '#39#39' end as STATUS,'
      
        '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_G' +
        'OST_ID,'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS) as NAZIV,'
      
        '             count(distinct case when DATUM.DATUM - PRIJAVA.DAT_' +
        'ODH <> 0 then PREMESTITEV.PROSTOR_ID else NULL end) as KOLIKO_S,'
      
        '             count(distinct case when (REZERVACIJA.STATUS <> '#39'I'#39 +
        ') AND (DATUM.DATUM - PRIJAVA.DAT_ODH <> 0) then PREMESTITEV.PROS' +
        'TOR_ID else NULL end) as KOLIKO_R'
      '        from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_GOST'
      '       where PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      
        '         and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID' +
        '(+)'
      '         and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '         and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON - 1  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                  and (DATUM.DATUM between   TRUNC (PREMESTITEV.' +
        'DAT_ZAC) + 1'
      '                              and PREMESTITEV.DAT_KON  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON  )  )  )'
      '         and PREMESTITEV.DAT_KON >= :DOd'
      '         and TRUNC (PREMESTITEV.DAT_ZAC) <= :DDo'
      '         and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '         and PREMESTITEV.VRSTA_PROSTORA = 0'
      '         and PREMESTITEV.VRSTA_STORITVE = 3'
      '         and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr'
      '         and DATUM.DATUM >= :DOd'
      '         and DATUM.DATUM <= :DDo'
      '      group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(PRIJAVA.SK' +
        'UPINA_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then PRIJAVA.REZERVACIJ' +
        'A_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then nvl(REZERVACIJA.ST' +
        'ATUS,'#39'P'#39') else '#39#39' end,'
      '             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),'
      
        '             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOS' +
        'T.OPIS)'
      '     ) R, POGODBA'
      '    WHERE R.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      
        '    GROUP BY R.DATUM, R.OBRAT_ID, R.PARTNER_ID, R.POGODBA_ID, R.' +
        'REZERVACIJA_ID, R.NAZIV_OSEBA, R.STATUS, R.TIP_GOST_ID, R.NAZIV'
      '  )'
      
        '  GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      '  union all'
      
        '    SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_' +
        'ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, SUM(KOLIKO_S) KOLIK' +
        'O_S, 0.0 as KOLIKO_Z'
      '    FROM ('
      '      select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERV_DOL' +
        'OCILA.PARTNER_ID,0) else 0 end as PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end as POGODBA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERV_DOLOCILA.RE' +
        'ZERVACIJA_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.STATUS' +
        ' else '#39#39' end as STATUS,'
      '             REZERV_PROSTORI.PROSTOR_ID as TIP_GOST_ID,'
      '             PROSTOR.OPIS_LEGE as NAZIV,'
      '             count(REZERV_PROSTORI.PROSTOR_ID) as  KOLIKO_S'
      
        '      from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_GOST, REZERV_PR' +
        'OSTORI, PROSTOR'
      '      where REZERV_PROSTORI.PROSTOR_ID = PROSTOR.PROSTOR_ID and'
      '            REZERV_DOLOCILA.OBRAT_ID = PROSTOR.OBRAT_ID and'
      
        '            REZERV_PROSTORI.KOLIKO_OSEB > REZERV_PROSTORI.KORIST' +
        'I_OSEB and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_PROSTORI.REZ' +
        'ERVACIJA_ID and'
      
        '            REZERV_DOLOCILA.DOLOCILO_ID = REZERV_PROSTORI.DOLOCI' +
        'LO_ID and'
      
        '            REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+' +
        ') and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      '            REZERVACIJA.STATUS <> '#39'W'#39' and'
      
        '            REZERV_DOLOCILA.OBRAT_ID between :OdObrPP AND :DoObr' +
        'PP and'
      
        '            nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 1 AND 1 = :V' +
        'P and'
      '            nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 and'
      '            REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '            REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and'
      '            DATUM.datum >= :DOd and'
      '            DATUM.datum <= :DDo'
      '      group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERV_DOL' +
        'OCILA.PARTNER_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERV_DOLOCILA.RE' +
        'ZERVACIJA_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.STATUS' +
        ' else '#39#39' end,'
      '             REZERV_PROSTORI.PROSTOR_ID, PROSTOR.OPIS_LEGE'
      '    union all'
      '      select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(PRIJAVA.SK' +
        'UPINA_ID,0) else 0 end as PARTNER_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then PRIJAVA.REZERVACIJ' +
        'A_ID else 0 end as REZERVACIJA_ID,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end as NAZIV_OSEBA,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then nvl(REZERVACIJA.ST' +
        'ATUS,'#39'P'#39') else '#39#39' end as STATUS,'
      '             PREMESTITEV.PROSTOR_ID as TIP_GOST_ID,'
      '             PROSTOR.OPIS_LEGE as NAZIV,'
      
        '             count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH' +
        ', 0, NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S'
      
        '        from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_GOST, PRO' +
        'STOR'
      '       where PREMESTITEV.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '         and PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID'
      '         and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      
        '         and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID' +
        '(+)'
      '         and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '         and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON - 1  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                  and (DATUM.DATUM between   TRUNC (PREMESTITEV.' +
        'DAT_ZAC) + 1'
      '                              and PREMESTITEV.DAT_KON  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON  )  )  )'
      '         and PREMESTITEV.DAT_KON >= :DOd'
      '         and TRUNC (PREMESTITEV.DAT_ZAC) <= :DDo'
      '         and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '         and PREMESTITEV.VRSTA_PROSTORA = 1 AND 1 = :VP'
      '         and PREMESTITEV.VRSTA_STORITVE = 3'
      '         and PREMESTITEV.OBRAT_ID between :OdObrPP AND :DoObrPP'
      '         and DATUM.DATUM >= :DOd'
      '         and DATUM.DATUM <= :DDo'
      '      group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(PRIJAVA.SK' +
        'UPINA_ID,0) else 0 end,'
      
        '             case when TIP_GOST.SUMIRAJ >= 2 then nvl(REZERVACIJ' +
        'A.POGODBA_ID,0) else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then PRIJAVA.REZERVACIJ' +
        'A_ID else 0 end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then REZERVACIJA.NAZIV_' +
        'OSEBA else '#39#39' end,'
      
        '             case when (TIP_GOST.SUMIRAJ>= 2 AND nvl(REZERVACIJA' +
        '.POGODBA_ID,0)=0) OR TIP_GOST.SUMIRAJ>=3 then nvl(REZERVACIJA.ST' +
        'ATUS,'#39'P'#39') else '#39#39' end,'
      '             PREMESTITEV.PROSTOR_ID, PROSTOR.OPIS_LEGE'
      '    )'
      
        '    GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJ' +
        'A_ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV'
      ') A, PARTNER, POGODBA'
      'where'
      '  A.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      '  A.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      'group by A.OBRAT_ID,'
      '       A.PARTNER_ID,'
      '       SUBSTR(nvl(PARTNER.NAZIV,A.NAZIV_OSEBA),1,40),'
      '       A.POGODBA_ID,'
      '       A.REZERVACIJA_ID,'
      '       A.STATUS,'
      '       POGODBA.KON_OSEBA,'
      '       A.TIP_GOST_ID, A.NAZIV,'
      '       A.DATUM'
      'having SUM(A.KOLIKO_S) <> 0 or SUM(A.KOLIKO_Z) <> 0'
      
        'order by A.TIP_GOST_ID, A.OBRAT_ID, A.PARTNER_ID, A.POGODBA_ID, ' +
        'A.REZERVACIJA_ID, A.STATUS desc,'
      '         A.DATUM')
    Left = 96
    Top = 200
    ParamData = <
      item
        Name = 'ODOBR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 111001
      end
      item
        Name = 'DOOBR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 111001
      end
      item
        Name = 'DOD'
        DataType = ftDate
        ParamType = ptInput
        Value = 43020d
      end
      item
        Name = 'DDO'
        DataType = ftDate
        ParamType = ptInput
        Value = 43114d
      end
      item
        Name = 'ODOBRPP'
        DataType = ftInteger
        ParamType = ptInput
        Value = 111001
      end
      item
        Name = 'DOOBRPP'
        DataType = ftInteger
        ParamType = ptInput
        Value = 111001
      end
      item
        Name = 'VP'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end>
    object sqlRezervacije_kredOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
    end
    object sqlRezervacije_kredPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
    end
    object sqlRezervacije_kredNAZIVPARTNER: TStringField
      FieldName = 'NAZIVPARTNER'
      Origin = 'NAZIVPARTNER'
      Size = 40
    end
    object sqlRezervacije_kredPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object sqlRezervacije_kredREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      Origin = 'REZERVACIJA_ID'
    end
    object sqlRezervacije_kredSTATUS: TStringField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Size = 1
    end
    object sqlRezervacije_kredPOGODBA_OPIS: TStringField
      FieldName = 'POGODBA_OPIS'
      Origin = 'POGODBA_OPIS'
      Size = 30
    end
    object sqlRezervacije_kredTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
      Origin = 'TIP_GOST_ID'
    end
    object sqlRezervacije_kredNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 30
    end
    object sqlRezervacije_kredDATUM: TDateTimeField
      FieldName = 'DATUM'
      Origin = 'DATUM'
    end
    object sqlRezervacije_kredKOLIKO_S: TFloatField
      FieldName = 'KOLIKO_S'
      Origin = 'KOLIKO_S'
    end
    object sqlRezervacije_kredKOLIKO_Z: TFloatField
      FieldName = 'KOLIKO_Z'
      Origin = 'KOLIKO_Z'
    end
    object sqlRezervacije_kredKOLIKO: TFloatField
      FieldName = 'KOLIKO'
      Origin = 'KOLIKO'
    end
  end
  object sqlKapaciteta_obrMS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select I.OBRAT_ID,'
      '       I.DATUM,'
      '       I.KAPACITETA,'
      '       I.PROSTO,'
      '       CAST(COUNT(BS.PROSTOR_ID) AS FLOAT) AS Blok,'
      '       0.0 as PONUDBE,'
      '       0.0 as S_OPCIJE'
      'from ('
      'select INVERTI.OBRAT_ID, INVERTI.DATUM,'
      '       sum(INVERTI.KAPACITETA) KAPACITETA,'
      '       sum(INVERTI.KAPACITETA -'
      
        '           ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.Z' +
        'ASEDENO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '            (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INV' +
        'ERTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '            (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.P' +
        'OTRJENO_Z) / INVERTI.KAPACITETA_L)))) AS PROSTO'
      'from INVERTI'
      'where INVERTI.PROSTOR_ID = 0'
      '  and INVERTI.OBRAT_ID between :OdObr and :DoObr'
      '  and INVERTI.DATUM >= :DOd'
      '  and INVERTI.DATUM <= :DDo'
      'group by INVERTI.OBRAT_ID, INVERTI.DATUM'
      ') I  LEFT OUTER JOIN BLOKIRANE_SOBE BS'
      '                ON BS.OBRAT_ID = I.OBRAT_ID'
      '                  AND BS.VRSTA_PROSTORA = 0'
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON-1'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= CAST(RO' +
        'UND(CAST(GETDATE() AS FLOAT),0,1) AS DATETIME)) OR (BS.OBLIKA=1)' +
        ' )'
      'GROUP BY I.OBRAT_ID, I.DATUM, I.KAPACITETA, I.PROSTO')
    Left = 1118
    Top = 212
    ParamData = <
      item
        Name = 'OdObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOd'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DDo'
        DataType = ftDate
        ParamType = ptInput
      end>
  end
  object sqlKapaciteta_katMS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select I.OBRAT_ID,'
      '       I.DATUM,'
      '       sum(I.KAPACITETA) as KAPACITETA,'
      '       sum(I.PROSTO) as PROSTO,'
      '       sum(I.BLOK) AS Blok,'
      '       0.0 as PONUDBE,'
      '       0.0 as S_OPCIJE'
      'from ('
      'select I.OBRAT_ID,'
      '       I.DATUM,'
      '       I.TIP_PROSTOR_ID,'
      '       I.KAPACITETA,'
      '       I.PROSTO,'
      '       CAST(COUNT(BS.PROSTOR_ID) AS FLOAT) AS Blok'
      'from ('
      'select INVERTI.OBRAT_ID, INVERTI.DATUM,'
      '       INVERTI.TIP_PROSTOR_ID,'
      '       sum(INVERTI.KAPACITETA) KAPACITETA,'
      '       sum(INVERTI.KAPACITETA -'
      
        '           ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.Z' +
        'ASEDENO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '            (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INV' +
        'ERTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '            (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.P' +
        'OTRJENO_Z) / INVERTI.KAPACITETA_L)))) AS PROSTO'
      'from INVERTI, TIP_PROSTOR'
      'where (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat)'
      '  and TIP_PROSTOR.VRSTA_PROSTORA = 0'
      '  and INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and INVERTI.PROSTOR_ID = 0'
      '  and INVERTI.OBRAT_ID between :OdObr and :DoObr'
      '  and INVERTI.DATUM >= :DOd'
      '  and INVERTI.DATUM <= :DDo'
      'group by INVERTI.OBRAT_ID, INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID'
      ') I  LEFT OUTER JOIN BLOKIRANE_SOBE BS'
      '                ON BS.OBRAT_ID = I.OBRAT_ID'
      '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID'
      '                  AND BS.VRSTA_PROSTORA = 0'
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON-1'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= CAST(RO' +
        'UND(CAST(GETDATE() AS FLOAT),0,1) AS DATETIME)) OR (BS.OBLIKA=1)' +
        ' )'
      
        'GROUP BY I.OBRAT_ID, I.DATUM, I.TIP_PROSTOR_ID,I.KAPACITETA, I.P' +
        'ROSTO'
      ') I'
      'GROUP BY I.OBRAT_ID, I.DATUM')
    Left = 1122
    Top = 260
    ParamData = <
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOd'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DDo'
        DataType = ftDate
        ParamType = ptInput
      end>
  end
  object sqlZakupInd: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select ZAK.*,coalesce(PARTNER.NAZIV,'#39#39') NAZIV from ('
      
        'select DATUM, PARTNER_ID, TIP_PROSTOR_ID, KATEGORIJA_ID, sum(KOL' +
        'IKO_S) KOLIKO_S from ('
      'select * from ('
      
        'select DATUM.DATUM, ZAKUP.POGODBA_ID, ZAKUP.PARTNER_ID, ZAKUP.TI' +
        'P_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID,'
      
        '       sum(case when DATUM.DATUM - Trunc(SysDate) - ZAKUP.OPCIJA' +
        ' >= 0 then ZAKUP.STEVILO else 0 end) AS KOLIKO_S'
      'from ZAKUP'
      
        '     inner join DATUM on DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ' +
        'ZAKUP.DATUM_DO-1'
      '                     and DATUM.DATUM >= :Datum'
      '                     and DATUM.DATUM <= :DatumDo'
      
        '     inner join TIP_PROSTOR on ZAKUP.TIP_PROSTOR_ID = TIP_PROSTO' +
        'R.TIP_PROSTOR_ID'
      '                           and TIP_PROSTOR.VRSTA_PROSTORA = 0'
      'where (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      '      coalesce(ZAKUP.PROSTOR_ID,0) = 0 and'
      '      ZAKUP.DATUM_DO > :Datum AND'
      '      ZAKUP.DATUM_OD <= :DatumDo AND'
      '      ZAKUP.OBRAT_ID = :Obrat'
      
        'group by ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID,ZAKUP.TIP_PROSTOR_ID,' +
        'TIP_PROSTOR.KATEGORIJA_ID,DATUM.DATUM'
      ') where KOLIKO_S>0'
      'union all'
      
        'SELECT I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGO' +
        'RIJA_ID,SUM(R.KOLIKO_S) KOLIKO_S'
      'FROM ('
      'select POGODBA_ID,PARTNER_ID, TIP_PROSTORA, KATEGORIJA_ID,'
      '       DATUM_ZAC,DATUM_KON,'
      '       -sum(KOLIKO_S) as KOLIKO_S'
      'from ('
      
        'select coalesce(TIP_GOST.POGODBA_ID,REZERVACIJA.POGODBA_ID) POGO' +
        'DBA_ID,'
      
        '       case when coalesce(TIP_GOST.POGODBA_ID,0)<>0 then 0 else ' +
        'coalesce(REZERV_DOLOCILA.PARTNER_ID,0) end PARTNER_ID,'
      '       REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID,'
      '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,'
      
        '       trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KOR' +
        'ISTI_OSEB) *'
      
        '                   REZERV_DOLOCILA.KOLIKO_SOB / case when REZERV' +
        '_DOLOCILA.KOLIKO_OSEB=0 then 1 else REZERV_DOLOCILA.KOLIKO_OSEB ' +
        'end'
      '                  ) as KOLIKO_S'
      'from REZERV_DOLOCILA'
      
        '     inner join REZERVACIJA on REZERV_DOLOCILA.REZERVACIJA_ID = ' +
        'REZERVACIJA.REZERVACIJA_ID'
      
        '     inner join TIP_PROSTOR on REZERV_DOLOCILA.VRSTA_PROSTORA = ' +
        'TIP_PROSTOR.VRSTA_PROSTORA'
      
        '                           and REZERV_DOLOCILA.TIP_PROSTORA = TI' +
        'P_PROSTOR.TIP_PROSTOR_ID'
      
        '     inner join TIP_GOST on REZERV_DOLOCILA.TIP_GOST_ID = TIP_GO' +
        'ST.TIP_GOST_ID'
      'where (REZERVACIJA.POGODBA_ID<>0 OR TIP_GOST.POGODBA_ID<>0)  and'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      '      REZERV_DOLOCILA.DATUM_KON > :Datum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes and'
      '      REZERV_DOLOCILA.OBRAT_ID = :Obrat AND'
      '      coalesce(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39
      
        '      and exists (select null from zakup where ZAKUP.POGODBA_ID=' +
        'REZERVACIJA.POGODBA_ID)'
      ')'
      'where KOLIKO_S>0'
      
        'group by POGODBA_ID,PARTNER_ID,TIP_PROSTORA,KATEGORIJA_ID,DATUM_' +
        'ZAC,DATUM_KON'
      'union all'
      
        'select coalesce(TIP_GOST.POGODBA_ID,PRIJAVA.POGODBA_ID) POGODBA_' +
        'ID,'
      
        '       case when coalesce(TIP_GOST.POGODBA_ID,0)<>0 then 0 else ' +
        'coalesce(PRIJAVA.SKUPINA_ID,0) end PARTNER_ID,'
      '       TIP_PROSTOR.TIP_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID,'
      
        '       trunc(PREMESTITEV.DAT_ZAC) DATUM_ZAC,PREMESTITEV.DAT_KON ' +
        'DATUM_KON,'
      '       -count(distinct PREMESTITEV.PROSTOR_ID) as KOLIKO_S'
      'from PREMESTITEV'
      
        '        inner join PRIJAVA on PREMESTITEV.PRIJAVA_ID = PRIJAVA.P' +
        'RIJAVA_ID'
      
        '        inner join TIP_GOST on PRIJAVA.TIP_GOST_ID = TIP_GOST.TI' +
        'P_GOST_ID'
      
        '        left outer join REZERVACIJA on PRIJAVA.REZERVACIJA_ID = ' +
        'REZERVACIJA.REZERVACIJA_ID'
      
        '        left outer join REZERV_DOLOCILA on PRIJAVA.REZERVACIJA_I' +
        'D = REZERV_DOLOCILA.REZERVACIJA_ID and'
      
        '                                           PRIJAVA.POSTAVKA_ID =' +
        ' REZERV_DOLOCILA.DOLOCILO_ID'
      
        '        left outer join TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_I' +
        'D = coalesce(REZERV_DOLOCILA.TIP_PROSTORA, PREMESTITEV.TIP_PROST' +
        'OR_ID) and'
      
        '                                       TIP_PROSTOR.VRSTA_PROSTOR' +
        'A = 0'
      'where (PRIJAVA.POGODBA_ID<>0 OR TIP_GOST.POGODBA_ID<>0) and'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 AND'
      '      PREMESTITEV.DAT_KON > :Datum AND'
      '      trunc(PREMESTITEV.DAT_ZAC) <= :DatumDo AND'
      '      PREMESTITEV.VRSTA_STORITVE=3 AND'
      '      PREMESTITEV.STATUS='#39'A'#39' AND'
      '      PREMESTITEV.OBRAT_ID = :Obrat AND'
      '      PREMESTITEV.PRIJAVLJEN='#39'D'#39
      
        '      and exists (select null from zakup where ZAKUP.POGODBA_ID=' +
        'REZERVACIJA.POGODBA_ID)'
      'group by coalesce(TIP_GOST.POGODBA_ID,PRIJAVA.POGODBA_ID),'
      
        '         case when coalesce(TIP_GOST.POGODBA_ID,0)<>0 then 0 els' +
        'e coalesce(PRIJAVA.SKUPINA_ID,0) end,'
      '         TIP_PROSTOR.TIP_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID,'
      '         trunc(PREMESTITEV.DAT_ZAC),PREMESTITEV.DAT_KON'
      
        ') R inner join DATUM I on I.DATUM BETWEEN R.DATUM_ZAC AND R.DATU' +
        'M_KON-1'
      '                      and I.DATUM >= :Datum'
      '                      and I.DATUM <= :DatumDo'
      
        'GROUP BY I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATE' +
        'GORIJA_ID'
      ')'
      
        'group by DATUM, POGODBA_ID, PARTNER_ID, TIP_PROSTOR_ID, KATEGORI' +
        'JA_ID)'
      
        'ZAK left outer join PARTNER on ZAK.PARTNER_ID = PARTNER.PARTNER_' +
        'ID'
      'where ZAK.KOLIKO_S>0'
      'order by ZAK.TIP_PROSTOR_ID,ZAK.PARTNER_ID,ZAK.DATUM')
    Left = 762
    Top = 402
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Danes'
        ParamType = ptInput
      end>
  end
  object sqlObratiKapOLD: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select SM.STR_MESTO_ID, SM.NAZIV'
      ' from STR_MESTO SM, STR_MESTO T_SM'
      'where T_SM.TIP_STR_MESTO = SM.TIP_STR_MESTO'
      '  and T_SM.FIRMA = SM.FIRMA'
      '  and T_SM.STR_MESTO_ID = :Obrat'
      'order by case when SM.STR_MESTO_ID=:Obrat then 1 else 0 end,'
      '         SM.STR_MESTO_ID')
    Left = 1100
    Top = 142
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlObratiKap_osn: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with SM as'
      '('
      'select SM.STR_MESTO_ID, SM.NAZIV'
      ' from STR_MESTO SM, STR_MESTO T_SM'
      'where T_SM.TIP_STR_MESTO = SM.TIP_STR_MESTO'
      '  and T_SM.FIRMA = SM.FIRMA'
      '  and T_SM.STR_MESTO_ID = :Obrat'
      ':IzlociStrm'
      ')'
      'select SM.STR_MESTO_ID, SM.NAZIV, SM_OD.SM_OD, SM_DO.SM_DO'
      'from SM'
      '     ,(select min(STR_MESTO_ID) SM_OD from SM) SM_OD'
      '     ,(select max(STR_MESTO_ID) SM_DO from SM) SM_DO'
      'order by case when SM.STR_MESTO_ID=:Obrat then 1 else 0 end,'
      '         SM.STR_MESTO_ID')
    Left = 1020
    Top = 118
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'IZLOCISTRM'
        ParamType = ptInput
      end>
  end
  object sqlHint: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT --INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Naziv_HOT,'
      '       --KATEGORIJA.KATEGORIJA_ID, '
      '       KATEGORIJA.NAZIV as Naziv_KAT,'
      '       INVERTI.TIP_PROSTOR_ID, '
      '       TIP_PROSTOR.NAZIV as Naziv_TIP,'
      '       --INVERTI.DATUM,'
      '       INVERTI.KAPACITETA,'
      '       trunc(INVERTI.KAPACITETA -'
      
        '        ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASE' +
        'DENO_Z) / (INVERTI.KAPACITETA_L))) +'
      
        '         (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERT' +
        'I.REZERVIRANO_Z) / (INVERTI.KAPACITETA_L))) +'
      
        '         (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTR' +
        'JENO_Z) / (INVERTI.KAPACITETA_L)))))'
      '        - nvl(BLOK.KOLIKO_S,0)'
      '        - nvl(PONUD.KOLIKO_PONUDB,0)'
      '        - nvl(PONUD.KOLIKO_S_OPCIJ,0)'
      '        AS Prosto,'
      '        F.SOB - F.F_SOB Nerazporejeno'
      'FROM INVERTI'
      '     LEFT OUTER JOIN ('
      '                    select BS.OBRAT_ID,'
      '                           DATUM.DATUM,'
      '                           BS.TIP_PROSTOR_ID,'
      '                           COUNT(BS.PROSTOR_ID) KOLIKO_S'
      '                    from DATUM, BLOKIRANE_SOBE BS'
      '                    where BS.VRSTA_PROSTORA = 0'
      '                      and BS.OBRAT_ID between :ObrOd and :ObrDo'
      '                      and BS.DATUM_KON >= :DatOd'
      '                      and BS.DATUM_ZAC <= :DatDo'
      
        '                      and ((BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUN' +
        'C(SYSDATE)) OR (BS.OBLIKA=1))'
      
        '                      and DATUM.DATUM between BS.DATUM_ZAC AND B' +
        'S.DATUM_KON-1'
      '                      and DATUM.DATUM between :DatOd AND :DatDo'
      '                      and 1 = :CheckBlok'
      
        '                    group by BS.OBRAT_ID, DATUM.DATUM, BS.TIP_PR' +
        'OSTOR_ID'
      '                      ) BLOK on BLOK.OBRAT_ID = INVERTI.OBRAT_ID'
      '                            AND BLOK.DATUM = INVERTI.DATUM'
      
        '                            AND BLOK.TIP_PROSTOR_ID = INVERTI.TI' +
        'P_PROSTOR_ID'
      '     LEFT OUTER JOIN ('
      '                    select RD.OBRAT_ID,'
      '                           DATUM.DATUM,'
      '                           RD.TIP_PROSTORA as TIP_PROSTOR_ID,'
      
        '                           sum(case when R.STATUS = '#39'U'#39' and 1 = ' +
        ':CheckPonud then'
      '                               RD.KOLIKO_SOB'
      
        '                               - round (case when RD.KORISTI_OSE' +
        'B > RD.KOLIKO_OSEB then RD.KOLIKO_OSEB else RD.KORISTI_OSEB end'
      
        '                                        / (RD.KOLIKO_OSEB / RD.K' +
        'OLIKO_SOB)'
      '                                       )'
      '                               else 0 end) KOLIKO_PONUDB,'
      
        '                           sum(case when R.STATUS = '#39'V'#39' and 1 = ' +
        ':CheckS_opcija then'
      '                               RD.KOLIKO_SOB'
      
        '                               - round (case when RD.KORISTI_OSE' +
        'B > RD.KOLIKO_OSEB then RD.KOLIKO_OSEB else RD.KORISTI_OSEB end'
      
        '                                        / (RD.KOLIKO_OSEB / RD.K' +
        'OLIKO_SOB)'
      '                                       )'
      '                               else 0 end) KOLIKO_S_OPCIJ'
      '                    from DATUM,'
      '                         REZERV_DOLOCILA RD'
      
        '                         inner join REZERVACIJA R on R.REZERVACI' +
        'JA_ID = RD.REZERVACIJA_ID'
      
        '                                                 and R.STATUS in' +
        ' ('#39'U'#39','#39'V'#39')'
      '                    where coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      '                      and RD.VRSTA_PROSTORA = 0'
      '                      and RD.OBRAT_ID between :ObrOd and :ObrDo'
      '                      and RD.DATUM_KON >= :DatOd'
      '                      and RD.DATUM_ZAC <= :DatDo'
      '                      and RD.DATUM_ZAC >= TRUNC(SYSDATE)'
      
        '                      and DATUM.DATUM between RD.DATUM_ZAC AND R' +
        'D.DATUM_KON-1'
      '                      and DATUM.DATUM between :DatOd and :DatDo'
      
        '                    group by RD.OBRAT_ID, DATUM.DATUM, RD.TIP_PR' +
        'OSTORA'
      '                    ) PONUD on PONUD.OBRAT_ID = INVERTI.OBRAT_ID'
      '                           AND PONUD.DATUM = INVERTI.DATUM'
      
        '                           AND PONUD.TIP_PROSTOR_ID = INVERTI.TI' +
        'P_PROSTOR_ID'
      
        '     INNER JOIN TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = INVE' +
        'RTI.TIP_PROSTOR_ID'
      '                           AND TIP_PROSTOR.VRSTA_PROSTORA = 0'
      
        '     INNER JOIN KATEGORIJA on KATEGORIJA.KATEGORIJA_ID = TIP_PRO' +
        'STOR.KATEGORIJA_ID'
      
        '     INNER JOIN STR_MESTO on STR_MESTO.STR_MESTO_ID = INVERTI.OB' +
        'RAT_ID'
      '     left outer join ('
      
        '                select TIP_PROSTOR_ID, sum(KOLIKO_SOB) sob, sum(' +
        'KOLIKO_OSEB) oseb, sum(FIZICNIH_SOB) f_sob'
      '                from ('
      '                select REZERV_DOLOCILA.OBRAT_ID,'
      
        '                       REZERV_DOLOCILA.REZERVACIJA_ID Rezervacij' +
        'a, REZERV_DOLOCILA.DOLOCILO_ID Dolocilo, '
      
        '                                   decode(REZERVACIJA.STATUS,'#39'N'#39 +
        ','#39'Nepot'#39','#39'P'#39','#39'Pot'#39','#39'A'#39','#39'Pog'#39','#39'R'#39','#39'Avans'#39','#39'T'#39','#39'V teku'#39','#39'I'#39','#39'Info'#39 +
        ','
      
        '                                                             '#39'O'#39 +
        ','#39'Opcija'#39','#39'U'#39','#39'Ponud'#39','#39'V'#39','#39'S_opcija'#39','#39'W'#39','#39'N_ponud'#39','#39'X'#39','#39'X_povp'#39','
      
        '                                                             '#39'L'#39 +
        ','#39'Waiting'#39','#39'Y'#39','#39'X_opcija'#39','#39'Z'#39','#39'NAPOT'#39',REZERVACIJA.STATUS) as STA' +
        'TUS, '
      '                                   REZERV_DOLOCILA.NAZIV_OSEBA,'
      
        '                                   REZERV_DOLOCILA.DATUM_ZAC, RE' +
        'ZERV_DOLOCILA.DATUM_KON, '
      
        '                                   REZERV_DOLOCILA.TIP_PROSTORA ' +
        'as TIP_PROSTOR_ID,'
      
        '                                   TIP_PROSTOR.NAZIV TIP_PROSTOR' +
        'A,'
      
        '                                   REZERV_DOLOCILA.KOLIKO_SOB, R' +
        'EZERV_DOLOCILA.KOLIKO_OSEB, nvl(S.SOB,0) as FIZICNIH_SOB '
      '                            from REZERV_DOLOCILA '
      
        '                                 inner join REZERVACIJA on REZER' +
        'VACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID'
      
        '                                                       and REZER' +
        'VACIJA.STATUS not in ('#39'W'#39','#39'X'#39','#39'L'#39','#39'Y'#39')'
      
        '                                 inner join TIP_PROSTOR on TIP_P' +
        'ROSTOR.TIP_PROSTOR_ID = REZERV_DOLOCILA.TIP_PROSTORA'
      
        '                                                       and TIP_P' +
        'ROSTOR.VRSTA_PROSTORA = 0 '
      
        '                                 left outer join (select REZERVA' +
        'CIJA_ID, DOLOCILO_ID, count(PROSTOR_ID) as SOB '
      
        '                                                    from REZERV_' +
        'PROSTORI '
      
        '                                                  group by REZER' +
        'VACIJA_ID, DOLOCILO_ID) S on S.REZERVACIJA_ID = REZERV_DOLOCILA.' +
        'REZERVACIJA_ID'
      
        '                                                                ' +
        '                         and S.DOLOCILO_ID = REZERV_DOLOCILA.DOL' +
        'OCILO_ID  '
      
        '                            where REZERV_DOLOCILA.KOLIKO_SOB <> ' +
        'coalesce(S.SOB,0) '
      
        '                              and coalesce(REZERV_DOLOCILA.STATU' +
        'S,'#39' '#39') <> '#39'S'#39
      
        '                              and REZERV_DOLOCILA.OBRAT_ID betwe' +
        'en :ObrOd and :ObrDo'
      
        '                              and REZERV_DOLOCILA.DATUM_ZAC >= T' +
        'RUNC(SYSDATE)'
      
        '                              and REZERV_DOLOCILA.DATUM_KON > :D' +
        'atOd'
      
        '                              and REZERV_DOLOCILA.DATUM_ZAC <= :' +
        'DatDo'
      
        '                              and REZERV_DOLOCILA.KORISTI_OSEB <' +
        ' REZERV_DOLOCILA.KOLIKO_OSEB'
      '                ) R'
      
        '                group by TIP_PROSTOR_ID) F on F.TIP_PROSTOR_ID =' +
        ' INVERTI.TIP_PROSTOR_ID'
      'WHERE INVERTI.PROSTOR_ID = 0 AND'
      '      INVERTI.DATUM between :DatOd AND :DatDO AND'
      '      INVERTI.OBRAT_ID between :ObrOd AND :ObrDo'
      
        '--ORDER BY INVERTI.DATUM, INVERTI.OBRAT_ID, TIP_PROSTOR.KATEGORI' +
        'JA_ID, INVERTI.TIP_PROSTOR_ID, INVERTI.DATUM'
      'order by TIP_PROSTOR.SORT_ID')
    Left = 156
    Top = 428
    ParamData = <
      item
        Name = 'OBROD'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OBRDO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATOD'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATDO'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHECKBLOK'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHECKPONUD'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHECKS_OPCIJA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end>
    object sqlHintNAZIV_KAT: TStringField
      FieldName = 'NAZIV_KAT'
      Origin = 'NAZIV_KAT'
      Size = 30
    end
    object sqlHintTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      Origin = 'TIP_PROSTOR_ID'
      Required = True
    end
    object sqlHintNAZIV_TIP: TStringField
      FieldName = 'NAZIV_TIP'
      Origin = 'NAZIV_TIP'
      Required = True
      Size = 30
    end
    object sqlHintKAPACITETA: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KAPACITETA'
      Origin = 'KAPACITETA'
    end
    object sqlHintPROSTO: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PROSTO'
      Origin = 'PROSTO'
    end
    object sqlHintNERAZPOREJENO: TFloatField
      Alignment = taLeftJustify
      FieldName = 'NERAZPOREJENO'
      Origin = 'NERAZPOREJENO'
    end
  end
  object dsHint: TDataSource
    DataSet = sqlHint
    Left = 158
    Top = 480
  end
  object sqlHint_mssql: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT --INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Naziv_HOT,'
      '       --KATEGORIJA.KATEGORIJA_ID,'
      '       KATEGORIJA.NAZIV as Naziv_KAT,'
      '       INVERTI.TIP_PROSTOR_ID,'
      '       TIP_PROSTOR.NAZIV as Naziv_TIP,'
      '       --INVERTI.DATUM,'
      '       INVERTI.KAPACITETA,'
      '       Round(INVERTI.KAPACITETA -'
      
        '        ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASE' +
        'DENO_Z) / (INVERTI.KAPACITETA_L))) +'
      
        '         (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERT' +
        'I.REZERVIRANO_Z) / (INVERTI.KAPACITETA_L))) +'
      
        '         (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTR' +
        'JENO_Z) / (INVERTI.KAPACITETA_L)))),0,1)'
      '        - IsNull(BLOK.KOLIKO_S,0)'
      '        - IsNull(PONUD.KOLIKO_PONUDB,0)'
      '        - IsNull(PONUD.KOLIKO_S_OPCIJ,0)'
      '        AS Prosto,'
      '        F.SOB - F.F_SOB Nerazporejeno'
      'FROM INVERTI'
      '     LEFT OUTER JOIN ('
      '                    select BS.OBRAT_ID,'
      '                           DATUM.DATUM,'
      '                           BS.TIP_PROSTOR_ID,'
      '                           COUNT(BS.PROSTOR_ID) KOLIKO_S'
      '                    from DATUM, BLOKIRANE_SOBE BS'
      '                    where BS.VRSTA_PROSTORA = 0'
      '                      and BS.OBRAT_ID between :ObrOd and :ObrDo'
      '                      and BS.DATUM_KON >= :DatOd'
      '                      and BS.DATUM_ZAC <= :DatDo'
      
        '                      and ((BS.OBLIKA=0 AND BS.DATUM_ZAC >= CAST' +
        '(ROUND(CAST(GETDATE() AS FLOAT),0,1) AS DATETIME)) OR (BS.OBLIKA' +
        '=1))'
      
        '                      and DATUM.DATUM between BS.DATUM_ZAC AND B' +
        'S.DATUM_KON-1'
      '                      and DATUM.DATUM between :DatOd AND :DatDo'
      '                      and 1 = :CheckBlok'
      
        '                    group by BS.OBRAT_ID, DATUM.DATUM, BS.TIP_PR' +
        'OSTOR_ID'
      '                      ) BLOK on BLOK.OBRAT_ID = INVERTI.OBRAT_ID'
      '                            AND BLOK.DATUM = INVERTI.DATUM'
      
        '                            AND BLOK.TIP_PROSTOR_ID = INVERTI.TI' +
        'P_PROSTOR_ID'
      '     LEFT OUTER JOIN ('
      '                    select RD.OBRAT_ID,'
      '                           DATUM.DATUM,'
      '                           RD.TIP_PROSTORA as TIP_PROSTOR_ID,'
      
        '                           sum(case when R.STATUS = '#39'U'#39' and 1 = ' +
        ':CheckPonud then'
      '                               RD.KOLIKO_SOB'
      
        '                               - round (case when RD.KORISTI_OSE' +
        'B > RD.KOLIKO_OSEB then RD.KOLIKO_OSEB else RD.KORISTI_OSEB end'
      
        '                                        / (RD.KOLIKO_OSEB / RD.K' +
        'OLIKO_SOB)'
      '                                       ,0,1)'
      '                               else 0 end) KOLIKO_PONUDB,'
      
        '                           sum(case when R.STATUS = '#39'V'#39' and 1 = ' +
        ':CheckS_opcija then'
      '                               RD.KOLIKO_SOB'
      
        '                               - round (case when RD.KORISTI_OSE' +
        'B > RD.KOLIKO_OSEB then RD.KOLIKO_OSEB else RD.KORISTI_OSEB end'
      
        '                                        / (RD.KOLIKO_OSEB / RD.K' +
        'OLIKO_SOB)'
      '                                       ,0,1)'
      '                               else 0 end) KOLIKO_S_OPCIJ'
      '                    from DATUM,'
      '                         REZERV_DOLOCILA RD'
      
        '                         inner join REZERVACIJA R on R.REZERVACI' +
        'JA_ID = RD.REZERVACIJA_ID'
      
        '                                                 and R.STATUS in' +
        ' ('#39'U'#39','#39'V'#39')'
      '                    where coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      '                      and RD.VRSTA_PROSTORA = 0'
      '                      and RD.OBRAT_ID between :ObrOd and :ObrDo'
      '                      and RD.DATUM_KON >= :DatOd'
      '                      and RD.DATUM_ZAC <= :DatDo'
      
        '                      and RD.DATUM_ZAC >= CAST(ROUND(CAST(GETDAT' +
        'E() AS FLOAT),0,1) AS DATETIME)'
      
        '                      and DATUM.DATUM between RD.DATUM_ZAC AND R' +
        'D.DATUM_KON-1'
      '                      and DATUM.DATUM between :DatOd and :DatDo'
      
        '                    group by RD.OBRAT_ID, DATUM.DATUM, RD.TIP_PR' +
        'OSTORA'
      '                    ) PONUD on PONUD.OBRAT_ID = INVERTI.OBRAT_ID'
      '                           AND PONUD.DATUM = INVERTI.DATUM'
      
        '                           AND PONUD.TIP_PROSTOR_ID = INVERTI.TI' +
        'P_PROSTOR_ID'
      
        '     INNER JOIN TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = INVE' +
        'RTI.TIP_PROSTOR_ID'
      '                           AND TIP_PROSTOR.VRSTA_PROSTORA = 0'
      
        '     INNER JOIN KATEGORIJA on KATEGORIJA.KATEGORIJA_ID = TIP_PRO' +
        'STOR.KATEGORIJA_ID'
      
        '     INNER JOIN STR_MESTO on STR_MESTO.STR_MESTO_ID = INVERTI.OB' +
        'RAT_ID'
      '     left outer join ('
      
        '                select TIP_PROSTOR_ID, sum(KOLIKO_SOB) sob, sum(' +
        'KOLIKO_OSEB) oseb, sum(FIZICNIH_SOB) f_sob'
      '                from ('
      '                select REZERV_DOLOCILA.OBRAT_ID,'
      
        '                       REZERV_DOLOCILA.REZERVACIJA_ID Rezervacij' +
        'a, REZERV_DOLOCILA.DOLOCILO_ID Dolocilo,'
      '                                   REZERV_DOLOCILA.NAZIV_OSEBA,'
      
        '                                   REZERV_DOLOCILA.DATUM_ZAC, RE' +
        'ZERV_DOLOCILA.DATUM_KON,'
      
        '                                   REZERV_DOLOCILA.TIP_PROSTORA ' +
        'as TIP_PROSTOR_ID,'
      
        '                                   TIP_PROSTOR.NAZIV TIP_PROSTOR' +
        'A,'
      
        '                                   REZERV_DOLOCILA.KOLIKO_SOB, R' +
        'EZERV_DOLOCILA.KOLIKO_OSEB, coalesce(S.SOB,0) as FIZICNIH_SOB'
      '                            from REZERV_DOLOCILA'
      
        '                                 inner join REZERVACIJA on REZER' +
        'VACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID'
      
        '                                                       and REZER' +
        'VACIJA.STATUS not in ('#39'W'#39','#39'X'#39','#39'L'#39','#39'Y'#39')'
      
        '                                 inner join TIP_PROSTOR on TIP_P' +
        'ROSTOR.TIP_PROSTOR_ID = REZERV_DOLOCILA.TIP_PROSTORA'
      
        '                                                       and TIP_P' +
        'ROSTOR.VRSTA_PROSTORA = 0'
      
        '                                 left outer join (select REZERVA' +
        'CIJA_ID, DOLOCILO_ID, count(PROSTOR_ID) as SOB'
      
        '                                                    from REZERV_' +
        'PROSTORI'
      
        '                                                  group by REZER' +
        'VACIJA_ID, DOLOCILO_ID) S on S.REZERVACIJA_ID = REZERV_DOLOCILA.' +
        'REZERVACIJA_ID'
      
        '                                                                ' +
        '                         and S.DOLOCILO_ID = REZERV_DOLOCILA.DOL' +
        'OCILO_ID'
      
        '                            where REZERV_DOLOCILA.KOLIKO_SOB <> ' +
        'coalesce(S.SOB,0)'
      
        '                              and coalesce(REZERV_DOLOCILA.STATU' +
        'S,'#39' '#39') <> '#39'S'#39
      
        '                              and REZERV_DOLOCILA.OBRAT_ID betwe' +
        'en :ObrOd and :ObrDo'
      
        '                              and REZERV_DOLOCILA.DATUM_ZAC >= C' +
        'AST(ROUND(CAST(GETDATE() AS FLOAT),0,1) AS DATETIME)'
      
        '                              and REZERV_DOLOCILA.DATUM_KON > :D' +
        'atOd'
      
        '                              and REZERV_DOLOCILA.DATUM_ZAC <= :' +
        'DatDo'
      
        '                              and REZERV_DOLOCILA.KORISTI_OSEB <' +
        ' REZERV_DOLOCILA.KOLIKO_OSEB'
      '                ) R'
      
        '                group by TIP_PROSTOR_ID) F on F.TIP_PROSTOR_ID =' +
        ' INVERTI.TIP_PROSTOR_ID'
      'WHERE INVERTI.PROSTOR_ID = 0 AND'
      '      INVERTI.DATUM between :DatOd AND :DatDO AND'
      '      INVERTI.OBRAT_ID between :ObrOd AND :ObrDo'
      
        '--ORDER BY INVERTI.DATUM, INVERTI.OBRAT_ID, TIP_PROSTOR.KATEGORI' +
        'JA_ID, INVERTI.TIP_PROSTOR_ID, INVERTI.DATUM'
      'order by TIP_PROSTOR.SORT_ID')
    Left = 228
    Top = 428
    ParamData = <
      item
        Name = 'OBROD'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OBRDO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATOD'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATDO'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHECKBLOK'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHECKPONUD'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHECKS_OPCIJA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end>
    object StringField11: TStringField
      FieldName = 'NAZIV_KAT'
      Origin = 'NAZIV_KAT'
      Size = 30
    end
    object FloatField17: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      Origin = 'TIP_PROSTOR_ID'
      Required = True
    end
    object StringField12: TStringField
      FieldName = 'NAZIV_TIP'
      Origin = 'NAZIV_TIP'
      Required = True
      Size = 30
    end
    object FloatField18: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KAPACITETA'
      Origin = 'KAPACITETA'
    end
    object FloatField19: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PROSTO'
      Origin = 'PROSTO'
    end
    object FloatField20: TFloatField
      Alignment = taLeftJustify
      FieldName = 'NERAZPOREJENO'
      Origin = 'NERAZPOREJENO'
    end
  end
  object sqlNeuporab_multi: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PS.PROSTOR_ID,'
      '       PS.DATUM_OD as DATUM_ZAC,'
      '       PS.DATUM_DO as DATUM_KON,'
      '       Trim('#39'Neuporabna: '#39'||PS.RAZLOG) as NAZIV_OSEBA'
      'from PROSTOR_STANJE PS'
      
        '     join PROSTOR P on P.VRSTA_PROSTORA=PS.VRSTA_PROSTORA and P.' +
        'PROSTOR_ID=PS.PROSTOR_ID and P.OBRAT_ID=PS.OBRAT_ID'
      
        '     join TIP_PROSTOR TP on TP.TIP_PROSTOR_ID=P.TIP_PROSTOR_ID a' +
        'nd TP.VRSTA_PROSTORA=P.VRSTA_PROSTORA and TP.VRSTA_PROSTORA=PS.V' +
        'RSTA_PROSTORA'
      'where (TP.KATEGORIJA_ID = :Kat OR 0 = :Kat)'
      '  and PS.VRSTA_PROSTORA = 0'
      '  and PS.OBRAT_ID = :Obrat'
      '  and PS.STATUS = 3'
      '  and PS.DATUM_DO > :Datum'
      'order by PS.PROSTOR_ID')
    Left = 776
    Top = 210
    ParamData = <
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end>
    object FloatField21: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object DateTimeField7: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object DateTimeField8: TDateTimeField
      FieldName = 'DATUM_KON'
    end
    object StringField13: TStringField
      FieldName = 'NAZIV_OSEBA'
      Size = 10
    end
  end
end
