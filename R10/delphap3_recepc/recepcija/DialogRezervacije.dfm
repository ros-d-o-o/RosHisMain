object dlgRezervacije: TdlgRezervacije
  Left = 242
  Top = 25
  Caption = 'Rezervacije'
  ClientHeight = 832
  ClientWidth = 1440
  Color = clBtnFace
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poDesigned
  WindowState = wsMaximized
  OnActivate = FormActivate
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  TextHeight = 16
  object Splitter1: TSplitter
    Left = 1178
    Top = 0
    Width = 5
    Height = 782
    Align = alRight
    ExplicitLeft = 1204
    ExplicitTop = -51
    ExplicitHeight = 787
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 813
    Width = 1440
    Height = 19
    Panels = <>
    SizeGrip = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 782
    Width = 1440
    Height = 31
    Align = alBottom
    TabOrder = 0
    object btnOpomba: TSpeedButton
      Left = 1344
      Top = 1
      Width = 95
      Height = 29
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
      ExplicitLeft = 728
    end
    object btnPotrdi: TBitBtn
      Left = 982
      Top = 3
      Width = 75
      Height = 25
      Caption = 'Potrdi'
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
      ModalResult = 1
      TabOrder = 0
    end
    object btnCancel: TBitBtn
      Left = 1063
      Top = 3
      Width = 75
      Height = 25
      Cancel = True
      Caption = 'Preklic'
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
      ModalResult = 2
      TabOrder = 1
    end
    object pnlRekapitulacija: TPanel
      Left = 1
      Top = 1
      Width = 967
      Height = 29
      TabOrder = 2
      object Label28: TLabel
        Left = 116
        Top = 5
        Width = 27
        Height = 16
        Caption = 'Sob:'
      end
      object SumSob: TLabel
        Left = 149
        Top = 5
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
      object Label29: TLabel
        Left = 210
        Top = 5
        Width = 34
        Height = 16
        Caption = 'Oseb:'
      end
      object SumOseb: TLabel
        Left = 250
        Top = 5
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
      object Label30: TLabel
        Left = 12
        Top = 5
        Width = 42
        Height = 16
        Caption = 'Dolo'#269'il:'
      end
      object SumDol: TLabel
        Left = 60
        Top = 5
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
      object Label31: TLabel
        Left = 302
        Top = 5
        Width = 56
        Height = 16
        Caption = 'Vrednost:'
      end
      object VredRez: TLabel
        Left = 364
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
      object Label6: TLabel
        Left = 465
        Top = 5
        Width = 202
        Height = 16
        Caption = 'Informativni znesek BB  - Vrednost:'
        Visible = False
      end
      object VR_BB: TLabel
        Left = 673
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
      object Label9: TLabel
        Left = 778
        Top = 5
        Width = 80
        Height = 16
        Caption = 'Odbiti popust:'
        Visible = False
      end
      object N_VR_BB: TLabel
        Left = 864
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
    end
  end
  object cpRezervacija: TCategoryPanelGroup
    Left = 0
    Top = 0
    Width = 1178
    Height = 782
    VertScrollBar.Smooth = True
    VertScrollBar.Tracking = True
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    HeaderFont.Charset = DEFAULT_CHARSET
    HeaderFont.Color = clWindowText
    HeaderFont.Height = -11
    HeaderFont.Name = 'Tahoma'
    HeaderFont.Style = []
    ParentFont = False
    TabOrder = 2
    OnMouseWheel = cpRezervacijaMouseWheel
    OnMouseWheelDown = cpRezervacijaMouseWheelDown
    OnMouseWheelUp = cpRezervacijaMouseWheelUp
    object cpKronologija: TCategoryPanel
      Top = 2199
      Height = 250
      Caption = 'K R O N O L O G I J A'
      TabOrder = 0
      OnExpand = cpKronologijaExpand
      object Panel13: TPanel
        Left = 0
        Top = 0
        Width = 23
        Height = 224
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
      end
      object Panel14: TPanel
        Left = 1067
        Top = 0
        Width = 88
        Height = 224
        Align = alRight
        TabOrder = 1
        object SpeedButton9: TButton
          Left = 35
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
          OnClick = SpeedButton9Click
        end
        object SpeedButton10: TButton
          Left = 58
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
          OnClick = SpeedButton10Click
        end
        object cbAllKronolog: TCheckBox
          Left = 6
          Top = 35
          Width = 69
          Height = 30
          Alignment = taLeftJustify
          Caption = 'Celotna vsebina'
          TabOrder = 2
          WordWrap = True
          OnClick = cbAllKronologClick
        end
      end
      object cxGrid1: TcxGrid
        Left = 23
        Top = 0
        Width = 1044
        Height = 224
        Align = alClient
        TabOrder = 2
        LookAndFeel.ScrollbarMode = sbmClassic
        object cxGrid1DBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnFocusedRecordChanged = cxGrid1DBTableView1FocusedRecordChanged
          DataController.DataSource = dsKronolog
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
          OptionsView.GroupByBox = False
          object cxGrid1DBTableView1DATUM_URA: TcxGridDBColumn
            DataBinding.FieldName = 'DATUM_URA'
          end
          object cxGrid1DBTableView1OPIS_OPERACIJE: TcxGridDBColumn
            DataBinding.FieldName = 'OPIS_OPERACIJE'
            Width = 800
          end
          object cxGrid1DBTableView1OSEBA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'OSEBA_ID'
            Visible = False
          end
          object cxGrid1DBTableView1OSEBA: TcxGridDBColumn
            DataBinding.FieldName = 'OSEBA'
            Width = 200
          end
          object cxGrid1DBTableView1OBRAT_ID: TcxGridDBColumn
            DataBinding.FieldName = 'OBRAT_ID'
            Visible = False
          end
          object cxGrid1DBTableView1OBRAT: TcxGridDBColumn
            DataBinding.FieldName = 'OBRAT'
            Width = 200
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
    end
    object cpDragon: TCategoryPanel
      Top = 2169
      Height = 30
      Caption = 'D R A G O N'
      Collapsed = True
      TabOrder = 1
      ExpandedHeight = 136
      object Panel8: TPanel
        Left = 0
        Top = 0
        Width = 1155
        Height = 22
        Align = alTop
        TabOrder = 0
        object OpisDragon: TLabel
          Left = 507
          Top = 4
          Width = 9
          Height = 13
          Caption = '...'
          Color = clLime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
      end
      object Panel9: TPanel
        Left = 1067
        Top = 22
        Width = 88
        Height = 88
        Align = alRight
        TabOrder = 1
        object btnDragonNovo: TSpeedButton
          Left = 6
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Novo     '
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
            333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
            0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
            07333337F33333337F333330FFFFFFFF07333337F33333337F333330FFFFFFFF
            07333FF7F33333337FFFBBB0FFFFFFFF0BB37777F3333333777F3BB0FFFFFFFF
            0BBB3777F3333FFF77773330FFFF000003333337F333777773333330FFFF0FF0
            33333337F3337F37F3333330FFFF0F0B33333337F3337F77FF333330FFFF003B
            B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
            3BB33773333773333773B333333B3333333B7333333733333337}
          NumGlyphs = 2
          OnClick = btnDragonNovoClick
        end
        object btnDragonVsebina: TSpeedButton
          Left = 6
          Top = 31
          Width = 75
          Height = 25
          Caption = 'Vsebina'
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
            5555555555555555555555555555555555555555555555555555555555555555
            555555555555555555555555555555555555555FFFFFFFFFF555550000000000
            55555577777777775F55500B8B8B8B8B05555775F555555575F550F0B8B8B8B8
            B05557F75F555555575F50BF0B8B8B8B8B0557F575FFFFFFFF7F50FBF0000000
            000557F557777777777550BFBFBFBFB0555557F555555557F55550FBFBFBFBF0
            555557F555555FF7555550BFBFBF00055555575F555577755555550BFBF05555
            55555575FFF75555555555700007555555555557777555555555555555555555
            5555555555555555555555555555555555555555555555555555}
          NumGlyphs = 2
          OnClick = btnDragonVsebinaClick
        end
        object btnDragonStorno: TSpeedButton
          Left = 6
          Top = 57
          Width = 75
          Height = 25
          Caption = 'Storno'
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
            55555FFFFFFF5F55FFF5777777757559995777777775755777F7555555555550
            305555555555FF57F7F555555550055BB0555555555775F777F55555550FB000
            005555555575577777F5555550FB0BF0F05555555755755757F555550FBFBF0F
            B05555557F55557557F555550BFBF0FB005555557F55575577F555500FBFBFB0
            B05555577F555557F7F5550E0BFBFB00B055557575F55577F7F550EEE0BFB0B0
            B05557FF575F5757F7F5000EEE0BFBF0B055777FF575FFF7F7F50000EEE00000
            B0557777FF577777F7F500000E055550805577777F7555575755500000555555
            05555777775555557F5555000555555505555577755555557555}
          NumGlyphs = 2
          OnClick = btnDragonStornoClick
        end
      end
      object Panel11: TPanel
        Left = 0
        Top = 22
        Width = 23
        Height = 88
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 2
      end
      object grdDragon: TDBGrid
        Left = 23
        Top = 22
        Width = 1044
        Height = 88
        Align = alClient
        BorderStyle = bsNone
        DataSource = frmTerminiDragon.dsRezerv_tran
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 3
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnKeyDown = grdDragonKeyDown
        Columns = <
          item
            Expanded = False
            FieldName = 'ID_TRAN'
            Width = 81
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATUM_VPISA'
            Width = 125
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NAZIV'
            Width = 215
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATUM_ZAC'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'KOLICINA'
            Width = 64
            Visible = True
          end>
      end
    end
    object cpGosti: TCategoryPanel
      Top = 1969
      Caption = 'G O S T I'
      TabOrder = 2
      OnCollapse = cpGostiCollapse
      OnEnter = cpGostiEnter
      OnExit = cpGostiExit
      OnExpand = cpGostiExpand
      object Splitter2: TSplitter
        Left = 534
        Top = 31
        Width = 7
        Height = 143
        Align = alRight
        ExplicitLeft = 550
      end
      object Panel15: TPanel
        Left = 0
        Top = 31
        Width = 23
        Height = 143
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
      end
      object Panel16: TPanel
        Left = 0
        Top = 0
        Width = 1155
        Height = 31
        Align = alTop
        BevelOuter = bvNone
        Color = 12477460
        ParentBackground = False
        TabOrder = 1
        object btGostiDodaj: TButton
          Left = 228
          Top = 3
          Width = 75
          Height = 25
          Caption = 'Dodaj  '
          ImageIndex = 0
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          TabStop = False
          OnClick = btGostiDodajClick
        end
        object btGostiUredi: TButton
          Left = 309
          Top = 3
          Width = 75
          Height = 25
          Caption = 'Uredi  '
          ImageIndex = 137
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 1
          TabStop = False
          OnClick = btGostiUrediClick
        end
        object btGostiBrisi: TButton
          Left = 390
          Top = 3
          Width = 75
          Height = 25
          Caption = 'Bri'#353'i'
          ImageIndex = 10
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 2
          TabStop = False
          OnClick = btGostiBrisiClick
        end
        object Panel17: TPanel
          Left = 1095
          Top = 0
          Width = 60
          Height = 31
          Align = alRight
          BevelOuter = bvNone
          TabOrder = 3
          object Button4: TButton
            Left = 9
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
            OnClick = Button4Click
          end
          object Button5: TButton
            Left = 34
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
            OnClick = Button5Click
          end
        end
        object btGostiPovezi: TButton
          Left = 552
          Top = 3
          Width = 118
          Height = 25
          Caption = 'Pove'#382'i s sobo'
          ImageIndex = 377
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 4
          TabStop = False
          OnClick = btGostiPoveziClick
        end
        object btGostiRazvezi: TButton
          Left = 672
          Top = 3
          Width = 120
          Height = 25
          Caption = 'Razve'#382'i s sobo'
          ImageIndex = 378
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 5
          TabStop = False
          OnClick = btGostiRazveziClick
        end
        object brGostUvozi: TButton
          Left = 471
          Top = 3
          Width = 75
          Height = 25
          Caption = 'Uvozi'
          ImageIndex = 256
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 6
          TabStop = False
          OnClick = brGostUvoziClick
        end
      end
      object grdGostiGosti: TcxGrid
        Left = 23
        Top = 31
        Width = 511
        Height = 143
        Align = alClient
        TabOrder = 2
        LookAndFeel.ScrollbarMode = sbmClassic
        object grd_TV_GostiGosti: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCustomDrawCell = grd_TV_GostiGostiCustomDrawCell
          OnEditing = grd_TV_GostiGostiEditing
          OnEditChanged = grd_TV_GostiGostiEditChanged
          OnEditKeyDown = grd_TV_GostiGostiEditKeyDown
          OnEditValueChanged = grd_TV_GostiGostiEditValueChanged
          OnFocusedItemChanged = grd_TV_GostiGostiFocusedItemChanged
          OnFocusedRecordChanged = grd_TV_GostiGostiFocusedRecordChanged
          OnInitEdit = grd_TV_GostiGostiInitEdit
          DataController.DataSource = dmGlaveRezervacij.dsRezerv_gosti
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsData.Deleting = False
          OptionsSelection.MultiSelect = True
          OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object grd_TV_GostiGostiREZERV_GOSTI_AI: TcxGridDBColumn
            DataBinding.FieldName = 'REZERV_GOSTI_AI'
            Visible = False
          end
          object grd_TV_GostiGostiREZERVACIJA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'REZERVACIJA_ID'
            Visible = False
          end
          object grd_TV_GostiGostiDOLOCILO_ID: TcxGridDBColumn
            DataBinding.FieldName = 'DOLOCILO_ID'
            Visible = False
          end
          object grd_TV_GostiGostiGOST_ID: TcxGridDBColumn
            DataBinding.FieldName = 'GOST_ID'
            Visible = False
          end
          object grd_TV_GostiGostiPRIIMEK: TcxGridDBColumn
            DataBinding.FieldName = 'PRIIMEK'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.CharCase = ecUpperCase
            Properties.ValidationOptions = []
            Properties.OnChange = grd_TV_GostiGostiPRIIMEKPropertiesChange
            Properties.OnValidate = grd_TV_GostiGostiPRIIMEKPropertiesValidate
            Width = 150
          end
          object grd_TV_GostiGostiIME: TcxGridDBColumn
            DataBinding.FieldName = 'IME'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.CharCase = ecUpperCase
            Properties.ValidationOptions = []
            Properties.OnChange = grd_TV_GostiGostiIMEPropertiesChange
            Properties.OnValidate = grd_TV_GostiGostiPRIIMEKPropertiesValidate
            Width = 150
          end
          object grd_TV_GostiGostiSPOL: TcxGridDBColumn
            DataBinding.FieldName = 'SPOL'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.ClearKey = 46
            Properties.KeyFieldNames = 'Oznaka'
            Properties.ListColumns = <
              item
                FieldName = 'Spol'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dmGlaveRezervacij.dsMemSpol
            Properties.ValidateOnEnter = False
            Properties.ValidationOptions = []
            Properties.OnValidate = grd_TV_GostiGostiPRIIMEKPropertiesValidate
            Width = 51
          end
          object grd_TV_GostiGostiDAT_ROJSTVA: TcxGridDBColumn
            DataBinding.FieldName = 'DAT_ROJSTVA'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.EditFormat = 'dd.mm.yyyy'
            Properties.ValidationOptions = []
            Properties.OnValidate = grd_TV_GostiGostiPRIIMEKPropertiesValidate
            Width = 83
          end
          object grd_TV_GostiGostiDRZAVA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'DRZAVA_ID'
            PropertiesClassName = 'TcxExtLookupComboBoxProperties'
            Properties.AutoSelect = False
            Properties.ClearKey = 46
            Properties.DropDownAutoSize = True
            Properties.DropDownRows = 20
            Properties.FocusPopup = True
            Properties.View = gvRepViews_TV_drzave
            Properties.KeyFieldNames = 'DRZAVA_ID'
            Properties.ListFieldItem = gvRepViews_TV_drzaveNAZIV
            Properties.ValidationOptions = []
            Properties.OnValidate = grd_TV_GostiGostiPRIIMEKPropertiesValidate
            Width = 98
          end
          object grd_TV_GostiGostiTIP_OS_DOK: TcxGridDBColumn
            DataBinding.FieldName = 'TIP_OS_DOK'
            PropertiesClassName = 'TcxExtLookupComboBoxProperties'
            Properties.AutoSelect = False
            Properties.ClearKey = 46
            Properties.DropDownAutoSize = True
            Properties.View = gvRepViews_TV_dokumenti
            Properties.KeyFieldNames = 'DOKUMENT_TIP'
            Properties.ListFieldItem = gvRepViews_TV_dokumentiNAZIV
            Properties.ValidationOptions = []
            Properties.OnValidate = grd_TV_GostiGostiPRIIMEKPropertiesValidate
            Width = 148
          end
          object grd_TV_GostiGostiID_OS_DOK: TcxGridDBColumn
            DataBinding.FieldName = 'ID_OS_DOK'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.ValidationOptions = []
            Properties.OnValidate = grd_TV_GostiGostiPRIIMEKPropertiesValidate
            Width = 100
          end
          object grd_TV_GostiGostiOSEBA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'OSEBA_ID'
            Visible = False
          end
          object grd_TV_GostiGostiDATUM_VPISA: TcxGridDBColumn
            DataBinding.FieldName = 'DATUM_VPISA'
            Visible = False
          end
          object grd_TV_GostiGostiREZERV_PROSTORI_AI: TcxGridDBColumn
            DataBinding.FieldName = 'REZERV_PROSTORI_AI'
            Visible = False
          end
          object grd_TV_GostiGostiProstor_id: TcxGridDBColumn
            DataBinding.FieldName = 'Prostor_id'
            Width = 50
          end
        end
        object grd_LV_GostiGosti: TcxGridLevel
          GridView = grd_TV_GostiGosti
        end
      end
      object grdGostiSobe: TcxGrid
        Left = 541
        Top = 31
        Width = 614
        Height = 143
        Align = alRight
        TabOrder = 3
        OnEnter = grdGostiSobeEnter
        LookAndFeel.ScrollbarMode = sbmClassic
        object grd_TV_GostiSobe: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCustomDrawCell = grd_TV_GostiSobeCustomDrawCell
          DataController.DataSource = dmGlaveRezervacij.dsRezerv_rooming
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object grd_TV_GostiSobePROSTOR_ID: TcxGridDBColumn
            DataBinding.FieldName = 'PROSTOR_ID'
          end
          object grd_TV_GostiSobeTIP_PROSTOR_ID: TcxGridDBColumn
            DataBinding.FieldName = 'TIP_PROSTOR_ID'
            Visible = False
          end
          object grd_TV_GostiSobeTIP_PROSTORA: TcxGridDBColumn
            DataBinding.FieldName = 'TIP_PROSTORA'
            Width = 80
          end
          object grd_TV_GostiSobeNAZIV_OSEBA: TcxGridDBColumn
            DataBinding.FieldName = 'NAZIV_OSEBA'
            Width = 200
          end
          object grd_TV_GostiSobeDATUM_ZAC: TcxGridDBColumn
            DataBinding.FieldName = 'DATUM_ZAC'
            Width = 90
          end
          object grd_TV_GostiSobeDATUM_KON: TcxGridDBColumn
            DataBinding.FieldName = 'DATUM_KON'
            Width = 90
          end
          object grd_TV_GostiSobeKOLIKO_SOB: TcxGridDBColumn
            DataBinding.FieldName = 'KOLIKO_SOB'
            Visible = False
          end
          object grd_TV_GostiSobeSOB: TcxGridDBColumn
            DataBinding.FieldName = 'SOB'
            Visible = False
          end
          object grd_TV_GostiSobeKOLIKO_OSEB: TcxGridDBColumn
            DataBinding.FieldName = 'KOLIKO_OSEB'
            Visible = False
          end
          object grd_TV_GostiSobeOSEB: TcxGridDBColumn
            DataBinding.FieldName = 'OSEB'
            Visible = False
          end
          object grd_TV_GostiSobeST_OSEB_SOBE: TcxGridDBColumn
            DataBinding.FieldName = 'ST_OSEB_SOBE'
            Visible = False
          end
          object grd_TV_GostiSobeST_GOSTOV_SOBE: TcxGridDBColumn
            DataBinding.FieldName = 'ST_GOSTOV_SOBE'
            Visible = False
          end
          object grd_TV_GostiSobeFIKSIRANA: TcxGridDBColumn
            DataBinding.FieldName = 'FIKSIRANA'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = 1.000000000000000000
            Properties.ValueUnchecked = 0.000000000000000000
            Width = 30
          end
          object grd_TV_GostiSobeREZERV_PROSTORI_AI: TcxGridDBColumn
            DataBinding.FieldName = 'REZERV_PROSTORI_AI'
            Visible = False
          end
          object grd_TV_GostiSobeDOLOCILO_ID: TcxGridDBColumn
            DataBinding.FieldName = 'DOLOCILO_ID'
            Width = 30
          end
        end
        object grd_LV_GostiSobe: TcxGridLevel
          GridView = grd_TV_GostiSobe
        end
      end
      object grdSubGost1: TwwDBGrid
        Left = 255
        Top = 98
        Width = 900
        Height = 58
        TabStop = False
        Selected.Strings = (
          'NAZIV'#9'25'#9'NAZIV'#9#9
          'NAS_KRAJ'#9'16'#9'NAS_KRAJ'#9#9
          'NAS_ULICA'#9'20'#9'NAS_ULICA'#9#9
          'OZNAKA'#9'5'#9'OZNAKA'#9#9
          'DAT_ROJSTVA'#9'10'#9'DAT_ROJSTVA'#9#9
          'CRM'#9'10'#9'CRM'#9#9
          'CrmId'#9'10'#9'CrmId'#9'F'#9
          'STATUS'#9'10'#9'STATUS'#9'F'#9
          'EMAIL'#9'25'#9'EMAIL'#9'F'#9
          'TEL'#9'15'#9'TEL'#9#9
          'TEL_GSM'#9'15'#9'TEL_GSM'#9'F'#9
          'OPOMBA'#9'100'#9'OPOMBA'#9#9
          'POZOR'#9'1'#9'POZOR'#9'F'#9
          'ZZZS'#9'2'#9'ZZZS'#9'F'#9)
        IniAttributes.Delimiter = ';;'
        IniAttributes.UnicodeIniFile = False
        TitleColor = clBtnFace
        FixedCols = 0
        ShowHorzScrollBar = True
        BorderStyle = bsNone
        DataSource = wwDataSource1
        KeyOptions = []
        Options = [dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
        TabOrder = 4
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
        OnKeyDown = grdSubGost1KeyDown
        DoubleBuffered = False
        ParentDoubleBuffered = False
      end
    end
    object cpAlarmi: TCategoryPanel
      Top = 1829
      Height = 140
      Caption = 'A L A R M I'
      TabOrder = 3
      OnCollapse = cpAlarmiCollapse
      OnExpand = cpAlarmiExpand
      object Panel6: TPanel
        Left = 0
        Top = 0
        Width = 23
        Height = 114
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
      end
      object pnlAlarm_gumbi: TPanel
        Left = 1067
        Top = 0
        Width = 88
        Height = 114
        Align = alRight
        TabOrder = 2
        object btnNovoAlarmi: TButton
          Left = 6
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Dodaj  '
          ImageIndex = 0
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          TabStop = False
          OnClick = btnNovoAlarmiClick
        end
        object btnVsebinaAlarmi: TButton
          Left = 6
          Top = 31
          Width = 75
          Height = 25
          Caption = 'Uredi  '
          ImageIndex = 137
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 1
          TabStop = False
          OnClick = btnVsebinaAlarmiClick
        end
        object btnStornoAlarmi: TButton
          Left = 6
          Top = 57
          Width = 75
          Height = 25
          Caption = 'Storno'
          ImageIndex = 364
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 2
          TabStop = False
          OnClick = btnStornoAlarmiClick
        end
        object SpeedButton1: TButton
          Left = 35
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
          TabStop = False
          OnClick = SpeedButton1Click
        end
        object SpeedButton2: TButton
          Left = 58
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
          TabStop = False
          OnClick = SpeedButton2Click
        end
      end
      object grdAlarmi: TDBGrid
        Left = 23
        Top = 0
        Width = 1044
        Height = 114
        Align = alClient
        BorderStyle = bsNone
        DataSource = dmGlaveRezervacij.dsRezerv_alarmi
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDblClick = grdAlarmiDblClick
        OnKeyDown = grdDragonKeyDown
        Columns = <
          item
            Expanded = False
            FieldName = 'REZERVACIJA_ID'
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATUM'
            Width = 120
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Vpisnik'
            Width = 150
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATUM_ALARM'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PREJEMNIK'
            Width = 400
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'OBVESTILO'
            Width = 480
            Visible = True
          end>
      end
    end
    object cpPosiljanjeDokumentacije: TCategoryPanel
      Top = 1629
      Caption = 'P O '#352' I L J A N J E   D O K U M E N T A C I J E'
      TabOrder = 4
      object Panel19: TPanel
        Left = 1033
        Top = 0
        Width = 122
        Height = 174
        Align = alRight
        TabOrder = 0
        object btPosiljDokVsebina: TButton
          Left = 6
          Top = 39
          Width = 111
          Height = 25
          Caption = 'Vsebina'
          ImageIndex = 220
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 1
          TabStop = False
          OnClick = btPosiljDokVsebinaClick
        end
        object btPosiljDokPonovi: TButton
          Left = 6
          Top = 70
          Width = 111
          Height = 25
          Caption = 'Ponovno po'#353'lji'
          ImageIndex = 225
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 2
          TabStop = False
          OnClick = btPosiljDokPonoviClick
        end
        object btPosiljDokNast: TButton
          Left = 6
          Top = 144
          Width = 111
          Height = 25
          Caption = 'Nastavitve'
          ImageIndex = 334
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 3
          TabStop = False
          OnClick = btPosiljDokNastClick
        end
        object btPosiljDokNovo: TcxButton
          Left = 6
          Top = 8
          Width = 111
          Height = 25
          Caption = '    Novo'
          DropDownMenu = pmPosiljDokNovo
          Kind = cxbkOfficeDropDown
          OptionsImage.ImageIndex = 225
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          OptionsImage.Margin = 5
          OptionsImage.Spacing = 5
          TabOrder = 0
          TabStop = False
        end
      end
      object Panel20: TPanel
        Left = 0
        Top = 0
        Width = 1033
        Height = 174
        Align = alClient
        TabOrder = 1
        object Panel21: TPanel
          Left = 1
          Top = 1
          Width = 23
          Height = 172
          Align = alLeft
          BevelOuter = bvNone
          TabOrder = 0
        end
        object grdPosiljDok: TcxGrid
          Left = 24
          Top = 1
          Width = 1008
          Height = 172
          Align = alClient
          TabOrder = 1
          LookAndFeel.ScrollbarMode = sbmClassic
          object grdPosiljDokPoslano_tv: TcxGridDBTableView
            OnDblClick = grdPosiljDokPoslano_tvDblClick
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dmRezervDokumenti.dsRezPoslano
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.CellHints = True
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.CellSelect = False
            OptionsView.NoDataToDisplayInfoText = '<Noben dokument ni bil poslan>'
            OptionsView.ShowEditButtons = gsebAlways
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            Styles.Inactive = frmStylesRcp.styleCxGridSelection
            object grdPosiljDokPoslano_tvREZERV_POSILJ_DOK_AI: TcxGridDBColumn
              DataBinding.FieldName = 'REZERV_POSILJ_DOK_AI'
              Visible = False
            end
            object grdPosiljDokPoslano_tvREZERVACIJA_ID: TcxGridDBColumn
              DataBinding.FieldName = 'REZERVACIJA_ID'
              Visible = False
            end
            object grdPosiljDokPoslano_tvSUBJECT: TcxGridDBColumn
              Caption = 'Zadeva sporo'#269'ila'
              DataBinding.FieldName = 'SUBJECT'
              Width = 228
            end
            object grdPosiljDokPoslano_tvNASLOV_PREJEMNIK: TcxGridDBColumn
              Caption = 'Prejemnik'
              DataBinding.FieldName = 'NASLOV_PREJEMNIK'
              Width = 190
            end
            object grdPosiljDokPoslano_tvNASLOV_POSILJATELJ: TcxGridDBColumn
              Caption = 'Po'#353'iljatelj'
              DataBinding.FieldName = 'NASLOV_POSILJATELJ'
              Width = 182
            end
            object grdPosiljDokPoslano_tvNASLOV_REPLYTO: TcxGridDBColumn
              DataBinding.FieldName = 'NASLOV_REPLYTO'
              Visible = False
              Width = 170
            end
            object grdPosiljDokPoslano_tvSTATUS: TcxGridDBColumn
              DataBinding.FieldName = 'STATUS'
              Visible = False
            end
            object grdPosiljDokPoslano_tvOSEBA_NAZIV: TcxGridDBColumn
              Caption = 'Poslal'
              DataBinding.FieldName = 'OSEBA_NAZIV'
              Width = 162
            end
            object grdPosiljDokPoslano_tvDATUM_KREIRANJA: TcxGridDBColumn
              Caption = 'Datum kreiranja'
              DataBinding.FieldName = 'DATUM_KREIRANJA'
              PropertiesClassName = 'TcxLabelProperties'
            end
            object grdPosiljDokPoslano_tvDATUM_POSLAN: TcxGridDBColumn
              Caption = 'Datum poslan'
              DataBinding.FieldName = 'DATUM_POSLAN'
              PropertiesClassName = 'TcxLabelProperties'
            end
            object grdPosiljDokPoslano_tvSTATUS_NAZIV: TcxGridDBColumn
              Caption = 'Status'
              DataBinding.FieldName = 'STATUS_NAZIV'
              Width = 178
            end
          end
          object grdPosiljDok_lv: TcxGridLevel
            GridView = grdPosiljDokPoslano_tv
          end
        end
      end
    end
    object cpDokument1: TCategoryPanel
      Top = 1429
      Caption = 'K R E I R A N J E   D O K U M E N T O V'
      TabOrder = 5
      object Panel18: TPanel
        Left = 0
        Top = 0
        Width = 1155
        Height = 33
        Align = alTop
        BevelOuter = bvNone
        Color = 12477460
        ParentBackground = False
        TabOrder = 0
        object btnDokPon1: TButton
          Left = 262
          Top = 4
          Width = 75
          Height = 25
          Caption = 'Ponudba'
          TabOrder = 0
          TabStop = False
          OnClick = btnDokPon1Click
        end
        object btnDokPot1: TButton
          Left = 339
          Top = 4
          Width = 75
          Height = 25
          Caption = 'Potrditev'
          TabOrder = 1
          TabStop = False
          OnClick = btnDokPot1Click
        end
        object btnDokStor1: TButton
          Left = 416
          Top = 4
          Width = 75
          Height = 25
          Caption = 'Storno'
          TabOrder = 2
          TabStop = False
          OnClick = btnDokStor1Click
        end
        object btnDokOst1: TButton
          Left = 493
          Top = 4
          Width = 75
          Height = 25
          Caption = 'Ostalo'
          TabOrder = 3
          TabStop = False
          OnClick = btnDokOst1Click
        end
        object btnDokPol1: TButton
          Left = 694
          Top = 4
          Width = 75
          Height = 25
          Caption = 'Polo'#382'nica'
          TabOrder = 5
          TabStop = False
          OnClick = btnDokPolClick
        end
        object btnDokPripni1: TButton
          Left = 574
          Top = 4
          Width = 114
          Height = 25
          Caption = 'Lasten dokument'
          TabOrder = 4
          TabStop = False
          OnClick = btnDokPripni1Click
        end
        object cbDokAktualni: TcxCheckBox
          Left = 23
          Top = 3
          TabStop = False
          Caption = 'Prika'#382'i samo zadnje dokumente'
          Properties.OnChange = cbDokAktualniPropertiesChange
          State = cbsChecked
          Style.TextColor = clWindow
          TabOrder = 6
        end
        object btnEVrocanje: TButton
          Left = 775
          Top = 4
          Width = 75
          Height = 25
          Caption = 'eVro'#269'anje'
          TabOrder = 7
          TabStop = False
          OnClick = btnEVrocanjeClick
        end
      end
      object Panel22: TPanel
        Left = 0
        Top = 33
        Width = 23
        Height = 141
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 1
      end
      object grdDok1: TcxGrid
        Left = 23
        Top = 33
        Width = 1010
        Height = 141
        Align = alClient
        PopupMenu = pmDokumenti1
        TabOrder = 2
        LookAndFeel.ScrollbarMode = sbmClassic
        object grdDok1Dokumenti_tv: TcxGridDBTableView
          OnDblClick = grdDok1Dokumenti_tvDblClick
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnSelectionChanged = grdDok1Dokumenti_tvSelectionChanged
          DataController.DataSource = dmRezervDokumenti.dsRezDok
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.CellSelect = False
          OptionsSelection.MultiSelect = True
          OptionsView.NoDataToDisplayInfoText = '<Noben dokument ni ustvarjen>'
          OptionsView.ShowEditButtons = gsebAlways
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          Styles.Inactive = frmStylesRcp.styleCxGridSelection
          object grdDok1Dokumenti_tvDOKUMENT_AI: TcxGridDBColumn
            DataBinding.FieldName = 'DOKUMENT_AI'
            Visible = False
            Width = 100
          end
          object grdDok1Dokumenti_tvREZERVACIJA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'REZERVACIJA_ID'
            Visible = False
            Width = 109
          end
          object grdDok1Dokumenti_tvTIP_DOKUMENT: TcxGridDBColumn
            Caption = 'Tip dokumenta'
            DataBinding.FieldName = 'TIP_DOKUMENT'
            Visible = False
            Width = 113
          end
          object grdDok1Dokumenti_tvTIP_DOKUMENT_NAZIV: TcxGridDBColumn
            Caption = 'Tip dokumenta'
            DataBinding.FieldName = 'TIP_DOKUMENT_NAZIV'
            Width = 113
          end
          object grdDok1Dokumenti_tvPOT_DOKUMENT: TcxGridDBColumn
            Caption = 'Dokument'
            DataBinding.FieldName = 'POT_DOKUMENT'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taLeftJustify
            OnGetProperties = grdDok1Dokumenti_tvPOT_DOKUMENTGetProperties
            Width = 420
          end
          object grdDok1Dokumenti_tvOSEBA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'OSEBA_ID'
            Visible = False
          end
          object grdDok1Dokumenti_tvOSEBA_NAZIV: TcxGridDBColumn
            Caption = 'Dokument kreiral'
            DataBinding.FieldName = 'OSEBA_NAZIV'
            Width = 174
          end
          object grdDok1Dokumenti_tvDATUM_DOKUMENTA: TcxGridDBColumn
            Caption = 'Datum dokumenta'
            DataBinding.FieldName = 'DATUM_DOKUMENTA'
            PropertiesClassName = 'TcxLabelProperties'
            Options.Editing = False
          end
          object grdDok1Dokumenti_tvDATUM_POSLAN: TcxGridDBColumn
            Caption = 'Datum poslan'
            DataBinding.FieldName = 'DATUM_POSLAN'
            PropertiesClassName = 'TcxLabelProperties'
            Options.Editing = False
            Width = 130
          end
          object grdDok1Dokumenti_tvVSEBINA: TcxGridDBColumn
            DataBinding.FieldName = 'VSEBINA'
            Visible = False
          end
          object grdDok1Dokumenti_tvSTATUS: TcxGridDBColumn
            DataBinding.FieldName = 'STATUS'
            Visible = False
          end
          object grdDok1Dokumenti_tvSTATUS_NAZIV: TcxGridDBColumn
            Caption = 'Status dokumenta'
            DataBinding.FieldName = 'STATUS_NAZIV'
            Width = 140
          end
          object grdDok1Dokumenti_tvEVROCANJE_ID: TcxGridDBColumn
            DataBinding.FieldName = 'EVROCANJE_ID'
            Visible = False
          end
        end
        object grdDok1_lv: TcxGridLevel
          GridView = grdDok1Dokumenti_tv
        end
      end
      object Panel23: TPanel
        Left = 1033
        Top = 33
        Width = 122
        Height = 141
        Align = alRight
        TabOrder = 3
        object btDok1Vsebina: TButton
          Left = 6
          Top = 6
          Width = 111
          Height = 25
          Caption = 'Vsebina'
          ImageIndex = 270
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          TabStop = False
          OnClick = btDok1VsebinaClick
        end
        object btDok1Brisi: TButton
          Left = 6
          Top = 37
          Width = 111
          Height = 25
          Caption = 'Bri'#353'i'
          ImageIndex = 10
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 1
          TabStop = False
          OnClick = btDok1BrisiClick
        end
        object btDok1Nast: TButton
          Left = 6
          Top = 111
          Width = 111
          Height = 25
          Caption = 'Nastavitve'
          ImageIndex = 334
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 3
          TabStop = False
          OnClick = btDok1NastClick
        end
        object btPosiljDokHitro: TcxButton
          Left = 6
          Top = 68
          Width = 111
          Height = 25
          Caption = 'Hitro po'#353'ilji'
          DropDownMenu = pmPosljiDokHitro
          Kind = cxbkOfficeDropDown
          OptionsImage.ImageIndex = 225
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          OptionsImage.Margin = 5
          OptionsImage.Spacing = 5
          TabOrder = 2
          TabStop = False
        end
      end
    end
    object cpDokument: TCategoryPanel
      Top = 1236
      Height = 193
      Caption = 'D O K U M E N T I'
      TabOrder = 6
      OnCollapse = cpDokumentCollapse
      OnExpand = cpDokumentExpand
      object btnBrowse1: TSpeedButton
        Left = 882
        Top = 33
        Width = 60
        Height = 22
        Hint = 'Poi'#353#269'i dokument in pripni'
        Caption = 'Pripni'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          55555555FFFFFFFFFF55555000000000055555577777777775F55500B8B8B8B8
          B05555775F555555575F550F0B8B8B8B8B05557F75F555555575550BF0B8B8B8
          B8B0557F575FFFFFFFF7550FBF0000000000557F557777777777500BFBFBFBFB
          0555577F555555557F550B0FBFBFBFBF05557F7F555555FF75550F0BFBFBF000
          55557F75F555577755550BF0BFBF0B0555557F575FFF757F55550FB700007F05
          55557F557777557F55550BFBFBFBFB0555557F555555557F55550FBFBFBFBF05
          55557FFFFFFFFF7555550000000000555555777777777755555550FBFB055555
          5555575FFF755555555557000075555555555577775555555555}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnBrowse1Clic
      end
      object btnBrowse2: TSpeedButton
        Left = 882
        Top = 55
        Width = 60
        Height = 22
        Hint = 'Poi'#353#269'i dokument in pripni'
        Caption = 'Pripni'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          55555555FFFFFFFFFF55555000000000055555577777777775F55500B8B8B8B8
          B05555775F555555575F550F0B8B8B8B8B05557F75F555555575550BF0B8B8B8
          B8B0557F575FFFFFFFF7550FBF0000000000557F557777777777500BFBFBFBFB
          0555577F555555557F550B0FBFBFBFBF05557F7F555555FF75550F0BFBFBF000
          55557F75F555577755550BF0BFBF0B0555557F575FFF757F55550FB700007F05
          55557F557777557F55550BFBFBFBFB0555557F555555557F55550FBFBFBFBF05
          55557FFFFFFFFF7555550000000000555555777777777755555550FBFB055555
          5555575FFF755555555557000075555555555577775555555555}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnBrowse2Click
      end
      object btnBrowse3: TSpeedButton
        Left = 882
        Top = 77
        Width = 60
        Height = 22
        Hint = 'Poi'#353#269'i dokument in pripni'
        Caption = 'Pripni'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          55555555FFFFFFFFFF55555000000000055555577777777775F55500B8B8B8B8
          B05555775F555555575F550F0B8B8B8B8B05557F75F555555575550BF0B8B8B8
          B8B0557F575FFFFFFFF7550FBF0000000000557F557777777777500BFBFBFBFB
          0555577F555555557F550B0FBFBFBFBF05557F7F555555FF75550F0BFBFBF000
          55557F75F555577755550BF0BFBF0B0555557F575FFF757F55550FB700007F05
          55557F557777557F55550BFBFBFBFB0555557F555555557F55550FBFBFBFBF05
          55557FFFFFFFFF7555550000000000555555777777777755555550FBFB055555
          5555575FFF755555555557000075555555555577775555555555}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnBrowse3Click
      end
      object btnBrowse4: TSpeedButton
        Left = 882
        Top = 99
        Width = 60
        Height = 22
        Hint = 'Poi'#353#269'i dokument in pripni'
        Caption = 'Pripni'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          55555555FFFFFFFFFF55555000000000055555577777777775F55500B8B8B8B8
          B05555775F555555575F550F0B8B8B8B8B05557F75F555555575550BF0B8B8B8
          B8B0557F575FFFFFFFF7550FBF0000000000557F557777777777500BFBFBFBFB
          0555577F555555557F550B0FBFBFBFBF05557F7F555555FF75550F0BFBFBF000
          55557F75F555577755550BF0BFBF0B0555557F575FFF757F55550FB700007F05
          55557F557777557F55550BFBFBFBFB0555557F555555557F55550FBFBFBFBF05
          55557FFFFFFFFF7555550000000000555555777777777755555550FBFB055555
          5555575FFF755555555557000075555555555577775555555555}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnBrowse4Click
      end
      object btnBrowse5: TSpeedButton
        Left = 882
        Top = 121
        Width = 60
        Height = 22
        Hint = 'Poi'#353#269'i dokument in pripni'
        Caption = 'Pripni'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          55555555FFFFFFFFFF55555000000000055555577777777775F55500B8B8B8B8
          B05555775F555555575F550F0B8B8B8B8B05557F75F555555575550BF0B8B8B8
          B8B0557F575FFFFFFFF7550FBF0000000000557F557777777777500BFBFBFBFB
          0555577F555555557F550B0FBFBFBFBF05557F7F555555FF75550F0BFBFBF000
          55557F75F555577755550BF0BFBF0B0555557F575FFF757F55550FB700007F05
          55557F557777557F55550BFBFBFBFB0555557F555555557F55550FBFBFBFBF05
          55557FFFFFFFFF7555550000000000555555777777777755555550FBFB055555
          5555575FFF755555555557000075555555555577775555555555}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnBrowse5Click
      end
      object btnBrowse6: TSpeedButton
        Left = 882
        Top = 143
        Width = 60
        Height = 22
        Hint = 'Poi'#353#269'i dokument in pripni'
        Caption = 'Pripni'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          55555555FFFFFFFFFF55555000000000055555577777777775F55500B8B8B8B8
          B05555775F555555575F550F0B8B8B8B8B05557F75F555555575550BF0B8B8B8
          B8B0557F575FFFFFFFF7550FBF0000000000557F557777777777500BFBFBFBFB
          0555577F555555557F550B0FBFBFBFBF05557F7F555555FF75550F0BFBFBF000
          55557F75F555577755550BF0BFBF0B0555557F575FFF757F55550FB700007F05
          55557F557777557F55550BFBFBFBFB0555557F555555557F55550FBFBFBFBF05
          55557FFFFFFFFF7555550000000000555555777777777755555550FBFB055555
          5555575FFF755555555557000075555555555577775555555555}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnBrowse6Click
      end
      object btn_W1: TSpeedButton
        Left = 655
        Top = 33
        Width = 75
        Height = 22
        Hint = 'Vsebina dokumenta'
        Caption = 'Odpri'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
          333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
          0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
          07333337F3FF3FFF7F333330F00F000F07333337F77377737F333330FFFFFFFF
          07333FF7F3FFFF3F7FFFBBB0F0000F0F0BB37777F7777373777F3BB0FFFFFFFF
          0BBB3777F3FF3FFF77773330F00F000003333337F773777773333330FFFF0FF0
          33333337F3FF7F37F3333330F08F0F0B33333337F7737F77FF333330FFFF003B
          B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
          3BB33773333773333773B333333B3333333B7333333733333337}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btn_W1Click
      end
      object btn_W2: TSpeedButton
        Left = 655
        Top = 55
        Width = 75
        Height = 22
        Hint = 'Vsebina dokumenta'
        Caption = 'Odpri'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
          333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
          0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
          07333337F3FF3FFF7F333330F00F000F07333337F77377737F333330FFFFFFFF
          07333FF7F3FFFF3F7FFFBBB0F0000F0F0BB37777F7777373777F3BB0FFFFFFFF
          0BBB3777F3FF3FFF77773330F00F000003333337F773777773333330FFFF0FF0
          33333337F3FF7F37F3333330F08F0F0B33333337F7737F77FF333330FFFF003B
          B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
          3BB33773333773333773B333333B3333333B7333333733333337}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btn_W2Click
      end
      object btn_W3: TSpeedButton
        Left = 655
        Top = 77
        Width = 75
        Height = 22
        Hint = 'Vsebina dokumenta'
        Caption = 'Odpri'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
          333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
          0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
          07333337F3FF3FFF7F333330F00F000F07333337F77377737F333330FFFFFFFF
          07333FF7F3FFFF3F7FFFBBB0F0000F0F0BB37777F7777373777F3BB0FFFFFFFF
          0BBB3777F3FF3FFF77773330F00F000003333337F773777773333330FFFF0FF0
          33333337F3FF7F37F3333330F08F0F0B33333337F7737F77FF333330FFFF003B
          B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
          3BB33773333773333773B333333B3333333B7333333733333337}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btn_W3Click
      end
      object btn_W4: TSpeedButton
        Left = 655
        Top = 99
        Width = 75
        Height = 22
        Hint = 'Vsebina dokumenta'
        Caption = 'Odpri'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
          333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
          0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
          07333337F3FF3FFF7F333330F00F000F07333337F77377737F333330FFFFFFFF
          07333FF7F3FFFF3F7FFFBBB0F0000F0F0BB37777F7777373777F3BB0FFFFFFFF
          0BBB3777F3FF3FFF77773330F00F000003333337F773777773333330FFFF0FF0
          33333337F3FF7F37F3333330F08F0F0B33333337F7737F77FF333330FFFF003B
          B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
          3BB33773333773333773B333333B3333333B7333333733333337}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btn_W4Click
      end
      object btn_W5: TSpeedButton
        Left = 655
        Top = 121
        Width = 75
        Height = 22
        Hint = 'Vsebina dokumenta'
        Caption = 'Odpri'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
          333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
          0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
          07333337F3FF3FFF7F333330F00F000F07333337F77377737F333330FFFFFFFF
          07333FF7F3FFFF3F7FFFBBB0F0000F0F0BB37777F7777373777F3BB0FFFFFFFF
          0BBB3777F3FF3FFF77773330F00F000003333337F773777773333330FFFF0FF0
          33333337F3FF7F37F3333330F08F0F0B33333337F7737F77FF333330FFFF003B
          B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
          3BB33773333773333773B333333B3333333B7333333733333337}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btn_W5Click
      end
      object btn_W6: TSpeedButton
        Left = 655
        Top = 143
        Width = 75
        Height = 22
        Hint = 'Vsebina dokumenta'
        Caption = 'Odpri'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
          333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
          0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
          07333337F3FF3FFF7F333330F00F000F07333337F77377737F333330FFFFFFFF
          07333FF7F3FFFF3F7FFFBBB0F0000F0F0BB37777F7777373777F3BB0FFFFFFFF
          0BBB3777F3FF3FFF77773330F00F000003333337F773777773333330FFFF0FF0
          33333337F3FF7F37F3333330F08F0F0B33333337F7737F77FF333330FFFF003B
          B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
          3BB33773333773333773B333333B3333333B7333333733333337}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btn_W6Click
      end
      object btnMail1: TSpeedButton
        Left = 736
        Top = 33
        Width = 75
        Height = 22
        Hint = 'Po'#353'lji dokument'
        Caption = 'Po'#353'lji'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333333333333333333FFFFFFFFFFFFFFF000000000000
          000077777777777777770FFFFFFFFFFFFFF07F3333FFF33333370FFFF777FFFF
          FFF07F333777333333370FFFFFFFFFFFFFF07F3333FFFFFF33370FFFF777777F
          FFF07F33377777733FF70FFFFFFFFFFF99907F3FFF33333377770F777FFFFFFF
          9CA07F77733333337F370FFFFFFFFFFF9A907FFFFFFFFFFF7FF7000000000000
          0000777777777777777733333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333333333333}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnMail1Click
      end
      object btnMail2: TSpeedButton
        Left = 736
        Top = 55
        Width = 75
        Height = 22
        Hint = 'Po'#353'lji dokument'
        Caption = 'Po'#353'lji'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333333333333333333FFFFFFFFFFFFFFF000000000000
          000077777777777777770FFFFFFFFFFFFFF07F3333FFF33333370FFFF777FFFF
          FFF07F333777333333370FFFFFFFFFFFFFF07F3333FFFFFF33370FFFF777777F
          FFF07F33377777733FF70FFFFFFFFFFF99907F3FFF33333377770F777FFFFFFF
          9CA07F77733333337F370FFFFFFFFFFF9A907FFFFFFFFFFF7FF7000000000000
          0000777777777777777733333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333333333333}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnMail2Click
      end
      object btnMail3: TSpeedButton
        Left = 736
        Top = 77
        Width = 75
        Height = 22
        Hint = 'Po'#353'lji dokument'
        Caption = 'Po'#353'lji'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333333333333333333FFFFFFFFFFFFFFF000000000000
          000077777777777777770FFFFFFFFFFFFFF07F3333FFF33333370FFFF777FFFF
          FFF07F333777333333370FFFFFFFFFFFFFF07F3333FFFFFF33370FFFF777777F
          FFF07F33377777733FF70FFFFFFFFFFF99907F3FFF33333377770F777FFFFFFF
          9CA07F77733333337F370FFFFFFFFFFF9A907FFFFFFFFFFF7FF7000000000000
          0000777777777777777733333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333333333333}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnMail3Click
      end
      object btnMail4: TSpeedButton
        Left = 736
        Top = 99
        Width = 75
        Height = 22
        Hint = 'Po'#353'lji dokument'
        Caption = 'Po'#353'lji'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333333333333333333FFFFFFFFFFFFFFF000000000000
          000077777777777777770FFFFFFFFFFFFFF07F3333FFF33333370FFFF777FFFF
          FFF07F333777333333370FFFFFFFFFFFFFF07F3333FFFFFF33370FFFF777777F
          FFF07F33377777733FF70FFFFFFFFFFF99907F3FFF33333377770F777FFFFFFF
          9CA07F77733333337F370FFFFFFFFFFF9A907FFFFFFFFFFF7FF7000000000000
          0000777777777777777733333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333333333333}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnMail4Click
      end
      object btnMail5: TSpeedButton
        Left = 736
        Top = 121
        Width = 75
        Height = 22
        Hint = 'Po'#353'lji dokument'
        Caption = 'Po'#353'lji'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333333333333333333FFFFFFFFFFFFFFF000000000000
          000077777777777777770FFFFFFFFFFFFFF07F3333FFF33333370FFFF777FFFF
          FFF07F333777333333370FFFFFFFFFFFFFF07F3333FFFFFF33370FFFF777777F
          FFF07F33377777733FF70FFFFFFFFFFF99907F3FFF33333377770F777FFFFFFF
          9CA07F77733333337F370FFFFFFFFFFF9A907FFFFFFFFFFF7FF7000000000000
          0000777777777777777733333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333333333333}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnMail5Click
      end
      object btnMail6: TSpeedButton
        Left = 736
        Top = 143
        Width = 75
        Height = 22
        Hint = 'Po'#353'lji dokument'
        Caption = 'Po'#353'lji'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333333333333333333FFFFFFFFFFFFFFF000000000000
          000077777777777777770FFFFFFFFFFFFFF07F3333FFF33333370FFFF777FFFF
          FFF07F333777333333370FFFFFFFFFFFFFF07F3333FFFFFF33370FFFF777777F
          FFF07F33377777733FF70FFFFFFFFFFF99907F3FFF33333377770F777FFFFFFF
          9CA07F77733333337F370FFFFFFFFFFF9A907FFFFFFFFFFF7FF7000000000000
          0000777777777777777733333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333333333333}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnMail6Click
      end
      object edDok_1: TDBEdit
        Left = 23
        Top = 33
        Width = 621
        Height = 24
        DataField = 'POT_DOKUMENT_1'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 0
      end
      object edDok_2: TDBEdit
        Left = 23
        Top = 55
        Width = 621
        Height = 24
        DataField = 'POT_DOKUMENT_2'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 1
      end
      object edDok_3: TDBEdit
        Left = 23
        Top = 77
        Width = 621
        Height = 24
        DataField = 'POT_DOKUMENT_3'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 2
      end
      object edDok_4: TDBEdit
        Left = 23
        Top = 99
        Width = 621
        Height = 24
        DataField = 'POT_DOKUMENT_4'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 3
      end
      object edDok_5: TDBEdit
        Left = 23
        Top = 121
        Width = 621
        Height = 24
        DataField = 'POT_DOKUMENT_5'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 4
      end
      object edDok_6: TDBEdit
        Left = 23
        Top = 143
        Width = 621
        Height = 24
        DataField = 'POT_DOKUMENT_6'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 5
      end
      object Panel12: TPanel
        Left = 0
        Top = 0
        Width = 1155
        Height = 31
        Align = alTop
        BevelOuter = bvNone
        Color = 12477460
        ParentBackground = False
        TabOrder = 6
        object btnDokPon: TButton
          Left = 262
          Top = 2
          Width = 75
          Height = 25
          Caption = 'Ponudba'
          TabOrder = 0
          TabStop = False
          OnClick = btnDokPonClick
        end
        object btnDokPot: TButton
          Left = 339
          Top = 2
          Width = 75
          Height = 25
          Caption = 'Potrditev'
          TabOrder = 1
          TabStop = False
          OnClick = btnDokPotClick
        end
        object btnDokStor: TButton
          Left = 416
          Top = 2
          Width = 75
          Height = 25
          Caption = 'Storno'
          TabOrder = 2
          TabStop = False
          OnClick = btnDokStorClick
        end
        object btnDokOst: TButton
          Left = 493
          Top = 2
          Width = 75
          Height = 25
          Caption = 'Ostalo'
          TabOrder = 3
          TabStop = False
          OnClick = btnDokOstClick
        end
        object btnDokPol: TButton
          Left = 574
          Top = 2
          Width = 75
          Height = 25
          Caption = 'Polo'#382'nica'
          TabOrder = 4
          TabStop = False
          OnClick = btnDokPolClick
        end
        object btnDokPripni: TButton
          Left = 655
          Top = 2
          Width = 75
          Height = 25
          Caption = 'Dokument'
          TabOrder = 5
          TabStop = False
          OnClick = btnDokPripniClick
        end
      end
    end
    object cpDolocila: TCategoryPanel
      Top = 996
      Height = 240
      TabOrder = 7
      OnCollapse = cpDolocilaCollapse
      OnEnter = cpDolocilaEnter
      object pnlDolocilaEdit: TPanel
        Left = 0
        Top = 0
        Width = 1155
        Height = 31
        Align = alTop
        BevelOuter = bvNone
        Color = 12477460
        ParentBackground = False
        TabOrder = 0
        object Label8: TLabel
          Left = 23
          Top = 7
          Width = 92
          Height = 16
          Caption = 'D O L O '#268' I L A'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object btnNovi: TButton
          Left = 262
          Top = 3
          Width = 75
          Height = 25
          Caption = 'Dodaj'
          ImageIndex = 0
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 1
          TabStop = False
          OnClick = btnNoviClick
        end
        object btnSpreminjanje: TButton
          Left = 339
          Top = 3
          Width = 75
          Height = 25
          Caption = 'Uredi'
          ImageIndex = 137
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 2
          TabStop = False
          OnClick = btnSpreminjanjeClick
        end
        object btnKopiranje: TButton
          Left = 493
          Top = 3
          Width = 75
          Height = 25
          Caption = 'Kopiraj'
          ImageIndex = 133
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          ParentShowHint = False
          ShowHint = False
          TabOrder = 4
          TabStop = False
          OnClick = btnKopiranjeClick
        end
        object btnRazbij: TButton
          Left = 570
          Top = 3
          Width = 75
          Height = 25
          Caption = 'Razbij'
          ImageIndex = 376
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          ParentShowHint = False
          ShowHint = False
          TabOrder = 5
          TabStop = False
          OnClick = btnRazbijClick
        end
        object fldSearch: TEdit
          Left = 184
          Top = 4
          Width = 76
          Height = 24
          TabStop = False
          Enabled = False
          TabOrder = 0
          Text = 'fldSearch'
          Visible = False
        end
        object btnStorno: TButton
          Left = 416
          Top = 3
          Width = 75
          Height = 25
          Caption = 'Storno'
          ImageIndex = 364
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 3
          TabStop = False
          OnClick = btnStornoClick
        end
        object btnWord: TButton
          Left = 749
          Top = 3
          Width = 75
          Height = 25
          Caption = 'Word'
          ImageIndex = 143
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 6
          TabStop = False
          Visible = False
          OnClick = btnWordClick
        end
        object btnMail: TButton
          Left = 826
          Top = 3
          Width = 75
          Height = 25
          Caption = 'E-mail'
          ImageIndex = 222
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 7
          TabStop = False
          Visible = False
          OnClick = btnMailClick
        end
        object Panel7: TPanel
          Left = 1095
          Top = 0
          Width = 60
          Height = 31
          Align = alRight
          BevelOuter = bvNone
          TabOrder = 8
          object SpeedButton4: TButton
            Left = 9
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
            OnClick = SpeedButton4Click
          end
          object SpeedButton5: TButton
            Left = 34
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
            OnClick = SpeedButton5Click
          end
        end
        object btnKoristi: TButton
          AlignWithMargins = True
          Left = 990
          Top = 3
          Width = 75
          Height = 25
          Margins.Right = 30
          Align = alRight
          Caption = 'Koristi'
          ImageIndex = 373
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          ParentShowHint = False
          ShowHint = False
          TabOrder = 9
          TabStop = False
          OnClick = btnKoristiClick
        end
      end
      object grdDolocila: TDBGrid
        Left = 23
        Top = 31
        Width = 1132
        Height = 183
        Align = alClient
        BorderStyle = bsNone
        DataSource = dmDolocila.dsDolocila
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDrawColumnCell = grdDolocilaDrawColumnCell
        OnDblClick = grdDolocilaDblClick
        OnKeyDown = grdDolocilaKeyDown
        OnKeyPress = grdDolocilaKeyPress
        OnTitleClick = grdDolocilaTitleClick
        Columns = <
          item
            Expanded = False
            FieldName = 'DOLOCILO_ID'
            Title.Caption = 'Dol.'
            Width = 30
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'STATUS'
            Title.Caption = 'Stat.'
            Width = 30
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NAZIV_OSEBA'
            Title.Caption = 'Gost'
            Width = 180
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Naziv tipa gosta'
            Title.Caption = 'Tipa gosta'
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Obrat'
            Width = 110
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Naziv tipa prostora'
            Title.Caption = 'Tip prostora'
            Width = 140
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'KOLIKO_SOB'
            Title.Caption = #352't. sob'
            Width = 45
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SteviloOseb'
            Title.Caption = #352't. oseb'
            Width = 80
            Visible = True
          end
          item
            Alignment = taLeftJustify
            Expanded = False
            FieldName = 'FizicnaSoba'
            Title.Caption = 'Soba'
            Width = 45
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATUM_ZAC'
            Title.Caption = 'Obdobje od'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATUM_KON'
            Title.Caption = 'Obdobje do'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Zadnja sprememba'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATUM_UPDATE'
            Title.Caption = 'Datum'
            Width = 100
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'VERZIJA'
            Title.Caption = 'Verzija'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NAR_PARTNER_ID'
            Title.Caption = 'Pla'#269'nik'
            Width = 60
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'KORISTI_OSEB'
            Title.Caption = 'Kori'#353#269'eno'
            Width = 60
            Visible = True
          end>
      end
      object Panel4: TPanel
        Left = 0
        Top = 31
        Width = 23
        Height = 183
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 2
      end
    end
    object cpDodatno: TCategoryPanel
      Top = 871
      Height = 125
      Caption = 'D O D A T N O'
      TabOrder = 8
      OnCollapse = cpDodatnoCollapse
      OnExpand = cpDodatnoExpand
      object Label34: TLabel
        Left = 23
        Top = 11
        Width = 58
        Height = 16
        Caption = 'Prodajnik:'
        FocusControl = edProdajnik
      end
      object Label47: TLabel
        Left = 553
        Top = 13
        Width = 98
        Height = 16
        Alignment = taRightJustify
        Caption = 'Nosilec pogodbe:'
        FocusControl = DBskrbnik
      end
      object Label45: TLabel
        Left = 23
        Top = 38
        Width = 38
        Height = 16
        Caption = 'Agent:'
        FocusControl = edAgent
      end
      object Label26: TLabel
        Left = 23
        Top = 68
        Width = 62
        Height = 16
        Caption = 'Dokument:'
      end
      object btnOpombaDok: TButton
        Left = 560
        Top = 65
        Width = 118
        Height = 25
        Hint = 'Dodatni podatki dokumenta'
        Caption = 'Dodatni podatki'
        ImageIndex = 137
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 9
        TabStop = False
        Visible = False
        OnClick = btnOpombaDokClick
      end
      object btnProdajnik: TButton
        Left = 471
        Top = 8
        Width = 28
        Height = 26
        ImageAlignment = iaCenter
        ImageIndex = 374
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 2
        TabStop = False
        OnClick = btnProdajnikClick
      end
      object btnAgent: TButton
        Left = 471
        Top = 35
        Width = 28
        Height = 26
        ImageAlignment = iaCenter
        ImageIndex = 374
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 6
        TabStop = False
        OnClick = btnAgentClick
      end
      object edProdajnik: TDBEdit
        Left = 84
        Top = 8
        Width = 80
        Height = 24
        DataField = 'NOSILEC_ID'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnExit = edProdajnikExit
        OnKeyDown = edProdajnikKeyDown
      end
      object edNazivProdajnik: TEdit
        Left = 168
        Top = 8
        Width = 300
        Height = 24
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
        Text = 'edNazivProdajnik'
      end
      object DBskrbnik: TDBEdit
        Left = 657
        Top = 8
        Width = 300
        Height = 24
        TabStop = False
        DataField = 'Skrbnik'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 3
      end
      object edAgent: TDBEdit
        Left = 84
        Top = 35
        Width = 80
        Height = 24
        DataField = 'AGENT_ID'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
        OnExit = edAgentExit
        OnKeyDown = edAgentKeyDown
      end
      object edNazivAgent: TEdit
        Left = 168
        Top = 35
        Width = 300
        Height = 24
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 5
        Text = 'edNazivProdajnik'
      end
      object pnlOpomba: TPanel
        Left = 724
        Top = 0
        Width = 431
        Height = 99
        Align = alRight
        BevelWidth = 2
        TabOrder = 10
        Visible = False
        object Memo1: TMemo
          AlignWithMargins = True
          Left = 2
          Top = 5
          Width = 424
          Height = 89
          Margins.Left = 0
          Align = alClient
          HideSelection = False
          Lines.Strings = (
            'Memo1')
          MaxLength = 500
          ReadOnly = True
          ScrollBars = ssVertical
          TabOrder = 0
          OnEnter = Memo1Enter
          OnExit = Memo1Exit
        end
      end
      object cbTipPlaciloid: TDBLookupComboBox
        Left = 84
        Top = 65
        Width = 160
        Height = 24
        DataField = 'PLACILO_ID'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        KeyField = 'TIP_PLACILO_ID'
        ListField = 'TIP_PLACILO'
        ListSource = dsDokument
        TabOrder = 7
      end
      object DBdokumentPl: TDBEdit
        Left = 250
        Top = 65
        Width = 304
        Height = 24
        DataField = 'DOKUMENT'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 8
      end
    end
    object cpPlacila: TCategoryPanel
      Top = 700
      Height = 171
      Caption = 'P L A '#268' I L A'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
      OnCollapse = cpPlacilaCollapse
      OnEnter = cpPlacilaEnter
      OnExpand = cpPlacilaExpand
      object pnlProdajaPlacila: TPanel
        Left = 0
        Top = 0
        Width = 1155
        Height = 32
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        object LabelProcentPlacila: TLabel
          Left = 23
          Top = 5
          Width = 88
          Height = 16
          Caption = 'Procent pla'#269'ila:'
        end
        object Label13: TLabel
          Left = 311
          Top = 5
          Width = 168
          Height = 16
          Caption = 'F2 - izra'#269'un vrednosti avansa'
          Visible = False
        end
        object Label16: TLabel
          Left = 526
          Top = 6
          Width = 44
          Height = 16
          Caption = 'Pla'#269'nik:'
        end
        object edZnes_avans: TDBEdit
          Left = 189
          Top = 3
          Width = 97
          Height = 24
          DataField = 'ZNES_AVANS'
          DataSource = dmGlaveRezervacij.dsGlaveRezervacij
          TabOrder = 1
          OnKeyDown = edZnes_avansKeyDown
        end
        object cbProcAvans: TwwDBComboBox
          Left = 122
          Top = 3
          Width = 61
          Height = 24
          ShowButton = True
          Style = csDropDownList
          MapList = True
          AllowClearKey = False
          DataField = 'PROC_AVANS'
          DataSource = dmGlaveRezervacij.dsGlaveRezervacij
          DropDownCount = 8
          ItemHeight = 0
          Items.Strings = (
            '20 %'#9'20'
            '50 %'#9'50'
            '100 %'#9'100')
          Sorted = False
          TabOrder = 0
          UnboundDataType = wwDefault
        end
        object edPlacilaPlacnik: TDBEdit
          Left = 574
          Top = 2
          Width = 77
          Height = 24
          DataField = 'AVANS_PARTNER_ID'
          DataSource = dmGlaveRezervacij.dsGlaveRezervacij
          TabOrder = 2
          OnExit = edPlacnikExit
          OnKeyDown = edPlacilaPlacnikKeyDown
        end
        object edPlacilaPlacnikNaziv: TEdit
          Left = 657
          Top = 2
          Width = 352
          Height = 24
          TabStop = False
          ReadOnly = True
          TabOrder = 3
          Text = 'edPlacilaPlacnikNaziv'
        end
        object btPlacilaPlacnikSelect: TButton
          Left = 1013
          Top = 2
          Width = 28
          Height = 26
          ImageAlignment = iaCenter
          ImageIndex = 374
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 4
          TabStop = False
          OnClick = btPlacilaPlacnikSelectClick
        end
        object btPlacilaPlacnikClear: TButton
          Left = 1043
          Top = 2
          Width = 28
          Height = 26
          Hint = 'Bri'#353'i barvo'
          ImageIndex = 5
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          ParentShowHint = False
          ShowHint = True
          TabOrder = 5
          TabStop = False
          OnClick = btPlacilaPlacnikClearClick
        end
      end
      object pnl_plac_gumbi: TPanel
        Left = 1067
        Top = 32
        Width = 88
        Height = 113
        Align = alRight
        TabOrder = 1
        object btnDodajanjePlacila: TButton
          Left = 6
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Dodaj'
          ImageIndex = 0
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          TabStop = False
          OnClick = btnDodajanjePlacilaClick
        end
        object btnSpreminjanjePlacila: TButton
          Left = 6
          Top = 31
          Width = 75
          Height = 25
          Caption = 'Uredi'
          ImageIndex = 137
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 1
          TabStop = False
          OnClick = btnSpreminjanjePlacilaClick
        end
        object btnBrisanjePlacila: TButton
          Left = 6
          Top = 83
          Width = 75
          Height = 25
          Caption = 'Bri'#353'i'
          ImageIndex = 10
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 2
          TabStop = False
          OnClick = btnBrisanjePlacilaClick
        end
        object btnPlaciloVracilo: TButton
          Left = 6
          Top = 57
          Width = 75
          Height = 25
          Caption = 'Vra'#269'ilo'
          ImageIndex = 214
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 3
          TabStop = False
          OnClick = btnPlaciloVraciloClick
        end
      end
      object grdPlacila: TDBGrid
        Left = 23
        Top = 32
        Width = 1044
        Height = 113
        Align = alClient
        BorderStyle = bsNone
        DataSource = dmPlacilaRez.dsPlacila
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 2
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnCellClick = grdPlacilaCellClick
        OnDblClick = grdPlacilaDblClick
        OnKeyDown = grdPlacilaKeyDown
        Columns = <
          item
            Expanded = False
            FieldName = 'NazivPlacila'
            Title.Caption = 'Vrsta pla'#269'ila'
            Width = 150
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Partner'
            Width = 188
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DEVIZNI_ZNESEK'
            Title.Caption = 'Znesek'
            Width = 72
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Valuta'
            Title.Caption = 'Val'
            Width = 28
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DEVIZNI_NETO_ZNESEK'
            Title.Caption = 'Neto znesek'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'STEVILKA'
            Title.Caption = #352'tevilka'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATUM_UPDATE'
            Title.Caption = 'Datum vpisa'
            Width = 120
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NazivOseba'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'RACUN_ID'
            Title.Caption = 'Ra'#269'un'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATUM_PLAC'
            Title.Caption = 'Datum ra'#269'una'
            Width = 120
            Visible = True
          end>
      end
      object Panel3: TPanel
        Left = 0
        Top = 32
        Width = 23
        Height = 113
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 3
      end
    end
    object cpPopust: TCategoryPanel
      Top = 588
      Height = 112
      Caption = 'P O P U S T I,  P R O V I Z I J E'
      TabOrder = 10
      OnCollapse = cpPopustCollapse
      OnEnter = cpPopustEnter
      OnExpand = cpPopustExpand
      object grdPopust: TDBGrid
        Left = 23
        Top = 0
        Width = 1044
        Height = 86
        Align = alClient
        BorderStyle = bsNone
        DataSource = frmPogPopust.dsPopust
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDblClick = grdPopustDblClick
        OnKeyDown = grdPopustKeyDown
        Columns = <
          item
            Expanded = False
            FieldName = 'POPUST_ID'
            Title.Caption = 'Popust'
            Width = 46
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NazivPopusta'
            Title.Caption = 'Naziv popusta'
            Width = 200
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ODSTOTEK'
            Title.Caption = 'Procent'
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ZnesekPrikaz'
            Title.Caption = 'Zneskovno'
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Valuta'
            Title.Caption = 'Val'
            Width = 28
            Visible = True
          end>
      end
      object pnlPop_gumbi: TPanel
        Left = 1067
        Top = 0
        Width = 88
        Height = 86
        Align = alRight
        TabOrder = 1
        object btnDodajanjePopust: TButton
          Left = 6
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Dodaj'
          ImageIndex = 0
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          TabStop = False
          OnClick = btnDodajanjePopustClick
        end
        object btnSpreminjanjePopust: TButton
          Left = 6
          Top = 31
          Width = 75
          Height = 25
          Caption = 'Uredi'
          ImageIndex = 137
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 1
          TabStop = False
          OnClick = btnSpreminjanjePopustClick
        end
        object btnBrisanjePopust: TButton
          Left = 6
          Top = 57
          Width = 75
          Height = 25
          Caption = 'Bri'#353'i'
          ImageIndex = 10
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 2
          TabStop = False
          OnClick = btnBrisanjePopustClick
        end
      end
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 23
        Height = 86
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 2
      end
    end
    object cpNapotnica: TCategoryPanel
      Top = 388
      Caption = 'N A P O T N I C A'
      TabOrder = 11
      OnCollapse = cpNapotnicaCollapse
      OnExpand = cpNapotnicaExpand
      ExplicitLeft = 1
      ExplicitTop = 389
      object Label27: TLabel
        Left = 23
        Top = 8
        Width = 56
        Height = 16
        Caption = 'Na'#353' znak:'
      end
      object Label17: TLabel
        Left = 23
        Top = 36
        Width = 101
        Height = 16
        Caption = 'ZZZS zdravljenje:'
      end
      object Label19: TLabel
        Left = 23
        Top = 64
        Width = 103
        Height = 16
        Caption = 'Na'#269'in zdravljenja:'
      end
      object Label20: TLabel
        Left = 23
        Top = 92
        Width = 74
        Height = 16
        Caption = 'Participacija:'
      end
      object Label33: TLabel
        Left = 23
        Top = 120
        Width = 113
        Height = 16
        Caption = 'Obisk pri zdravniku:'
      end
      object Label4: TLabel
        Left = 23
        Top = 147
        Width = 66
        Height = 16
        Caption = 'Ambulanta:'
      end
      object SpeedButton3: TButton
        Left = 392
        Top = 3
        Width = 147
        Height = 25
        Caption = 'Vsebina napotnice'
        ImageIndex = 137
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 1
        TabStop = False
        OnClick = SpeedButton3Click
      end
      object dbZisNasZnak: TDBEdit
        Left = 136
        Top = 4
        Width = 250
        Height = 24
        TabStop = False
        DataField = 'NAS_ZNAK'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 0
      end
      object cbZZZS_zdrav: TwwDBComboBox
        Left = 136
        Top = 32
        Width = 250
        Height = 24
        ShowButton = True
        Style = csDropDownList
        MapList = True
        AllowClearKey = False
        DataField = 'ZZZS_ZDRAV'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        DropDownCount = 4
        ItemHeight = 0
        Items.Strings = (
          'nadomestno'#9'N'
          'nadaljevanje'#9'D'
          'ambulantno'#9'A'
          'V V I'#9'Z')
        Sorted = False
        TabOrder = 2
        UnboundDataType = wwDefault
      end
      object cbStatusZdrav: TwwDBComboBox
        Left = 136
        Top = 60
        Width = 250
        Height = 24
        ShowButton = True
        Style = csDropDownList
        MapList = True
        AllowClearKey = False
        DataField = 'STAT_ZDRAV'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        DropDownCount = 4
        ItemHeight = 0
        Items.Strings = (
          'ambulantno'#9'A'
          'stacionarno'#9'S'
          'zdravili'#353'ko'#9'Z')
        Sorted = False
        TabOrder = 3
        UnboundDataType = wwDefault
        OnExit = cbStatusZdravExit
      end
      object edOpisZdrav: TDBEdit
        Left = 392
        Top = 60
        Width = 376
        Height = 24
        DataField = 'OPIS_ZDRAV'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 4
        OnExit = edPogodbaExit
        OnKeyDown = edPogodbaKeyDown
      end
      object cbParticipac: TwwDBComboBox
        Left = 136
        Top = 88
        Width = 250
        Height = 24
        ShowButton = True
        Style = csDropDownList
        MapList = True
        AllowClearKey = False
        DataField = 'PARTICIPAC'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        DropDownCount = 4
        ItemHeight = 0
        Items.Strings = (
          'participacijo'#9'P'
          'hot.del in participacijo'#9'H'
          '-----------------'#9'-')
        Sorted = False
        TabOrder = 5
        UnboundDataType = wwDefault
      end
      object DatZdravnik: TwwDBDateTimePicker
        Left = 136
        Top = 116
        Width = 173
        Height = 24
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'Tahoma'
        CalendarAttributes.Font.Style = []
        DataField = 'DAT_ZDRAVNIK'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        Epoch = 1950
        ShowButton = True
        TabOrder = 6
        UnboundDataType = wwDTEdtDate
        DisplayFormat = 'DD.MM.YYYY'
        OnKeyDown = DatZdravnikKeyDown
        DoubleBuffered = True
        ParentDoubleBuffered = False
      end
      object uraZdravnik: TwwDBDateTimePicker
        Left = 315
        Top = 116
        Width = 71
        Height = 24
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'Tahoma'
        CalendarAttributes.Font.Style = []
        DataField = 'DAT_ZDRAVNIK'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        Epoch = 1950
        ShowButton = True
        TabOrder = 7
        UnboundDataType = wwDTEdtTime
        DisplayFormat = 'hh:mm'
        OnKeyDown = DatZdravnikKeyDown
      end
      object dbZisAmbulanta: TDBEdit
        Left = 136
        Top = 143
        Width = 250
        Height = 24
        DataField = 'AMBULANTA'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 8
        OnExit = edPogodbaExit
        OnKeyDown = edPogodbaKeyDown
      end
      object Panel5: TPanel
        Left = 724
        Top = 0
        Width = 431
        Height = 174
        Align = alRight
        BevelOuter = bvLowered
        TabOrder = 9
        object Label22: TLabel
          Left = 22
          Top = 33
          Width = 81
          Height = 16
          Caption = 'Delna faktura:'
        end
        object Label23: TLabel
          Left = 13
          Top = 65
          Width = 90
          Height = 16
          Caption = 'Kon'#269'na faktura:'
        end
        object Label21: TLabel
          Left = 12
          Top = 4
          Width = 82
          Height = 16
          Caption = 'F A K T U R A'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object cbDF1: TwwDBComboBox
          Left = 109
          Top = 31
          Width = 49
          Height = 24
          ShowButton = True
          Style = csDropDownList
          MapList = True
          AllowClearKey = False
          DataField = 'DEL_FAKT_1'
          DataSource = dmGlaveRezervacij.dsGlaveRezervacij
          DropDownCount = 2
          ItemHeight = 0
          Items.Strings = (
            'Ne'#9'N'
            'Da'#9'D')
          Sorted = False
          TabOrder = 0
          UnboundDataType = wwDefault
        end
        object cbDF2: TwwDBComboBox
          Left = 164
          Top = 31
          Width = 49
          Height = 24
          ShowButton = True
          Style = csDropDownList
          MapList = True
          AllowClearKey = False
          DataField = 'DEL_FAKT_2'
          DataSource = dmGlaveRezervacij.dsGlaveRezervacij
          DropDownCount = 2
          ItemHeight = 0
          Items.Strings = (
            'Ne'#9'N'
            'Da'#9'D')
          Sorted = False
          TabOrder = 1
          UnboundDataType = wwDefault
        end
        object cbDF3: TwwDBComboBox
          Left = 228
          Top = 31
          Width = 49
          Height = 24
          ShowButton = True
          Style = csDropDownList
          MapList = True
          AllowClearKey = False
          DataField = 'DEL_FAKT_3'
          DataSource = dmGlaveRezervacij.dsGlaveRezervacij
          DropDownCount = 2
          ItemHeight = 0
          Items.Strings = (
            'Ne'#9'N'
            'Da'#9'D')
          Sorted = False
          TabOrder = 2
          UnboundDataType = wwDefault
        end
        object cbKF: TwwDBComboBox
          Left = 109
          Top = 61
          Width = 49
          Height = 24
          ShowButton = True
          Style = csDropDownList
          MapList = True
          AllowClearKey = False
          DataField = 'KONC_FAKT'
          DataSource = dmGlaveRezervacij.dsGlaveRezervacij
          DropDownCount = 2
          ItemHeight = 0
          Items.Strings = (
            'Ne'#9'N'
            'Da'#9'D')
          Sorted = False
          TabOrder = 3
          UnboundDataType = wwDefault
        end
      end
    end
    object cpKontakt: TCategoryPanel
      Top = 194
      Height = 194
      Caption = 'K O N T A K T N I   P O D A T K I'
      TabOrder = 12
      OnCollapse = cpKontaktCollapse
      OnExpand = cpKontaktExpand
      object lblSpol: TLabel
        Left = 631
        Top = 59
        Width = 30
        Height = 16
        Caption = 'Spol:'
      end
      object Label44: TLabel
        Left = 603
        Top = 86
        Width = 58
        Height = 16
        Alignment = taRightJustify
        Caption = 'Sporo'#269'ila:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label18: TLabel
        Left = 23
        Top = 6
        Width = 41
        Height = 16
        Caption = 'Oseba:'
      end
      object Label35: TLabel
        Left = 571
        Top = 6
        Width = 14
        Height = 16
        Hint = '(F4) - vpis novega gosta / podatki o gostu'
        Caption = 'F4'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
      end
      object Naslov: TLabel
        Left = 619
        Top = 5
        Width = 42
        Height = 16
        Caption = 'Naslov:'
      end
      object Label3: TLabel
        Left = 23
        Top = 32
        Width = 36
        Height = 16
        Caption = 'Po'#353'ta:'
      end
      object lblTelefon: TLabel
        Left = 23
        Top = 59
        Width = 48
        Height = 16
        Caption = 'Telefon:'
      end
      object lblEmail: TLabel
        Left = 23
        Top = 86
        Width = 41
        Height = 16
        Caption = 'E-mail:'
      end
      object Label42: TLabel
        Left = 23
        Top = 113
        Width = 40
        Height = 16
        Caption = 'Vabilo:'
      end
      object Label43: TLabel
        Left = 174
        Top = 113
        Width = 79
        Height = 16
        Caption = 'Jezikovna sk.:'
      end
      object Label24: TLabel
        Left = 617
        Top = 32
        Width = 44
        Height = 16
        Caption = 'Dr'#382'ava:'
      end
      object lblFax: TLabel
        Left = 381
        Top = 59
        Width = 25
        Height = 16
        Caption = 'Fax:'
      end
      object Label46: TLabel
        Left = 216
        Top = 59
        Width = 31
        Height = 16
        Caption = 'GSM:'
      end
      object btnDrzava: TButton
        Left = 749
        Top = 28
        Width = 29
        Height = 26
        ImageAlignment = iaCenter
        ImageIndex = 374
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 8
        TabStop = False
        OnClick = btnDrzavaClick
      end
      object btnGost: TButton
        Left = 540
        Top = 2
        Width = 28
        Height = 24
        ImageAlignment = iaCenter
        ImageIndex = 374
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 1
        TabStop = False
        OnClick = btnGostClick
      end
      object btnPosta: TButton
        Left = 540
        Top = 29
        Width = 28
        Height = 24
        ImageAlignment = iaCenter
        ImageIndex = 374
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 6
        TabStop = False
        OnClick = btnPostaClick
      end
      object grdSubGost: TwwDBGrid
        Left = 942
        Top = 98
        Width = 900
        Height = 58
        TabStop = False
        Selected.Strings = (
          'NAZIV'#9'25'#9'NAZIV'#9#9
          'NAS_KRAJ'#9'16'#9'NAS_KRAJ'#9#9
          'NAS_ULICA'#9'20'#9'NAS_ULICA'#9#9
          'OZNAKA'#9'5'#9'OZNAKA'#9#9
          'DAT_ROJSTVA'#9'10'#9'DAT_ROJSTVA'#9#9
          'CRM'#9'10'#9'CRM'#9#9
          'CrmId'#9'10'#9'CrmId'#9'F'#9
          'STATUS'#9'10'#9'STATUS'#9'F'#9
          'EMAIL'#9'25'#9'EMAIL'#9'F'#9
          'TEL'#9'15'#9'TEL'#9#9
          'TEL_GSM'#9'15'#9'TEL_GSM'#9'F'#9
          'OPOMBA'#9'100'#9'OPOMBA'#9#9
          'POZOR'#9'1'#9'POZOR'#9'F'#9
          'ZZZS'#9'2'#9'ZZZS'#9'F'#9)
        IniAttributes.Delimiter = ';;'
        IniAttributes.UnicodeIniFile = False
        TitleColor = clBtnFace
        FixedCols = 0
        ShowHorzScrollBar = True
        BorderStyle = bsNone
        DataSource = wwDataSource1
        KeyOptions = []
        Options = [dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
        TabOrder = 21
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
      end
      object edOseba: TDBEdit
        Left = 84
        Top = 3
        Width = 454
        Height = 24
        CharCase = ecUpperCase
        DataField = 'NAZIV_OSEBA'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 0
        OnChange = edOsebaChange
        OnEnter = edOsebaEnter
        OnExit = edOsebaExit
        OnKeyDown = edOsebaKeyDown
      end
      object edNaslov: TDBEdit
        Left = 667
        Top = 3
        Width = 450
        Height = 24
        CharCase = ecUpperCase
        Constraints.MaxWidth = 450
        DataField = 'NAS_ULICA'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 3
      end
      object edPostaID: TDBEdit
        Left = 84
        Top = 29
        Width = 80
        Height = 24
        CharCase = ecUpperCase
        DataField = 'POSTA_ID'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 4
        OnKeyDown = edPostaIDKeyDown
      end
      object edPosta: TDBEdit
        Left = 165
        Top = 29
        Width = 373
        Height = 24
        CharCase = ecUpperCase
        DataField = 'NAS_POSTA'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 5
        OnKeyDown = edPostaIDKeyDown
      end
      object edDrzava: TDBEdit
        Left = 667
        Top = 29
        Width = 80
        Height = 24
        DataField = 'DRZAVA_ID'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 7
        OnExit = edDrzavaExit
        OnKeyDown = edDrzavaKeyDown
      end
      object edNazivDrzava: TEdit
        Left = 780
        Top = 29
        Width = 337
        Height = 24
        Constraints.MaxWidth = 337
        Enabled = False
        TabOrder = 9
        Text = 'edNazivDrzava'
      end
      object dbTel: TDBEdit
        Left = 84
        Top = 56
        Width = 127
        Height = 24
        DataField = 'TEL'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 10
        OnExit = dbTelExit
      end
      object DbGsm: TDBEdit
        Left = 248
        Top = 56
        Width = 127
        Height = 24
        DataField = 'TEL_GSM'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 11
        OnExit = DbGsmExit
      end
      object DBfax: TDBEdit
        Left = 411
        Top = 56
        Width = 127
        Height = 24
        DataField = 'FAX'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 12
        OnExit = DBfaxExit
      end
      object DBEmail: TDBEdit
        Left = 84
        Top = 83
        Width = 454
        Height = 24
        DataField = 'EMAIL'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 15
        OnExit = DBEmailExit
      end
      object cbSporocila_prek: TcxDBCheckListBox
        Left = 667
        Top = 85
        Width = 270
        Height = 21
        Columns = 4
        DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        DataBinding.DataField = 'SPOROCILA_PREK'
        EditValueFormat = cvfStatesString
        Items = <
          item
            Text = 'Po'#353'ta'
          end
          item
            Text = 'E-mail'
          end
          item
            Text = 'Telefon'
          end
          item
            Text = 'SMS'
          end>
        ParentColor = False
        Style.BorderStyle = cbs3D
        Style.Color = clWindow
        Style.HotTrack = True
        Style.TextColor = clWindowText
        Style.TransparentBorder = True
        TabOrder = 16
        OnExit = cbSporocila_prekExit
      end
      object cbVabilo: TwwDBComboBox
        Left = 84
        Top = 110
        Width = 82
        Height = 24
        ShowButton = True
        Style = csDropDownList
        MapList = True
        AllowClearKey = False
        DataField = 'VABILO'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        DropDownCount = 2
        ItemHeight = 0
        Items.Strings = (
          'Ne'#9'N'
          'Da'#9'D'
          ' '#9)
        ItemIndex = 2
        Sorted = False
        TabOrder = 18
        UnboundDataType = wwDefault
        OnExit = cbVabiloExit
      end
      object cbJezikSkupina: TwwDBLookupCombo
        Left = 262
        Top = 110
        Width = 276
        Height = 24
        DropDownAlignment = taLeftJustify
        Selected.Strings = (
          'NAZIV'#9'30'#9'NAZIV'#9'F')
        DataField = 'JEZIK_SK'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        LookupTable = dmGosti.tbl_JS
        LookupField = 'JEZIKOVNA_SKUPINA'
        Style = csDropDownList
        TabOrder = 19
        AutoDropDown = False
        ShowButton = True
        PreciseEditRegion = False
        AllowClearKey = False
        OnExit = cbJezikSkupinaExit
      end
      object pnlKK: TPanel
        Left = 0
        Top = 140
        Width = 1155
        Height = 28
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 20
        OnEnter = pnlKKEnter
        OnExit = pnlKKExit
        object Label39: TLabel
          Left = 23
          Top = 4
          Width = 60
          Height = 16
          Caption = 'Kred. kart.'
        end
        object Label40: TLabel
          Left = 453
          Top = 4
          Width = 29
          Height = 16
          Caption = 'CVC:'
        end
        object Label41: TLabel
          Left = 270
          Top = 4
          Width = 64
          Height = 16
          Caption = 'Veljavnost:'
        end
        object btnKK: TButton
          Left = 543
          Top = 0
          Width = 28
          Height = 25
          Hint = 'Dodatni podatki dokumenta'
          ImageAlignment = iaCenter
          ImageIndex = 28
          Images = frmStylesRcp.IkoneRcp
          ParentShowHint = False
          ShowHint = True
          TabOrder = 3
          TabStop = False
          Visible = False
          OnClick = btnKKClick
        end
        object dbKK: TDBEdit
          Left = 84
          Top = 1
          Width = 179
          Height = 24
          DataField = 'KK_1'
          DataSource = dmGlaveRezervacij.dsGlaveRezervacij
          TabOrder = 0
          OnExit = dbKKExit
          OnKeyPress = dbKKKeyPress
        end
        object dbKKcvc: TDBEdit
          Left = 489
          Top = 1
          Width = 48
          Height = 24
          DataField = 'KK_2'
          DataSource = dmGlaveRezervacij.dsGlaveRezervacij
          TabOrder = 2
          OnKeyPress = dbKKcvcKeyPress
        end
        object dbKKveljavnost: TDBEdit
          Left = 339
          Top = 1
          Width = 97
          Height = 24
          DataField = 'KK_VELJ'
          DataSource = dmGlaveRezervacij.dsGlaveRezervacij
          TabOrder = 1
          OnKeyPress = dbKKveljavnostKeyPress
        end
      end
      object Panel10: TPanel
        Left = 1007
        Top = 0
        Width = 148
        Height = 140
        Align = alRight
        BevelOuter = bvNone
        TabOrder = 17
        object pnlPZ: TPanel
          Left = 1
          Top = 2
          Width = 147
          Height = 121
          TabOrder = 0
          Visible = False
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
            Left = 58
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
            Top = 36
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
            Left = 58
            Top = 36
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
          object Label14: TLabel
            Left = 4
            Top = 62
            Width = 51
            Height = 16
            Caption = 'Brisanje:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clGreen
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl_B_date: TLabel
            Left = 58
            Top = 62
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
          object btnPz: TButton
            Left = 5
            Top = 91
            Width = 138
            Height = 25
            Caption = 'PZ - opomba'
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
            OnClick = btnPzClick
          end
        end
      end
      object edSpol: TcxDBRadioGroup
        Left = 667
        Top = 56
        Alignment = alCenterCenter
        DataBinding.DataField = 'SPOL'
        DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        ParentFont = False
        Properties.Columns = 4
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
          end
          item
            Value = 'X'
          end>
        Style.BorderStyle = ebsNone
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 13
        OnEnter = edSpolEnter
        OnExit = edSpolExit
        Height = 26
        Width = 364
        object Shape1: TShape
          Left = 0
          Top = 1
          Width = 270
          Height = 25
          Brush.Style = bsClear
          Pen.Color = clActiveBorder
        end
      end
      object Panel24: TPanel
        Left = 938
        Top = 61
        Width = 89
        Height = 17
        BevelOuter = bvNone
        TabOrder = 14
      end
      object btnSFgost: TButton
        Left = 586
        Top = 2
        Width = 28
        Height = 24
        Hint = 'Odpiranje stranke v aplikaciji Salesforce'
        ImageIndex = 264
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        TabStop = False
        OnClick = btnSFgostClick
      end
    end
    object cpSplosno: TCategoryPanel
      Top = 0
      Height = 194
      Caption = 'S P L O '#352' N O'
      TabOrder = 13
      OnCollapse = cpSplosnoCollapse
      OnExpand = cpSplosnoExpand
      object Label7: TLabel
        Left = 23
        Top = 34
        Width = 37
        Height = 16
        Caption = 'Obrat:'
      end
      object Label2: TLabel
        Left = 383
        Top = 34
        Width = 41
        Height = 16
        Caption = 'Status:'
      end
      object Label37: TLabel
        Left = 361
        Top = 7
        Width = 63
        Height = 16
        Caption = 'Referenca:'
      end
      object Label10: TLabel
        Left = 23
        Top = 61
        Width = 42
        Height = 16
        Caption = 'Datum:'
      end
      object lblOpcija: TLabel
        Left = 192
        Top = 61
        Width = 41
        Height = 16
        Caption = 'Opcija:'
      end
      object Label15: TLabel
        Left = 339
        Top = 61
        Width = 85
        Height = 16
        Caption = 'Odobrenih dni:'
      end
      object lblPogodba: TLabel
        Left = 23
        Top = 88
        Width = 54
        Height = 16
        Caption = 'Pogodba:'
      end
      object Label11: TLabel
        Left = 23
        Top = 116
        Width = 47
        Height = 16
        Caption = 'Partner:'
      end
      object Label36: TLabel
        Left = 23
        Top = 143
        Width = 44
        Height = 16
        Caption = 'Pla'#269'nik:'
      end
      object Label1: TLabel
        Left = 686
        Top = 7
        Width = 75
        Height = 16
        Caption = 'RCG '#353'tevilka:'
      end
      object Label5: TLabel
        Left = 667
        Top = 143
        Width = 94
        Height = 16
        Caption = 'Posebni prostor:'
      end
      object Label12: TLabel
        Left = 23
        Top = 7
        Width = 47
        Height = 16
        Caption = #352't. rez.:'
      end
      object btnPogodba: TButton
        Left = 185
        Top = 84
        Width = 28
        Height = 24
        ImageAlignment = iaCenter
        ImageIndex = 374
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 14
        TabStop = False
        OnClick = btnPogodbaClick
      end
      object btnTel: TButton
        Left = 767
        Top = 30
        Width = 108
        Height = 24
        Caption = 'TEL'
        ImageIndex = 370
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 6
        TabStop = False
        Visible = False
        OnClick = btnTelClick
      end
      object btnBarva: TButton
        Left = 1017
        Top = 58
        Width = 28
        Height = 26
        Hint = 'Bri'#353'i barvo'
        ImageIndex = 5
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 12
        TabStop = False
        OnClick = btnBarvaClick
      end
      object btnPosProstorAdd: TButton
        Left = 876
        Top = 139
        Width = 30
        Height = 26
        Hint = 'Kreiraj posebni prostor'
        ImageIndex = 0
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 27
        TabStop = False
        OnClick = btnPosProstorAddClick
      end
      object btnPartner: TButton
        Left = 638
        Top = 112
        Width = 28
        Height = 26
        ImageAlignment = iaCenter
        ImageIndex = 374
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 19
        TabStop = False
        OnClick = btnPartnerClick
      end
      object btnPlacnik: TButton
        Left = 638
        Top = 140
        Width = 28
        Height = 26
        ImageAlignment = iaCenter
        ImageIndex = 374
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 22
        TabStop = False
        OnClick = btnPlacnikClick
      end
      object cbObrat: TComboBox
        Left = 84
        Top = 31
        Width = 249
        Height = 24
        Style = csDropDownList
        DropDownCount = 45
        TabOrder = 4
        OnChange = cbObratChange
      end
      object edDatum: TwwDBDateTimePicker
        Left = 84
        Top = 58
        Width = 100
        Height = 24
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'Tahoma'
        CalendarAttributes.Font.Style = []
        DataField = 'DAT_REZERVACIJA'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        Epoch = 1950
        ReadOnly = True
        ShowButton = True
        TabOrder = 8
        DisplayFormat = 'dd.mm.yyyy'
        OnExit = edDatumExit
      end
      object edOpcija: TwwDBDateTimePicker
        Left = 234
        Top = 58
        Width = 99
        Height = 24
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'Tahoma'
        CalendarAttributes.Font.Style = []
        DataField = 'DAT_OPCIJA'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        Epoch = 1950
        ShowButton = True
        TabOrder = 9
        OnChange = edOpcijaChange
        OnExit = edOpcijaExit
      end
      object edSteviloDni: TDBEdit
        Left = 425
        Top = 58
        Width = 66
        Height = 24
        DataField = 'STEVILO_DNI'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 10
      end
      object edTujaSif: TDBEdit
        Left = 425
        Top = 4
        Width = 240
        Height = 24
        TabStop = False
        DataField = 'TUJA_SIFRA'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 1
      end
      object pnlBarva: TPanel
        Left = 910
        Top = 59
        Width = 106
        Height = 24
        Caption = 'B a r v a'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 11
        OnClick = pnlBarvaClick
      end
      object edPogodba: TDBEdit
        Left = 84
        Top = 85
        Width = 100
        Height = 24
        DataField = 'POGODBA_ID'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 13
        OnEnter = edPogodbaEnter
        OnExit = edPogodbaExit
        OnKeyDown = edPogodbaKeyDown
      end
      object edNazivPartnerjaPog: TEdit
        Left = 425
        Top = 85
        Width = 240
        Height = 24
        TabStop = False
        ReadOnly = True
        TabOrder = 16
        Text = 'edNazivPartnerja'
      end
      object edPartner: TDBEdit
        Left = 84
        Top = 113
        Width = 100
        Height = 24
        DataField = 'PARTNER_ID'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 17
        OnExit = edPartnerExit
        OnKeyDown = edPartnerKeyDown
      end
      object edNazivPartnerja: TEdit
        Left = 185
        Top = 113
        Width = 452
        Height = 24
        TabStop = False
        ReadOnly = True
        TabOrder = 18
        Text = 'edNazivPartnerja'
      end
      object edPlacnik: TDBEdit
        Left = 84
        Top = 141
        Width = 100
        Height = 24
        DataField = 'NAR_PARTNER_ID'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 20
        OnExit = edPlacnikExit
        OnKeyDown = edPlacnikKeyDown
      end
      object edNazivPlacnika: TEdit
        Left = 185
        Top = 141
        Width = 452
        Height = 24
        TabStop = False
        ReadOnly = True
        TabOrder = 21
        Text = 'edNazivPlacnika'
      end
      object edOpisPog: TDBEdit
        Left = 216
        Top = 85
        Width = 207
        Height = 24
        TabStop = False
        DataField = 'OpisPog'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        ReadOnly = True
        TabOrder = 15
      end
      object cbStatus: TcxComboBox
        Left = 425
        Top = 31
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          'Nepotrjena'
          'Potrjena'
          'Pogodbena'
          'Informativna'
          'Ponudba'
          'Napotnica')
        Properties.OnChange = cbStatusChange
        StyleFocused.Color = clWindow
        TabOrder = 5
        OnExit = cbStatusExit
        Width = 240
      end
      object edRCG_ID: TDBEdit
        Left = 767
        Top = 4
        Width = 108
        Height = 24
        TabStop = False
        DataField = 'RCG_ID'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 2
      end
      object edPosProstor: TEdit
        Left = 767
        Top = 140
        Width = 108
        Height = 24
        Enabled = False
        ParentShowHint = False
        ReadOnly = True
        ShowHint = False
        TabOrder = 26
        Text = 'edPosProstor'
      end
      object cbPosProstorAutocreate: TDBCheckBox
        Left = 912
        Top = 144
        Width = 97
        Height = 17
        Caption = 'Autocreate'
        DataField = 'PROSTOR_AUTOCREATE'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 28
        ValueChecked = '1'
        ValueUnchecked = '0'
      end
      object DBEdit1: TDBEdit
        Left = 84
        Top = 4
        Width = 100
        Height = 24
        TabStop = False
        DataField = 'REZERVACIJA_ID'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
      end
      object btnVsebGost: TButton
        Left = 910
        Top = 31
        Width = 135
        Height = 25
        Hint = 'Prijave gosta'
        Caption = 'Zgodovina gosta'
        ImageIndex = 217
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 7
        TabStop = False
        OnClick = btnVsebGostClick
      end
      object btnRampe: TButton
        Left = 910
        Top = 4
        Width = 135
        Height = 25
        Caption = 'Palisada'
        ImageIndex = 384
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        TabStop = False
        OnClick = btnRampeClick
      end
      object cxDBMemo1: TcxDBMemo
        Left = 767
        Top = 85
        DataBinding.DataField = 'RELACIJA'
        DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        Properties.MaxLength = 200
        Properties.ScrollBars = ssVertical
        TabOrder = 25
        Height = 52
        Width = 400
      end
      object cxDBCheckBox1: TcxDBCheckBox
        Left = 684
        Top = 88
        AutoSize = False
        Caption = 'Prevoz'
        DataBinding.DataField = 'PREVOZ'
        DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        ParentBackground = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 1
        Properties.ValueUnchecked = 0
        Style.TransparentBorder = False
        TabOrder = 24
        Height = 21
        Width = 77
      end
      object cxDBCheckBox2: TcxDBCheckBox
        Left = 684
        Top = 61
        AutoSize = False
        Caption = 'Prtljaga'
        DataBinding.DataField = 'PRTLJAGA'
        DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        ParentBackground = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 1
        Properties.ValueUnchecked = 0
        Style.TransparentBorder = False
        TabOrder = 23
        Height = 21
        Width = 77
      end
    end
  end
  object ScrollBox1: TScrollBox
    Left = 1183
    Top = 0
    Width = 245
    Height = 782
    Align = alRight
    TabOrder = 3
    OnMouseWheel = ScrollBox1MouseWheel
    OnMouseWheelDown = ScrollBox1MouseWheelDown
    OnMouseWheelUp = ScrollBox1MouseWheelUp
    object memoOpombaDol: TDBMemo
      Left = 0
      Top = 752
      Width = 224
      Height = 243
      TabStop = False
      Align = alTop
      DataField = 'OPOMBA'
      DataSource = dmDolocila.dsDolocila
      MaxLength = 4000
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 0
    end
    object pnlOpombeRezNaslov: TPanel
      AlignWithMargins = True
      Left = 3
      Top = 366
      Width = 218
      Height = 20
      Align = alTop
      Alignment = taLeftJustify
      Caption = ' Opombe Rezervacije'
      Color = 14342874
      ParentBackground = False
      TabOrder = 1
    end
    object memoOpombaPog: TDBMemo
      Left = 0
      Top = 26
      Width = 224
      Height = 337
      TabStop = False
      Align = alTop
      DataField = 'OpombaPog'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      MaxLength = 4000
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 2
    end
    object pnlOpombeDolNaslov: TPanel
      AlignWithMargins = True
      Left = 3
      Top = 729
      Width = 218
      Height = 20
      Align = alTop
      Alignment = taLeftJustify
      Caption = ' Opombe dolo'#269'ila - Recepcija'
      Color = 14342874
      ParentBackground = False
      TabOrder = 3
    end
    object memoOpombaRez: TDBMemo
      Left = 0
      Top = 389
      Width = 224
      Height = 337
      TabStop = False
      Align = alTop
      DataField = 'OPOMBA'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      MaxLength = 4000
      ScrollBars = ssVertical
      TabOrder = 4
    end
    object pnlOpombePogNaslov: TPanel
      AlignWithMargins = True
      Left = 3
      Top = 3
      Width = 218
      Height = 20
      Align = alTop
      Alignment = taLeftJustify
      Caption = ' Opombe Pogodbe'
      Color = 14342874
      ParentBackground = False
      TabOrder = 5
    end
  end
  object pnlOpombeRezervacije: TPanel
    Left = 1428
    Top = 0
    Width = 12
    Height = 782
    Align = alRight
    TabOrder = 4
  end
  object sqlDokument: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select 0 as TIP_PLACILO_ID,'#39'----------'#39' as TIP_PLACILO from dual'
      'union'
      'select TIP_PLACILO_ID,TIP_PLACILO from PLACILO'
      'where ZAVEZANEC=1')
    Left = 1032
    Top = 116
    object sqlDokumentTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
      Origin = 'PLACILO.TIP_PLACILO_ID'
    end
    object sqlDokumentTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'
      Origin = 'PLACILO.TIP_PLACILO'
    end
  end
  object dsDokument: TDataSource
    DataSet = sqlDokument
    Left = 1040
    Top = 174
  end
  object popWord: TPopupMenu
    Left = 1136
    Top = 232
    object miObvestilo: TMenuItem
      Caption = 'Potrditev'
      Hint = 'Izpis obvestila o rezervaciji'
      OnClick = miObvestiloClick
    end
    object Obvestilorezervacija1: TMenuItem
      Caption = 'Potrditev - rezervacija'
      OnClick = Obvestilorezervacija1Click
    end
    object Obvestilodoloilo1: TMenuItem
      Caption = 'Potrditev - dolo'#269'ilo'
      OnClick = Obvestilodoloilo1Click
    end
    object Obvestilovsadoloilo1: TMenuItem
      Caption = 'Potrditev - vsa dolo'#269'ila'
      OnClick = Obvestilovsadoloilo1Click
    end
    object Ponudba1: TMenuItem
      Caption = 'Ponudba'
      OnClick = Ponudba1Click
    end
    object Storno1: TMenuItem
      Caption = 'Storno'
      OnClick = Storno1Click
    end
    object Opozorilo1: TMenuItem
      Caption = 'Ostalo'
      OnClick = Opozorilo1Click
    end
    object Potrdilo1: TMenuItem
      Caption = 'Potrdilo'
      Hint = 'Izpis potrdila - blagajni'#353'ki prejemek'
      OnClick = Potrdilo1Click
    end
    object Obvestilooplailu1: TMenuItem
      Caption = 'Obvestilo o pla'#269'ilu'
      OnClick = Obvestilooplailu1Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object Polonica1: TMenuItem
      Caption = 'Polo'#382'nica'
      OnClick = Polonica1Click
    end
    object Polonicaakajoi1: TMenuItem
      Caption = 'Polo'#382'nica - '#269'akajo'#269'i'
      OnClick = Polonicaakajoi1Click
    end
  end
  object clr: TColorDialog
    Left = 892
    Top = 332
  end
  object wwDataSource1: TwwDataSource
    DataSet = sqlSubGost
    Left = 1096
    Top = 8
  end
  object SQLConnection1: TSQLConnection
    DriverName = 'Oracle'
    Params.Strings = (
      'DriverUnit=DBXDynalink'
      
        'DriverPackageLoader=TDBXDynalinkDriverLoader,DBXDynalinkDriver10' +
        '0.bpl'
      'DriverPackage=DBXCommonDriver110.bpl'
      
        'DriverAssemblyLoader=Borland.Data.TDBXDynalinkDriverLoader,Borla' +
        'nd.Data.DbxDynalinkDriver,Version=11.0.5000.0,Culture=neutral,Pu' +
        'blicKeyToken=91d62ebb5b0d1b1b'
      
        'DriverAssembly=Borland.Data.DbxCommonDriver,Version=11.0.5000.0,' +
        'Culture=neutral,PublicKeyToken=a91a7c5705831a4f'
      'DataBase=Database Name'
      'User_Name=user'
      'Password=password'
      'BlobSize=-1'
      'ErrorResourceFile='
      'LocaleCode=0000'
      'Oracle TransIsolation=ReadCommited'
      'RowsetSize=20'
      'OS Authentication=False'
      'Multiple Transaction=False'
      'Trim Char=False'
      'Decimal Separator=.'
      
        'MetaDataPackageLoader=TDBXOracleMetaDataCommandFactory,DbxReadOn' +
        'lyMetaData100.bpl'
      
        'MetaDataAssemblyLoader=Borland.Data.TDBXOracleMetaDataCommandFac' +
        'tory,Borland.Data.DbxReadOnlyMetaData,Version=11.0.5000.0,Cultur' +
        'e=neutral,PublicKeyToken=91d62ebb5b0d1b1b')
    Left = 1114
    Top = 76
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
      '       GOST.PRIIMEK, GOST.IME, TIP_OS_DOK, ID_OS_DOK,'
      '       GOST.PARTNER_ID, GOST.SPOROCILA, GOST.SPOROCILA_PREK,'
      
        '       case when STATUS_GOSTA.STATUS='#39'2'#39' then STATUS_GOSTA.STATU' +
        'S else '#39#39' end POZOR,'
      '       case when coalesce(ZZZSSTEV,'#39' '#39')<>'#39' '#39' then '#39'DA'#39' end ZZZS'
      'from GOST, DRZAVA, STATUS_GOSTA'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      '  and GOST.NAZIV like :Naz')
    Left = 1104
    Top = 24
    ParamData = <
      item
        Name = 'NAZ'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    object sqlSubGostNAZIV: TStringField
      DisplayWidth = 25
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 50
    end
    object sqlSubGostNAS_KRAJ: TStringField
      DisplayWidth = 16
      FieldName = 'NAS_KRAJ'
      Origin = 'NAS_KRAJ'
      Size = 30
    end
    object sqlSubGostNAS_ULICA: TStringField
      DisplayWidth = 20
      FieldName = 'NAS_ULICA'
      Origin = 'NAS_ULICA'
      Size = 30
    end
    object sqlSubGostOZNAKA: TStringField
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Origin = 'OZNAKA'
      Required = True
      Size = 5
    end
    object sqlSubGostDAT_ROJSTVA: TDateTimeField
      DisplayWidth = 10
      FieldName = 'DAT_ROJSTVA'
      Origin = 'DAT_ROJSTVA'
    end
    object sqlSubGostCRM: TStringField
      DisplayWidth = 10
      FieldName = 'CRM'
      Origin = 'CRM'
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
      Origin = 'STATUS'
    end
    object sqlSubGostEMAIL: TStringField
      DisplayWidth = 25
      FieldName = 'EMAIL'
      Origin = 'EMAIL'
      Size = 50
    end
    object sqlSubGostTEL: TStringField
      DisplayWidth = 15
      FieldName = 'TEL'
      Origin = 'TEL'
      Size = 50
    end
    object sqlSubGostTEL_GSM: TStringField
      DisplayWidth = 15
      FieldName = 'TEL_GSM'
      Origin = 'TEL_GSM'
      Size = 100
    end
    object sqlSubGostOPOMBA: TStringField
      DisplayWidth = 100
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      Size = 100
    end
    object sqlSubGostPOZOR: TStringField
      DisplayWidth = 1
      FieldName = 'POZOR'
      Origin = 'POZOR'
      Size = 1
    end
    object sqlSubGostZZZS: TStringField
      DisplayWidth = 2
      FieldName = 'ZZZS'
      Origin = 'ZZZS'
      FixedChar = True
      Size = 2
    end
    object sqlSubGostSPOL: TStringField
      DisplayWidth = 1
      FieldName = 'SPOL'
      Origin = 'SPOL'
      Visible = False
      Size = 1
    end
    object sqlSubGostNAS_POSTA: TStringField
      DisplayWidth = 9
      FieldName = 'NAS_POSTA'
      Origin = 'NAS_POSTA'
      Visible = False
      Size = 9
    end
    object sqlSubGostFAX: TStringField
      DisplayWidth = 50
      FieldName = 'FAX'
      Origin = 'FAX'
      Visible = False
      Size = 50
    end
    object sqlSubGostGOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'GOST_ID'
      Origin = 'GOST_ID'
      Required = True
      Visible = False
    end
    object sqlSubGostDRZAVA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'DRZAVA_ID'
      Origin = 'DRZAVA_ID'
      Visible = False
    end
    object sqlSubGostPOPUST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'POPUST_ID'
      Origin = 'POPUST_ID'
      Visible = False
    end
    object sqlSubGostODSTOTEK: TFloatField
      DisplayWidth = 10
      FieldName = 'ODSTOTEK'
      Origin = 'ODSTOTEK'
      Visible = False
    end
    object sqlSubGostPARTNER_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
      Visible = False
    end
    object sqlSubGostSPOROCILA: TStringField
      DisplayWidth = 1
      FieldName = 'SPOROCILA'
      Origin = 'SPOROCILA'
      Visible = False
      Size = 1
    end
    object sqlSubGostSPOROCILA_PREK: TStringField
      DisplayWidth = 5
      FieldName = 'SPOROCILA_PREK'
      Origin = 'SPOROCILA_PREK'
      Visible = False
      Size = 5
    end
    object sqlSubGostPRIIMEK: TStringField
      FieldName = 'PRIIMEK'
      Origin = 'PRIIMEK'
      Visible = False
      Size = 50
    end
    object sqlSubGostIME: TStringField
      FieldName = 'IME'
      Origin = 'IME'
      Visible = False
      Size = 50
    end
    object sqlSubGostTIP_OS_DOK: TStringField
      FieldName = 'TIP_OS_DOK'
      Origin = 'TIP_OS_DOK'
      Visible = False
      Size = 2
    end
    object sqlSubGostID_OS_DOK: TStringField
      FieldName = 'ID_OS_DOK'
      Origin = 'ID_OS_DOK'
      Visible = False
      Size = 15
    end
  end
  object sqlKronolog: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select K.DATUM_URA, K.OPIS_OPERACIJE,'
      '       K.OSEBA_ID, O.NAZIV OSEBA,'
      '       K.OBRAT_ID, SM.NAZIV OBRAT'
      'from KRONOLOGIJA K'
      '     left outer join OSEBJE O on O.OSEBA_ID = K.OSEBA_ID'
      '     inner join STR_MESTO SM on SM.STR_MESTO_ID = K.OBRAT_ID'
      'where K.DATUM_URA >= :Dat_Od'
      '  and K.OPIS_OPERACIJE like :Naz'
      'order by K.DATUM_URA')
    Left = 1028
    Top = 236
    ParamData = <
      item
        Name = 'DAT_OD'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'NAZ'
        ParamType = ptInput
      end>
    object sqlKronologDATUM_URA: TDateTimeField
      DisplayLabel = 'Datum in ura'
      FieldName = 'DATUM_URA'
      Origin = 'DATUM_URA'
      DisplayFormat = 'dd.mm.yyyy hh:nn'
    end
    object sqlKronologOPIS_OPERACIJE: TStringField
      DisplayLabel = 'Opis operacije'
      FieldName = 'OPIS_OPERACIJE'
      Origin = 'OPIS_OPERACIJE'
      Size = 200
    end
    object sqlKronologOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
      Visible = False
    end
    object sqlKronologOSEBA: TStringField
      DisplayLabel = 'Oseba'
      FieldName = 'OSEBA'
      Origin = 'OSEBA'
      Size = 50
    end
    object sqlKronologOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      Visible = False
    end
    object sqlKronologOBRAT: TStringField
      DisplayLabel = 'Obrat'
      FieldName = 'OBRAT'
      Origin = 'OBRAT'
      Size = 30
    end
  end
  object dsKronolog: TDataSource
    DataSet = sqlKronolog
    Left = 1132
    Top = 228
  end
  object gvRepViews: TcxGridViewRepository
    Left = 56
    Top = 416
    object gvRepViews_TV_drzave: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dmDrzaveSkupni.dsDrzava
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'DRZAVA_ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.InfoText = 'Vnesite kriterije iskanja'
      FilterRow.Visible = True
      FilterRow.ApplyChanges = fracImmediately
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
      OptionsView.GroupByBox = False
      object gvRepViews_TV_drzaveNAZIV: TcxGridDBColumn
        Caption = 'Naziv'
        DataBinding.FieldName = 'NAZIV'
      end
      object gvRepViews_TV_drzaveOZNAKA: TcxGridDBColumn
        Caption = 'Oznaka'
        DataBinding.FieldName = 'OZNAKA'
      end
      object gvRepViews_TV_drzaveDRZAVA_ID: TcxGridDBColumn
        Caption = 'Dr'#382'ava ID'
        DataBinding.FieldName = 'DRZAVA_ID'
      end
    end
    object gvRepViews_TV_dokumenti: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dmOsebniDokumenti.dsOsebniDokumenti
      DataController.DetailKeyFieldNames = 'DOKUMENT_TIP'
      DataController.KeyFieldNames = 'DOKUMENT_TIP'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsView.GroupByBox = False
      OptionsView.Header = False
      object gvRepViews_TV_dokumentiNAZIV: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV'
      end
      object gvRepViews_TV_dokumentiDOKUMENT_TIP: TcxGridDBColumn
        DataBinding.FieldName = 'DOKUMENT_TIP'
        Visible = False
      end
    end
  end
  object pmPosiljDokNovo: TPopupMenu
    Left = 921
    Top = 434
    object pmiPonudba: TMenuItem
      Tag = 4
      Caption = 'Po'#353'iljanje PONUDBE'
      OnClick = pmiPonudbaClick
    end
    object pmiPotrditev: TMenuItem
      Tag = 1
      Caption = 'POTRDITEV rezervacije'
      OnClick = pmiPonudbaClick
    end
    object pmiStorno: TMenuItem
      Tag = 5
      Caption = 'STORNO rezervacije'
      OnClick = pmiPonudbaClick
    end
    object pmiDelovniNalog: TMenuItem
      Tag = 2
      Caption = 'Ostalo'
      Visible = False
      OnClick = pmiPonudbaClick
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object pmiEsporoiloPoMeri: TMenuItem
      Caption = 'E-sporo'#269'ilo po meri (Ostalo)'
      OnClick = pmiPonudbaClick
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 1021
    Top = 434
    object MenuItem1: TMenuItem
      Tag = 4
      Caption = 'Po'#353'iljanje PONUDBE'
    end
    object MenuItem2: TMenuItem
      Tag = 1
      Caption = 'POTRDITEV rezervacije'
    end
    object MenuItem3: TMenuItem
      Tag = 5
      Caption = 'STORNO rezervacije'
    end
    object MenuItem4: TMenuItem
      Tag = 2
      Caption = 'Ostalo'
      Visible = False
    end
    object MenuItem5: TMenuItem
      Caption = '-'
    end
    object MenuItem6: TMenuItem
      Caption = 'E-sporo'#269'ilo po meri'
    end
  end
  object pmPosljiDokHitro: TPopupMenu
    Left = 925
    Top = 386
    object pmPosljiDokHitroNASLOV: TMenuItem
      Caption = '>>Naslov<<'
      OnClick = pmPosljiDokHitroNASLOVClick
    end
    object MenuItem11: TMenuItem
      Caption = '-'
    end
    object M1: TMenuItem
      Caption = 'M1'
      GroupIndex = 1
    end
    object M2: TMenuItem
      Caption = 'M2'
      GroupIndex = 1
    end
  end
  object pmDokumenti1: TPopupMenu
    Left = 921
    Top = 489
    object pmDok1Vsebina: TMenuItem
      Caption = 'Vsebina dokumenta'
      OnClick = pmDok1VsebinaClick
    end
    object pmDok1Uredi: TMenuItem
      Caption = 'Uredi dokument'
      OnClick = pmDok1UrediClick
    end
    object pmDok1Kopirajinuredi: TMenuItem
      Caption = 'Kopiraj in uredi dokument'
      OnClick = pmDok1KopirajinurediClick
    end
    object pmDok1ShranikotPDF: TMenuItem
      Caption = 'Shrani kot PDF'
      Visible = False
    end
    object pmDok1Kopirajpotdodokumenta: TMenuItem
      Caption = 'Kopiraj pot do dokumenta'
      OnClick = pmDok1KopirajpotdodokumentaClick
    end
    object pmDok1Odprimestodatoteke: TMenuItem
      Caption = 'Odpri mesto datoteke'
      OnClick = pmDok1OdprimestodatotekeClick
    end
    object pmDok1Ponovnoposlji: TMenuItem
      Caption = 'Ponovno po'#353'lji (stari na'#269'in)'
      OnClick = pmDok1PonovnoposljiClick
    end
    object pmDok1HitroNASLOV: TMenuItem
      Caption = '>>Naslov<<'
      object pmDok1HitroPodmeni: TMenuItem
      end
    end
  end
end
