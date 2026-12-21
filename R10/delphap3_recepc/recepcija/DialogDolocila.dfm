inherited dlgDolocila: TdlgDolocila
  Left = 206
  Top = 77
  BorderStyle = bsSizeable
  Caption = 'Dolo'#269'ila'
  ClientHeight = 861
  ClientWidth = 1436
  DoubleBuffered = True
  Font.Name = 'Tahoma'
  Position = poDesigned
  WindowState = wsMaximized
  OnActivate = FormActivate
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  TextHeight = 16
  object Splitter1: TSplitter [0]
    Left = 1176
    Top = 0
    Width = 5
    Height = 811
    Align = alRight
    ExplicitLeft = 1266
    ExplicitTop = 3
    ExplicitHeight = 749
  end
  inherited StatusBar: TStatusBar
    Top = 842
    Width = 1436
    ExplicitTop = 842
  end
  inherited pnlButtons: TPanel
    Top = 811
    Width = 1436
    Height = 31
    ExplicitTop = 810
    object btnOpomba: TSpeedButton [0]
      Left = 1341
      Top = 0
      Width = 95
      Height = 31
      Align = alRight
      Caption = 'Opomba'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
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
      Visible = False
      OnClick = btnOpombaClick
      ExplicitLeft = 695
      ExplicitHeight = 25
    end
    inherited btnOk: TButton
      Left = 925
      Top = 3
    end
    inherited btnCancel: TButton
      Left = 1008
      Top = 3
    end
    object pnlRekapitulacija: TPanel
      Left = 9
      Top = 2
      Width = 904
      Height = 29
      TabOrder = 2
      object Label22: TLabel
        Left = 222
        Top = 4
        Width = 56
        Height = 16
        Caption = 'Vrednost:'
      end
      object VredRez: TLabel
        Left = 284
        Top = 5
        Width = 89
        Height = 16
        Alignment = taCenter
        AutoSize = False
        Caption = '0'
        Color = 9568145
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
      end
      object Label16: TLabel
        Left = 17
        Top = 4
        Width = 27
        Height = 16
        Caption = 'Sob:'
      end
      object Label34: TLabel
        Left = 110
        Top = 4
        Width = 34
        Height = 16
        Caption = 'Oseb:'
      end
      object Label39: TLabel
        Left = 408
        Top = 4
        Width = 202
        Height = 16
        Caption = 'Informativni znesek BB  - Vrednost:'
        Visible = False
      end
      object VR_BB: TLabel
        Left = 616
        Top = 5
        Width = 89
        Height = 16
        Alignment = taCenter
        AutoSize = False
        Caption = '0'
        Color = 9568145
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Visible = False
      end
      object N_VR_BB: TLabel
        Left = 792
        Top = 5
        Width = 89
        Height = 16
        Alignment = taCenter
        AutoSize = False
        Caption = '0'
        Color = 9568145
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Visible = False
      end
      object Label40: TLabel
        Left = 706
        Top = 4
        Width = 80
        Height = 16
        Caption = 'Odbiti popust:'
        Visible = False
      end
      object cxDBLabel1: TcxDBLabel
        Left = 50
        Top = 5
        DataBinding.DataField = 'KOLIKO_SOB'
        DataBinding.DataSource = dmDolocila.dsDolocila
        ParentColor = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        Style.Color = 9568145
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        StyleDisabled.TextStyle = []
        Height = 16
        Width = 30
        AnchorX = 65
        AnchorY = 13
      end
      object cxDBLabel2: TcxDBLabel
        Left = 150
        Top = 5
        DataBinding.DataField = 'KOLIKO_OSEB'
        DataBinding.DataSource = dmDolocila.dsDolocila
        ParentColor = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        Style.Color = 9568145
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        StyleDisabled.TextStyle = []
        Height = 16
        Width = 30
        AnchorX = 165
        AnchorY = 13
      end
    end
  end
  object cpDolocilo: TCategoryPanelGroup
    Left = 0
    Top = 0
    Width = 1176
    Height = 811
    VertScrollBar.Tracking = True
    Align = alClient
    HeaderFont.Charset = DEFAULT_CHARSET
    HeaderFont.Color = clWindowText
    HeaderFont.Height = -11
    HeaderFont.Name = 'Tahoma'
    HeaderFont.Style = []
    TabOrder = 2
    OnMouseWheel = cpDolociloMouseWheel
    OnMouseWheelDown = cpDolociloMouseWheelDown
    OnMouseWheelUp = cpDolociloMouseWheelUp
    ExplicitWidth = 153
    ExplicitHeight = 209
    object cpOsnStoritve: TCategoryPanel
      Top = 1131
      Height = 160
      Caption = 'Osnovne storitve'
      TabOrder = 6
      ExplicitWidth = 132
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 23
        Height = 134
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
      end
      object DBGridStoritve: TDBGrid
        Left = 23
        Top = 0
        Width = 1130
        Height = 134
        Align = alClient
        BorderStyle = bsNone
        DataSource = dsStoritveRezerv
        DrawingStyle = gdsClassic
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDblClick = DBGridStoritveDblClick
        OnKeyDown = DBGridStoritveKeyDown
        Columns = <
          item
            Expanded = False
            FieldName = 'Naziv vrste'
            Title.Caption = 'Vrsta'
            Width = 60
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Naziv storitve'
            Title.Caption = 'Storitev'
            Width = 250
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Koliko'
            Title.Caption = 'Kol.'
            Width = 30
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CenaStor'
            Title.Caption = 'Cena'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Oznaka'
            Title.Caption = 'Valuta'
            Width = 50
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Cenik'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Oblika'
            Width = 60
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NacObrStor'
            Title.Caption = 'Obra'#269'un'
            Width = 70
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Placnik_ZDR'
            Title.Caption = 'Pla'#269'nik'
            Width = 60
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'OBRAT_ID'
            Title.Caption = 'Obrat'
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Mark'
            Title.Caption = ' '
            Width = 10
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'POGODBA_ID'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CENIK_AI'
            Visible = True
          end>
      end
    end
    object cpStoritveDodatno: TCategoryPanel
      Top = 951
      Height = 180
      Caption = 'P O L J U B N E   S T O R I T V E'
      TabOrder = 5
      OnCollapse = cpStoritveDodatnoCollapse
      OnExpand = cpStoritveDodatnoExpand
      ExplicitWidth = 132
      object Panel13: TPanel
        Left = 0
        Top = 0
        Width = 23
        Height = 154
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
      end
      object Panel14: TPanel
        Left = 1053
        Top = 0
        Width = 100
        Height = 154
        Align = alRight
        TabOrder = 1
        ExplicitLeft = 30
        object btnStornoRD_dodatno: TButton
          Left = 6
          Top = 57
          Width = 90
          Height = 25
          Caption = 'Bri'#353'i     '
          ImageIndex = 10
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 2
          OnClick = btnStornoRD_dodatnoClick
        end
        object btnNovoRS_dodatno: TButton
          Left = 6
          Top = 5
          Width = 90
          Height = 25
          Caption = 'Dodaj   '
          ImageIndex = 0
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          OnClick = btnNovoRS_dodatnoClick
        end
        object btnVsebinaRS_dodatno: TButton
          Left = 6
          Top = 31
          Width = 90
          Height = 25
          Caption = 'Uredi    '
          ImageIndex = 137
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 1
          OnClick = btnVsebinaRS_dodatnoClick
        end
        object SpeedButton9: TButton
          Left = 50
          Top = 83
          Width = 23
          Height = 22
          Hint = 'Pove'#269'aj okno'
          ImageAlignment = iaCenter
          ImageIndex = 358
          Images = frmStylesRcp.IkoneRcp
          ParentShowHint = False
          ShowHint = True
          TabOrder = 3
          OnClick = SpeedButton9Click
        end
        object SpeedButton10: TButton
          Left = 73
          Top = 83
          Width = 23
          Height = 22
          Hint = 'Zmanj'#353'aj okno'
          ImageAlignment = iaCenter
          ImageIndex = 359
          Images = frmStylesRcp.IkoneRcp
          ParentShowHint = False
          ShowHint = True
          TabOrder = 4
          OnClick = SpeedButton10Click
        end
      end
      object cxGrid2: TcxGrid
        Left = 23
        Top = 0
        Width = 1030
        Height = 154
        Align = alClient
        TabOrder = 2
        OnExit = cxGrid2Exit
        LookAndFeel.ScrollbarMode = sbmClassic
        ExplicitWidth = 7
        object cxGridDBTableView1: TcxGridDBTableView
          OnKeyDown = cxGridDBTableView1KeyDown
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditKeyDown = cxGridDBTableView1EditKeyDown
          DataController.DataSource = dsRS_dodatno
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsData.Deleting = False
          OptionsView.GroupByBox = False
          object cxGridDBTableView1REZERVACIJA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'REZERVACIJA_ID'
            Visible = False
          end
          object cxGridDBTableView1DOLOCILO_ID: TcxGridDBColumn
            DataBinding.FieldName = 'DOLOCILO_ID'
            Visible = False
          end
          object cxGridDBTableView1POZICIJA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'POZICIJA_ID'
            Visible = False
          end
          object cxGridDBTableView1NAZIV: TcxGridDBColumn
            DataBinding.FieldName = 'NAZIV'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.CharCase = ecUpperCase
          end
          object cxGridDBTableView1KOLICINA: TcxGridDBColumn
            DataBinding.FieldName = 'KOLICINA'
          end
          object cxGridDBTableView1CENA: TcxGridDBColumn
            DataBinding.FieldName = 'CENA'
          end
          object cxGridDBTableView1VREDNOST: TcxGridDBColumn
            DataBinding.FieldName = 'VREDNOST'
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = cxGridDBTableView1
        end
      end
    end
    object cpStoritve: TCategoryPanel
      Top = 701
      Height = 250
      TabOrder = 4
      OnCollapse = cpStoritveCollapse
      OnEnter = cpStoritveEnter
      ExplicitWidth = 132
      object Panel8: TPanel
        Left = 0
        Top = 0
        Width = 1153
        Height = 29
        Align = alTop
        BevelOuter = bvNone
        Color = 12477460
        ParentBackground = False
        TabOrder = 0
        ExplicitWidth = 130
        object Label23: TLabel
          Left = 23
          Top = 6
          Width = 89
          Height = 16
          Caption = 'S T O R I T V E'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label8: TLabel
          Left = 570
          Top = 7
          Width = 76
          Height = 16
          Caption = 'Prva storitev:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label9: TLabel
          Left = 749
          Top = 7
          Width = 90
          Height = 16
          Caption = 'Zadnja storitev:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object btnObroki: TButton
          Left = 948
          Top = 2
          Width = 75
          Height = 25
          Hint = 'Pripadajo'#269'i obroki po dnevih'
          Caption = 'Obroki'
          ImageAlignment = iaRight
          ImageIndex = 375
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          ParentShowHint = False
          ShowHint = True
          TabOrder = 6
          OnClick = btnObrokiClick
        end
        object cbDieta: TCheckBox
          Left = 1034
          Top = 6
          Width = 54
          Height = 17
          Caption = 'Dieta'
          TabOrder = 7
          OnClick = cbDietaClick
        end
        object cbFlambe: TCheckBox
          Left = 1089
          Top = 6
          Width = 65
          Height = 17
          Alignment = taLeftJustify
          Caption = 'Flambe'
          TabOrder = 8
          OnClick = cbFlambeClick
        end
        object cbObroki: TComboBox
          Left = 493
          Top = -1
          Width = 123
          Height = 24
          Style = csDropDownList
          TabOrder = 9
          OnChange = cbObrokiChange
          Items.Strings = (
            '-- --'
            'BB'
            'HB - K'
            'HB - V'
            'FB')
        end
        object cbPoDnevih: TcxCheckBox
          Left = 427
          Top = 3
          Caption = 'Prika'#382'i po dnevih'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWhite
          Style.Font.Height = -13
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 3
          OnClick = cbPoDnevihClick
        end
        object Panel3: TPanel
          Left = 1093
          Top = 0
          Width = 60
          Height = 29
          Align = alRight
          BevelOuter = bvNone
          TabOrder = 10
          ExplicitLeft = 70
          object SpeedButton1: TButton
            Left = 34
            Top = 2
            Width = 23
            Height = 22
            Hint = 'Zmanj'#353'aj okno'
            ImageAlignment = iaCenter
            ImageIndex = 359
            Images = frmStylesRcp.IkoneRcp
            ParentShowHint = False
            ShowHint = True
            TabOrder = 1
            TabStop = False
            OnClick = SpeedButton1Click
          end
          object SpeedButton4: TButton
            Left = 9
            Top = 2
            Width = 23
            Height = 22
            Hint = 'Pove'#269'aj okno'
            ImageAlignment = iaCenter
            ImageIndex = 358
            Images = frmStylesRcp.IkoneRcp
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            TabStop = False
            OnClick = SpeedButton4Click
          end
        end
        object cbZadnjaStoritev: TcxComboBox
          Left = 845
          Top = 3
          Properties.DropDownListStyle = lsFixedList
          Properties.Items.Strings = (
            'Zajtrk'
            'Kosilo'
            'Ve'#269'erja'
            'No'#269'itev')
          Properties.OnChange = cbZadnjaStoritev_Change
          TabOrder = 5
          Width = 90
        end
        object cbPrvaStoritev: TcxComboBox
          Left = 652
          Top = 3
          Properties.DropDownListStyle = lsFixedList
          Properties.Items.Strings = (
            'Zajtrk'
            'Kosilo'
            'Ve'#269'erja'
            'No'#269'itev')
          Properties.OnChange = cbPrvaStoritev_Change
          TabOrder = 4
          Width = 90
        end
        object btnSpreminjanjeStoritve: TcxButton
          Left = 228
          Top = 2
          Width = 90
          Height = 25
          Caption = 'Uredi'
          LookAndFeel.Kind = lfFlat
          OptionsImage.ImageIndex = 137
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          TabOrder = 1
          TabStop = False
          OnClick = btnSpreminjanjeStoritveClick
        end
        object btnNovaStoritev: TcxButton
          Left = 138
          Top = 2
          Width = 90
          Height = 25
          Caption = 'Dodaj'
          LookAndFeel.Kind = lfFlat
          OptionsImage.ImageIndex = 0
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          TabStop = False
          OnClick = btnNovaStoritevClick
        end
        object btnBrisanjeStoritve: TcxButton
          Left = 318
          Top = 2
          Width = 90
          Height = 25
          Caption = 'Bri'#353'i'
          LookAndFeel.Kind = lfFlat
          OptionsImage.ImageIndex = 10
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          TabOrder = 2
          TabStop = False
          OnClick = btnBrisanjeStoritveClick
        end
      end
      object Panel4: TPanel
        Left = 0
        Top = 29
        Width = 23
        Height = 195
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 1
      end
      object cxGrid1: TcxGrid
        Left = 23
        Top = 29
        Width = 1130
        Height = 195
        Align = alClient
        TabOrder = 2
        LookAndFeel.ScrollbarMode = sbmClassic
        ExplicitWidth = 107
        object cxGrid1DBTableView1: TcxGridDBTableView
          OnDblClick = cxGrid1DBTableView1DblClick
          OnKeyDown = cxGrid1DBTableView1KeyDown
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsRS_dnevni
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          Filtering.ColumnAddValueItems = False
          OptionsCustomize.ColumnSorting = False
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          object cxGrid1DBTableView1REZERVACIJA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'REZERVACIJA_ID'
            Visible = False
          end
          object cxGrid1DBTableView1DOLOCILO_ID: TcxGridDBColumn
            DataBinding.FieldName = 'DOLOCILO_ID'
            Visible = False
          end
          object cxGrid1DBTableView1ID_PROFIL: TcxGridDBColumn
            DataBinding.FieldName = 'ID_PROFIL'
            Visible = False
          end
          object cxGrid1DBTableView1OPIS_PROFIL: TcxGridDBColumn
            DataBinding.FieldName = 'OPIS_PROFIL'
            Visible = False
          end
          object cxGrid1DBTableView1VRSTA_STORITVE: TcxGridDBColumn
            DataBinding.FieldName = 'VRSTA_STORITVE'
            Visible = False
          end
          object cxGrid1DBTableView1VRSTA_NAZIV: TcxGridDBColumn
            DataBinding.FieldName = 'VRSTA_NAZIV'
            Width = 80
          end
          object cxGrid1DBTableView1STORITEV_ID: TcxGridDBColumn
            DataBinding.FieldName = 'STORITEV_ID'
            Visible = False
          end
          object cxGrid1DBTableView1POGODBA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'POGODBA_ID'
            Visible = False
          end
          object cxGrid1DBTableView1NAZIV: TcxGridDBColumn
            DataBinding.FieldName = 'NAZIV'
            Width = 180
          end
          object cxGrid1DBTableView1Cenik: TcxGridDBColumn
            DataBinding.FieldName = 'Cenik'
            Width = 150
          end
          object cxGrid1DBTableView1Dni: TcxGridDBColumn
            DataBinding.FieldName = 'Dni'
            Width = 40
          end
          object cxGrid1DBTableView1KOLICINA: TcxGridDBColumn
            DataBinding.FieldName = 'KOLICINA'
            Width = 40
          end
          object cxGrid1DBTableView1DATUM: TcxGridDBColumn
            DataBinding.FieldName = 'DATUM'
            Visible = False
            Width = 80
          end
          object cxGrid1DBTableView1DatumOd: TcxGridDBColumn
            DataBinding.FieldName = 'DatumOd'
            Width = 80
          end
          object cxGrid1DBTableView1DatumDo: TcxGridDBColumn
            DataBinding.FieldName = 'DatumDo'
            Visible = False
            Width = 80
          end
          object cxGrid1DBTableView1Dat_do: TcxGridDBColumn
            DataBinding.FieldName = 'Dat_do'
            Width = 80
          end
          object cxGrid1DBTableView1CENA: TcxGridDBColumn
            DataBinding.FieldName = 'CENA'
          end
          object cxGrid1DBTableView1OBRAT_ID: TcxGridDBColumn
            DataBinding.FieldName = 'OBRAT_ID'
            Visible = False
          end
          object cxGrid1DBTableView1CENIK_AI: TcxGridDBColumn
            DataBinding.FieldName = 'CENIK_AI'
            Visible = False
          end
          object cxGrid1DBTableView1VALUTA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'VALUTA_ID'
            Visible = False
          end
          object cxGrid1DBTableView1OBLIKA_STORITVE: TcxGridDBColumn
            DataBinding.FieldName = 'OBLIKA_STORITVE'
            Visible = False
          end
          object cxGrid1DBTableView1NAC_OBR_STORITEV: TcxGridDBColumn
            DataBinding.FieldName = 'NAC_OBR_STORITEV'
            Visible = False
          end
          object cxGrid1DBTableView1AG_POPUST_ODS: TcxGridDBColumn
            DataBinding.FieldName = 'AG_POPUST_ODS'
            Visible = False
          end
          object cxGrid1DBTableView1PLACNIK: TcxGridDBColumn
            DataBinding.FieldName = 'PLACNIK'
            Visible = False
          end
          object cxGrid1DBTableView1FIKSNA_CENA: TcxGridDBColumn
            DataBinding.FieldName = 'FIKSNA_CENA'
            Visible = False
          end
          object cxGrid1DBTableView1OBROKI: TcxGridDBColumn
            DataBinding.FieldName = 'OBROKI'
            Visible = False
          end
          object cxGrid1DBTableView1Postrezba: TcxGridDBColumn
            DataBinding.FieldName = 'Postrezba'
            Width = 69
          end
          object cxGrid1DBTableView1KUHINJA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'KUHINJA_ID'
            Visible = False
          end
          object cxGrid1DBTableView1ZAJTRK: TcxGridDBColumn
            DataBinding.FieldName = 'ZAJTRK'
            Width = 120
          end
          object cxGrid1DBTableView1KUHINJA_ID_K: TcxGridDBColumn
            DataBinding.FieldName = 'KUHINJA_ID_K'
            Visible = False
          end
          object cxGrid1DBTableView1KOSILO: TcxGridDBColumn
            DataBinding.FieldName = 'KOSILO'
            Width = 120
          end
          object cxGrid1DBTableView1KUHINJA_ID_V: TcxGridDBColumn
            DataBinding.FieldName = 'KUHINJA_ID_V'
            Visible = False
          end
          object cxGrid1DBTableView1VECERJA: TcxGridDBColumn
            DataBinding.FieldName = 'VECERJA'
            Width = 120
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
    end
    object cpProstori: TCategoryPanel
      Top = 441
      Height = 260
      Caption = 'P R O S T O R I'
      TabOrder = 3
      OnCollapse = cpProstoriCollapse
      OnExpand = cpProstoriExpand
      ExplicitWidth = 132
      object pnlProstori: TPanel
        Left = 0
        Top = 0
        Width = 1153
        Height = 234
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 130
        object PanelProstoriSobe: TPanel
          Left = 691
          Top = 1
          Width = 461
          Height = 232
          Align = alClient
          TabOrder = 1
          object PanelSobe: TPanel
            Left = 1
            Top = 1
            Width = 459
            Height = 40
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 0
            object Label21: TLabel
              Left = 10
              Top = 10
              Width = 80
              Height = 16
              Caption = 'FIZI'#268'NE SOBE'
            end
            object Label19: TLabel
              Left = 130
              Top = 10
              Width = 81
              Height = 16
              Caption = 'Vpisanih - sob'
            end
            object Label20: TLabel
              Left = 258
              Top = 10
              Width = 27
              Height = 16
              Caption = 'oseb'
            end
            object SumOseb: TLabel
              Left = 290
              Top = 10
              Width = 30
              Height = 16
              Alignment = taCenter
              AutoSize = False
              Caption = '0'
              Color = 9568145
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Transparent = False
            end
            object SumSob: TLabel
              Left = 217
              Top = 10
              Width = 30
              Height = 16
              Alignment = taCenter
              AutoSize = False
              Caption = '0'
              Color = 9568145
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Transparent = False
            end
            object Panel7: TPanel
              Left = 399
              Top = 0
              Width = 60
              Height = 40
              Align = alRight
              BevelOuter = bvNone
              TabOrder = 0
              object SpeedButton6: TButton
                Left = 32
                Top = 3
                Width = 23
                Height = 22
                Hint = 'Zmanj'#353'aj okno'
                ImageAlignment = iaCenter
                ImageIndex = 359
                Images = frmStylesRcp.IkoneRcp
                ParentShowHint = False
                ShowHint = True
                TabOrder = 1
                TabStop = False
                OnClick = SpeedButton6Click
              end
              object SpeedButton2: TButton
                Left = 7
                Top = 3
                Width = 23
                Height = 22
                Hint = 'Pove'#269'aj okno'
                ImageAlignment = iaCenter
                ImageIndex = 358
                Images = frmStylesRcp.IkoneRcp
                ParentShowHint = False
                ShowHint = True
                TabOrder = 0
                TabStop = False
                OnClick = SpeedButton2Click
              end
            end
          end
          object Panel1: TPanel
            Left = 360
            Top = 41
            Width = 100
            Height = 190
            Align = alRight
            TabOrder = 1
            object btnBrisanjeSobe: TButton
              Left = 4
              Top = 80
              Width = 90
              Height = 25
              Caption = 'Bri'#353'i     '
              ImageIndex = 10
              ImageMargins.Left = 3
              Images = frmStylesRcp.IkoneRcp
              TabOrder = 3
              TabStop = False
              OnClick = btnBrisanjeSobeClick
            end
            object btnBrisiVse: TButton
              Left = 4
              Top = 106
              Width = 90
              Height = 25
              Caption = 'Bri'#353'i vse'
              ImageIndex = 10
              ImageMargins.Left = 3
              Images = frmStylesRcp.IkoneRcp
              TabOrder = 4
              TabStop = False
              OnClick = btnBrisiVseClick
            end
            object btnSpreminjanje: TButton
              Left = 4
              Top = 54
              Width = 90
              Height = 25
              Caption = 'Uredi    '
              ImageIndex = 137
              ImageMargins.Left = 3
              Images = frmStylesRcp.IkoneRcp
              TabOrder = 2
              TabStop = False
              OnClick = btnSpreminjanjeClick
            end
            object btnVseSobe: TButton
              Left = 4
              Top = 28
              Width = 90
              Height = 25
              Caption = 'Vse sobe'
              ImageIndex = 26
              ImageMargins.Left = 3
              Images = frmStylesRcp.IkoneRcp
              TabOrder = 1
              TabStop = False
              OnClick = btnVseSobeClick
            end
            object btnNovaSoba: TButton
              Left = 4
              Top = 2
              Width = 90
              Height = 25
              Caption = 'Dodaj     '
              ImageIndex = 0
              ImageMargins.Left = 3
              Images = frmStylesRcp.IkoneRcp
              TabOrder = 0
              TabStop = False
              OnClick = btnNovaSobaClick
            end
          end
          object cxGrid3: TcxGrid
            Left = 1
            Top = 41
            Width = 359
            Height = 190
            Align = alClient
            TabOrder = 2
            OnEnter = DBGrid1Enter
            LookAndFeel.ScrollbarMode = sbmClassic
            object cxGridDBTableView2: TcxGridDBTableView
              OnDblClick = btnSpreminjanjeClick
              OnKeyDown = DBGrid1KeyDown
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              OnCustomDrawCell = cxGridDBTableView2CustomDrawCell
              DataController.DataSource = dmSobeRezervacije.dsSobeRezervacije
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsBehavior.FocusCellOnTab = True
              OptionsBehavior.FocusFirstCellOnNewRecord = True
              OptionsBehavior.GoToNextCellOnEnter = True
              OptionsBehavior.FocusCellOnCycle = True
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsView.GroupByBox = False
              Styles.OnGetContentStyle = cxGridDBTableView2StylesGetContentStyle
              object cxGridDBTableView2Column1: TcxGridDBColumn
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxLabelProperties'
                Properties.Alignment.Horz = taCenter
                OnGetDisplayText = cxGridDBTableView2Column1GetDisplayText
                Width = 20
              end
              object cxGridDBTableView2PROSTOR_ID: TcxGridDBColumn
                DataBinding.FieldName = 'PROSTOR_ID'
                Width = 50
              end
              object cxGridDBTableView2KOLIKO_OSEB: TcxGridDBColumn
                DataBinding.FieldName = 'KOLIKO_OSEB'
                Width = 40
              end
              object cxGridDBTableView2NAZIV_OSEBA: TcxGridDBColumn
                DataBinding.FieldName = 'NAZIV_OSEBA'
              end
              object cxGridDBTableView2Opis_Lege: TcxGridDBColumn
                DataBinding.FieldName = 'Opis_Lege'
                Width = 200
              end
              object cxGridDBTableView2Oprema: TcxGridDBColumn
                DataBinding.FieldName = 'Oprema'
                Width = 200
              end
              object cxGridDBTableView2GOST_ID: TcxGridDBColumn
                DataBinding.FieldName = 'GOST_ID'
                Visible = False
              end
              object cxGridDBTableView2VRSTA_PROSTORA: TcxGridDBColumn
                DataBinding.FieldName = 'VRSTA_PROSTORA'
                Visible = False
              end
              object cxGridDBTableView2REZERVACIJA_ID: TcxGridDBColumn
                DataBinding.FieldName = 'REZERVACIJA_ID'
                Visible = False
              end
              object cxGridDBTableView2DOLOCILO_ID: TcxGridDBColumn
                DataBinding.FieldName = 'DOLOCILO_ID'
                Visible = False
              end
              object cxGridDBTableView2TIP_PROSTOR_ID: TcxGridDBColumn
                DataBinding.FieldName = 'TIP_PROSTOR_ID'
                Visible = False
              end
              object cxGridDBTableView2KORISTI_OSEB: TcxGridDBColumn
                DataBinding.FieldName = 'KORISTI_OSEB'
                Visible = False
              end
              object cxGridDBTableView2DATUM_UPDATE: TcxGridDBColumn
                DataBinding.FieldName = 'DATUM_UPDATE'
                Visible = False
              end
              object cxGridDBTableView2Nazivprostora: TcxGridDBColumn
                DataBinding.FieldName = 'Naziv prostora'
                Visible = False
              end
              object cxGridDBTableView2FIKSIRANA: TcxGridDBColumn
                DataBinding.FieldName = 'FIKSIRANA'
                Visible = False
              end
            end
            object cxGrid3DBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = dmGlaveRezervacij.dsRezerv_gosti
              DataController.DetailKeyFieldNames = 'REZERV_PROSTORI_AI'
              DataController.KeyFieldNames = 'REZERV_GOSTI_AI'
              DataController.MasterKeyFieldNames = 'REZERV_PROSTORI_AI'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsView.GroupByBox = False
              OptionsView.Header = False
              object cxGrid3DBTableView1GOST_ID: TcxGridDBColumn
                DataBinding.FieldName = 'GOST_ID'
                Visible = False
              end
              object cxGrid3DBTableView1PRIIMEK: TcxGridDBColumn
                DataBinding.FieldName = 'PRIIMEK'
              end
              object cxGrid3DBTableView1IME: TcxGridDBColumn
                DataBinding.FieldName = 'IME'
              end
              object cxGrid3DBTableView1SPOL: TcxGridDBColumn
                DataBinding.FieldName = 'SPOL'
              end
              object cxGrid3DBTableView1DAT_ROJSTVA: TcxGridDBColumn
                DataBinding.FieldName = 'DAT_ROJSTVA'
              end
              object cxGrid3DBTableView1DRZAVA_ID: TcxGridDBColumn
                DataBinding.FieldName = 'DRZAVA_ID'
              end
              object cxGrid3DBTableView1TIP_OS_DOK: TcxGridDBColumn
                DataBinding.FieldName = 'TIP_OS_DOK'
              end
              object cxGrid3DBTableView1ID_OS_DOK: TcxGridDBColumn
                DataBinding.FieldName = 'ID_OS_DOK'
              end
            end
            object cxGridLevel2: TcxGridLevel
              GridView = cxGridDBTableView2
              object cxGrid3Level1: TcxGridLevel
                GridView = cxGrid3DBTableView1
              end
            end
          end
        end
        object pnlProstoriDodatniPodatki: TPanel
          Left = 1
          Top = 1
          Width = 690
          Height = 232
          Align = alLeft
          TabOrder = 0
          object pnlTipSobe: TPanel
            Left = 1
            Top = 33
            Width = 688
            Height = 83
            Align = alTop
            Alignment = taRightJustify
            BevelOuter = bvNone
            TabOrder = 1
            object Label5: TLabel
              Left = 23
              Top = 4
              Width = 75
              Height = 16
              Caption = 'Tip prostora:'
              FocusControl = edTipProstora
            end
            object LabelSobaLezisce: TLabel
              Left = 23
              Top = 32
              Width = 46
              Height = 16
              Caption = 'Zaseda:'
            end
            object Label6: TLabel
              Left = 23
              Top = 58
              Width = 67
              Height = 16
              Caption = #352'tevilo sob:'
              FocusControl = edSteviloSob
            end
            object Label7: TLabel
              Left = 186
              Top = 58
              Width = 74
              Height = 16
              Caption = #352'tevilo oseb:'
              FocusControl = edOseb
            end
            object Labelstotrok: TLabel
              Left = 358
              Top = 58
              Width = 72
              Height = 16
              Caption = 'Pla'#269'lj. otrok:'
            end
            object btnTipProst: TButton
              Left = 530
              Top = 0
              Width = 28
              Height = 25
              ImageAlignment = iaCenter
              ImageIndex = 374
              Images = frmStylesRcp.IkoneRcp
              TabOrder = 2
              TabStop = False
              OnClick = btnTipProstClick
            end
            object edOseb: TDBEdit
              Left = 275
              Top = 55
              Width = 54
              Height = 24
              DataField = 'KOLIKO_OSEB'
              DataSource = dmDolocila.dsDolocila
              TabOrder = 6
              Visible = False
              OnExit = edOsebExit
            end
            object DBRadioGroup1: TDBRadioGroup
              AlignWithMargins = True
              Left = 108
              Top = 21
              Width = 180
              Height = 32
              Margins.Top = 0
              Margins.Bottom = 0
              Columns = 2
              DataField = 'ALI_ZASEDA_LEZ'
              DataSource = dmDolocila.dsDolocila
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'Sobo'
                'Le'#382'i'#353#269'e')
              ParentFont = False
              TabOrder = 3
              Values.Strings = (
                'N'
                'D')
              OnEnter = DBRadioGroup1Enter
              OnExit = DBRadioGroup1Exit
            end
            object edTipProstora: TDBEdit
              Left = 108
              Top = 1
              Width = 54
              Height = 24
              DataField = 'TIP_PROSTORA'
              DataSource = dmDolocila.dsDolocila
              TabOrder = 0
              OnExit = edTipProstoraExit
              OnKeyDown = edTipProstoraKeyDown
            end
            object edSteviloSob: TDBEdit
              Left = 108
              Top = 55
              Width = 54
              Height = 24
              DataField = 'KOLIKO_SOB'
              DataSource = dmDolocila.dsDolocila
              TabOrder = 4
              OnExit = edSteviloSobExit
            end
            object editOseb: TEdit
              Left = 266
              Top = 55
              Width = 54
              Height = 24
              TabOrder = 5
              Text = 'editOseb'
              OnExit = editOsebExit
            end
            object edOtrok: TDBEdit
              Left = 436
              Top = 55
              Width = 54
              Height = 24
              DataField = 'KOLIKO_OTROK'
              DataSource = dmDolocila.dsDolocila
              TabOrder = 7
              OnExit = edOtrokExit
            end
            object edNazivTipaProstora: TEdit
              Left = 170
              Top = 1
              Width = 354
              Height = 24
              TabStop = False
              ReadOnly = True
              TabOrder = 1
              Text = 'ednazivtipprostor'
            end
          end
          object pnlVP: TPanel
            Left = 1
            Top = 1
            Width = 688
            Height = 32
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 0
            object Label11: TLabel
              Left = 23
              Top = 8
              Width = 87
              Height = 16
              Caption = 'Vrsta prostora:'
            end
            object DBRadioGroup2: TDBRadioGroup
              AlignWithMargins = True
              Left = 110
              Top = -4
              Width = 180
              Height = 32
              Margins.Top = 0
              Margins.Bottom = 0
              Columns = 2
              DataField = 'VRSTA_PROSTORA'
              DataSource = dmDolocila.dsDolocila
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'SOBA'
                'DVORANE')
              ParentFont = False
              TabOrder = 0
              Values.Strings = (
                '0'
                '1')
              OnEnter = DBRadioGroup2Enter
              OnExit = DBRadioGroup2Exit
            end
          end
          object pnlOtroci: TPanel
            Left = 1
            Top = 116
            Width = 688
            Height = 115
            Align = alClient
            BevelOuter = bvLowered
            TabOrder = 2
            object Label29: TLabel
              Left = 186
              Top = 10
              Width = 76
              Height = 16
              Caption = #352'tevilo otrok:'
            end
            object Label30: TLabel
              Left = 266
              Top = 10
              Width = 43
              Height = 16
              Caption = 'Popust:'
            end
            object Label31: TLabel
              Left = 577
              Top = 37
              Width = 13
              Height = 13
              Caption = '%'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label32: TLabel
              Left = 577
              Top = 63
              Width = 13
              Height = 13
              Caption = '%'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label33: TLabel
              Left = 577
              Top = 88
              Width = 13
              Height = 13
              Caption = '%'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label37: TLabel
              Left = 23
              Top = 10
              Width = 85
              Height = 16
              Caption = 'Datum rojstva:'
              Visible = False
            end
            object Label41: TLabel
              Left = 653
              Top = 35
              Width = 8
              Height = 16
              Caption = #8364
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label42: TLabel
              Left = 653
              Top = 61
              Width = 8
              Height = 16
              Caption = #8364
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label43: TLabel
              Left = 653
              Top = 86
              Width = 8
              Height = 16
              Caption = #8364
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label44: TLabel
              Left = 119
              Top = 10
              Width = 46
              Height = 16
              Caption = 'Starost:'
            end
            object edOtrok_1: TDBEdit
              Left = 186
              Top = 31
              Width = 50
              Height = 24
              DataField = 'KOLIKO_OTROK'
              DataSource = dmDolocila.dsDolocila
              TabOrder = 2
              OnExit = edOtrok_1Exit
            end
            object edPopId_1: TDBEdit
              Left = 266
              Top = 31
              Width = 36
              Height = 24
              DataField = 'POPUST_ID'
              DataSource = dmDolocila.dsDolocila
              TabOrder = 3
              OnExit = edPopId_1Exit
              OnKeyDown = edPopId_1KeyDown
            end
            object edNazivPop_1: TEdit
              Left = 307
              Top = 31
              Width = 220
              Height = 24
              TabStop = False
              ReadOnly = True
              TabOrder = 4
            end
            object edPopP_1: TDBEdit
              Left = 533
              Top = 31
              Width = 38
              Height = 24
              TabStop = False
              DataField = 'POPUST_PROC'
              DataSource = dmDolocila.dsDolocila
              ReadOnly = True
              TabOrder = 5
            end
            object edOtrok_2: TDBEdit
              Left = 186
              Top = 57
              Width = 50
              Height = 24
              DataField = 'KOLIKO_OTROK_1'
              DataSource = dmDolocila.dsDolocila
              TabOrder = 9
              OnExit = edOtrok_2Exit
            end
            object edPopId_2: TDBEdit
              Left = 266
              Top = 57
              Width = 36
              Height = 24
              DataField = 'POPUST_ID_1'
              DataSource = dmDolocila.dsDolocila
              TabOrder = 10
              OnExit = edPopId_2Exit
              OnKeyDown = edPopId_2KeyDown
            end
            object edNazivPop_2: TEdit
              Left = 307
              Top = 57
              Width = 220
              Height = 24
              TabStop = False
              ReadOnly = True
              TabOrder = 11
            end
            object edPopP_2: TDBEdit
              Left = 533
              Top = 57
              Width = 38
              Height = 24
              TabStop = False
              DataField = 'POPUST_PROC_1'
              DataSource = dmDolocila.dsDolocila
              ReadOnly = True
              TabOrder = 12
            end
            object edOtrok_3: TDBEdit
              Left = 186
              Top = 83
              Width = 50
              Height = 24
              DataField = 'KOLIKO_OTROK_2'
              DataSource = dmDolocila.dsDolocila
              TabOrder = 16
              OnExit = edOtrok_3Exit
            end
            object edPopId_3: TDBEdit
              Left = 266
              Top = 83
              Width = 36
              Height = 24
              DataField = 'POPUST_ID_2'
              DataSource = dmDolocila.dsDolocila
              TabOrder = 17
              OnExit = edPopId_3Exit
              OnKeyDown = edPopId_3KeyDown
            end
            object edNazivPop_3: TEdit
              Left = 307
              Top = 83
              Width = 220
              Height = 24
              TabStop = False
              ReadOnly = True
              TabOrder = 18
            end
            object edPopP_3: TDBEdit
              Left = 533
              Top = 83
              Width = 38
              Height = 24
              TabStop = False
              DataField = 'POPUST_PROC_2'
              DataSource = dmDolocila.dsDolocila
              ReadOnly = True
              TabOrder = 19
            end
            object dbPopZnesek: TDBEdit
              Left = 597
              Top = 31
              Width = 50
              Height = 24
              DataField = 'POPUST_ZNES'
              DataSource = dmDolocila.dsDolocila
              Enabled = False
              TabOrder = 6
              Visible = False
              OnExit = dbPopZnesekExit
            end
            object dbPopZnesek1: TDBEdit
              Left = 597
              Top = 57
              Width = 50
              Height = 24
              DataField = 'POPUST_ZNES_1'
              DataSource = dmDolocila.dsDolocila
              Enabled = False
              TabOrder = 13
              Visible = False
              OnExit = dbPopZnesek1Exit
            end
            object dbPopZnesek2: TDBEdit
              Left = 597
              Top = 83
              Width = 50
              Height = 24
              DataField = 'POPUST_ZNES_2'
              DataSource = dmDolocila.dsDolocila
              Enabled = False
              TabOrder = 20
              Visible = False
              OnExit = dbPopZnesek2Exit
            end
            object cxDBDateEdit1: TcxDBDateEdit
              Left = 23
              Top = 32
              DataBinding.DataField = 'DATUM_1'
              DataBinding.DataSource = dmDolocila.dsDolocila
              Properties.AutoSelect = False
              Properties.ClearKey = 46
              Properties.InputKind = ikRegExpr
              Properties.OnEditValueChanged = cxDBDateEdit1PropertiesEditValueChanged
              Style.BorderStyle = ebs3D
              TabOrder = 0
              Visible = False
              Width = 90
            end
            object cxDBDateEdit2: TcxDBDateEdit
              Left = 23
              Top = 57
              DataBinding.DataField = 'DATUM_2'
              DataBinding.DataSource = dmDolocila.dsDolocila
              Properties.AutoSelect = False
              Properties.ClearKey = 46
              Properties.InputKind = ikRegExpr
              Properties.OnEditValueChanged = cxDBDateEdit2PropertiesEditValueChanged
              Style.BorderStyle = ebs3D
              TabOrder = 7
              Visible = False
              Width = 90
            end
            object cxDBDateEdit3: TcxDBDateEdit
              Left = 23
              Top = 83
              DataBinding.DataField = 'DATUM_3'
              DataBinding.DataSource = dmDolocila.dsDolocila
              Properties.AutoSelect = False
              Properties.ClearKey = 46
              Properties.InputKind = ikRegExpr
              Properties.OnEditValueChanged = cxDBDateEdit3PropertiesEditValueChanged
              Style.BorderStyle = ebs3D
              TabOrder = 14
              Visible = False
              Width = 90
            end
            object edStarost_1: TcxDBSpinEdit
              Left = 119
              Top = 32
              DataBinding.DataField = 'STAROST_1'
              DataBinding.DataSource = dmDolocila.dsDolocila
              Properties.Alignment.Horz = taLeftJustify
              Properties.AssignedValues.MinValue = True
              Properties.ClearKey = 46
              Properties.ImmediatePost = True
              Properties.MaxValue = 18.000000000000000000
              Properties.SpinButtons.Visible = False
              Properties.UseNullString = True
              Properties.OnEditValueChanged = edStarost_1PropertiesEditValueChanged
              TabOrder = 1
              OnExit = edStarost_1Exit
              Width = 40
            end
            object edStarost_2: TcxDBSpinEdit
              Left = 119
              Top = 57
              DataBinding.DataField = 'STAROST_2'
              DataBinding.DataSource = dmDolocila.dsDolocila
              Properties.Alignment.Horz = taLeftJustify
              Properties.AssignedValues.MinValue = True
              Properties.ClearKey = 46
              Properties.ImmediatePost = True
              Properties.MaxValue = 18.000000000000000000
              Properties.SpinButtons.Visible = False
              Properties.UseNullString = True
              Properties.OnEditValueChanged = edStarost_2PropertiesEditValueChanged
              TabOrder = 8
              OnExit = edStarost_2Exit
              Width = 40
            end
            object edStarost_3: TcxDBSpinEdit
              Left = 119
              Top = 83
              DataBinding.DataField = 'STAROST_3'
              DataBinding.DataSource = dmDolocila.dsDolocila
              Properties.Alignment.Horz = taLeftJustify
              Properties.AssignedValues.MinValue = True
              Properties.ClearKey = 46
              Properties.ImmediatePost = True
              Properties.MaxValue = 18.000000000000000000
              Properties.SpinButtons.Visible = False
              Properties.UseNullString = True
              Properties.OnEditValueChanged = edStarost_3PropertiesEditValueChanged
              TabOrder = 15
              OnExit = edStarost_3Exit
              Width = 40
            end
          end
        end
      end
    end
    object cpStatNivoji: TCategoryPanel
      Top = 306
      Height = 135
      Caption = 'S T A T I S T I '#268' N I   N I V O J I'
      TabOrder = 2
      OnCollapse = cpStatNivojiCollapse
      OnExpand = cpStatNivojiExpand
      ExplicitWidth = 132
      object pnlStatNivoji: TPanel
        Left = 0
        Top = 0
        Width = 1153
        Height = 110
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        ExplicitWidth = 130
        object Label10: TLabel
          Left = 23
          Top = 6
          Width = 58
          Height = 16
          Caption = 'Tip gosta:'
          FocusControl = edTipGosta
        end
        object LabelTP: TLabel
          Left = 23
          Top = 32
          Width = 83
          Height = 16
          Caption = 'Tip programa:'
          FocusControl = edTipProgram
        end
        object btnTipG: TButton
          Left = 532
          Top = 2
          Width = 28
          Height = 25
          ImageAlignment = iaCenter
          ImageIndex = 374
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 2
          TabStop = False
          OnClick = btnTipGClick
        end
        object btnTipP: TButton
          Left = 532
          Top = 28
          Width = 28
          Height = 25
          ImageAlignment = iaCenter
          ImageIndex = 374
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 5
          TabStop = False
          OnClick = btnTipPClick
        end
        object edTipGosta: TDBEdit
          Left = 110
          Top = 3
          Width = 54
          Height = 24
          DataField = 'TIP_GOST_ID'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 0
          OnExit = edTipGostaExit
          OnKeyDown = edTipGostaKeyDown
        end
        object edNazivTipaGosta: TEdit
          Left = 170
          Top = 3
          Width = 357
          Height = 24
          TabStop = False
          ReadOnly = True
          TabOrder = 1
          Text = 'edNazivTipaGosta'
        end
        object edTipProgram: TDBEdit
          Left = 110
          Top = 29
          Width = 54
          Height = 24
          DataField = 'TIP_PROGRAM_ID'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 3
          OnExit = edTipProgramExit
          OnKeyDown = edTipProgramKeyDown
        end
        object edNazivTipaProg: TEdit
          Left = 170
          Top = 29
          Width = 357
          Height = 24
          TabStop = False
          ReadOnly = True
          TabOrder = 4
          Text = 'edNazivTipaProg'
        end
        object PanelPK: TPanel
          Left = 0
          Top = 55
          Width = 1153
          Height = 25
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 6
          ExplicitWidth = 130
          object Label25: TLabel
            Left = 23
            Top = 3
            Width = 86
            Height = 16
            Caption = 'Prodajni kanal:'
          end
          object btnProdKanal: TButton
            Left = 532
            Top = -1
            Width = 28
            Height = 25
            ImageAlignment = iaCenter
            ImageIndex = 374
            Images = frmStylesRcp.IkoneRcp
            TabOrder = 2
            TabStop = False
            OnClick = btnProdKanalClick
          end
          object edProdKanal: TDBEdit
            Left = 110
            Top = 0
            Width = 54
            Height = 24
            DataField = 'TIP_PK_ID'
            DataSource = dmDolocila.dsDolocila
            TabOrder = 0
            OnExit = edProdKanalExit
            OnKeyDown = edProdKanalKeyDown
          end
          object edNazivProdKanal: TEdit
            Left = 170
            Top = 0
            Width = 357
            Height = 24
            TabStop = False
            ReadOnly = True
            TabOrder = 1
            Text = 'edNazivProdKanal'
          end
        end
        object pnlPromoK: TPanel
          Left = 0
          Top = 80
          Width = 1153
          Height = 30
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 7
          ExplicitWidth = 130
          object Label36: TLabel
            Left = 23
            Top = 4
            Width = 73
            Height = 16
            Caption = 'Promo koda:'
          end
          object dbPromokoda: TDBEdit
            Left = 110
            Top = 1
            Width = 417
            Height = 24
            DataField = 'PROMO_KODA'
            DataSource = dmDolocila.dsDolocila
            TabOrder = 0
          end
        end
      end
    end
    object cpPodatkiGosta: TCategoryPanel
      Top = 139
      Height = 167
      Caption = 'P O D A T K I   O   G O S T U'
      TabOrder = 1
      OnCollapse = cpPodatkiGostaCollapse
      OnExpand = cpPodatkiGostaExpand
      ExplicitWidth = 132
      object pnlPodatkiGosta: TPanel
        Left = 0
        Top = 0
        Width = 1153
        Height = 89
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        ExplicitWidth = 130
        object Label4: TLabel
          Left = 23
          Top = 6
          Width = 30
          Height = 16
          Caption = 'Gost:'
          FocusControl = edGost
        end
        object Label24: TLabel
          Left = 23
          Top = 32
          Width = 44
          Height = 16
          Caption = 'Dr'#382'ava:'
        end
        object Label14: TLabel
          Left = 23
          Top = 62
          Width = 30
          Height = 16
          Caption = 'Spol:'
        end
        object btnGost: TButton
          Left = 532
          Top = 2
          Width = 28
          Height = 25
          ImageAlignment = iaCenter
          ImageIndex = 374
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 2
          TabStop = False
          OnClick = btnGostClick
        end
        object btnVsebGost: TButton
          Left = 567
          Top = 2
          Width = 28
          Height = 25
          Hint = 'Prijave gosta'
          ImageAlignment = iaCenter
          ImageIndex = 217
          Images = frmStylesRcp.IkoneRcp
          ParentShowHint = False
          ShowHint = True
          TabOrder = 3
          TabStop = False
          OnClick = btnVsebGostClick
        end
        object btnDrzava: TButton
          Left = 532
          Top = 28
          Width = 28
          Height = 25
          ImageAlignment = iaCenter
          ImageIndex = 374
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 6
          TabStop = False
          OnClick = btnDrzavaClick
        end
        object grdSubGost: TwwDBGrid
          Left = 554
          Top = 31
          Width = 900
          Height = 67
          TabStop = False
          Selected.Strings = (
            'NAZIV'#9'25'#9'NAZIV'
            'NAS_KRAJ'#9'16'#9'NAS_KRAJ'
            'NAS_ULICA'#9'20'#9'NAS_ULICA'
            'OZNAKA'#9'5'#9'OZNAKA'
            'DAT_ROJSTVA'#9'10'#9'DAT_ROJSTVA'
            'CRM'#9'10'#9'CRM'
            'CrmId'#9'10'#9'CrmId'
            'STATUS'#9'10'#9'STATUS'
            'EMAIL'#9'25'#9'EMAIL'
            'TEL'#9'15'#9'TEL'
            'TEL_GSM'#9'15'#9'TEL_GSM'
            'OPOMBA'#9'100'#9'OPOMBA'
            'POZOR'#9'1'#9'POZOR'
            'ZZZS'#9'2'#9'ZZZS')
          IniAttributes.Delimiter = ';;'
          IniAttributes.UnicodeIniFile = False
          TitleColor = clBtnFace
          FixedCols = 0
          ShowHorzScrollBar = True
          BorderStyle = bsNone
          Ctl3D = False
          DataSource = dsSubGost
          KeyOptions = []
          Options = [dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
          ParentCtl3D = False
          TabOrder = 11
          TitleAlignment = taLeftJustify
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = 'Tahoma'
          TitleFont.Style = []
          TitleLines = 1
          TitleButtons = False
          Visible = False
          OnCalcCellColors = grdSubGostCalcCellColors
          OnDblClick = grdSubGostDblClick
          OnExit = grdSubGostExit
          OnKeyDown = grdSubGostKeyDown
          DoubleBuffered = False
          ParentDoubleBuffered = False
          object Label27: TLabel
            Left = 115
            Top = 19
            Width = 31
            Height = 16
            Caption = 'Cenik'
          end
        end
        object edNazivGosta: TDBEdit
          Left = 110
          Top = 3
          Width = 319
          Height = 24
          CharCase = ecUpperCase
          DataField = 'NAZIV_OSEBA'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 0
          OnChange = edNazivGostaChange
          OnEnter = edNazivGostaEnter
          OnExit = edNazivGostaExit
          OnKeyDown = edNazivGostaKeyDown
        end
        object edGost: TDBEdit
          Left = 435
          Top = 3
          Width = 92
          Height = 24
          DataField = 'GOST_ID'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 1
          OnEnter = edGostEnter
          OnExit = edGostExit
          OnKeyDown = edNazivGostaKeyDown
        end
        object edDrzava: TDBEdit
          Left = 110
          Top = 29
          Width = 79
          Height = 24
          DataField = 'DRZAVA_ID'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 4
          OnExit = edDrzavaExit
          OnKeyDown = edDrzavaKeyDown
        end
        object edNazivDrzava: TEdit
          Left = 195
          Top = 29
          Width = 332
          Height = 24
          TabStop = False
          ReadOnly = True
          TabOrder = 5
          Text = 'edNazivDrzava'
        end
        object cbVrstaC: TwwDBLookupCombo
          Left = 617
          Top = 72
          Width = 266
          Height = 24
          TabStop = False
          DropDownAlignment = taLeftJustify
          Selected.Strings = (
            'NAZIV'#9'20'#9'NAZIV'#9'F')
          LookupTable = sqlCeniki
          LookupField = 'NAZIV'
          Style = csDropDownList
          TabOrder = 12
          Visible = False
          AutoDropDown = True
          ShowButton = True
          SeqSearchOptions = [ssoEnabled, ssoCaseSensitive]
          PreciseEditRegion = False
          AllowClearKey = False
          OnChange = cbVrstaCChange
          OnExit = cbVrstaCExit
        end
        object Panel9: TPanel
          Left = 1005
          Top = 0
          Width = 148
          Height = 89
          Align = alRight
          TabOrder = 10
          Visible = False
          ExplicitLeft = -18
          object lbl_R: TLabel
            Left = 4
            Top = 10
            Width = 19
            Height = 16
            Caption = 'PZ:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clGreen
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl_R_vr: TLabel
            Left = 50
            Top = 10
            Width = 18
            Height = 16
            Caption = '---'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clGreen
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lbl_K: TLabel
            Left = 4
            Top = 31
            Width = 42
            Height = 16
            Caption = 'Stanje:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clGreen
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl_K_vr: TLabel
            Left = 50
            Top = 31
            Width = 18
            Height = 16
            Caption = '---'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clGreen
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object SpeedButton5: TButton
            Left = 6
            Top = 59
            Width = 136
            Height = 24
            Caption = 'PZ - Opomba'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ImageIndex = 123
            ImageMargins.Left = 3
            Images = frmStylesRcp.IkoneRcp
            ParentFont = False
            TabOrder = 0
            TabStop = False
            OnClick = SpeedButton5Click
          end
        end
        object PanelStatusGosta: TPanel
          Left = 596
          Top = 0
          Width = 253
          Height = 89
          BevelOuter = bvNone
          TabOrder = 8
          object LabelStatusOdobril: TLabel
            Left = 5
            Top = 32
            Width = 90
            Height = 16
            AutoSize = False
            Caption = 'Status odobril:'
          end
          object Label26: TLabel
            Left = 8
            Top = 6
            Width = 80
            Height = 16
            AutoSize = False
            Caption = 'Status gosta:'
          end
          object edOseba: TDBEdit
            Left = 94
            Top = 28
            Width = 150
            Height = 24
            DataField = 'OSEBA_ID_STAT'
            DataSource = dmDolocila.dsDolocila
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            OnExit = edOsebaExit
            OnKeyDown = edOsebaKeyDown
          end
          object edNazivOseba: TEdit
            Left = 5
            Top = 54
            Width = 239
            Height = 24
            TabStop = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ReadOnly = True
            TabOrder = 2
            Text = 'edNazivOseba'
          end
          object cbStatGost: TDBLookupComboBox
            Left = 94
            Top = 3
            Width = 150
            Height = 24
            DataField = 'STATUS_GOSTA'
            DataSource = dmDolocila.dsDolocila
            KeyField = 'STATUS_GOSTA_ID'
            ListField = 'NAZIV'
            ListSource = dmGosti.dsStatusGosta
            TabOrder = 0
            OnExit = cbStatGostExit
          end
        end
        object rgSpol: TcxDBRadioGroup
          AlignWithMargins = True
          Left = 110
          Top = 56
          Alignment = alCenterCenter
          DataBinding.DataField = 'SPOL'
          DataBinding.DataSource = dmDolocila.dsDolocila
          Properties.Columns = 3
          Properties.Items = <
            item
              Caption = 'Mo'#353'ki'
              Value = 'M'
            end
            item
              Caption = #381'enski'
              Value = 'Z'
            end
            item
              Caption = 'Nepodan'
              Value = ' '
            end>
          TabOrder = 7
          Height = 30
          Width = 319
        end
        object edPomembnost: TDBEdit
          Left = 845
          Top = 3
          Width = 150
          Height = 24
          DataField = 'Pomembnost'
          DataSource = dmDolocila.dsDolocila
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 9
          OnExit = edOsebaExit
          OnKeyDown = edOsebaKeyDown
        end
      end
      object pnlTel: TPanel
        Left = 0
        Top = 89
        Width = 1153
        Height = 50
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 1
        ExplicitWidth = 130
        object Label12: TLabel
          Left = 23
          Top = 3
          Width = 48
          Height = 16
          Caption = 'Telefon:'
        end
        object Label13: TLabel
          Left = 305
          Top = 3
          Width = 25
          Height = 16
          Caption = 'Fax:'
        end
        object Label15: TLabel
          Left = 23
          Top = 29
          Width = 41
          Height = 16
          Caption = 'E-mail:'
        end
        object dbTel: TDBEdit
          Left = 110
          Top = 0
          Width = 191
          Height = 24
          DataField = 'TEL'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 0
        end
        object dbFax: TDBEdit
          Left = 336
          Top = 0
          Width = 191
          Height = 24
          DataField = 'FAX'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 1
        end
        object dbEmail: TDBEdit
          Left = 110
          Top = 26
          Width = 417
          Height = 24
          DataField = 'EMAIL'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 2
          OnExit = dbEmailExit
        end
      end
    end
    object cpSplosno: TCategoryPanel
      Top = 0
      Height = 139
      Caption = 'S P L O '#352' N O'
      TabOrder = 0
      OnCollapse = cpSplosnoCollapse
      OnExpand = cpSplosnoExpand
      ExplicitWidth = 132
      object Label17: TLabel
        Left = 23
        Top = 6
        Width = 37
        Height = 16
        Caption = 'Obrat:'
      end
      object Obdobje: TLabel
        Left = 23
        Top = 32
        Width = 71
        Height = 16
        Caption = 'Obdobje od:'
      end
      object Label28: TLabel
        Left = 240
        Top = 33
        Width = 25
        Height = 16
        Caption = 'Ura:'
      end
      object Label18: TLabel
        Left = 322
        Top = 33
        Width = 64
        Height = 16
        Caption = #352'tevilo dni:'
      end
      object Label1: TLabel
        Left = 419
        Top = 33
        Width = 19
        Height = 16
        Caption = 'do:'
      end
      object Label2: TLabel
        Left = 23
        Top = 58
        Width = 54
        Height = 16
        Caption = 'Agencija:'
        FocusControl = edPartner
      end
      object Label45: TLabel
        Left = 550
        Top = 7
        Width = 45
        Height = 16
        Caption = 'Verzija:'
        Visible = False
      end
      object SpeedButton3: TButton
        Left = 567
        Top = 55
        Width = 28
        Height = 25
        Hint = 'Opomba iz pogodbe'
        ImageAlignment = iaCenter
        ImageIndex = 123
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 11
        TabStop = False
        OnClick = SpeedButton3Click
      end
      object btnPartner: TButton
        Left = 532
        Top = 55
        Width = 28
        Height = 25
        ImageAlignment = iaCenter
        ImageIndex = 374
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 10
        TabStop = False
        OnClick = btnPartnerClick
      end
      object cbObrat: TComboBox
        Left = 110
        Top = 3
        Width = 417
        Height = 24
        DropDownCount = 45
        TabOrder = 0
        Text = 'cbObrat'
        OnChange = cbObratChange
        OnExit = cbObratExit
      end
      object edObdobjeOd: TwwDBDateTimePicker
        Left = 110
        Top = 29
        Width = 88
        Height = 24
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'Tahoma'
        CalendarAttributes.Font.Style = []
        DataField = 'DATUM_ZAC'
        DataSource = dmDolocila.dsDolocila
        Epoch = 1950
        ShowButton = True
        TabOrder = 2
        DisplayFormat = 'dd.mm.yyyy'
        OnEnter = edObdobjeOdEnter
        OnExit = edObdobjeOdExit
      end
      object DTdatum_zac: TwwDBDateTimePicker
        Left = 204
        Top = 29
        Width = 30
        Height = 24
        TabStop = False
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'Tahoma'
        CalendarAttributes.Font.Style = []
        DataField = 'DATUM_ZAC'
        DataSource = dmDolocila.dsDolocila
        Epoch = 1950
        Enabled = False
        ReadOnly = True
        ShowButton = False
        TabOrder = 3
        DisplayFormat = 'ddd'
      end
      object dt_uraprihoda: TwwDBDateTimePicker
        Left = 268
        Top = 29
        Width = 48
        Height = 24
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'Tahoma'
        CalendarAttributes.Font.Style = []
        CalendarAttributes.Options = []
        DataField = 'URA_PRIHODA'
        DataSource = dmDolocila.dsDolocila
        Epoch = 1950
        ShowButton = False
        TabOrder = 4
        UnboundDataType = wwDTEdtTime
        DisplayFormat = 'hh:mm'
      end
      object edDni: TEdit
        Left = 387
        Top = 29
        Width = 26
        Height = 24
        TabOrder = 5
        Text = 'edDni'
        OnChange = edDniChange
        OnExit = edDniExit
      end
      object edObdobjeDo: TwwDBDateTimePicker
        Left = 439
        Top = 29
        Width = 88
        Height = 24
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'Tahoma'
        CalendarAttributes.Font.Style = []
        DataField = 'DATUM_KON'
        DataSource = dmDolocila.dsDolocila
        Epoch = 1950
        ShowButton = True
        TabOrder = 6
        DisplayFormat = 'dd.mm.yyyy'
        OnExit = edObdobjeDoExit
      end
      object dt_datum_kon: TwwDBDateTimePicker
        Left = 532
        Top = 29
        Width = 30
        Height = 24
        TabStop = False
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'Tahoma'
        CalendarAttributes.Font.Style = []
        DataField = 'DATUM_KON'
        DataSource = dmDolocila.dsDolocila
        Epoch = 1950
        Enabled = False
        ReadOnly = True
        ShowButton = False
        TabOrder = 7
        DisplayFormat = 'ddd'
      end
      object edPartner: TDBEdit
        Left = 110
        Top = 55
        Width = 88
        Height = 24
        DataField = 'PARTNER_ID'
        DataSource = dmDolocila.dsDolocila
        TabOrder = 8
        OnExit = edPartnerExit
        OnKeyDown = edPartnerKeyDown
      end
      object edNazivPartnerja: TEdit
        Left = 204
        Top = 55
        Width = 323
        Height = 24
        TabStop = False
        ReadOnly = True
        TabOrder = 9
        Text = 'edNazivPartnerja'
      end
      object PanelObracunTT: TPanel
        Left = 676
        Top = 0
        Width = 281
        Height = 83
        Align = alRight
        TabOrder = 14
        ExplicitLeft = -347
        object Label38: TLabel
          Left = 4
          Top = 6
          Width = 115
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Obra'#269'un TT:'
        end
        object Label3: TLabel
          Left = 4
          Top = 33
          Width = 115
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Obra'#269'un prijavnine:'
        end
        object cbObracTT: TcxComboBox
          Left = 125
          Top = 3
          Properties.DropDownListStyle = lsFixedList
          Properties.Items.Strings = (
            'Hotelski ra'#269'un'
            'Prosti ra'#269'un')
          Properties.OnChange = cbObracTTChange
          TabOrder = 0
          Width = 150
        end
        object cbObracPrij: TcxComboBox
          Left = 125
          Top = 29
          Properties.DropDownListStyle = lsFixedList
          Properties.Items.Strings = (
            'Hotelski ra'#269'un'
            'Prosti ra'#269'un')
          Properties.OnChange = cbObracPrijChange
          TabOrder = 1
          Width = 150
        end
      end
      object pnlStatus: TPanel
        Left = 957
        Top = 0
        Width = 196
        Height = 83
        Align = alRight
        TabOrder = 15
        Visible = False
        ExplicitLeft = -66
        object Label35: TLabel
          Left = 6
          Top = 6
          Width = 41
          Height = 16
          Caption = 'Status:'
        end
        object lblOpcija: TLabel
          Left = 6
          Top = 58
          Width = 41
          Height = 16
          Caption = 'Opcija:'
        end
        object cbStatus: TComboBox
          Left = 6
          Top = 25
          Width = 181
          Height = 24
          Style = csDropDownList
          TabOrder = 0
          OnChange = cbStatusChange
          OnExit = cbStatusExit
          Items.Strings = (
            'Nepotrjena'
            'Potrjena'
            'Pogodbena'
            'Informativna'
            'Ponudba'
            'Napotnica')
        end
        object edOpcija: TDBEdit
          Left = 53
          Top = 55
          Width = 64
          Height = 24
          AutoSelect = False
          DataField = 'DAT_OPCIJA'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 1
          OnChange = edOpcijaChange
          OnExit = edOpcijaExit
        end
      end
      object edOpisPog: TDBEdit
        Left = 599
        Top = 55
        Width = 241
        Height = 24
        TabStop = False
        DataField = 'OpisPog'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        ReadOnly = True
        TabOrder = 12
      end
      object cbVerzija: TcxDBComboBox
        Left = 599
        Top = 3
        TabStop = False
        DataBinding.DataField = 'VERZIJA'
        DataBinding.DataSource = dmDolocila.dsDolocila
        Properties.CharCase = ecUpperCase
        Properties.DropDownListStyle = lsEditFixedList
        Properties.DropDownRows = 9
        Properties.Items.Strings = (
          'A'
          'B'
          'C'
          'D'
          'E'
          'F'
          'G'
          'H'
          'I')
        Properties.MaxLength = 1
        TabOrder = 1
        Width = 50
      end
      object pnlPlacnik: TPanel
        Left = 0
        Top = 83
        Width = 1153
        Height = 30
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 13
        ExplicitWidth = 130
        object Label46: TLabel
          Left = 23
          Top = 4
          Width = 44
          Height = 16
          Caption = 'Pla'#269'nik:'
        end
        object edPlacnik: TDBEdit
          Left = 110
          Top = 1
          Width = 88
          Height = 24
          DataField = 'NAR_PARTNER_ID'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 0
          OnExit = edPlacnikExit
          OnKeyDown = edPlacnikKeyDown
        end
        object btnPlacnik: TButton
          Left = 533
          Top = 0
          Width = 28
          Height = 26
          ImageAlignment = iaCenter
          ImageIndex = 374
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 1
          TabStop = False
          OnClick = btnPlacnikClick
        end
        object edNazivPlacnika: TEdit
          Left = 204
          Top = 1
          Width = 323
          Height = 24
          TabStop = False
          ReadOnly = True
          TabOrder = 2
          Text = 'edNazivPlacnika'
        end
      end
    end
  end
  object ScrollBox1: TScrollBox
    Left = 1191
    Top = 0
    Width = 245
    Height = 811
    Align = alRight
    TabOrder = 3
    OnMouseWheelDown = ScrollBox1MouseWheelDown
    OnMouseWheelUp = ScrollBox1MouseWheelUp
    ExplicitLeft = 168
    ExplicitHeight = 209
    object MemoGis2: TMemo
      AlignWithMargins = True
      Left = 3
      Top = 291
      Width = 218
      Height = 165
      Align = alTop
      Lines.Strings = (
        '')
      ScrollBars = ssVertical
      TabOrder = 1
      OnChange = MemoGis2Change
    end
    object MemoHis2: TMemo
      AlignWithMargins = True
      Left = 3
      Top = 29
      Width = 218
      Height = 230
      Align = alTop
      ScrollBars = ssVertical
      TabOrder = 0
      OnChange = MemoHis2Change
      OnEnter = MemoHis2Enter
      OnExit = MemoHis2Exit
    end
    object MemoPog2: TMemo
      AlignWithMargins = True
      Left = 3
      Top = 624
      Width = 218
      Height = 337
      Align = alTop
      Lines.Strings = (
        '')
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 3
    end
    object MemoZis2: TMemo
      AlignWithMargins = True
      Left = 3
      Top = 488
      Width = 218
      Height = 104
      Align = alTop
      Lines.Strings = (
        '')
      ScrollBars = ssVertical
      TabOrder = 2
      OnChange = MemoZis2Change
    end
    object pnlOpombeGospNaslov: TPanel
      AlignWithMargins = True
      Left = 3
      Top = 265
      Width = 218
      Height = 20
      Align = alTop
      Alignment = taLeftJustify
      Caption = ' Opombe Gospodinjstvo'
      Color = 14342874
      ParentBackground = False
      TabOrder = 4
    end
    object pnlOpombePogodbeNaslov: TPanel
      AlignWithMargins = True
      Left = 3
      Top = 598
      Width = 218
      Height = 20
      Align = alTop
      Alignment = taLeftJustify
      Caption = ' Opombe Pogodbe'
      Color = 14342874
      ParentBackground = False
      TabOrder = 5
    end
    object pnlOpombeRezNaslov: TPanel
      AlignWithMargins = True
      Left = 3
      Top = 3
      Width = 218
      Height = 20
      Align = alTop
      Alignment = taLeftJustify
      Caption = ' Opombe Recepcija'
      Color = 14342874
      ParentBackground = False
      TabOrder = 6
    end
    object pnlOpombeZdrNaslov: TPanel
      AlignWithMargins = True
      Left = 3
      Top = 462
      Width = 218
      Height = 20
      Align = alTop
      Alignment = taLeftJustify
      Caption = ' Opombe Zdravstvo'
      Color = 14342874
      ParentBackground = False
      TabOrder = 7
    end
  end
  object pnlOpombeDolocila: TPanel
    Left = 1181
    Top = 0
    Width = 10
    Height = 811
    Align = alRight
    TabOrder = 4
    ExplicitLeft = 158
    ExplicitHeight = 209
  end
  object sqlCeniki: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select NAZIV,CENIK_ID'
      'from VRSTA_CENIKA'
      'where VRSTA<2'
      '  and REC_ZDR=1'
      '  and (CENIK_ID in (999999,999998,:MaxPogCen) OR'
      '       CENIK_ID in (select distinct POGODBA_ID from CENIK'
      '                     where CENIK.OBRAT_ID = :Obrat'
      '                       and CENIK.DAT_VELJ_OD <= :DatDo'
      '                       and CENIK.DAT_VELJ_DO >= :DatOd'
      '                       and CENIK.POGODBA_ID >= :MaxPogCen))'
      'order by NAZIV'
      '')
    Left = 1108
    Top = 21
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
  object sqlSubGost: TFDQuery
    OnCalcFields = sqlSubGostCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select GOST.NAZIV, GOST.SPOL, GOST.DAT_ROJSTVA, GOST.DRZAVA_ID, ' +
        'DRZAVA.OZNAKA, LPAD('#39' '#39',10) CRM,'
      
        '       SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NA' +
        'ZIV,'#39'Otrok'#39',null,STATUS_GOSTA.NAZIV)),1,8) as Status,'
      
        '       GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ, GOST.TEL, ' +
        'GOST.TEL_GSM, GOST.FAX, GOST.EMAIL,'
      
        '       GOST.GOST_ID, GOST.POPUST_ID, GOST.ODSTOTEK, SUBSTR(GOST.' +
        'OPOMBA,1,100) as OPOMBA,'
      '       GOST.PARTNER_ID,'
      
        '       case when STATUS_GOSTA.STATUS='#39'2'#39' then STATUS_GOSTA.STATU' +
        'S else '#39#39' end POZOR,'
      '       case when coalesce(ZZZSSTEV,'#39' '#39')<>'#39' '#39' then '#39'DA'#39' end ZZZS'
      'from GOST, DRZAVA, STATUS_GOSTA'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      '  and GOST.NAZIV like :Naz')
    Left = 856
    Top = 20
    ParamData = <
      item
        Name = 'Naz'
        DataType = ftString
        ParamType = ptInput
        Value = #352'TANDEKER IGOR'
      end>
    object sqlSubGostNAZIV: TStringField
      DisplayWidth = 25
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlSubGostNAS_KRAJ: TStringField
      DisplayWidth = 16
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object sqlSubGostNAS_ULICA: TStringField
      DisplayWidth = 20
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object sqlSubGostOZNAKA: TStringField
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlSubGostDAT_ROJSTVA: TDateTimeField
      DisplayWidth = 10
      FieldName = 'DAT_ROJSTVA'
    end
    object sqlSubGostCRM: TStringField
      DisplayWidth = 10
      FieldName = 'CRM'
      Size = 10
    end
    object sqlSubGostCrmId: TStringField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'CrmId'
      Size = 10
      Calculated = True
    end
    object sqlSubGostSTATUS: TStringField
      DisplayWidth = 10
      FieldName = 'STATUS'
    end
    object sqlSubGostEMAIL: TStringField
      DisplayWidth = 25
      FieldName = 'EMAIL'
      Size = 50
    end
    object sqlSubGostTEL: TStringField
      DisplayWidth = 15
      FieldName = 'TEL'
      Size = 50
    end
    object sqlSubGostTEL_GSM: TStringField
      DisplayWidth = 15
      FieldName = 'TEL_GSM'
      Size = 100
    end
    object sqlSubGostOPOMBA: TStringField
      DisplayWidth = 100
      FieldName = 'OPOMBA'
      Size = 100
    end
    object sqlSubGostPOZOR: TStringField
      DisplayWidth = 1
      FieldName = 'POZOR'
      Size = 1
    end
    object sqlSubGostZZZS: TStringField
      DisplayWidth = 2
      FieldName = 'ZZZS'
      Origin = 'ZZZS'
      FixedChar = True
      Size = 2
    end
    object sqlSubGostPARTNER_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'PARTNER_ID'
      Visible = False
    end
    object sqlSubGostSPOL: TStringField
      DisplayWidth = 3
      FieldName = 'SPOL'
      Visible = False
      Size = 1
    end
    object sqlSubGostNAS_POSTA: TStringField
      DisplayWidth = 8
      FieldName = 'NAS_POSTA'
      Visible = False
      Size = 9
    end
    object sqlSubGostDRZAVA_ID: TFloatField
      DisplayWidth = 5
      FieldName = 'DRZAVA_ID'
      Visible = False
    end
    object sqlSubGostFAX: TStringField
      FieldName = 'FAX'
      Visible = False
      Size = 50
    end
    object sqlSubGostGOST_ID: TFloatField
      FieldName = 'GOST_ID'
      Visible = False
    end
    object sqlSubGostPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
      Visible = False
    end
    object sqlSubGostODSTOTEK: TFloatField
      FieldName = 'ODSTOTEK'
      Visible = False
    end
  end
  object dsSubGost: TwwDataSource
    DataSet = sqlSubGost
    Left = 946
    Top = 22
  end
  object sqlStoritveRezerv: TFDQuery
    OnCalcFields = sqlStoritveRezervCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT VRSTA_STORITVE,STORITEV_ID,CENIK_AI,POGODBA_ID,'
      '       OBLIKA_STORITVE,KOLICINA,CENA,VALUTA_ID,PLACNIK,OBRAT_ID,'
      '       NAC_OBR_STORITEV,AG_POPUST_ODS'
      'FROM REZERV_STORITVE'
      'WHERE REZERVACIJA_ID = :1 AND DOLOCILO_ID = :2')
    Left = 936
    Top = 408
    ParamData = <
      item
        Name = '1'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = '2'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlStoritveRezervVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Origin = 'VRSTA_STORITVE'
      Required = True
    end
    object sqlStoritveRezervSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
      Origin = 'STORITEV_ID'
      Required = True
    end
    object sqlStoritveRezervCENIK_AI: TFloatField
      DisplayLabel = 'Cenik AI'
      FieldName = 'CENIK_AI'
      Origin = 'CENIK_AI'
    end
    object sqlStoritveRezervPOGODBA_ID: TFloatField
      DisplayLabel = 'Pogodba'
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object sqlStoritveRezervOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
      Origin = 'OBLIKA_STORITVE'
    end
    object sqlStoritveRezervKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
    end
    object sqlStoritveRezervCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStoritveRezervVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Origin = 'VALUTA_ID'
    end
    object sqlStoritveRezervPLACNIK: TStringField
      FieldName = 'PLACNIK'
      Origin = 'PLACNIK'
      Size = 3
    end
    object sqlStoritveRezervOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
    end
    object sqlStoritveRezervNazivvrste: TStringField
      DisplayWidth = 12
      FieldKind = fkCalculated
      FieldName = 'Naziv vrste'
      Size = 12
      Calculated = True
    end
    object sqlStoritveRezervNazivstoritve: TStringField
      FieldKind = fkCalculated
      FieldName = 'Naziv storitve'
      Size = 30
      Calculated = True
    end
    object sqlStoritveRezervOznaka: TStringField
      FieldKind = fkCalculated
      FieldName = 'Oznaka'
      Calculated = True
    end
    object sqlStoritveRezervCenaStor: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CenaStor'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStoritveRezervOblika: TStringField
      FieldKind = fkCalculated
      FieldName = 'Oblika'
      Calculated = True
    end
    object sqlStoritveRezervKoliko: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Koliko'
      Calculated = True
    end
    object sqlStoritveRezervMark: TStringField
      FieldKind = fkCalculated
      FieldName = 'Mark'
      Calculated = True
    end
    object sqlStoritveRezervPlacnik_ZDR: TStringField
      FieldKind = fkCalculated
      FieldName = 'Placnik_ZDR'
      Size = 3
      Calculated = True
    end
    object sqlStoritveRezervCenik: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Cenik'
      Size = 30
      Calculated = True
    end
    object sqlStoritveRezervNacObrStor: TStringField
      FieldKind = fkCalculated
      FieldName = 'NacObrStor'
      Calculated = True
    end
    object sqlStoritveRezervNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'
      Origin = 'NAC_OBR_STORITEV'
    end
    object sqlStoritveRezervAG_POPUST_ODS: TFloatField
      FieldName = 'AG_POPUST_ODS'
      Origin = 'AG_POPUST_ODS'
    end
  end
  object dsStoritveRezerv: TDataSource
    DataSet = sqlStoritveRezerv
    Left = 1024
    Top = 408
  end
  object sqlRS_dnevni: TFDQuery
    OnCalcFields = sqlRS_dnevniCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with OSN as'
      '('
      'select RS.REZERVACIJA_ID, RS.DOLOCILO_ID,'
      '       RS.ID_PROFIL, RS.OPIS_PROFIL, RS.KOLICINA,'
      '       RS.VRSTA_STORITVE, VS.NAZIV VRSTA_NAZIV,'
      '       RS.STORITEV_ID, S.NAZIV,'
      '       RS.OBRAT_ID, RS.POGODBA_ID, RS.CENIK_AI,'
      '       RS.DATUM, RS.CENA, RS.VALUTA_ID,'
      '       RS.OBLIKA_STORITVE, RS.NAC_OBR_STORITEV,'
      '       RS.AG_POPUST_ODS, RS.PLACNIK,'
      '       RS.FIKSNA_CENA, RS.OBROKI,'
      '       RS.KUHINJA_ID,'
      '       RS.KUHINJA_ID_K,'
      '       RS.KUHINJA_ID_V,'
      
        '       case when RS.KOLIKO_Z<>0 then case when RS.VRSTA_STORITVE' +
        '=3 then RS.KOLIKO_Z || '#39'x  '#39' ||SM_Z.NAZIV else SM_Z.NAZIV end el' +
        'se null end ZAJTRK,'
      
        '       case when RS.KOLIKO_K<>0 then case when RS.VRSTA_STORITVE' +
        '=3 then RS.KOLIKO_K || '#39'x  '#39' ||SM_K.NAZIV else SM_K.NAZIV end el' +
        'se null end KOSILO,'
      
        '       case when RS.KOLIKO_V<>0 then case when RS.VRSTA_STORITVE' +
        '=3 then RS.KOLIKO_V || '#39'x  '#39' ||SM_V.NAZIV else SM_V.NAZIV end el' +
        'se null end VECERJA,'
      '       RS.KOLIKO_Z, RS.KOLIKO_K, RS.KOLIKO_V'
      'from REZERV_STORITVE_DNEVNI RS'
      
        '     left outer join STORITEV S on S.VRSTA_STORITVE = RS.VRSTA_S' +
        'TORITVE'
      
        '                               and S.STORITEV_ID = RS.STORITEV_I' +
        'D'
      
        '     left outer join VRSTA_STORITVE VS on VS.VRSTA_STORITVE = RS' +
        '.VRSTA_STORITVE'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = RS.KU' +
        'HINJA_ID'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = RS.KU' +
        'HINJA_ID_K'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = RS.KU' +
        'HINJA_ID_V'
      'where RS.REZERVACIJA_ID = :RezId'
      '  and RS.DOLOCILO_ID = :DolId'
      ')'
      'select * from ('
      'select rownum SORT_ID, B.* from ('
      'select OSN.* from OSN'
      'where VRSTA_STORITVE = 3'
      'order by ID_PROFIL,VRSTA_STORITVE, DATUM, STORITEV_ID'
      ') B'
      'union'
      'select rownum + 100 SORT_ID, D.* from ('
      'select OSN.* from OSN'
      'where VRSTA_STORITVE > 3'
      'order by VRSTA_STORITVE, STORITEV_ID, DATUM'
      ') D'
      ')'
      'order by SORT_ID')
    Left = 732
    Top = 446
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 366442
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object sqlRS_dnevniREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      Origin = 'REZERVACIJA_ID'
      Required = True
      Visible = False
    end
    object sqlRS_dnevniDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
      Origin = 'DOLOCILO_ID'
      Required = True
      Visible = False
    end
    object sqlRS_dnevniID_PROFIL: TFloatField
      FieldName = 'ID_PROFIL'
      Origin = 'ID_PROFIL'
      Required = True
      Visible = False
    end
    object sqlRS_dnevniOPIS_PROFIL: TStringField
      FieldName = 'OPIS_PROFIL'
      Origin = 'OPIS_PROFIL'
      Visible = False
      Size = 30
    end
    object sqlRS_dnevniKOLICINA: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
      Required = True
    end
    object sqlRS_dnevniVRSTA_STORITVE: TFloatField
      DisplayLabel = 'Vrsta'
      FieldName = 'VRSTA_STORITVE'
      Origin = 'VRSTA_STORITVE'
      Required = True
      Visible = False
    end
    object sqlRS_dnevniVRSTA_NAZIV: TStringField
      DisplayLabel = 'Vrsta'
      FieldName = 'VRSTA_NAZIV'
      Origin = 'VRSTA_NAZIV'
      Size = 30
    end
    object sqlRS_dnevniSTORITEV_ID: TFloatField
      DisplayLabel = 'Id '
      FieldName = 'STORITEV_ID'
      Origin = 'STORITEV_ID'
      Required = True
      Visible = False
    end
    object sqlRS_dnevniPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
      Required = True
      Visible = False
    end
    object sqlRS_dnevniNAZIV: TStringField
      DisplayLabel = 'Storitev'
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 30
    end
    object sqlRS_dnevniDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DATUM'
      Origin = 'DATUM'
      Required = True
      DisplayFormat = 'dd.mm'
    end
    object sqlRS_dnevniCENA: TFloatField
      DisplayLabel = 'Cena'
      FieldName = 'CENA'
      Origin = 'CENA'
      Required = True
    end
    object sqlRS_dnevniCenik: TStringField
      FieldKind = fkCalculated
      FieldName = 'Cenik'
      Calculated = True
    end
    object sqlRS_dnevniOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      Required = True
      Visible = False
    end
    object sqlRS_dnevniCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      Origin = 'CENIK_AI'
      Required = True
      Visible = False
    end
    object sqlRS_dnevniVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Origin = 'VALUTA_ID'
      Required = True
      Visible = False
    end
    object sqlRS_dnevniOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
      Origin = 'OBLIKA_STORITVE'
      Required = True
      Visible = False
    end
    object sqlRS_dnevniNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'
      Origin = 'NAC_OBR_STORITEV'
      Required = True
      Visible = False
    end
    object sqlRS_dnevniAG_POPUST_ODS: TFloatField
      FieldName = 'AG_POPUST_ODS'
      Origin = 'AG_POPUST_ODS'
      Required = True
      Visible = False
    end
    object sqlRS_dnevniPLACNIK: TStringField
      FieldName = 'PLACNIK'
      Origin = 'PLACNIK'
      Visible = False
      Size = 3
    end
    object sqlRS_dnevniFIKSNA_CENA: TStringField
      FieldName = 'FIKSNA_CENA'
      Origin = 'FIKSNA_CENA'
      Required = True
      Visible = False
      Size = 1
    end
    object sqlRS_dnevniOBROKI: TStringField
      FieldName = 'OBROKI'
      Origin = 'OBROKI'
      Visible = False
      Size = 3
    end
    object sqlRS_dnevniKUHINJA_ID: TFloatField
      FieldName = 'KUHINJA_ID'
      Origin = 'KUHINJA_ID'
      Visible = False
    end
    object sqlRS_dnevniZAJTRK: TStringField
      DisplayLabel = 'Zajtrk'
      FieldName = 'ZAJTRK'
      Origin = 'ZAJTRK'
      Size = 30
    end
    object sqlRS_dnevniKUHINJA_ID_K: TFloatField
      FieldName = 'KUHINJA_ID_K'
      Origin = 'KUHINJA_ID_K'
      Visible = False
    end
    object sqlRS_dnevniKOSILO: TStringField
      DisplayLabel = 'Kosilo'
      FieldName = 'KOSILO'
      Origin = 'KOSILO'
      Size = 30
    end
    object sqlRS_dnevniKUHINJA_ID_V: TFloatField
      FieldName = 'KUHINJA_ID_V'
      Origin = 'KUHINJA_ID_V'
      Visible = False
    end
    object sqlRS_dnevniVECERJA: TStringField
      DisplayLabel = 'Ve'#269'erja'
      FieldName = 'VECERJA'
      Origin = 'VECERJA'
      Size = 30
    end
    object sqlRS_dnevniDatumOd: TDateTimeField
      DisplayLabel = 'Datum'
      FieldKind = fkCalculated
      FieldName = 'DatumOd'
      Calculated = True
    end
    object sqlRS_dnevniDatumDo: TDateTimeField
      DisplayLabel = 'Datum do'
      FieldKind = fkCalculated
      FieldName = 'DatumDo'
      Calculated = True
    end
    object sqlRS_dnevniDat_do: TDateField
      FieldKind = fkCalculated
      FieldName = 'Dat_do'
      Calculated = True
    end
    object sqlRS_dnevniDni: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Dni'
      Calculated = True
    end
    object sqlRS_dnevniPostrezba: TStringField
      FieldKind = fkCalculated
      FieldName = 'Postrezba'
      Calculated = True
    end
    object sqlRS_dnevniKOLIKO_Z: TFloatField
      DisplayLabel = 'Kol.Z'
      FieldName = 'KOLIKO_Z'
      Origin = 'KOLIKO_Z'
    end
    object sqlRS_dnevniKOLIKO_K: TFloatField
      DisplayLabel = 'Kol.K'
      FieldName = 'KOLIKO_K'
      Origin = 'KOLIKO_K'
    end
    object sqlRS_dnevniKOLIKO_V: TFloatField
      DisplayLabel = 'Kol.V'
      FieldName = 'KOLIKO_V'
      Origin = 'KOLIKO_V'
    end
  end
  object dsRS_dnevni: TDataSource
    DataSet = cdsRS_prikaz
    Left = 908
    Top = 462
  end
  object cdsRS_prikaz: TClientDataSet
    Aggregates = <>
    IndexFieldNames = 'VRSTA_STORITVE;DATUMOD;STORITEV_ID'
    Params = <>
    OnCalcFields = cdsRS_prikazCalcFields
    Left = 736
    Top = 504
    object cdsRS_prikazREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      Origin = 'REZERVACIJA_ID'
      Required = True
      Visible = False
    end
    object cdsRS_prikazDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
      Origin = 'DOLOCILO_ID'
      Required = True
      Visible = False
    end
    object cdsRS_prikazID_PROFIL: TFloatField
      FieldName = 'ID_PROFIL'
      Origin = 'ID_PROFIL'
      Required = True
      Visible = False
    end
    object cdsRS_prikazOPIS_PROFIL: TStringField
      FieldName = 'OPIS_PROFIL'
      Origin = 'OPIS_PROFIL'
      Visible = False
      Size = 30
    end
    object cdsRS_prikazKOLICINA: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Kol.'
      DisplayWidth = 10
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
      Required = True
    end
    object cdsRS_prikazVRSTA_STORITVE: TFloatField
      DisplayLabel = 'Vrsta'
      FieldName = 'VRSTA_STORITVE'
      Origin = 'VRSTA_STORITVE'
      Required = True
      Visible = False
    end
    object cdsRS_prikazVRSTA_NAZIV: TStringField
      DisplayLabel = 'Vrsta'
      FieldName = 'VRSTA_NAZIV'
      Origin = 'VRSTA_NAZIV'
      Size = 30
    end
    object cdsRS_prikazSTORITEV_ID: TFloatField
      DisplayLabel = 'Id '
      FieldName = 'STORITEV_ID'
      Origin = 'STORITEV_ID'
      Required = True
      Visible = False
    end
    object cdsRS_prikazPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
      Required = True
      Visible = False
    end
    object cdsRS_prikazNAZIV: TStringField
      DisplayLabel = 'Storitev'
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 30
    end
    object cdsRS_prikazDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DATUM'
      Origin = 'DATUM'
      Required = True
      Visible = False
      DisplayFormat = 'dd.mm'
    end
    object cdsRS_prikazCENA: TFloatField
      DisplayLabel = 'Cena'
      FieldName = 'CENA'
      Origin = 'CENA'
      Required = True
      DisplayFormat = '##,###,##0.00'
    end
    object cdsRS_prikazCenik: TStringField
      FieldKind = fkCalculated
      FieldName = 'Cenik'
      Calculated = True
    end
    object cdsRS_prikazOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      Required = True
      Visible = False
    end
    object cdsRS_prikazCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      Origin = 'CENIK_AI'
      Required = True
      Visible = False
    end
    object cdsRS_prikazVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Origin = 'VALUTA_ID'
      Required = True
      Visible = False
    end
    object cdsRS_prikazOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
      Origin = 'OBLIKA_STORITVE'
      Required = True
      Visible = False
    end
    object cdsRS_prikazNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'
      Origin = 'NAC_OBR_STORITEV'
      Required = True
      Visible = False
    end
    object cdsRS_prikazAG_POPUST_ODS: TFloatField
      FieldName = 'AG_POPUST_ODS'
      Origin = 'AG_POPUST_ODS'
      Required = True
      Visible = False
    end
    object cdsRS_prikazPLACNIK: TStringField
      FieldName = 'PLACNIK'
      Origin = 'PLACNIK'
      Visible = False
      Size = 3
    end
    object cdsRS_prikazFIKSNA_CENA: TStringField
      FieldName = 'FIKSNA_CENA'
      Origin = 'FIKSNA_CENA'
      Required = True
      Visible = False
      Size = 1
    end
    object cdsRS_prikazOBROKI: TStringField
      FieldName = 'OBROKI'
      Origin = 'OBROKI'
      Visible = False
      Size = 3
    end
    object cdsRS_prikazKUHINJA_ID: TFloatField
      FieldName = 'KUHINJA_ID'
      Origin = 'KUHINJA_ID'
      Visible = False
    end
    object cdsRS_prikazZAJTRK: TStringField
      DisplayLabel = 'Zajtrk'
      FieldName = 'ZAJTRK'
      Origin = 'ZAJTRK'
      Size = 30
    end
    object cdsRS_prikazKUHINJA_ID_K: TFloatField
      FieldName = 'KUHINJA_ID_K'
      Origin = 'KUHINJA_ID_K'
      Visible = False
    end
    object cdsRS_prikazKOSILO: TStringField
      DisplayLabel = 'Kosilo'
      FieldName = 'KOSILO'
      Origin = 'KOSILO'
      Size = 30
    end
    object cdsRS_prikazKUHINJA_ID_V: TFloatField
      FieldName = 'KUHINJA_ID_V'
      Origin = 'KUHINJA_ID_V'
      Visible = False
    end
    object cdsRS_prikazVECERJA: TStringField
      DisplayLabel = 'Ve'#269'erja'
      FieldName = 'VECERJA'
      Origin = 'VECERJA'
      Size = 30
    end
    object cdsRS_prikazDatumOd: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DatumOd'
      DisplayFormat = 'ddd dd.mm.'
    end
    object cdsRS_prikazDatumDo: TDateTimeField
      DisplayLabel = 'Datum do'
      FieldName = 'DatumDo'
      Visible = False
      DisplayFormat = 'ddd dd.mm.'
    end
    object cdsRS_prikazDat_do: TDateField
      DisplayLabel = 'Datum do'
      FieldKind = fkCalculated
      FieldName = 'Dat_do'
      DisplayFormat = 'ddd dd.mm.'
      Calculated = True
    end
    object cdsRS_prikazDni: TIntegerField
      Alignment = taLeftJustify
      FieldKind = fkCalculated
      FieldName = 'Dni'
      Calculated = True
    end
    object cdsRS_prikazPostrezba: TStringField
      DisplayLabel = 'Postre'#382'ba'
      FieldKind = fkCalculated
      FieldName = 'Postrezba'
      Calculated = True
    end
    object cdsRS_prikazKOLIKO_Z: TFloatField
      DisplayLabel = 'Kol.Z'
      FieldName = 'KOLIKO_Z'
      Origin = 'KOLIKO_Z'
    end
    object cdsRS_prikazKOLIKO_K: TFloatField
      DisplayLabel = 'Kol.K'
      FieldName = 'KOLIKO_K'
      Origin = 'KOLIKO_K'
    end
    object cdsRS_prikazKOLIKO_V: TFloatField
      DisplayLabel = 'Kol.V'
      FieldName = 'KOLIKO_V'
      Origin = 'KOLIKO_V'
    end
  end
  object sqlRS_dnevni_save: TFDQuery
    OnCalcFields = sqlRS_dnevniCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select RS.REZERVACIJA_ID, RS.DOLOCILO_ID,'
      '       RS.ID_PROFIL, RS.OPIS_PROFIL, RS.KOLICINA,'
      '       RS.VRSTA_STORITVE, VS.NAZIV VRSTA_NAZIV,'
      '       RS.STORITEV_ID, S.NAZIV,'
      '       RS.OBRAT_ID, RS.POGODBA_ID, RS.CENIK_AI,'
      '       RS.DATUM, RS.CENA, RS.VALUTA_ID,'
      '       RS.OBLIKA_STORITVE, RS.NAC_OBR_STORITEV,'
      '       RS.AG_POPUST_ODS, RS.PLACNIK,'
      '       RS.FIKSNA_CENA, RS.OBROKI,'
      '       RS.KUHINJA_ID, SM_Z.NAZIV ZAJTRK,'
      '       RS.KUHINJA_ID_K, SM_K.NAZIV KOSILO,'
      '       RS.KUHINJA_ID_V, SM_V.NAZIV VECERJA'
      'from REZERV_STORITVE_DNEVNI RS'
      
        '     left outer join STORITEV S on S.VRSTA_STORITVE = RS.VRSTA_S' +
        'TORITVE'
      
        '                               and S.STORITEV_ID = RS.STORITEV_I' +
        'D'
      
        '     left outer join VRSTA_STORITVE VS on VS.VRSTA_STORITVE = RS' +
        '.VRSTA_STORITVE'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = RS.KU' +
        'HINJA_ID'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = RS.KU' +
        'HINJA_ID_K'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = RS.KU' +
        'HINJA_ID_V'
      'where RS.REZERVACIJA_ID = :RezId'
      '  and RS.DOLOCILO_ID = :DolId'
      'order by RS.VRSTA_STORITVE, RS.DATUM, RS.STORITEV_ID')
    Left = 828
    Top = 510
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 366442
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object sqlRS_dodatno: TFDQuery
    OnCalcFields = sqlRS_dodatnoCalcFields
    OnNewRecord = sqlRS_dodatnoNewRecord
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.KeyFields = 'REZERVACIJA_ID;DOLOCILO_ID;POZICIJA_ID'
    SQL.Strings = (
      'select *'
      'from REZERV_STORITVE_DODATNO'
      'where REZERVACIJA_ID = :RezId'
      '  and DOLOCILO_ID = :DolId'
      'order by POZICIJA_ID')
    Left = 732
    Top = 630
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 366442
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object sqlRS_dodatnoREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      Origin = 'REZERVACIJA_ID'
      Required = True
      Visible = False
    end
    object sqlRS_dodatnoDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
      Origin = 'DOLOCILO_ID'
      Required = True
      Visible = False
    end
    object sqlRS_dodatnoPOZICIJA_ID: TFloatField
      FieldName = 'POZICIJA_ID'
      Origin = 'POZICIJA_ID'
      Required = True
      Visible = False
    end
    object sqlRS_dodatnoNAZIV: TStringField
      DisplayLabel = 'Naziv storitve'
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 50
    end
    object sqlRS_dodatnoKOLICINA: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRS_dodatnoCENA: TFloatField
      DisplayLabel = 'Cena'
      FieldName = 'CENA'
      Origin = 'CENA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRS_dodatnoVREDNOST: TFloatField
      DisplayLabel = 'Vrednost'
      FieldKind = fkCalculated
      FieldName = 'VREDNOST'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object dsRS_dodatno: TDataSource
    DataSet = sqlRS_dodatno
    Left = 836
    Top = 638
  end
  object sqlRS_dnevni_MsSQL: TFDQuery
    OnCalcFields = sqlRS_dnevniCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with OSN as'
      '('
      'select RS.REZERVACIJA_ID, RS.DOLOCILO_ID,'
      '       RS.ID_PROFIL, RS.OPIS_PROFIL, RS.KOLICINA,'
      '       RS.VRSTA_STORITVE, VS.NAZIV VRSTA_NAZIV,'
      '       RS.STORITEV_ID, S.NAZIV,'
      '       RS.OBRAT_ID, RS.POGODBA_ID, RS.CENIK_AI,'
      '       cast(RS.DATUM as DateTime) DATUM, RS.CENA, RS.VALUTA_ID,'
      '       RS.OBLIKA_STORITVE, RS.NAC_OBR_STORITEV,'
      '       RS.AG_POPUST_ODS, RS.PLACNIK,'
      '       RS.FIKSNA_CENA, RS.OBROKI,'
      '       RS.KUHINJA_ID,'
      '       RS.KUHINJA_ID_K,'
      '       RS.KUHINJA_ID_V,'
      
        '       case when RS.KOLIKO_Z<>0 then case when RS.VRSTA_STORITVE' +
        '=3 then rtrim(cast(RS.KOLIKO_Z as char)) + '#39'x  '#39' +SM_Z.NAZIV els' +
        'e SM_Z.NAZIV end else null end ZAJTRK,'
      
        '       case when RS.KOLIKO_K<>0 then case when RS.VRSTA_STORITVE' +
        '=3 then rtrim(cast(RS.KOLIKO_K as char)) + '#39'x  '#39' +SM_K.NAZIV els' +
        'e SM_K.NAZIV end else null end KOSILO,'
      
        '       case when RS.KOLIKO_V<>0 then case when RS.VRSTA_STORITVE' +
        '=3 then rtrim(cast(RS.KOLIKO_V as char)) + '#39'x  '#39' +SM_V.NAZIV els' +
        'e SM_V.NAZIV end else null end VECERJA,'
      '       RS.KOLIKO_Z, RS.KOLIKO_K, RS.KOLIKO_V'
      'from REZERV_STORITVE_DNEVNI RS'
      
        '     left outer join STORITEV S on S.VRSTA_STORITVE = RS.VRSTA_S' +
        'TORITVE'
      
        '                               and S.STORITEV_ID = RS.STORITEV_I' +
        'D'
      
        '     left outer join VRSTA_STORITVE VS on VS.VRSTA_STORITVE = RS' +
        '.VRSTA_STORITVE'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = RS.KU' +
        'HINJA_ID'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = RS.KU' +
        'HINJA_ID_K'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = RS.KU' +
        'HINJA_ID_V'
      'where RS.REZERVACIJA_ID = :RezId'
      '  and RS.DOLOCILO_ID = :DolId'
      ')'
      'select * from ('
      
        'select cast(VRSTA_STORITVE as char) + '#39'/'#39' + cast(cast(DATUM as d' +
        'ate) as char) + '#39'/'#39' +  cast(STORITEV_ID as char) SORT_ID,'
      '       B.* from ('
      'select OSN.* from OSN'
      'where VRSTA_STORITVE = 3'
      '--order by VRSTA_STORITVE, DATUM, STORITEV_ID'
      ') B'
      'union'
      
        'select cast(VRSTA_STORITVE as char) + '#39'/'#39' + cast(STORITEV_ID as ' +
        'char) + '#39'/'#39' + cast(cast(DATUM as date) as char) SORT_ID,'
      '       D.* from ('
      'select OSN.* from OSN'
      'where VRSTA_STORITVE > 3'
      '--order by VRSTA_STORITVE, STORITEV_ID, DATUM'
      ') D'
      ') R'
      'order by SORT_ID')
    Left = 820
    Top = 454
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 366442
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
end
