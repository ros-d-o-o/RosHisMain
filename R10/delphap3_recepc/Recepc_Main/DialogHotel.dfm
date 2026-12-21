object dlgHotel: TdlgHotel
  Left = 126
  Top = 246
  Caption = 'Preglednica prostorov'
  ClientHeight = 721
  ClientWidth = 1109
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  Position = poScreenCenter
  WindowState = wsMaximized
  OnActivate = FormActivate
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 72
    Width = 1109
    Height = 649
    Align = alClient
    TabOrder = 0
    object mreza: TStringGrid
      Left = 0
      Top = 0
      Width = 1105
      Height = 566
      Align = alClient
      Color = 14079702
      ColCount = 2
      Ctl3D = True
      DefaultColWidth = 50
      DefaultRowHeight = 35
      DefaultDrawing = False
      DrawingStyle = gdsClassic
      FixedColor = 14079702
      RowCount = 1
      FixedRows = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      GridLineWidth = 2
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
      ParentCtl3D = False
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 0
      OnClick = mrezaClick
      OnDblClick = mrezaDblClick
      OnDrawCell = mrezaDrawCell
      OnKeyDown = mrezaKeyDown
      OnKeyPress = mrezaKeyPress
      OnMouseDown = mrezaMouseDown
      OnMouseMove = mrezaMouseMove
      OnSelectCell = mrezaSelectCell
      ColWidths = (
        50
        50)
      RowHeights = (
        35)
    end
    object pnlButtons: TPanel
      Left = 0
      Top = 566
      Width = 1105
      Height = 61
      Align = alBottom
      TabOrder = 1
      DesignSize = (
        1105
        61)
      object Label9: TLabel
        Left = 640
        Top = 8
        Width = 154
        Height = 16
        Caption = 'F2 - podatki o gostih v sobi'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label10: TLabel
        Left = 640
        Top = 30
        Width = 142
        Height = 16
        Caption = 'F3 - podatki o rezervaciji'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Panel4: TPanel
        Left = 1
        Top = 1
        Width = 386
        Height = 59
        Align = alLeft
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Label2: TLabel
          Left = 6
          Top = 1
          Width = 90
          Height = 18
          AutoSize = False
          Caption = ' Zasedena soba'
          Color = 2959347
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
          StyleElements = []
        end
        object Label3: TLabel
          Left = 6
          Top = 20
          Width = 90
          Height = 18
          AutoSize = False
          Caption = ' Prosta soba'
          Color = 42496
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
          StyleElements = []
        end
        object Label4: TLabel
          Left = 6
          Top = 39
          Width = 90
          Height = 18
          AutoSize = False
          Caption = ' Neo'#269'i'#353#269'ena soba'
          Color = 7864319
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
          StyleElements = []
        end
        object Label5: TLabel
          Left = 133
          Top = 39
          Width = 90
          Height = 18
          AutoSize = False
          Caption = ' Rezervirana soba'
          Color = clTeal
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
          StyleElements = []
        end
        object Label7: TLabel
          Left = 133
          Top = 20
          Width = 90
          Height = 18
          AutoSize = False
          Caption = ' Odhodi + rezerv.'
          Color = 12219903
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
          StyleElements = []
        end
        object Label8: TLabel
          Left = 260
          Top = 1
          Width = 90
          Height = 18
          AutoSize = False
          Caption = ' Blokirana soba'
          Color = clOlive
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
          StyleElements = []
        end
        object Label11: TLabel
          Left = 260
          Top = 20
          Width = 90
          Height = 18
          AutoSize = False
          Caption = ' Neuporabna'
          Color = clGray
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
          StyleElements = []
        end
        object Label12: TLabel
          Left = 98
          Top = 1
          Width = 22
          Height = 13
          Caption = '111'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          StyleElements = []
        end
        object Label13: TLabel
          Left = 98
          Top = 21
          Width = 22
          Height = 13
          Caption = '111'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          StyleElements = []
        end
        object Label14: TLabel
          Left = 98
          Top = 44
          Width = 22
          Height = 13
          Caption = '111'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          StyleElements = []
        end
        object Label15: TLabel
          Left = 225
          Top = 21
          Width = 22
          Height = 13
          Caption = '111'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          StyleElements = []
        end
        object Label16: TLabel
          Left = 225
          Top = 39
          Width = 22
          Height = 13
          Caption = '111'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          StyleElements = []
        end
        object Label17: TLabel
          Left = 355
          Top = 3
          Width = 22
          Height = 13
          Caption = '111'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          StyleElements = []
        end
        object Label18: TLabel
          Left = 355
          Top = 21
          Width = 22
          Height = 13
          Caption = '111'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          StyleElements = []
        end
        object Label19: TLabel
          Left = 133
          Top = 1
          Width = 90
          Height = 18
          AutoSize = False
          Caption = ' V odhodu !  '
          Color = 2959347
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsItalic, fsUnderline]
          ParentColor = False
          ParentFont = False
          Transparent = False
          StyleElements = []
        end
        object Label20: TLabel
          Left = 225
          Top = 1
          Width = 22
          Height = 13
          Caption = '111'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          StyleElements = []
        end
        object Label22: TLabel
          Left = 260
          Top = 39
          Width = 90
          Height = 18
          AutoSize = False
          Caption = ' Zakupljena soba'
          Color = 16744448
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
          StyleElements = []
        end
        object Label23: TLabel
          Left = 355
          Top = 40
          Width = 22
          Height = 13
          Caption = '111'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          StyleElements = []
        end
      end
      object Panel5: TPanel
        Left = 387
        Top = 1
        Width = 229
        Height = 59
        Align = alLeft
        TabOrder = 1
        object Label1: TLabel
          Left = 6
          Top = 3
          Width = 29
          Height = 16
          Caption = 'Soba'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object cbOdhod: TCheckBox
          Left = 90
          Top = 26
          Width = 127
          Height = 17
          Alignment = taLeftJustify
          Caption = 'Dodatni podatki'
          Checked = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          State = cbChecked
          TabOrder = 0
          OnClick = cbOdhodClick
        end
        object oknosobe: TEdit
          Left = 6
          Top = 20
          Width = 68
          Height = 21
          Enabled = False
          TabOrder = 1
        end
        object cbHint: TCheckBox
          Left = 90
          Top = 3
          Width = 127
          Height = 17
          Alignment = taLeftJustify
          Caption = 'Dodatni opisi sob'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          OnClick = cbHintClick
        end
      end
      object BitBtn1: TBitBtn
        Left = 1020
        Top = 30
        Width = 75
        Height = 25
        Anchors = [akRight, akBottom]
        Caption = 'Zapri'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 4
        Images = frmStylesRcp.IkoneRcp
        Kind = bkClose
        Margin = 5
        NumGlyphs = 2
        ParentFont = False
        Spacing = 6
        TabOrder = 2
      end
      object btnOk: TBitBtn
        Left = 939
        Top = 30
        Width = 75
        Height = 25
        Anchors = [akRight, akBottom]
        Caption = 'Potrdi'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000C0E0A1500000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000031362652909E6FF32D32234C000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000003136265292A272F997A776FF92A272F92B3022490000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000003136265292A272F997A776FF97A776FF97A776FF93A173F82B2F
          2148000000000000000000000000000000000000000000000000000000000000
          00003136265392A272F997A776FF909F70F54951397B93A173F897A776FF93A1
          73F82B2F21480000000000000000000000000000000000000000000000000506
          0409839165DD97A776FF909F70F5262A1E40000000002B2F214893A173F897A7
          76FF93A173F82B30224900000000000000000000000000000000000000000000
          000015171023808D64D8262A1E400000000000000000000000002B2F214893A1
          73F897A776FF93A173F82B302249000000000000000000000000000000000000
          0000000000000202010300000000000000000000000000000000000000002B2F
          214893A173F897A776FF93A173F82B3022490000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00002B2F214893A173F897A776FF93A173F82B30224900000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000002B2F214893A173F897A776FF76825BC701010001000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000002B2F214874825CC60B0C081200000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000010100010000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Margin = 5
        ModalResult = 1
        ParentFont = False
        Spacing = 10
        TabOrder = 3
        Visible = False
      end
      object btnCancel: TBitBtn
        Left = 1020
        Top = 30
        Width = 75
        Height = 25
        Anchors = [akRight, akBottom]
        Cancel = True
        Caption = 'Prekli'#269'i'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          200000000000000400000000000000000000000000000000000000000000131C
          3C471E2B5F700000000000000000000000000000000000000000000000000000
          00000000000000000000000000001F2D6375131C3C4700000000131C3C474260
          CFF64463D8FF1F2D617300000000000000000000000000000000000000000000
          00000000000000000000202E65774463D8FF4260D0F7131C3C472130687B4463
          D8FF4463D8FF4463D8FF1F2D6173000000000000000000000000000000000000
          000000000000202E65774463D8FF4463D8FF4463D8FF212F677A000000002231
          6C7F4463D8FF4463D8FF4463D8FF1F2D61730000000000000000000000000000
          0000202E65774463D8FF4463D8FF4463D8FF22316B7E00000000000000000000
          000022316C7F4463D8FF4463D8FF4463D8FF1F2D61730000000000000000202E
          65774463D8FF4463D8FF4463D8FF22316B7E0000000000000000000000000000
          00000000000022316C7F4463D8FF4463D8FF4463D8FF1F2D6173202E65774463
          D8FF4463D8FF4463D8FF22316B7E000000000000000000000000000000000000
          0000000000000000000022316C7F4463D8FF4463D8FF4463D8FF4463D8FF4463
          D8FF4463D8FF22316B7E00000000000000000000000000000000000000000000
          000000000000000000000000000022316C7F4463D8FF4463D8FF4463D8FF4463
          D8FF22316B7E0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000202E65774463D8FF4463D8FF4463D8FF4463
          D8FF1F2D62740000000000000000000000000000000000000000000000000000
          00000000000000000000202E65774463D8FF4463D8FF4463D8FF4463D8FF4463
          D8FF4463D8FF1F2D627400000000000000000000000000000000000000000000
          000000000000202E65774463D8FF4463D8FF4463D8FF22316B7E22316C7F4463
          D8FF4463D8FF4463D8FF1F2D6274000000000000000000000000000000000000
          0000202E65774463D8FF4463D8FF4463D8FF21316A7D00000000000000002231
          6C7F4463D8FF4463D8FF4463D8FF1F2D6274000000000000000000000000202E
          65774463D8FF4463D8FF4463D8FF21316A7D0000000000000000000000000000
          000022316C7F4463D8FF4463D8FF4463D8FF1F2D6274000000001F2D63754463
          D8FF4463D8FF4463D8FF21316A7D000000000000000000000000000000000000
          00000000000022316C7F4463D8FF4463D8FF4463D8FF1E2C6172151E414D4161
          D3F94463D8FF21316A7D00000000000000000000000000000000000000000000
          0000000000000000000022316C7F4463D8FF4161D3F9151E424E00000000151E
          414D212F677A0000000000000000000000000000000000000000000000000000
          00000000000000000000000000002130687B151E414D00000000}
        Margin = 5
        ModalResult = 2
        ParentFont = False
        Spacing = 10
        TabOrder = 4
        Visible = False
      end
    end
    object StatusBar: TStatusBar
      Left = 0
      Top = 627
      Width = 1105
      Height = 18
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
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 0
    Width = 1109
    Height = 72
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object gpmain: TGridPanel
      Left = 1
      Top = 1
      Width = 1107
      Height = 70
      Align = alClient
      ColumnCollection = <
        item
          Value = 3.597893877724407000
        end
        item
          Value = 3.580507912340379000
        end
        item
          Value = 3.563213231893230000
        end
        item
          Value = 3.545989824471104000
        end
        item
          Value = 3.528816715971224000
        end
        item
          Value = 3.511671925773770000
        end
        item
          Value = 3.494532420607610000
        end
        item
          Value = 3.477374066537600000
        end
        item
          Value = 3.460171579000495000
        end
        item
          Value = 3.442898470813762000
        end
        item
          Value = 3.425526998078813000
        end
        item
          Value = 3.408028103897149000
        end
        item
          Value = 3.390371359814949000
        end
        item
          Value = 3.372524904908452000
        end
        item
          Value = 3.354455382419104000
        end
        item
          Value = 3.336127873844316000
        end
        item
          Value = 3.317505830385838000
        end
        item
          Value = 3.298551001654345000
        end
        item
          Value = 3.279223361524970000
        end
        item
          Value = 3.259481031034634000
        end
        item
          Value = 3.239280198207906000
        end
        item
          Value = 3.218575034694005000
        end
        item
          Value = 3.197317609093177000
        end
        item
          Value = 3.175457796846112000
        end
        item
          Value = 3.152943186555477000
        end
        item
          Value = 3.129718982603737000
        end
        item
          Value = 3.105727903926415000
        end
        item
          Value = 3.080910078794774000
        end
        item
          Value = 3.055202935456481000
        end
        item
          Value = 3.000000401125749000
        end>
      ControlCollection = <
        item
          Column = 0
          ColumnSpan = 5
          Control = cbObrat
          Row = 0
        end
        item
          Column = 5
          Control = Label21
          Row = 0
        end
        item
          Column = 6
          ColumnSpan = 4
          Control = cbKategorija
          Row = 0
        end
        item
          Column = 10
          Control = btnRefresh
          Row = 0
        end
        item
          Column = 11
          Control = cbPosebni
          Row = 0
        end
        item
          Column = 15
          Control = cbOznaka
          Row = 0
        end
        item
          Column = 18
          Control = btnStatuSobe
          Row = 0
        end
        item
          Column = 19
          Control = btnCistiSobe
          Row = 0
        end
        item
          Column = 20
          Control = btnSobeRajoni
          Row = 0
        end
        item
          Column = 21
          ColumnSpan = 2
          Control = btnMetra
          Row = 0
        end
        item
          Column = 23
          ColumnSpan = 2
          Control = btnKonica
          Row = 0
        end
        item
          Column = 25
          ColumnSpan = 2
          Control = btnBon
          Row = 0
        end
        item
          Column = 29
          Control = BtnFacility
          Row = 0
        end
        item
          Column = 29
          Control = BtnFacilityAll
          Row = 1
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
          Control = btnVsebinaGosta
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
          Control = btnBlok
          Row = 1
        end
        item
          Column = 21
          Control = btnBlokSeznam
          Row = 1
        end
        item
          Column = 22
          Control = btnSoba_Tel
          Row = 1
        end
        item
          Column = 23
          Control = btnMailPayTv
          Row = 1
        end
        item
          Column = 24
          Control = btnRefreshPayTV
          Row = 1
        end
        item
          Column = 25
          Control = btnCNS
          Row = 1
        end
        item
          Column = 26
          Control = btnBujenje
          Row = 1
        end
        item
          Column = 12
          ColumnSpan = 3
          Control = lblprikazprostori
          Row = 0
        end
        item
          Column = 16
          ColumnSpan = 2
          Control = lblprikazSob
          Row = 0
        end
        item
          Column = 27
          ColumnSpan = 2
          Control = btnAjpes
          Row = 0
        end
        item
          Column = 27
          ColumnSpan = 2
          Control = btnTB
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
      object cbObrat: TComboBox
        AlignWithMargins = True
        Left = 4
        Top = 6
        Width = 191
        Height = 24
        Margins.Top = 5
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
      object Label21: TLabel
        AlignWithMargins = True
        Left = 201
        Top = 7
        Width = 33
        Height = 25
        Margins.Top = 6
        Align = alClient
        Caption = 'Kateg.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ExplicitWidth = 36
        ExplicitHeight = 16
      end
      object cbKategorija: TComboBox
        AlignWithMargins = True
        Left = 240
        Top = 6
        Width = 147
        Height = 24
        Margins.Top = 5
        Align = alClient
        Style = csDropDownList
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnChange = cbKategorijaChange
      end
      object btnRefresh: TSpeedButton
        AlignWithMargins = True
        Left = 393
        Top = 4
        Width = 32
        Height = 28
        Hint = 'Osve'#382'i pregled zasedenosti po tipih prostorov'
        Align = alClient
        ImageIndex = 22
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRefreshClick
        ExplicitLeft = 460
        ExplicitTop = 7
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object cbPosebni: TCheckBox
        AlignWithMargins = True
        Left = 438
        Top = 6
        Width = 25
        Height = 26
        Margins.Left = 10
        Margins.Top = 5
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = cbPosebniClick
      end
      object cbOznaka: TCheckBox
        AlignWithMargins = True
        Left = 587
        Top = 6
        Width = 24
        Height = 26
        Margins.Left = 10
        Margins.Top = 5
        Align = alClient
        Checked = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        State = cbChecked
        TabOrder = 3
        OnClick = cbPosebniClick
      end
      object btnStatuSobe: TSpeedButton
        AlignWithMargins = True
        Left = 690
        Top = 4
        Width = 31
        Height = 28
        Hint = 'Sprememba statusa sobe'
        Align = alClient
        ImageIndex = 415
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnStatuSobeClick
        ExplicitLeft = 797
        ExplicitTop = 7
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnCistiSobe: TSpeedButton
        AlignWithMargins = True
        Left = 727
        Top = 4
        Width = 30
        Height = 28
        Hint = 'Postavitev vseh neo'#269'i'#353#269'enih sob v proste'
        Align = alClient
        ImageIndex = 416
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCistiSobeClick
        ExplicitLeft = 838
        ExplicitTop = 7
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnSobeRajoni: TSpeedButton
        AlignWithMargins = True
        Left = 763
        Top = 4
        Width = 29
        Height = 28
        Hint = 'Razvrstitev sob med rajone'
        Align = alClient
        ImageIndex = 419
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSobeRajoniClick
        ExplicitLeft = 878
        ExplicitTop = 7
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnMetra: TSpeedButton
        AlignWithMargins = True
        Left = 798
        Top = 4
        Width = 65
        Height = 28
        Align = alClient
        Caption = 'Metra'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000000000000000000000000000000000009D8E84A24B14
          A05728A05627A05627A05627A05627A05627A05627A05627A05627A05627A056
          27A157289E4D1BAA7757AF9582CF590FCA6423C86322C96525CB6525CA6422CA
          6422CA6422CA6422CA6422C76121CB6828CA6423D05D16A06B49B0998BC65F1F
          C36A32E37C3CD25C17BA571AC46B32C46A32C46A32C36931C36931F18643BA43
          00C26831C76427A87557AF9889CB601ED27235662D0A9A8F84E0976AC16227C5
          6A31C56A31C66A31D370343C1100E4E1DDC5682DC25713A87759AE998ADB6821
          79401EA35B2DD35304D8A484CF8A5DBC591BBC591BCB70376E3A19C06A35BE3F
          00E0B597D3804DA16843BA9E8C883C0E7C4220D66D2BCE8E63CD885BCB6628EB
          9C67EB9C67B13F00C36E3B5E3016E47D3CBA5B20EBBEA1A77656B99D8D90410F
          914F25C55916EBD0C0D05B13B45E28602B0A602B0AFFEEE2B73900CC6F34512B
          15D66E2CD5895AB89D8EB79C8D994413985228C45816F1D5C294420E6F3B1CE2
          7633E27633BD4F08EBD3C3D46A283D1F0CDB6E2DD2814DB89F8EB79C8D994413
          985228C45816F1D5C294420E6F3B1CE27633E27633BD4F08EBD3C3D46A283D1F
          0CDB6E2DD2814DB89F8EB89D8C934211995227CA6729CA865C7F3C14D86E2EA6
          6033A66033B55B24DB7432B8886CBF6731C26023DB966AAE8A71B29B8BC55D1C
          592E16EB7F3DB65517C66123DA986ED48D60D48D606F3615A3521FDF7938C55B
          19CC8254E0A27BA16842AF9889CF621FD17035100907F67322DAA686CF865AC4
          6325C46325D07034512E178A3603DC8C59DEAD90C15612A77555AF9889C75E1D
          C36A32FF8430817E7CD67C43BC5818C46A31C46A31C46931EE7A32AD7C5CCD9B
          79B84702C96425A87556B29B8CC76021C36B34BB6835D3631EBD6128C46D36C3
          6B34C36B34C46B34BF6934CD6829BF5A1AC5703BC76427A87658998071D44D00
          CB570DCC570CCB570ECC570ECC560CCC560CCC560CCC560CCC570CCB570DCC58
          0ECB560DD14F00A66439EDD9CCA48D7EB09A8DAF998CAF998CAF998CAF998CAF
          998CAF998CAF998CAF998CAF998CAF998CAF9A8CAE9584ACA4A1}
        ParentFont = False
        Visible = False
        OnClick = btnMetraClick
        ExplicitLeft = 918
        ExplicitTop = 7
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnKonica: TSpeedButton
        AlignWithMargins = True
        Left = 869
        Top = 4
        Width = 64
        Height = 28
        Hint = 'Podatki kartice'
        Align = alClient
        Caption = 'Kartica'
        ImageIndex = 294
        Images = frmStylesRcp.IkoneRcp
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        NumGlyphs = 2
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnKonicaClick
        ExplicitLeft = 958
        ExplicitTop = 7
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnBon: TSpeedButton
        AlignWithMargins = True
        Left = 939
        Top = 4
        Width = 63
        Height = 28
        Align = alClient
        Caption = 'Info BON'
        ImageIndex = 342
        Images = frmStylesRcp.IkoneRcp
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Visible = False
        OnClick = btnBonClick
        ExplicitLeft = 998
        ExplicitTop = 7
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object BtnFacility: TSpeedButton
        AlignWithMargins = True
        Left = 1076
        Top = 4
        Width = 27
        Height = 28
        Hint = 'Refresh Facility - izbrani hotel'
        Align = alClient
        Glyph.Data = {
          9E050000424D9E05000000000000360400002800000012000000120000000100
          08000000000068010000C30E0000C30E00000001000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
          A6000020400000206000002080000020A0000020C0000020E000004000000040
          20000040400000406000004080000040A0000040C0000040E000006000000060
          20000060400000606000006080000060A0000060C0000060E000008000000080
          20000080400000806000008080000080A0000080C0000080E00000A0000000A0
          200000A0400000A0600000A0800000A0A00000A0C00000A0E00000C0000000C0
          200000C0400000C0600000C0800000C0A00000C0C00000C0E00000E0000000E0
          200000E0400000E0600000E0800000E0A00000E0C00000E0E000400000004000
          20004000400040006000400080004000A0004000C0004000E000402000004020
          20004020400040206000402080004020A0004020C0004020E000404000004040
          20004040400040406000404080004040A0004040C0004040E000406000004060
          20004060400040606000406080004060A0004060C0004060E000408000004080
          20004080400040806000408080004080A0004080C0004080E00040A0000040A0
          200040A0400040A0600040A0800040A0A00040A0C00040A0E00040C0000040C0
          200040C0400040C0600040C0800040C0A00040C0C00040C0E00040E0000040E0
          200040E0400040E0600040E0800040E0A00040E0C00040E0E000800000008000
          20008000400080006000800080008000A0008000C0008000E000802000008020
          20008020400080206000802080008020A0008020C0008020E000804000008040
          20008040400080406000804080008040A0008040C0008040E000806000008060
          20008060400080606000806080008060A0008060C0008060E000808000008080
          20008080400080806000808080008080A0008080C0008080E00080A0000080A0
          200080A0400080A0600080A0800080A0A00080A0C00080A0E00080C0000080C0
          200080C0400080C0600080C0800080C0A00080C0C00080C0E00080E0000080E0
          200080E0400080E0600080E0800080E0A00080E0C00080E0E000C0000000C000
          2000C0004000C0006000C0008000C000A000C000C000C000E000C0200000C020
          2000C0204000C0206000C0208000C020A000C020C000C020E000C0400000C040
          2000C0404000C0406000C0408000C040A000C040C000C040E000C0600000C060
          2000C0604000C0606000C0608000C060A000C060C000C060E000C0800000C080
          2000C0804000C0806000C0808000C080A000C080C000C080E000C0A00000C0A0
          2000C0A04000C0A06000C0A08000C0A0A000C0A0C000C0A0E000C0C00000C0C0
          2000C0C04000C0C06000C0C08000C0C0A000F0FBFF00A4A0A000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFF6FFFF099B
          AB9BEDFFFFFFFFEFFFFFFFFF0000F6FFFFFFEE92929A9BFFFFFFFFFF92FFFFFF
          0000FFFFFFFFF5929A92ABFFFFFFFFF69A92FFFF0000FFFFFFFFEE9092909BFF
          FFFFFFFF929292FF0000FF07FF07FF070807FFEFFFEFFFF6F50709EF00009392
          9290EFFFFFFFFFF5AEF5AE07FFFFFFFF0000AB9A9A92FFFFFFF6FFB6F5AEB507
          FFF6FFFF00009B9A9392EFFFFFFFFFF5AEF5AE08FFFFFFFF0000AB9BAA9AFFFF
          FFFFFFAEF5AEF5EFFFFFFFFF000007F507F5EFB5AEB5EEFFFFFFFFFFF7F3EDF5
          0000F5B3F3AB08AE07AE07FFFFF6FFF6F3F7F3F50000EDF3F7B307F5AEF5AEFF
          FFFFFFFFABF3F7F50000F5ABF3ABFFAEF5F707FFFFFFFFF6B3ABF3B50000F609
          07FFEF07AE07EFFFF609F6FFAEF5EE070000FFFFFFFFFFAEF5AE07B5F3ABF3B5
          9A929A9B0000FFFFFFFFEFB5AEB5B6F3F7F3F7F5939A93AB0000FFF6FFFFFFAE
          F5AE07B5F3ABF3079A9A9A9D0000F6FFFFFFEFF7EEEDEFF5F7F5EDF59B9A9BAB
          0000}
        ParentShowHint = False
        ShowHint = True
        OnClick = BtnFacilityClick
        ExplicitLeft = 1155
        ExplicitTop = 7
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object BtnFacilityAll: TSpeedButton
        AlignWithMargins = True
        Left = 1076
        Top = 38
        Width = 27
        Height = 28
        Hint = 'Refresh Facility - vsi hoteli'
        Align = alClient
        Glyph.Data = {
          9E050000424D9E05000000000000360400002800000012000000120000000100
          08000000000068010000C30E0000C30E00000001000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
          A6000020400000206000002080000020A0000020C0000020E000004000000040
          20000040400000406000004080000040A0000040C0000040E000006000000060
          20000060400000606000006080000060A0000060C0000060E000008000000080
          20000080400000806000008080000080A0000080C0000080E00000A0000000A0
          200000A0400000A0600000A0800000A0A00000A0C00000A0E00000C0000000C0
          200000C0400000C0600000C0800000C0A00000C0C00000C0E00000E0000000E0
          200000E0400000E0600000E0800000E0A00000E0C00000E0E000400000004000
          20004000400040006000400080004000A0004000C0004000E000402000004020
          20004020400040206000402080004020A0004020C0004020E000404000004040
          20004040400040406000404080004040A0004040C0004040E000406000004060
          20004060400040606000406080004060A0004060C0004060E000408000004080
          20004080400040806000408080004080A0004080C0004080E00040A0000040A0
          200040A0400040A0600040A0800040A0A00040A0C00040A0E00040C0000040C0
          200040C0400040C0600040C0800040C0A00040C0C00040C0E00040E0000040E0
          200040E0400040E0600040E0800040E0A00040E0C00040E0E000800000008000
          20008000400080006000800080008000A0008000C0008000E000802000008020
          20008020400080206000802080008020A0008020C0008020E000804000008040
          20008040400080406000804080008040A0008040C0008040E000806000008060
          20008060400080606000806080008060A0008060C0008060E000808000008080
          20008080400080806000808080008080A0008080C0008080E00080A0000080A0
          200080A0400080A0600080A0800080A0A00080A0C00080A0E00080C0000080C0
          200080C0400080C0600080C0800080C0A00080C0C00080C0E00080E0000080E0
          200080E0400080E0600080E0800080E0A00080E0C00080E0E000C0000000C000
          2000C0004000C0006000C0008000C000A000C000C000C000E000C0200000C020
          2000C0204000C0206000C0208000C020A000C020C000C020E000C0400000C040
          2000C0404000C0406000C0408000C040A000C040C000C040E000C0600000C060
          2000C0604000C0606000C0608000C060A000C060C000C060E000C0800000C080
          2000C0804000C0806000C0808000C080A000C080C000C080E000C0A00000C0A0
          2000C0A04000C0A06000C0A08000C0A0A000C0A0C000C0A0E000C0C00000C0C0
          2000C0C04000C0C06000C0C08000C0C0A000F0FBFF00A4A0A000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFF6FFFF099B
          ABF607AF1F5F675F1FA707000000F6FFFFFFEE929207671F1FAFFFB71F1F6749
          0000FFFFFFFFF5929A071F1F1FAFFFB71F1F1FF70000FFFFFFFFEE9092B72727
          27B7FFB71F1F1FAF0000FF07FF07FF07086F08F6F6F6FFF6F6F6F6A700009392
          9290EFFFFFAF6F6F6FB7FF07676767AF0000AB9A9A92FFFFFFB7272727B7F6B7
          1F1F1FB700009B9A9392EFFFFF082F2727B7F6B7271F1F070000AB9BAA9AFFFF
          FFF6B72F276FB7AF2727AF00000007F507F5EFB5AEF6F6B76F27272767B70800
          0000F5B3F3AB08AE0700000000080808000000000000EDF3F7B307F5AEF5AEFF
          FFFFFFFFABF3F7F50000F5ABF3ABFFAEF5F707FFFFFFFFF6B3ABF3B50000F609
          07FFEF07AE07EFFFF609F6FFAEF5EE070000FFFFFFFFFFAEF5AE07B5F3ABF3B5
          9A929A9B0000FFFFFFFFEFB5AEB5B6F3F7F3F7F5939A93AB0000FFF6FFFFFFAE
          F5AE07B5F3ABF3079A9A9A9D0000F6FFFFFFEFF7EEEDEFF5F7F5EDF59B9A9BAB
          0000}
        ParentShowHint = False
        ShowHint = True
        OnClick = BtnFacilityAllClick
        ExplicitLeft = 1216
        ExplicitTop = 37
        ExplicitWidth = 32
      end
      object btnNovi: TSpeedButton
        AlignWithMargins = True
        Left = 4
        Top = 38
        Width = 34
        Height = 28
        Hint = 'Prijava novega gosta'
        Align = alClient
        ImageIndex = 371
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNoviClick
        ExplicitLeft = 13
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnPrij_rez: TSpeedButton
        AlignWithMargins = True
        Left = 44
        Top = 38
        Width = 33
        Height = 28
        Hint = 'Prijava gostov preko rezervacije'
        Align = alClient
        ImageIndex = 405
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnPrij_rezClick
        ExplicitLeft = 61
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnPremesti: TSpeedButton
        AlignWithMargins = True
        Left = 83
        Top = 38
        Width = 34
        Height = 28
        Hint = 'Premestitev gosta'
        Align = alClient
        ImageIndex = 406
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnPremestiClick
        ExplicitLeft = 108
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnDodatne: TSpeedButton
        AlignWithMargins = True
        Left = 123
        Top = 38
        Width = 33
        Height = 28
        Hint = 'Dodatne storitve gosta'
        Align = alClient
        ImageIndex = 17
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDodatneClick
        ExplicitLeft = 155
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnObroki: TSpeedButton
        AlignWithMargins = True
        Left = 162
        Top = 38
        Width = 33
        Height = 28
        Hint = 'Dodatni in storno obroki gosta'
        Align = alClient
        ImageIndex = 375
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnObrokiClick
        ExplicitLeft = 201
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnOdjava: TSpeedButton
        AlignWithMargins = True
        Left = 201
        Top = 38
        Width = 33
        Height = 28
        Hint = 'Odjava gostov iz sobe'
        Align = alClient
        ImageIndex = 407
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnOdjavaClick
        ExplicitLeft = 247
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnProsti: TSpeedButton
        AlignWithMargins = True
        Left = 240
        Top = 38
        Width = 32
        Height = 28
        Hint = 'Prosti ra'#269'un po sobi (dodatne storitve)'
        Align = alClient
        ImageIndex = 392
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnProstiClick
        ExplicitLeft = 293
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnOdjavaModul: TSpeedButton
        AlignWithMargins = True
        Left = 278
        Top = 38
        Width = 31
        Height = 28
        Hint = 'Vhod v modul odjava gosta'
        Margins.Right = 5
        Align = alClient
        ImageIndex = 408
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnOdjavaModulClick
        ExplicitTop = 39
        ExplicitWidth = 33
      end
      object btnZasedenost: TSpeedButton
        AlignWithMargins = True
        Left = 319
        Top = 38
        Width = 30
        Height = 28
        Hint = 'Pregled zasedenosti po tipih prostorov'
        Margins.Left = 5
        Align = alClient
        ImageIndex = 82
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnZasedenostClick
        ExplicitLeft = 385
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnGibanje: TSpeedButton
        AlignWithMargins = True
        Left = 355
        Top = 38
        Width = 32
        Height = 28
        Hint = 'Gibanje zasedenosti kapacitet'
        Align = alClient
        ImageIndex = 98
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnGibanjeClick
        ExplicitLeft = 430
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnProsteSobe: TSpeedButton
        AlignWithMargins = True
        Left = 393
        Top = 38
        Width = 32
        Height = 28
        Hint = 'Seznam prostih sob - menkoran'
        Align = alClient
        ImageIndex = 409
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnProsteSobeClick
        ExplicitLeft = 475
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnSeznamG: TSpeedButton
        AlignWithMargins = True
        Left = 431
        Top = 38
        Width = 32
        Height = 28
        Hint = 'Seznam gostov v hotelu'
        Align = alClient
        ImageIndex = 410
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSeznamGClick
        ExplicitLeft = 519
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnOdhodSaldo: TSpeedButton
        AlignWithMargins = True
        Left = 469
        Top = 38
        Width = 31
        Height = 28
        Hint = 'Saldo gostov v odhodu'
        Align = alClient
        ImageIndex = 411
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnOdhodSaldoClick
        ExplicitLeft = 563
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnPrispeli: TSpeedButton
        AlignWithMargins = True
        Left = 506
        Top = 38
        Width = 31
        Height = 28
        Hint = 'Seznam prispelih gostov'
        Align = alClient
        ImageIndex = 412
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnPrispeliClick
        ExplicitLeft = 607
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnSeznamRez: TSpeedButton
        AlignWithMargins = True
        Left = 543
        Top = 38
        Width = 31
        Height = 28
        Hint = 'Seznam prihodov preko rezervacij'
        Align = alClient
        ImageIndex = 413
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSeznamRezClick
        ExplicitLeft = 651
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnVsebinaGosta: TSpeedButton
        AlignWithMargins = True
        Left = 580
        Top = 38
        Width = 31
        Height = 28
        Hint = 'Zgodovina gosta'
        Align = alClient
        ImageIndex = 385
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnVsebinaGostaClick
        ExplicitLeft = 694
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnLista_KK: TSpeedButton
        AlignWithMargins = True
        Left = 617
        Top = 38
        Width = 29
        Height = 28
        Hint = 'Seznam gostov s podano KK'
        Margins.Right = 5
        Align = alClient
        ImageIndex = 369
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnLista_KKClick
        ExplicitLeft = 737
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnNovaRez: TSpeedButton
        AlignWithMargins = True
        Left = 654
        Top = 38
        Width = 30
        Height = 28
        Hint = 'Nova rezervacija'
        Align = alClient
        ImageIndex = 2
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNovaRezClick
        ExplicitLeft = 780
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnNovaHitra: TSpeedButton
        AlignWithMargins = True
        Left = 690
        Top = 38
        Width = 31
        Height = 28
        Hint = 'Hitra rezervacija'
        Align = alClient
        ImageIndex = 1
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNovaHitraClick
        ExplicitLeft = 822
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnListaRez: TSpeedButton
        AlignWithMargins = True
        Left = 727
        Top = 38
        Width = 30
        Height = 28
        Hint = 'Seznam rezervacij'
        Align = alClient
        ImageIndex = 70
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnListaRezClick
        ExplicitLeft = 864
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnBlok: TSpeedButton
        AlignWithMargins = True
        Left = 763
        Top = 38
        Width = 29
        Height = 28
        Hint = 'Vpis nove sobe blokiranja brez rezervacij'
        Align = alClient
        ImageIndex = 414
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnBlokClick
        ExplicitLeft = 906
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnBlokSeznam: TSpeedButton
        AlignWithMargins = True
        Left = 798
        Top = 38
        Width = 30
        Height = 28
        Hint = 'Blokiranje sob brez rezervacij'
        Align = alClient
        ImageIndex = 414
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnBlokSeznamClick
        ExplicitLeft = 948
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnSoba_Tel: TSpeedButton
        AlignWithMargins = True
        Left = 834
        Top = 38
        Width = 29
        Height = 28
        Hint = 'Dodatne telefonske '#353'tevilke v sobi'
        Align = alClient
        ImageIndex = 399
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSoba_TelClick
        ExplicitLeft = 989
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnMailPayTv: TSpeedButton
        AlignWithMargins = True
        Left = 869
        Top = 38
        Width = 29
        Height = 28
        Hint = 'Sporo'#269'ilo za vse sobe v Pay TV '
        Align = alClient
        ImageIndex = 382
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnMailPayTvClick
        ExplicitLeft = 1030
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnRefreshPayTV: TSpeedButton
        AlignWithMargins = True
        Left = 904
        Top = 38
        Width = 29
        Height = 28
        Hint = 'Refresh PayTV'
        Align = alClient
        ImageIndex = 417
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRefreshPayTVClick
        ExplicitLeft = 1071
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnCNS: TSpeedButton
        AlignWithMargins = True
        Left = 939
        Top = 38
        Width = 29
        Height = 28
        Hint = 'Refresh CNS'
        Align = alClient
        ImageIndex = 418
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCNSClick
        ExplicitLeft = 1111
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnBujenje: TSpeedButton
        AlignWithMargins = True
        Left = 974
        Top = 38
        Width = 28
        Height = 28
        Hint = 'Bujenje'
        Align = alClient
        ImageIndex = 327
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnBujenjeClick
        ExplicitLeft = 1151
        ExplicitTop = 41
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object lblprikazprostori: TLabel
        AlignWithMargins = True
        Left = 469
        Top = 2
        Width = 105
        Height = 30
        Margins.Top = 1
        Align = alClient
        Caption = 'Prikaz posebnih prostorov'
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        WordWrap = True
        ExplicitWidth = 93
        ExplicitHeight = 32
      end
      object lblprikazSob: TLabel
        AlignWithMargins = True
        Left = 617
        Top = 2
        Width = 67
        Height = 30
        Margins.Top = 1
        Align = alClient
        Caption = 'Prikaz oznak sob'
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        WordWrap = True
        ExplicitWidth = 57
        ExplicitHeight = 32
      end
      object btnAjpes: TSpeedButton
        AlignWithMargins = True
        Left = 1008
        Top = 4
        Width = 62
        Height = 28
        Hint = 'Seznam napak pri po'#353'iljanju knjige gostov na Ajpes-eTurizem'
        Align = alClient
        Caption = 'Ajpes'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Glyph.Data = {
          76060000424D7606000000000000360000002800000014000000140000000100
          2000000000004006000000000000000000000000000000000000F2F2F2FFF2F2
          F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2
          F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF1F1
          F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2
          F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2
          F2FFF2F2F2FFF2F2F2FFF2F2F2FFF1F1F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2
          F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2
          F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF1F1
          F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF3F3F3FFF3F3
          F3FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F3F4FFF2F3F4FFF2F3
          F4FFF2F2F2FFF2F2F2FFF2F2F2FFF1F1F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2
          F2FFF2F2F2FFF3F3F3FFEBEBEBFFEBEAEBFFF0F1F1FFF2F2F2FFF2F2F2FFF2F2
          F2FFF2F2F3FFF0EEEAFFF0EEEAFFF0EDE9FFF1F0EFFFF2F2F2FFF2F2F2FFF1F1
          F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2F2FFF2F2F2FFFCFCFCFFC7C6C7FF8583
          85FFE0DFDFFFF2F2F2FFF2F2F2FFF3F5F8FFEAE0D0FFCE9E51FFCB9540FFD4AA
          6AFFEFE9E1FFF2F3F4FFF2F2F2FFF1F1F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2
          F2FFF7F7F7FFBEBCBEFFBDBCBDFF4D494BFFC7C3BDFFF0F1F5FFF6FBFFFFF7FD
          FFFFD9B783FFB76D00FFB76B00FFD4AD6EFFF4F6FAFFF2F2F2FFF2F2F2FFF1F1
          F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2F2FFF7F7F7FFBABABAFFC9C8C9FF5955
          56FFEBECEEFFD7BE98FFD3AD70FFD4AE6FFFC28420FFB86E00FFBD7607FFE9DA
          C6FFF3F6F9FFF2F2F2FFF2F2F2FFF1F1F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2
          F2FFF2F2F2FFFFFFFFFF8C8B8CFF5C5959FFF5FAFFFFCC953DFFB36200FFB76A
          00FFB97000FFB76C00FFD0A35AFFF7FFFFFFF2F2F2FFF2F2F2FFF2F2F2FFF1F1
          F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2F2FFF2F2F2FFF6F6F6FFCECECEFF7F7C
          7AFFF2F6FAFFD3A865FFC38520FFBD780BFFBA7100FFB56700FFE8DCCAFFF3F5
          F9FFF2F2F2FFF2F2F2FFF2F2F2FFF1F1F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2
          F2FFF2F2F2FFF2F2F2FFF2F2F2FFE7E6E5FFF1F2F3FFEDE7DEFFE5D1B3FFBC76
          07FFB86E00FFC48422FFF5FCFFFFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF1F1
          F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF3F4
          F4FFF2F2F2FFF6FCFFFFDAB884FFB76B00FFB56600FFDBB986FFF5F9FFFFF2F2
          F2FFF2F2F2FFF2F2F2FFF2F2F2FFF1F1F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2
          F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F3FFF6FBFFFFBC7602FFB86C
          00FFC48826FFEFEDEAFFF2F4F5FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF1F1
          F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2
          F2FFF4F7FCFFE0C7A0FFB56600FFB86D00FFD5AF72FFF2F3F4FFF2F2F3FFF2F2
          F2FFF2F2F2FFF2F2F2FFF2F2F2FFF1F1F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2
          F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF6FBFFFFCC9948FFB76A00FFC07E
          16FFE6D5BCFFF3F5F9FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF1F1
          F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2
          F2FFF4F7FCFFE1C9A1FFB05D00FFCA9642FFF1F0EDFFF2F3F4FFF2F2F2FFF2F2
          F2FFF2F2F2FFF2F2F2FFF2F2F2FFF1F1F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2
          F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF7FFFFFFD0A054FFE2CC
          A8FFF4F8FEFFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF1F1
          F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2
          F2FFF2F2F2FFF2F3F4FFEEE9E1FFF0ECE7FFF2F2F3FFF2F2F2FFF2F2F2FFF2F2
          F2FFF2F2F2FFF2F2F2FFF2F2F2FFF1F1F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2
          F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F3F4FFF2F2
          F3FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF1F1
          F1FFFAFAFAFFFFFFFFFFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2
          F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2
          F2FFF2F2F2FFF2F2F2FFF2F2F2FFF1F1F1FFFAFAFAFFFFFFFFFF}
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnAjpesClick
        ExplicitLeft = 1174
        ExplicitWidth = 51
      end
      object btnTB: TSpeedButton
        AlignWithMargins = True
        Left = 1008
        Top = 38
        Width = 62
        Height = 28
        Hint = 'Prosti vstop na parkiri'#353#269'e'
        Align = alClient
        Caption = 'Palisada'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000009A5B
          14ABE4871EFEE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE588
          1EFFE5881EFFE5881EFFE5881EFFE4871EFE9A5B14AB0000000000000000E487
          1EFEE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE588
          1EFFE5881EFFE5881EFFE5881EFFE5881EFFE4871EFE0000000000000000E588
          1EFFE5881EFFE5881EFFEFBF89FFFAFAFAFFEFBF89FFE5881EFFE5881EFFE588
          1EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFF0000000000000000E588
          1EFFE5881EFFE5881EFFF0C18CFFFAFAFAFFF0C18CFFE5881EFFE5881EFFE588
          1EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFF0000000000000000E588
          1EFFE5881EFFE5881EFFF0C18CFFFAFAFAFFF0C18CFFE5881EFFE5881EFFE588
          1EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFF0000000000000000E588
          1EFFE5881EFFE5881EFFF0C18CFFFAFAFAFFF0C18CFFE5881EFFE5881EFFE588
          1EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFF0000000000000000E588
          1EFFE5881EFFE5881EFFF0C18CFFFAFAFAFFFAFAFAFFFAFAFAFFFAF9F8FFF6E4
          D0FFEAA454FFE5881EFFE5881EFFE5881EFFE5881EFF0000000000000000E588
          1EFFE5881EFFE5881EFFF0C18CFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFA
          FAFFF9F5F1FFE79638FFE5881EFFE5881EFFE5881EFF0000000000000000E588
          1EFFE5881EFFE5881EFFF0C18CFFFAFAFAFFF0C18CFFE5881EFFE58B23FFF4D7
          B7FFFAFAFAFFEEBA7FFFE5881EFFE5881EFFE5881EFF0000000000000000E588
          1EFFE5881EFFE5881EFFF0C18CFFFAFAFAFFF0C18CFFE5881EFFE58B23FFF4D7
          B7FFFAFAFAFFEEBA7EFFE5881EFFE5881EFFE5881EFF0000000000000000E588
          1EFFE5881EFFE5881EFFF0C18CFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFA
          FAFFF9F4EEFFE79435FFE5881EFFE5881EFFE5881EFF0000000000000000E588
          1EFFE5881EFFE5881EFFEFBF89FFFAFAFAFFFAFAFAFFFAFAFAFFFAF9F8FFF6E2
          CDFFEAA14FFFE5881EFFE5881EFFE5881EFFE5881EFF0000000000000000E487
          1EFEE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE588
          1EFFE5881EFFE5881EFFE5881EFFE5881EFFE4871EFE00000000000000009A5B
          14ABE4871EFEE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE588
          1EFFE5881EFFE5881EFFE5881EFFE4871EFE9A5B14AB00000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnTBClick
        ExplicitLeft = 1174
        ExplicitTop = 7
        ExplicitWidth = 51
        ExplicitHeight = 22
      end
    end
  end
  object sqlsobe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select NADSTROPJE, PROSTOR_ID, STATUS_PROSTOR,'
      '       TIP_PROSTOR_ID, OZNAKA'
      ' from  prostor'
      ' where obrat_id=:OBRAT'
      '   and vrsta_prostora<=:VRSTA'
      ' order by nadstropje, prostor_id')
    Left = 568
    Top = 208
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'VRSTA'
        DataType = ftInteger
        Value = 0
      end>
    object sqlsobeNADSTROPJE: TFloatField
      FieldName = 'NADSTROPJE'
    end
    object sqlsobePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlsobeSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'
    end
    object sqlsobeTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlsobeOZNAKA: TStringField
      FieldName = 'OZNAKA'
    end
  end
  object MainMenu1: TMainMenu
    Left = 426
    Top = 227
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
      object Predpripravakljuev1: TMenuItem
        Caption = 'Predpriprava klju'#269'ev'
        OnClick = Predpripravakljuev1Click
      end
      object Snemanjeosebnihdokumenta1: TMenuItem
        Caption = 'Snemanje osebnih dokumentov'
        OnClick = Snemanjeosebnihdokumenta1Click
      end
      object N4: TMenuItem
        Caption = '-'
      end
      object Kasnejiprihod1: TMenuItem
        Caption = 'Kasnej'#353'i prihod'
        OnClick = Kasnejiprihod1Click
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
      object N5: TMenuItem
        Caption = '-'
      end
      object Stornoprijave1: TMenuItem
        Caption = 'Storno prijave'
        OnClick = Stornoprijave1Click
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
        OnClick = Prostiraunposobi1Click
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
  object sqlZasedene: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PROSTOR_ID,ZASEDENO,ZASEDENO_M,ZASEDENO_Z,'
      '       POTRJENO,REZERVIRANO'
      'from INVERTI'
      'where OBRAT_ID=:Obrat AND PROSTOR_ID<>0 AND'
      '      ((ZASEDENO<>0)OR(POTRJENO<>0)OR(REZERVIRANO<>0)) AND'
      '      DATUM=:Datum'
      'order by PROSTOR_ID'
      '')
    Left = 704
    Top = 232
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
      end>
    object sqlZasedenePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlZasedeneZASEDENO: TFloatField
      FieldName = 'ZASEDENO'
    end
    object sqlZasedeneZASEDENO_M: TFloatField
      FieldName = 'ZASEDENO_M'
    end
    object sqlZasedeneZASEDENO_Z: TFloatField
      FieldName = 'ZASEDENO_Z'
    end
    object sqlZasedenePOTRJENO: TFloatField
      FieldName = 'POTRJENO'
    end
    object sqlZasedeneREZERVIRANO: TFloatField
      FieldName = 'REZERVIRANO'
    end
  end
  object sqlBlokirane: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select BLOKIRANE_SOBE.PROSTOR_ID,BLOKIRANE_SOBE.DATUM_ZAC,BLOKIR' +
        'ANE_SOBE.DATUM_KON,'
      
        '       BLOKIRANE_SOBE.NAZIV_OSEBA,BLOKIRANE_SOBE.BLOKIRANA_AI,BL' +
        'OKIRANE_SOBE.OBLIKA'
      'from BLOKIRANE_SOBE'
      'where BLOKIRANE_SOBE.OBRAT_ID = :Obrat'
      
        '  and ( (BLOKIRANE_SOBE.OBLIKA=0 AND BLOKIRANE_SOBE.DATUM_ZAC = ' +
        ':Datum) OR'
      
        '        (BLOKIRANE_SOBE.OBLIKA=1 AND BLOKIRANE_SOBE.DATUM_ZAC <=' +
        ' :Datum AND BLOKIRANE_SOBE.DATUM_KON > :Datum) )'
      'order by BLOKIRANE_SOBE.PROSTOR_ID')
    Left = 740
    Top = 188
    ParamData = <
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
    object sqlBlokiraneOBLIKA: TStringField
      FieldName = 'OBLIKA'
      Size = 1
    end
  end
  object sqlCNS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select distinct decode(Trunc(SOBA_ID/10000),0,SOBA_ID,Trunc(SOBA' +
        '_ID/10)) as SOBA_ID'
      'from ROS_CNSHR'
      'where OBRAT_ID = :Obrat AND'
      '      ((PRISOTNOST=0 and PRIJAVA>=1) OR'
      '       (PRISOTNOST>=1 and PRIJAVA=0))')
    Left = 710
    Top = 135
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end>
    object sqlCNSSOBA_ID: TFloatField
      FieldName = 'SOBA_ID'
    end
  end
  object Timer1: TTimer
    Interval = 10000
    OnTimer = Timer1Timer
    Left = 198
    Top = 193
  end
  object sqlSaldo: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from ('
      
        'SELECT /*+ INDEX(PREMESTITEV IN04_PREMESTITEV) INDEX(PREMEST IN0' +
        '4_PREMESTITEV) INDEX(PRIJAVA IN01_PRIJAVA) */'
      '       PREMESTITEV.PROSTOR_ID,'
      
        '       sum(case when PREMEST.VRSTA_STORITVE in (3,4) OR PREMEST.' +
        'OBLIKA_STORITVE=1'
      
        '                then Trunc(PREMEST.DAT_KON)-Trunc(PREMEST.DAT_ZA' +
        'C)'
      '                else PREMEST.KOLICINA end'
      
        '           * case when PREMEST.VALUTA_ID=:VValuta then PREMEST.C' +
        'ENA_SIT else PREMEST.CENA_VLT end)  as Saldo'
      'FROM PRIJAVA, PREMESTITEV, PREMESTITEV PREMEST'
      'WHERE PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID  AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3  AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PRIJAVA.PRIJAVLJEN = '#39'N'#39' AND'
      '      PRIJAVA.OBRAT_ID = :Obrat AND'
      '      PRIJAVA.DAT_ODH >= :Datum AND'
      '      PRIJAVA.PRIJAVA_ID = PREMEST.PRIJAVA_ID(+)  AND'
      '      PREMEST.NAC_OBR_STORITEV = 1  AND'
      '      PREMEST.IZPIS_DANE = 0 AND'
      '      PREMEST.RACUN_ZAP_PLACILO is NULL AND'
      '      PREMEST.VRSTA_STORITVE >= 3'
      'GROUP BY PREMESTITEV.PROSTOR_ID'
      ')'
      'where ABS(Saldo) > 0.01'
      'ORDER BY PROSTOR_ID'
      '')
    Left = 744
    Top = 295
    ParamData = <
      item
        Name = 'VValuta'
        DataType = ftInteger
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
      end>
    object sqlSaldoPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlSaldoSALDO: TFloatField
      FieldName = 'SALDO'
    end
  end
  object sqlZakupSobe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select ZAKUP.PROSTOR_ID,'
      '       ZAKUP.DATUM_OD,ZAKUP.DATUM_DO'
      'from ZAKUP, POGODBA'
      'where nvl(POGODBA.STATUS,'#39'P'#39') = :Status and'
      '      ZAKUP.POGODBA_ID = POGODBA.POGODBA_ID and'
      '      ZAKUP.STEVILO = 1 and'
      '      nvl(ZAKUP.PROSTOR_ID,0) <> 0 and'
      '      ZAKUP.DATUM_DO > :Datum and'
      '      ZAKUP.DATUM_OD <= :Datum and'
      '      ZAKUP.OBRAT_ID = :Obrat'
      'order by ZAKUP.PROSTOR_ID')
    Left = 802
    Top = 126
    ParamData = <
      item
        Name = 'Status'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlZakupSobePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlZakupSobeDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
    end
    object sqlZakupSobeDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
    end
  end
  object sqlNeuporab: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PROSTOR_ID, DAT_NEUPORAB_DO'
      'from PROSTOR'
      ' where OBRAT_ID=:Obrat'
      '   and STATUS_PROSTOR=3'
      'order by PROSTOR_ID'
      '')
    Left = 814
    Top = 193
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end>
    object sqlNeuporabPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlNeuporabDAT_NEUPORAB_DO: TDateTimeField
      FieldName = 'DAT_NEUPORAB_DO'
    end
  end
  object sqlZasedStatus: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PROSTOR_ID'
      'from PROSTOR'
      ' where OBRAT_ID=:Obrat'
      '   and STATUS_PROSTOR = 1'
      '   and STATUS_PROSTOR <> STATUS_Z'
      'order by PROSTOR_ID'
      '')
    Left = 886
    Top = 193
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end>
    object sqlZasedStatusPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
  end
  object sqlPripadnost: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PREMESTITEV.PROSTOR_ID, PRIJAVA.PRIPADNOST'
      'from PRIJAVA, PREMESTITEV'
      'where PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.STATUS = '#39'A'#39
      '  and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and nvl(PRIPADNOST,'#39' '#39') <> '#39' '#39
      '  and PRIJAVA.PRIJAVLJEN = '#39'D'#39
      '  and PRIJAVA.OBRAT_ID = :Obrat'
      '')
    Left = 628
    Top = 193
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end>
    object sqlPripadnostPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlPripadnostPRIPADNOST: TStringField
      FieldName = 'PRIPADNOST'
      Size = 10
    end
  end
  object sqlProstStatus: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PROSTOR_ID'
      'from PROSTOR'
      ' where OBRAT_ID=:Obrat'
      '   and STATUS_PROSTOR = 0'
      '   and STATUS_PROSTOR <> STATUS_Z'
      'order by PROSTOR_ID'
      '')
    Left = 884
    Top = 243
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end>
    object sqlProstStatusPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
  end
  object sqlKljuci: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PROSTOR_ID'
      'from KARTPRIJ'
      ' where TIP_KART='#39'P'#39
      '   and OBRAT_ID=:Obrat'
      '   and DAT_PRI >= :Datum '
      'order by PROSTOR_ID')
    Left = 978
    Top = 193
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
      end>
    object sqlKljuciPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
  end
  object sqlNeMoti: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PROSTOR_ID, OPOMBA_RK'
      'from PROSTOR'
      'where coalesce(OPOMBA_RK, '#39' '#39') <> '#39' '#39
      '  and OBRAT_ID = :Obrat')
    Left = 628
    Top = 249
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlNeMotiPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
      Required = True
    end
    object sqlNeMotiOPOMBA_RK: TStringField
      FieldName = 'OPOMBA_RK'
      Origin = 'OPOMBA_RK'
      Size = 30
    end
  end
  object sqlSaldo_mssql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from ('
      'SELECT PREMESTITEV.PROSTOR_ID,'
      
        '       sum(case when PREMEST.VRSTA_STORITVE in (3,4) OR PREMEST.' +
        'OBLIKA_STORITVE=1'
      
        '                then ROUND(CAST(PREMEST.DAT_KON AS FLOAT),0,1) -' +
        ' ROUND(CAST(PREMEST.DAT_ZAC AS FLOAT),0,1)'
      '                else PREMEST.KOLICINA end'
      
        '           * case when PREMEST.VALUTA_ID=:VValuta then PREMEST.C' +
        'ENA_SIT else PREMEST.CENA_VLT end)  as Saldo'
      'FROM PRIJAVA'
      
        '     inner join PREMESTITEV on PREMESTITEV.PRIJAVA_ID = PRIJAVA.' +
        'PRIJAVA_ID'
      #9'                       AND PREMESTITEV.VRSTA_STORITVE = 3'
      #9#9#9#9#9#9'   AND PREMESTITEV.STATUS = '#39'A'#39
      
        #9' left outer join PREMESTITEV PREMEST on PREMEST.PRIJAVA_ID = PR' +
        'IJAVA.PRIJAVA_ID'
      
        #9'                                    AND PREMEST.NAC_OBR_STORITE' +
        'V = 1'
      #9#9#9#9#9#9#9#9#9#9'AND PREMEST.IZPIS_DANE = 0'
      #9#9#9#9#9#9#9#9#9#9'AND PREMEST.RACUN_ZAP_PLACILO is NULL'
      #9#9#9#9#9#9#9#9#9#9'AND PREMEST.VRSTA_STORITVE >= 3'
      'WHERE PRIJAVA.PRIJAVLJEN = '#39'N'#39' AND'
      '      PRIJAVA.OBRAT_ID = :Obrat AND'
      '      PRIJAVA.DAT_ODH >= :Datum'
      'GROUP BY PREMESTITEV.PROSTOR_ID'
      ') A'
      'where ABS(Saldo) > 0.01'
      'ORDER BY PROSTOR_ID')
    Left = 816
    Top = 311
    ParamData = <
      item
        Name = 'VValuta'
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
  end
end
