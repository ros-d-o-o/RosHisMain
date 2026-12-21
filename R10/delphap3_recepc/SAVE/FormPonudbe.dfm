object frmPonudbe: TfrmPonudbe
  Left = 232
  Top = 99
  Width = 1252
  Height = 673
  Caption = 'Ponudbe'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 627
    Width = 1244
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 594
    Width = 1244
    Height = 33
    Align = alBottom
    TabOrder = 2
    object btnRezerviraj: TSpeedButton
      Left = 150
      Top = 4
      Width = 130
      Height = 25
      Hint = 'Vpis nove rezervacije'
      Caption = 'REZERVIRAJ'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        555555555555555555555555555555555555555555FF55555555555559055555
        55555555577FF5555555555599905555555555557777F5555555555599905555
        555555557777FF5555555559999905555555555777777F555555559999990555
        5555557777777FF5555557990599905555555777757777F55555790555599055
        55557775555777FF5555555555599905555555555557777F5555555555559905
        555555555555777FF5555555555559905555555555555777FF55555555555579
        05555555555555777FF5555555555557905555555555555777FF555555555555
        5990555555555555577755555555555555555555555555555555}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = btnRezervirajClick
    end
    object btnSeznamRez: TSpeedButton
      Left = 340
      Top = 4
      Width = 90
      Height = 25
      Hint = 'Seznam rezervacija'
      Caption = 'Seznam'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333FF33333333333330003FF3FFFFF3333777003000003333
        300077F777773F333777E00BFBFB033333337773333F7F33333FE0BFBF000333
        330077F3337773F33377E0FBFBFBF033330077F3333FF7FFF377E0BFBF000000
        333377F3337777773F3FE0FBFBFBFBFB039977F33FFFFFFF7377E0BF00000000
        339977FF777777773377000BFB03333333337773FF733333333F333000333333
        3300333777333333337733333333333333003333333333333377333333333333
        333333333333333333FF33333333333330003333333333333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = btnSeznamRezClick
    end
    object BitBtn1: TBitBtn
      Left = 862
      Top = 4
      Width = 75
      Height = 25
      Caption = 'Close'
      TabOrder = 0
      Kind = bkClose
    end
  end
  object grdPonudbe: TwwDBGrid
    Left = 0
    Top = 287
    Width = 1244
    Height = 307
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    DataSource = dsPonudbe
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
    ParentFont = False
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = True
    OnCalcCellColors = grdPonudbeCalcCellColors
    OnCalcTitleAttributes = grdPonudbeCalcTitleAttributes
    OnTitleButtonClick = grdPonudbeTitleButtonClick
    IndicatorColor = icBlack
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 1244
    Height = 287
    Align = alTop
    TabOrder = 0
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 788
      Height = 255
      Align = alLeft
      BevelInner = bvRaised
      TabOrder = 0
      object pnlGlava: TPanel
        Left = 2
        Top = 2
        Width = 784
        Height = 40
        Align = alTop
        TabOrder = 0
        object Label4: TLabel
          Left = 10
          Top = 10
          Width = 52
          Height = 13
          Caption = 'Od datuma'
        end
        object Label5: TLabel
          Left = 249
          Top = 10
          Width = 52
          Height = 13
          Caption = 'Do datuma'
        end
        object Label7: TLabel
          Left = 180
          Top = 10
          Width = 30
          Height = 13
          Caption = '`t. dni'
        end
        object Label10: TLabel
          Left = 414
          Top = 10
          Width = 39
          Height = 13
          Caption = '`t. oseb'
        end
        object edDatumOd: TwwDBDateTimePicker
          Left = 96
          Top = 7
          Width = 80
          Height = 21
          CalendarAttributes.Font.Charset = DEFAULT_CHARSET
          CalendarAttributes.Font.Color = clWindowText
          CalendarAttributes.Font.Height = -11
          CalendarAttributes.Font.Name = 'MS Sans Serif'
          CalendarAttributes.Font.Style = []
          Epoch = 1950
          ShowButton = True
          TabOrder = 0
          UnboundDataType = wwDTEdtDate
          OnExit = edDatumOdExit
        end
        object edDni: TEdit
          Left = 216
          Top = 7
          Width = 26
          Height = 21
          TabOrder = 1
          Text = 'edDni'
          OnChange = edDniChange
        end
        object edDatumDo: TwwDBDateTimePicker
          Left = 309
          Top = 7
          Width = 80
          Height = 21
          CalendarAttributes.Font.Charset = DEFAULT_CHARSET
          CalendarAttributes.Font.Color = clWindowText
          CalendarAttributes.Font.Height = -11
          CalendarAttributes.Font.Name = 'MS Sans Serif'
          CalendarAttributes.Font.Style = []
          Epoch = 1950
          ShowButton = True
          TabOrder = 2
          OnExit = edDatumOdExit
        end
        object edOseb: TEdit
          Left = 460
          Top = 7
          Width = 26
          Height = 21
          TabOrder = 3
          Text = 'edOseb'
          OnChange = edOsebChange
        end
      end
      object pnlSkupine: TPanel
        Left = 2
        Top = 106
        Width = 784
        Height = 32
        Align = alTop
        TabOrder = 3
        object Label1: TLabel
          Left = 10
          Top = 7
          Width = 67
          Height = 13
          Caption = 'Tip nastanitev'
        end
        object SpeedButton6: TSpeedButton
          Left = 740
          Top = 6
          Width = 20
          Height = 19
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
            555555555555555555555555555555555555555555FF55555555555559055555
            55555555577FF5555555555599905555555555557777F5555555555599905555
            555555557777FF5555555559999905555555555777777F555555559999990555
            5555557777777FF5555557990599905555555777757777F55555790555599055
            55557775555777FF5555555555599905555555555557777F5555555555559905
            555555555555777FF5555555555559905555555555555777FF55555555555579
            05555555555555777FF5555555555557905555555555555777FF555555555555
            5990555555555555577755555555555555555555555555555555}
          NumGlyphs = 2
          OnClick = SpeedButton6Click
        end
        object SpeedButton7: TSpeedButton
          Left = 761
          Top = 6
          Width = 20
          Height = 19
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
            3333333777333777FF3333993333339993333377FF3333377FF3399993333339
            993337777FF3333377F3393999333333993337F777FF333337FF993399933333
            399377F3777FF333377F993339993333399377F33777FF33377F993333999333
            399377F333777FF3377F993333399933399377F3333777FF377F993333339993
            399377FF3333777FF7733993333339993933373FF3333777F7F3399933333399
            99333773FF3333777733339993333339933333773FFFFFF77333333999999999
            3333333777333777333333333999993333333333377777333333}
          NumGlyphs = 2
          OnClick = SpeedButton7Click
        end
        object cbSkupine: TCheckListBox
          Left = 94
          Top = 5
          Width = 640
          Height = 20
          BorderStyle = bsNone
          Color = clBtnFace
          Columns = 3
          Ctl3D = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ItemHeight = 20
          Items.Strings = (
            '111'
            '111')
          ParentCtl3D = False
          ParentFont = False
          Style = lbOwnerDrawFixed
          TabOrder = 0
        end
      end
      object pnlDestinac: TPanel
        Left = 2
        Top = 42
        Width = 784
        Height = 32
        Align = alTop
        TabOrder = 1
        object Label2: TLabel
          Left = 10
          Top = 7
          Width = 52
          Height = 13
          Caption = 'Destinacija'
        end
        object SpeedButton2: TSpeedButton
          Left = 740
          Top = 6
          Width = 20
          Height = 19
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
            555555555555555555555555555555555555555555FF55555555555559055555
            55555555577FF5555555555599905555555555557777F5555555555599905555
            555555557777FF5555555559999905555555555777777F555555559999990555
            5555557777777FF5555557990599905555555777757777F55555790555599055
            55557775555777FF5555555555599905555555555557777F5555555555559905
            555555555555777FF5555555555559905555555555555777FF55555555555579
            05555555555555777FF5555555555557905555555555555777FF555555555555
            5990555555555555577755555555555555555555555555555555}
          NumGlyphs = 2
          OnClick = SpeedButton2Click
        end
        object SpeedButton1: TSpeedButton
          Left = 761
          Top = 6
          Width = 20
          Height = 19
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
            3333333777333777FF3333993333339993333377FF3333377FF3399993333339
            993337777FF3333377F3393999333333993337F777FF333337FF993399933333
            399377F3777FF333377F993339993333399377F33777FF33377F993333999333
            399377F333777FF3377F993333399933399377F3333777FF377F993333339993
            399377FF3333777FF7733993333339993933373FF3333777F7F3399933333399
            99333773FF3333777733339993333339933333773FFFFFF77333333999999999
            3333333777333777333333333999993333333333377777333333}
          NumGlyphs = 2
          OnClick = SpeedButton1Click
        end
        object cbDestinac: TCheckListBox
          Left = 94
          Top = 5
          Width = 640
          Height = 20
          OnClickCheck = cbDestinacClickCheck
          BorderStyle = bsNone
          Color = clBtnFace
          Columns = 3
          Ctl3D = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ItemHeight = 20
          Items.Strings = (
            '111'
            '111'
            '111')
          ParentCtl3D = False
          ParentFont = False
          Style = lbOwnerDrawFixed
          TabOrder = 0
        end
      end
      object pnlHoteli: TPanel
        Left = 2
        Top = 74
        Width = 784
        Height = 32
        Align = alTop
        TabOrder = 2
        object Label3: TLabel
          Left = 10
          Top = 7
          Width = 51
          Height = 13
          Caption = 'Nastanitev'
        end
        object SpeedButton3: TSpeedButton
          Left = 740
          Top = 6
          Width = 20
          Height = 19
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
            555555555555555555555555555555555555555555FF55555555555559055555
            55555555577FF5555555555599905555555555557777F5555555555599905555
            555555557777FF5555555559999905555555555777777F555555559999990555
            5555557777777FF5555557990599905555555777757777F55555790555599055
            55557775555777FF5555555555599905555555555557777F5555555555559905
            555555555555777FF5555555555559905555555555555777FF55555555555579
            05555555555555777FF5555555555557905555555555555777FF555555555555
            5990555555555555577755555555555555555555555555555555}
          NumGlyphs = 2
          OnClick = SpeedButton3Click
        end
        object SpeedButton4: TSpeedButton
          Left = 761
          Top = 6
          Width = 20
          Height = 19
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
            3333333777333777FF3333993333339993333377FF3333377FF3399993333339
            993337777FF3333377F3393999333333993337F777FF333337FF993399933333
            399377F3777FF333377F993339993333399377F33777FF33377F993333999333
            399377F333777FF3377F993333399933399377F3333777FF377F993333339993
            399377FF3333777FF7733993333339993933373FF3333777F7F3399933333399
            99333773FF3333777733339993333339933333773FFFFFF77333333999999999
            3333333777333777333333333999993333333333377777333333}
          NumGlyphs = 2
          OnClick = SpeedButton4Click
        end
        object cbHoteli: TCheckListBox
          Left = 94
          Top = 5
          Width = 640
          Height = 20
          OnClickCheck = cbHoteliClickCheck
          BorderStyle = bsNone
          Color = clBtnFace
          Columns = 3
          Ctl3D = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ItemHeight = 20
          Items.Strings = (
            '111'
            '111')
          ParentCtl3D = False
          ParentFont = False
          Style = lbOwnerDrawFixed
          TabOrder = 0
        end
      end
      object pnlService: TPanel
        Left = 2
        Top = 138
        Width = 784
        Height = 32
        Align = alTop
        TabOrder = 4
        object Label6: TLabel
          Left = 10
          Top = 7
          Width = 47
          Height = 13
          Caption = 'Postre~ba'
        end
        object cbPostrezba: TCheckListBox
          Left = 94
          Top = 5
          Width = 640
          Height = 20
          BorderStyle = bsNone
          Color = clBtnFace
          Columns = 3
          Ctl3D = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ItemHeight = 20
          Items.Strings = (
            'BB'
            'HB'
            'FB')
          ParentCtl3D = False
          ParentFont = False
          Style = lbOwnerDrawFixed
          TabOrder = 0
        end
      end
      object pnlCenik: TPanel
        Left = 2
        Top = 170
        Width = 784
        Height = 32
        Align = alTop
        TabOrder = 5
        object Label11: TLabel
          Left = 10
          Top = 7
          Width = 76
          Height = 13
          Caption = 'Prika~i pogodbe'
        end
        object Label12: TLabel
          Left = 223
          Top = 7
          Width = 77
          Height = 13
          Caption = 'Skupinski ceniki'
        end
        object cbPog: TCheckBox
          Left = 95
          Top = 5
          Width = 15
          Height = 17
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object cbSkup: TCheckBox
          Left = 308
          Top = 5
          Width = 15
          Height = 17
          Caption = 'cbSkup'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
      end
    end
    object Panel4: TPanel
      Left = 789
      Top = 1
      Width = 454
      Height = 255
      Align = alClient
      BevelInner = bvLowered
      BevelOuter = bvLowered
      TabOrder = 1
      object Label18: TLabel
        Left = 12
        Top = 9
        Width = 46
        Height = 13
        Caption = 'Ime gosta'
      end
      object Naslov: TLabel
        Left = 12
        Top = 33
        Width = 33
        Height = 13
        Caption = 'Naslov'
      end
      object Label8: TLabel
        Left = 12
        Top = 54
        Width = 27
        Height = 13
        Caption = 'Poata'
      end
      object Label24: TLabel
        Left = 12
        Top = 75
        Width = 34
        Height = 13
        Caption = 'Dr~ava'
      end
      object Label16: TLabel
        Left = 12
        Top = 106
        Width = 21
        Height = 13
        Caption = 'Spol'
      end
      object Label9: TLabel
        Left = 12
        Top = 132
        Width = 36
        Height = 13
        Caption = 'Telefon'
      end
      object Label13: TLabel
        Left = 184
        Top = 132
        Width = 35
        Height = 13
        Caption = 'Telefax'
      end
      object Label14: TLabel
        Left = 12
        Top = 153
        Width = 28
        Height = 13
        Caption = 'E-mail'
      end
      object edGost: TEdit
        Left = 74
        Top = 7
        Width = 261
        Height = 21
        CharCase = ecUpperCase
        TabOrder = 0
        OnChange = edGostChange
        OnEnter = edGostEnter
        OnExit = edGostExit
        OnKeyDown = edGostKeyDown
      end
      object edNaslov: TEdit
        Left = 74
        Top = 28
        Width = 261
        Height = 21
        CharCase = ecUpperCase
        TabOrder = 1
      end
      object edPosta: TEdit
        Left = 134
        Top = 50
        Width = 201
        Height = 21
        CharCase = ecUpperCase
        TabOrder = 3
        OnKeyDown = edPosta_idKeyDown
      end
      object edDrz_id: TEdit
        Left = 74
        Top = 71
        Width = 59
        Height = 21
        CharCase = ecUpperCase
        TabOrder = 4
        OnExit = edDrz_idExit
        OnKeyDown = edDrz_idKeyDown
      end
      object edDrzava: TEdit
        Left = 134
        Top = 71
        Width = 201
        Height = 21
        TabStop = False
        CharCase = ecUpperCase
        ReadOnly = True
        TabOrder = 5
      end
      object edTel: TEdit
        Left = 72
        Top = 128
        Width = 111
        Height = 21
        CharCase = ecUpperCase
        TabOrder = 7
      end
      object edMail: TEdit
        Left = 72
        Top = 149
        Width = 261
        Height = 21
        CharCase = ecLowerCase
        TabOrder = 9
      end
      object edFax: TEdit
        Left = 222
        Top = 128
        Width = 111
        Height = 21
        CharCase = ecUpperCase
        TabOrder = 8
      end
      object Panel5: TPanel
        Left = 2
        Top = 222
        Width = 450
        Height = 31
        Align = alBottom
        TabOrder = 10
        object btnPodatGosta: TSpeedButton
          Left = 51
          Top = 3
          Width = 95
          Height = 25
          Caption = 'Podatki gosta'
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
          OnClick = btnPodatGostaClick
        end
        object btnVsebinaGosta: TSpeedButton
          Left = 157
          Top = 3
          Width = 95
          Height = 25
          Caption = 'Vsebina gosta'
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
            55555555FFFFFFFF5555555000000005555555577777777FF555550999999900
            55555575555555775F55509999999901055557F55555557F75F5001111111101
            105577FFFFFFFF7FF75F00000000000011057777777777775F755070FFFFFF0F
            01105777F555557F7FF75500FFFFFF0F00105577F555FF7F77575550FF70000F
            0F0055575FF777757F775555000FFFFF0F005555777555FF7F77555550FF7000
            0F055555575FF777757F555555000FFFFF05555555777555FF7F55555550FF70
            0005555555575FF7777555555555000555555555555577755555555555555555
            5555555555555555555555555555555555555555555555555555}
          NumGlyphs = 2
          OnClick = btnVsebinaGostaClick
        end
        object btnPocisti: TSpeedButton
          Left = 262
          Top = 3
          Width = 70
          Height = 25
          Caption = 'Poisti'
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00500005000555
            555557777F777555F55500000000555055557777777755F75555005500055055
            555577F5777F57555555005550055555555577FF577F5FF55555500550050055
            5555577FF77577FF555555005050110555555577F757777FF555555505099910
            555555FF75777777FF555005550999910555577F5F77777775F5500505509990
            3055577F75F77777575F55005055090B030555775755777575755555555550B0
            B03055555F555757575755550555550B0B335555755555757555555555555550
            BBB35555F55555575F555550555555550BBB55575555555575F5555555555555
            50BB555555555555575F555555555555550B5555555555555575}
          NumGlyphs = 2
          OnClick = btnPocistiClick
        end
      end
      object edPosta_id: TEdit
        Left = 74
        Top = 50
        Width = 59
        Height = 21
        CharCase = ecUpperCase
        TabOrder = 2
        OnExit = edPosta_idExit
        OnKeyDown = edPosta_idKeyDown
      end
      object edGost_id: TEdit
        Left = 337
        Top = 7
        Width = 72
        Height = 21
        TabStop = False
        CharCase = ecUpperCase
        ReadOnly = True
        TabOrder = 11
      end
      object Panel9: TPanel
        Left = 338
        Top = 30
        Width = 127
        Height = 90
        TabOrder = 12
        Visible = False
        object lbl_R: TLabel
          Left = 4
          Top = 10
          Width = 20
          Height = 13
          Caption = 'PZ :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object lbl_R_vr: TLabel
          Left = 45
          Top = 10
          Width = 13
          Height = 13
          Caption = '---'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl_K: TLabel
          Left = 4
          Top = 36
          Width = 36
          Height = 13
          Caption = 'Stanje :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object lbl_K_vr: TLabel
          Left = 45
          Top = 36
          Width = 13
          Height = 13
          Caption = '---'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object SpeedButton5: TSpeedButton
          Left = 1
          Top = 67
          Width = 125
          Height = 22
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
      end
      object edSpol: TRadioGroup
        Left = 73
        Top = 92
        Width = 261
        Height = 32
        Columns = 2
        ItemIndex = 0
        Items.Strings = (
          'Moaki'
          '}enski')
        TabOrder = 6
      end
    end
    object grdSubGost: TwwDBGrid
      Left = 116
      Top = 209
      Width = 650
      Height = 93
      TabStop = False
      Selected.Strings = (
        'NAZIV'#9'25'#9'NAZIV'
        'NAS_KRAJ'#9'16'#9'NAS_KRAJ'
        'NAS_ULICA'#9'20'#9'NAS_ULICA'
        'DAT_ROJSTVA'#9'10'#9'DAT_ROJSTVA'
        'CRM'#9'10'#9'CRM'
        'STATUS'#9'8'#9'STATUS'
        'OPOMBA'#9'100'#9'OPOMBA'
        'OZNAKA'#9'5'#9'OZNAKA'
        'TEL'#9'15'#9'TEL'
        'EMAIL'#9'50'#9'EMAIL')
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      DataSource = wwDataSource1
      KeyOptions = []
      Options = [dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
      TabOrder = 2
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      TitleLines = 1
      TitleButtons = False
      Visible = False
      OnCalcCellColors = grdSubGostCalcCellColors
      OnExit = grdSubGostExit
      OnKeyDown = grdSubGostKeyDown
      IndicatorColor = icBlack
    end
    object Panel6: TPanel
      Left = 1
      Top = 256
      Width = 1242
      Height = 30
      Align = alBottom
      TabOrder = 3
      object btnPonudba: TSpeedButton
        Left = 494
        Top = 3
        Width = 177
        Height = 25
        Caption = 'PRIKA}I PONUDBO'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333303333
          333333333337FF3333333333330003333333333333777F333333333333080333
          3333333F33777FF33F3333B33B000B33B3333373F777773F7333333BBB0B0BBB
          33333337737F7F77F333333BBB0F0BBB33333337337373F73F3333BBB0F7F0BB
          B333337F3737F73F7F3333BB0FB7BF0BB3333F737F37F37F73FFBBBB0BF7FB0B
          BBB3773F7F37337F377333BB0FBFBF0BB333337F73F333737F3333BBB0FBF0BB
          B3333373F73FF7337333333BBB000BBB33333337FF777337F333333BBBBBBBBB
          3333333773FF3F773F3333B33BBBBB33B33333733773773373333333333B3333
          333333333337F33333333333333B333333333333333733333333}
        NumGlyphs = 2
        OnClick = btnPonudbaClick
      end
      object wwDBNavigator1: TwwDBNavigator
        Left = 4
        Top = 3
        Width = 450
        Height = 25
        DataSource = dsPonudbe
        RepeatInterval.InitialDelay = 500
        RepeatInterval.Interval = 100
        object wwDBNavigator1First: TwwNavButton
          Left = 0
          Top = 0
          Width = 25
          Height = 25
          Hint = 'Move to first record'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1First'
          Enabled = False
          Index = 0
          Style = nbsFirst
        end
        object wwDBNavigator1PriorPage: TwwNavButton
          Left = 25
          Top = 0
          Width = 25
          Height = 25
          Hint = 'Move backward 10 records'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1PriorPage'
          Enabled = False
          Index = 1
          Style = nbsPriorPage
        end
        object wwDBNavigator1Prior: TwwNavButton
          Left = 50
          Top = 0
          Width = 25
          Height = 25
          Hint = 'Move to prior record'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1Prior'
          Enabled = False
          Index = 2
          Style = nbsPrior
        end
        object wwDBNavigator1Next: TwwNavButton
          Left = 75
          Top = 0
          Width = 25
          Height = 25
          Hint = 'Move to next record'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1Next'
          Enabled = False
          Index = 3
          Style = nbsNext
        end
        object wwDBNavigator1NextPage: TwwNavButton
          Left = 100
          Top = 0
          Width = 25
          Height = 25
          Hint = 'Move forward 10 records'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1NextPage'
          Enabled = False
          Index = 4
          Style = nbsNextPage
        end
        object wwDBNavigator1Last: TwwNavButton
          Left = 125
          Top = 0
          Width = 25
          Height = 25
          Hint = 'Move to last record'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1Last'
          Enabled = False
          Index = 5
          Style = nbsLast
        end
        object wwDBNavigator1Insert: TwwNavButton
          Left = 150
          Top = 0
          Width = 25
          Height = 25
          Hint = 'Insert new record'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1Insert'
          Enabled = False
          Index = 6
          Style = nbsInsert
        end
        object wwDBNavigator1Delete: TwwNavButton
          Left = 175
          Top = 0
          Width = 25
          Height = 25
          Hint = 'Delete current record'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1Delete'
          Enabled = False
          Index = 7
          Style = nbsDelete
        end
        object wwDBNavigator1Edit: TwwNavButton
          Left = 200
          Top = 0
          Width = 25
          Height = 25
          Hint = 'Edit current record'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1Edit'
          Enabled = False
          Index = 8
          Style = nbsEdit
        end
        object wwDBNavigator1Post: TwwNavButton
          Left = 225
          Top = 0
          Width = 25
          Height = 25
          Hint = 'Post changes of current record'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1Post'
          Enabled = False
          Index = 9
          Style = nbsPost
        end
        object wwDBNavigator1Cancel: TwwNavButton
          Left = 250
          Top = 0
          Width = 25
          Height = 25
          Hint = 'Cancel changes made to current record'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1Cancel'
          Enabled = False
          Index = 10
          Style = nbsCancel
        end
        object wwDBNavigator1Refresh: TwwNavButton
          Left = 275
          Top = 0
          Width = 25
          Height = 25
          Hint = 'Refresh the contents of the dataset'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1Refresh'
          Enabled = False
          Index = 11
          Style = nbsRefresh
        end
        object wwDBNavigator1SaveBookmark: TwwNavButton
          Left = 300
          Top = 0
          Width = 25
          Height = 25
          Hint = 'Bookmark current record'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1SaveBookmark'
          Enabled = False
          Index = 12
          Style = nbsSaveBookmark
        end
        object wwDBNavigator1RestoreBookmark: TwwNavButton
          Left = 325
          Top = 0
          Width = 25
          Height = 25
          Hint = 'Go back to saved bookmark'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1RestoreBookmark'
          Enabled = False
          Index = 13
          Style = nbsRestoreBookmark
        end
        object wwDBNavigator1FilterDialog: TwwNavButton
          Left = 350
          Top = 0
          Width = 25
          Height = 25
          Hint = 'Filter the dataset'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1FilterDialog'
          Enabled = False
          Index = 14
          Style = nbsFilterDialog
        end
        object wwDBNavigator1RecordViewDialog: TwwNavButton
          Left = 375
          Top = 0
          Width = 25
          Height = 25
          Hint = 'View current record'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1RecordViewDialog'
          Enabled = False
          Index = 15
          Style = nbsRecordViewDialog
        end
        object wwDBNavigator1LocateDialog: TwwNavButton
          Left = 400
          Top = 0
          Width = 25
          Height = 25
          Hint = 'Locate a specific record'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1LocateDialog'
          Enabled = False
          Index = 16
          Style = nbsLocateDialog
        end
        object wwDBNavigator1SearchDialog: TwwNavButton
          Left = 425
          Top = 0
          Width = 25
          Height = 25
          Hint = 'Search the dataset'
          ImageIndex = -1
          NumGlyphs = 2
          Spacing = 4
          Caption = 'wwDBNavigator1SearchDialog'
          Enabled = False
          Index = 17
          Style = nbsSearchDialog
        end
      end
    end
  end
  object SMDBGrid1: TSMDBGrid
    Left = 66
    Top = 302
    Width = 839
    Height = 253
    DataSource = dsPonudbe
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 4
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Flat = True
    BandsFont.Charset = DEFAULT_CHARSET
    BandsFont.Color = clWindowText
    BandsFont.Height = -11
    BandsFont.Name = 'MS Sans Serif'
    BandsFont.Style = []
    Groupings = <>
    GridStyle.Style = gsNormal
    GridStyle.OddColor = clWindow
    GridStyle.EvenColor = clWindow
    GridStyle.Title.Direction = fdTopToBottom
    GridStyle.Footer.Direction = fdTopToBottom
    TitleHeight.PixelCount = 24
    FooterColor = clBtnFace
    ExOptions = [eoBooleanAsCheckBox, eoENTERlikeTAB, eoKeepSelection, eoBLOBEditor, eoTitleWordWrap, eoShowFilterBar]
    RegistryKey = 'Software\Scalabium'
    RegistrySection = 'SMDBGrid'
    WidthOfIndicator = 11
    DefaultRowHeight = 20
    ScrollBars = ssHorizontal
  end
  object Query1: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT'
      '    CENIK.OBRAT_ID, '
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID, '
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID, '
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGODBA_ID),1,TO_CHAR(CEN' +
        'IK.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV) as CENIK_OPIS,'
      '    STORITEV.NAZIV AS NAZIV_STORITVE, '
      '    TIP_PROSTOR.TIP_PROSTOR_ID, '
      '    TIP_PROSTOR.NAZIV NATIV_TIP_PROSTORA, '
      #9'MIN(CENIK.CENIK_AI) AS CENIK_AI, '
      
        '    ROUND(AVG(CENIK_VR.CENA) / COALESCE(CENIK_SEST.KOLICINA, 1),' +
        '4) AS CENA, --povprena, ker je cenik lahko lomljen '
      '    ROUND(AVG(CENIK_VR.CENA),4) CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    S.SERVICE, S.OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB '
      '  FROM '
      '    (/* DAN ****************************************/'
      '    SELECT '
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM '
      '    WHERE I < :StNocitev'
      '    ) DAN '
      '    /* end DAN ***************************************/'
      '    INNER JOIN (('
      
        '                SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.D' +
        'AT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV' +
        ', '
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK,'
      '                (SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      '                        PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        '                        MIN(NVL(DRUGA.DAT_VELJ_OD-1,:DatumOd + :' +
        'StNocitev - 1)) as DAT_VELJ_DO'
      '                FROM'
      '                ('
      
        '                SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS D' +
        'AT_VELJ_OD FROM CENIK'
      '                WHERE DAT_VELJ_OD <= :DatumOd'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                GROUP BY POGODBA_ID,OBRAT_ID'
      '                UNION'
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK'
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                ) PRVA,'
      '                ('
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK '
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1 '
      '                  AND (WEB = :WEB OR -1 = :WEB) '
      '                  AND VRSTA_STORITVE = 3 '
      '                  AND POGODBA_ID IN (999999,999998) '
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                ) DRUGA'
      '                WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      '                  AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID(+)  '
      '                  AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID(+)'
      
        '                GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DA' +
        'T_VELJ_OD'
      '                ) CTERM'
      '                WHERE CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      '                  AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_OD'
      
        '                  AND (CENIK.WEB = :WEB OR -1 = :WEB)           ' +
        '                         --Marker, da se cenik uporablja za WebR' +
        'ezervacije '
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      '                )'
      #9#9#9#9'UNION'
      
        #9#9#9#9'SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.DAT_VELJ_OD, ' +
        'CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV, '
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      
        #9#9#9#9'WHERE (CENIK.WEB = :WEB OR -1 = :WEB)                       ' +
        '             --Marker, da se cenik uporablja za WebRezervacije '
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      #9#9#9#9') CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM '
      '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGOD' +
        'BA_ID),1,:MAX_POG_CENIK,CENIK.POGODBA_ID)'
      
        '        AND VCE.REC_ZDR = 1                                     ' +
        '               --Cenik za recepcijo'
      
        '        AND ((VCE.VELJA_OD IS NULL)                             ' +
        '               --e ni omejitve prodaje '
      
        '          OR (TRUNC(SYSDATE) BETWEEN VCE.VELJA_OD AND VCE.VELJA_' +
        'DO))           --ali samo e je trenutno v prodaji.'
      
        '        AND ((VCE.PRIHODI_OB IS NULL)                           ' +
        '               --Prihod ni omejen na posamezne dni.  '
      
        '          OR (VCE.PRIHODI_OB LIKE '#39'%'#39'||DECODE(TO_CHAR(TO_DATE('#39'2' +
        '9.06.2005'#39','#39'DD.MM.YYYY'#39'),'#39'D'#39'),'#39'3'#39',TO_CHAR(:DatumOd,'#39'D'#39'),DECODE(T' +
        'O_CHAR(TO_NUMBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1),'#39'0'#39','#39'7'#39',TO_CHAR(TO_NU' +
        'MBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1)))||'#39'%'#39'))--29.6.05 je sreda'
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)                    ' +
        ' '
      '    INNER JOIN CENIK_VR '
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               --1=Prostor (Samo dele~ na noeitev)'
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               --3=Bivanje'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      (/* S - storitev ****************************************/'
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM '
      '        (/* O - obroki ****************************************/'
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        WHERE (C.WEB = :WEB OR -1 = :WEB)'
      '        GROUP BY C.CENIK_AI '
      '        ) O'
      
        '        /* end O - obroki **************************************' +
        '**/                 '
      '      ) S'
      
        '      /* end S - storitev **************************************' +
        '**/'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN (SELECT DISTINCT STORITEV_ID, TIP_PROSTOR_ID FROM' +
        ' TIP_PROSTOR_STORITEV) TIP_PROSTOR_STORITEV'
      '      ON TIP_PROSTOR_STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND (TIP_PROSTOR_STORITEV.TIP_PROSTOR_ID IN (:TIP_PROSTO' +
        'R_ID_replace) OR -1 IN (:TIP_PROSTOR_ID_replace))'
      '    INNER JOIN TIP_PROSTOR'
      
        '      ON TIP_PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR_STORITEV.TIP_P' +
        'ROSTOR_ID'
      
        '        AND TIP_PROSTOR.VRSTA_PROSTORA = 0                      ' +
        '                   --Sobe'
      
        '        AND (TIP_PROSTOR.SKUPINA_ID IN (:SKUPINA_ID_replace) OR ' +
        '-1 IN (:SKUPINA_ID_replace))'
      '    INNER JOIN'
      
        '      (/* P - proste kapacitete *******************************/' +
        ' '
      '      SELECT'
      '        P1.OBRAT_ID,'
      '        P1.TIP_PROSTOR_ID,'
      '        MIN(P1.PROSTIH) AS PROSTIH'
      '      FROM        '
      '        ( /* P1 **********************/'
      '        SELECT '
      '          TI1.OBRAT_ID, '
      '          TI1.TIP_PROSTOR_ID,'
      '          LEAST(TI1.PROSTO, SO.PROSTO)'
      
        '          - CASE WHEN COALESCE(R1.KOLIKO_S, 0) > COALESCE(Z1.KOL' +
        'IKO_S, 0) THEN 0'
      
        '                 ELSE COALESCE(Z1.KOLIKO_S, 0) - COALESCE(R1.KOL' +
        'IKO_S, 0)'
      '            END '
      '          AS PROSTIH'
      '        FROM'
      
        '          (/* TI1 Proste kapacitete po tipih prostorov  ********' +
        '******/'
      '          SELECT '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID, '
      '            KAPACITETA '
      
        '            - ( (ZASEDENO + ((ZASEDENO_M + ZASEDENO_Z) / KAPACIT' +
        'ETA_L)) '
      
        '            + (REZERVIRANO + ((REZERVIRANO_M + REZERVIRANO_Z) / ' +
        'KAPACITETA_L)) '
      
        '            + (POTRJENO + ((POTRJENO_M + POTRJENO_Z) / KAPACITET' +
        'A_L)) ) '
      '            AS PROSTO,'
      '            DATUM'
      '          FROM '
      '            INVERTI '
      '          WHERE PROSTOR_ID = 0'
      '            AND DATUM >= :DatumOd'
      '            AND DATUM <= :DatumDo '
      '          ) TI1'
      '          /* end TI1 **************/'
      '          INNER JOIN'
      
        '          (/* SO - proste kapacitete po sobah ******************' +
        '******************/'
      '          SELECT '
      '            OBRAT_ID, '
      '            TIP_PROSTOR_ID, '
      '            COUNT(PROSTOR_ID) AS PROSTO '
      '          FROM '
      '            (/* SO1 *******************/'
      '            SELECT '
      '              I.OBRAT_ID, '
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      '            FROM '
      '              INVERTI I'
      '              LEFT OUTER JOIN BLOKIRANE_SOBE BS '
      '                ON BS.OBRAT_ID = I.OBRAT_ID '
      '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID '
      '                  AND BS.PROSTOR_ID = I.PROSTOR_ID'
      '                  AND BS.VRSTA_PROSTORA = 0 '
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUNC(S' +
        'YSDATE)) OR (BS.OBLIKA=1) )'
      '            WHERE I.DATUM BETWEEN :DatumOd AND :DatumDo'
      '              AND I.PROSTOR_ID > 0'
      '              AND BS.BLOKIRANA_AI IS NULL'
      '            GROUP BY '
      '              I.OBRAT_ID,'
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      
        '            HAVING MAX(I.ZASEDENO) + MAX(I.REZERVIRANO) + MAX(I.' +
        'POTRJENO) = 0'
      '            )'
      '            /* end SO1 *******************/'
      '          GROUP BY '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID'
      '          ) SO'
      
        '          /* end SO - proste kapacitete po sobah ***************' +
        '*********************/'
      '            ON SO.OBRAT_ID = TI1.OBRAT_ID '
      '              AND SO.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '          LEFT OUTER JOIN'
      '          (/* Z1 **********************/  '
      '          SELECT '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID, '
      
        '            SUM(DECODE(SIGN(DAN.DATUM - TRUNC(SYSDATE) - OPCIJA ' +
        '+ 1), 1, STEVILO, 0)) AS KOLIKO_S '
      '          FROM '
      '            (/* DAN ******************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN'
      '            /* end DAN ******************/            '
      '            INNER JOIN ZAKUP '
      
        '              ON DAN.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATU' +
        'M_DO - 1 '
      '          WHERE DATUM_DO >= :DatumOd'
      '            AND DATUM_OD <= :DatumDo '
      '            AND COALESCE(ZAKUP.PROSTOR_ID, 0) = 0 '
      '          GROUP BY '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID'
      '          ) Z1'
      '          /* end Z1 **********************/'
      '            ON Z1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND Z1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND Z1.DATUM = TI1.DATUM'
      '          LEFT OUTER JOIN                '
      '          (/* R1 *****************************/   '
      '          SELECT '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID AS OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA AS TIP_PROSTOR_ID, '
      '            SUM(REZERV_DOLOCILA.KOLIKO_SOB) AS KOLIKO_S '
      '          FROM '
      '            REZERVACIJA '
      '            INNER JOIN REZERV_DOLOCILA '
      
        '              ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.RE' +
        'ZERVACIJA_ID'
      '            INNER JOIN '
      '            (/* DAN **************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN            '
      '            /* end DAN **************/'
      
        '              ON DAN.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND' +
        ' REZERV_DOLOCILA.DATUM_KON - 1'
      
        '          WHERE REZERVACIJA.POGODBA_ID = (SELECT DISTINCT ZAKUP.' +
        'POGODBA_ID FROM ZAKUP WHERE ZAKUP.POGODBA_ID = REZERVACIJA.POGOD' +
        'BA_ID AND REZERV_DOLOCILA.DATUM_ZAC BETWEEN DATUM_OD AND DATUM_D' +
        'O) '
      '            AND REZERV_DOLOCILA.DATUM_KON >= :DatumOd'
      '            AND REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo'
      '            AND COALESCE(REZERV_DOLOCILA.STATUS, '#39' '#39') <> '#39'S'#39' '
      '          GROUP BY '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA '
      '          ) R1'
      '          /* end R1 *****************************/ '
      '            ON R1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND R1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND R1.DATUM = TI1.DATUM'
      '        ) P1'
      '        /* end P1 **********************/'
      '      WHERE PROSTIH > 0'
      '      GROUP BY'
      '        OBRAT_ID, '
      '        TIP_PROSTOR_ID'
      #9'  ) P '
      
        '      /* end P - proste kapacitete *****************************' +
        '**/'
      '      ON P.OBRAT_ID = CENIK.OBRAT_ID '
      '        AND P.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      
        '        AND (HSK.HOTEL_ID IN (:HOTEL_ID_replace) OR -1 IN (:HOTE' +
        'L_ID_replace))'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      
        '        AND (H.DESTINACIJA_ID = :DESTINACIJA_ID OR -1 = :DESTINA' +
        'CIJA_ID)'
      
        '  WHERE :StNocitev BETWEEN CENIK_SEST.KOLICINA AND CASE WHEN CEN' +
        'IK_SEST.KOLICINA = 1 THEN 255 ELSE CENIK_SEST.KOLICINA END'
      '    AND P.PROSTIH > 0             '
      '  GROUP BY '
      '    CENIK.OBRAT_ID, '
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      
        '    COALESCE(POGODBA.POG_PARTNER_ID, 0),                        ' +
        '       '
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGODBA_ID),1,TO_CHAR(CEN' +
        'IK.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV),'
      '    STORITEV.NAZIV, '
      '    CENIK_SEST.KOLICINA, '
      '    STORITEV.CENA_NA_SOBO, '
      '    STORITEV.ODBITEK_DAN, '
      '    TIP_PROSTOR.STORITEV_ID_DPL, '
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      #9'TIP_PROSTOR.NAZIV, '
      '    TIP_PROSTOR.KATEGORIJA_ID, '
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,     '
      '    S.SERVICE, S.OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC'
      '  HAVING COUNT(1) = :StNocitev  --za vsaki dan mora najti ceno'
      '')
    Params.Data = {
      010040000D4D41585F504F475F43454E494B0003040000000000000007446174
      756D4F64000B080000002C845D40CB4200000953744E6F636974657600030400
      00000000000007446174756D4F64000B080000002C845D40CB4200000953744E
      6F63697465760003040000000000000007446174756D4F64000B080000002C84
      5D40CB4200000357454200030400000000000000035745420003040000000000
      000012504F474F4442415F49445F7265706C616365000102003000000012504F
      474F4442415F49445F7265706C616365000102003000000007446174756D4F64
      000B080000002C845D40CB42000007446174756D4F64000B080000002C845D40
      CB4200000953744E6F6369746576000304000000000000000357454200030400
      000000000000035745420003040000000000000012504F474F4442415F49445F
      7265706C616365000102003000000012504F474F4442415F49445F7265706C61
      6365000102003000000007446174756D4F64000B080000002C845D40CB420000
      07446174756D4F64000B080000002C845D40CB4200000953744E6F6369746576
      0003040000000000000003574542000304000000000000000357454200030400
      00000000000012504F474F4442415F49445F7265706C61636500010200300000
      0012504F474F4442415F49445F7265706C616365000102003000000003574542
      00030400000000000000035745420003040000000000000012504F474F444241
      5F49445F7265706C616365000102003000000012504F474F4442415F49445F72
      65706C6163650001020030000000035745420003040000000000000003574542
      0003040000000000000012504F474F4442415F49445F7265706C616365000102
      003000000012504F474F4442415F49445F7265706C6163650001020030000000
      0D4D41585F504F475F43454E494B000304000000000000000D4D41585F504F47
      5F43454E494B0003040000000000000007446174756D4F64000B080000002C84
      5D40CB42000007446174756D4F64000B080000002C845D40CB42000007446174
      756D4F64000B080000002C845D40CB42000007446174756D446F000B08000000
      2C845D40CB42000007446174756D4F64000B080000002C845D40CB4200000357
      4542000304000000000000000357454200030400000000000000165449505F50
      524F53544F525F49445F7265706C6163650001020030000000165449505F5052
      4F53544F525F49445F7265706C616365000102003000000012534B5550494E41
      5F49445F7265706C616365000102003000000012534B5550494E415F49445F72
      65706C616365000102003000000007446174756D4F64000B080000002C845D40
      CB42000007446174756D446F000B080000002C845D40CB42000007446174756D
      4F64000B080000002C845D40CB42000007446174756D446F000B080000002C84
      5D40CB42000007446174756D4F64000B080000002C845D40CB4200000953744E
      6F63697465760003040000000000000007446174756D4F64000B080000002C84
      5D40CB42000007446174756D446F000B080000002C845D40CB42000007446174
      756D4F64000B080000002C845D40CB4200000953744E6F636974657600030400
      00000000000007446174756D4F64000B080000002C845D40CB42000007446174
      756D446F000B080000002C845D40CB42000010484F54454C5F49445F7265706C
      616365000102003000000010484F54454C5F49445F7265706C61636500010200
      300000000E44455354494E4143494A415F4944000304000000000000000E4445
      5354494E4143494A415F4944000304000000000000000953744E6F6369746576
      000304000000000000000D4D41585F504F475F43454E494B0003040000000000
      00000953744E6F636974657600030400000000000000}
    Left = 1160
    Top = 366
  end
  object dsPonudbe: TwwDataSource
    AutoEdit = False
    DataSet = sqlPonudbe
    Left = 670
    Top = 348
  end
  object sqlPonudbe: TFDQuery
    OnCalcFields = sqlPonudbeCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT'
      '    CENIK.OBRAT_ID,'
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID,'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV) as CENIK_OPIS,'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    STORITEV.NAZIV AS NAZIV_STORITVE,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV NATIV_TIP_PROSTORA,'
      #9'MIN(CENIK.CENIK_AI) AS CENIK_AI, '
      
        '    ROUND(AVG(CENIK_VR.CENA) / COALESCE(CENIK_SEST.KOLICINA, 1),' +
        '4) AS CENA, --povprena, ker je cenik lahko lomljen '
      '    ROUND(AVG(CENIK_VR.CENA),4) CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    S.SERVICE, S.OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB '
      '  FROM '
      '    (/* DAN ****************************************/'
      '    SELECT '
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM '
      '    WHERE I < :StNocitev'
      '    ) DAN '
      '    /* end DAN ***************************************/'
      '    INNER JOIN (('
      
        '                SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.D' +
        'AT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV' +
        ', '
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK,'
      '                (SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      '                        PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        '                        MIN(NVL(DRUGA.DAT_VELJ_OD-1,:DatumOd + :' +
        'StNocitev - 1)) as DAT_VELJ_DO'
      '                FROM'
      '                ('
      
        '                SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS D' +
        'AT_VELJ_OD FROM CENIK'
      '                WHERE DAT_VELJ_OD <= :DatumOd'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                GROUP BY POGODBA_ID,OBRAT_ID'
      '                UNION'
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK'
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) PRVA,'
      '                ('
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK'
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) DRUGA'
      '                WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      '                  AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID(+)'
      '                  AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID(+)'
      
        '                GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DA' +
        'T_VELJ_OD'
      '                ) CTERM'
      '                WHERE CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      '                  AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_OD'
      
        '                  AND (CENIK.WEB = :WEB OR -1 = :WEB)           ' +
        '                         --Marker, da se cenik uporablja za WebR' +
        'ezervacije'
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja'
      '                  AND CENIK.POGODBA_ID IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                )'
      #9#9#9#9'UNION'
      
        #9#9#9#9'SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.DAT_VELJ_OD, ' +
        'CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV,'
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS'
      '                FROM CENIK'
      
        #9#9#9#9'WHERE (CENIK.WEB = :WEB OR -1 = :WEB)                       ' +
        '             --Marker, da se cenik uporablja za WebRezervacije'
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja'
      '                  AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '            ) CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM '
      '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGOD' +
        'BA_ID),1,:MAX_POG_CENIK,CENIK.POGODBA_ID)'
      
        '        AND VCE.REC_ZDR = 1                                     ' +
        '               --Cenik za recepcijo'
      '        AND VCE.VRSTA in (:VRSTA_CENIKA_replace)'
      
        '        AND ((VCE.VELJA_OD IS NULL)                             ' +
        '               --e ni omejitve prodaje'
      
        '          OR (TRUNC(SYSDATE) BETWEEN VCE.VELJA_OD AND VCE.VELJA_' +
        'DO))           --ali samo e je trenutno v prodaji.'
      
        '        AND ((VCE.PRIHODI_OB IS NULL)                           ' +
        '               --Prihod ni omejen na posamezne dni.  '
      
        '          OR (VCE.PRIHODI_OB LIKE '#39'%'#39'||DECODE(TO_CHAR(TO_DATE('#39'2' +
        '9.06.2005'#39','#39'DD.MM.YYYY'#39'),'#39'D'#39'),'#39'3'#39',TO_CHAR(:DatumOd,'#39'D'#39'),DECODE(T' +
        'O_CHAR(TO_NUMBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1),'#39'0'#39','#39'7'#39',TO_CHAR(TO_NU' +
        'MBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1)))||'#39'%'#39'))--29.6.05 je sreda'
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)                    ' +
        ' '
      '    INNER JOIN CENIK_VR '
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               --1=Prostor (Samo dele~ na noeitev)'
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               --3=Bivanje'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      (/* S - storitev ****************************************/'
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM'
      '        (/* O - obroki ****************************************/'
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        WHERE (C.WEB = :WEB OR -1 = :WEB)'
      '        GROUP BY C.CENIK_AI '
      '        ) O'
      
        '        /* end O - obroki **************************************' +
        '**/                 '
      '      ) S'
      
        '      /* end S - storitev **************************************' +
        '**/'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN (SELECT DISTINCT STORITEV_ID, TIP_PROSTOR_ID FROM' +
        ' TIP_PROSTOR_STORITEV) TIP_PROSTOR_STORITEV'
      '      ON TIP_PROSTOR_STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND (TIP_PROSTOR_STORITEV.TIP_PROSTOR_ID IN (:TIP_PROSTO' +
        'R_ID_replace) OR -1 IN (:TIP_PROSTOR_ID_replace))'
      '    INNER JOIN TIP_PROSTOR'
      
        '      ON TIP_PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR_STORITEV.TIP_P' +
        'ROSTOR_ID'
      
        '        AND TIP_PROSTOR.VRSTA_PROSTORA = 0                      ' +
        '                   --Sobe'
      '        AND TIP_PROSTOR.SKUPINA_ID IN (:SKUPINA_ID_replace)'
      '    INNER JOIN'
      
        '      (/* P - proste kapacitete *******************************/' +
        ' '
      '      SELECT'
      '        P1.OBRAT_ID,'
      '        P1.TIP_PROSTOR_ID,'
      '        MIN(P1.PROSTIH) AS PROSTIH'
      '      FROM        '
      '        ( /* P1 **********************/'
      '        SELECT '
      '          TI1.OBRAT_ID, '
      '          TI1.TIP_PROSTOR_ID,'
      '          LEAST(TI1.PROSTO, SO.PROSTO)'
      
        '          - CASE WHEN COALESCE(R1.KOLIKO_S, 0) > COALESCE(Z1.KOL' +
        'IKO_S, 0) THEN 0'
      
        '                 ELSE COALESCE(Z1.KOLIKO_S, 0) - COALESCE(R1.KOL' +
        'IKO_S, 0)'
      '            END '
      '          AS PROSTIH'
      '        FROM'
      
        '          (/* TI1 Proste kapacitete po tipih prostorov  ********' +
        '******/'
      '          SELECT '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID, '
      '            KAPACITETA '
      
        '            - ( (ZASEDENO + ((ZASEDENO_M + ZASEDENO_Z) / KAPACIT' +
        'ETA_L)) '
      
        '            + (REZERVIRANO + ((REZERVIRANO_M + REZERVIRANO_Z) / ' +
        'KAPACITETA_L)) '
      
        '            + (POTRJENO + ((POTRJENO_M + POTRJENO_Z) / KAPACITET' +
        'A_L)) ) '
      '            AS PROSTO,'
      '            DATUM'
      '          FROM '
      '            INVERTI '
      '          WHERE PROSTOR_ID = 0'
      '            AND DATUM >= :DatumOd'
      '            AND DATUM <= :DatumDo '
      '          ) TI1'
      '          /* end TI1 **************/'
      '          INNER JOIN'
      
        '          (/* SO - proste kapacitete po sobah ******************' +
        '******************/'
      '          SELECT '
      '            OBRAT_ID, '
      '            TIP_PROSTOR_ID, '
      '            COUNT(PROSTOR_ID) AS PROSTO '
      '          FROM '
      '            (/* SO1 *******************/'
      '            SELECT '
      '              I.OBRAT_ID, '
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      '            FROM '
      '              INVERTI I'
      '              LEFT OUTER JOIN BLOKIRANE_SOBE BS '
      '                ON BS.OBRAT_ID = I.OBRAT_ID '
      '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID '
      '                  AND BS.PROSTOR_ID = I.PROSTOR_ID'
      '                  AND BS.VRSTA_PROSTORA = 0 '
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUNC(S' +
        'YSDATE)) OR (BS.OBLIKA=1) )'
      '            WHERE I.DATUM BETWEEN :DatumOd AND :DatumDo'
      '              AND I.PROSTOR_ID > 0'
      '              AND BS.BLOKIRANA_AI IS NULL'
      '            GROUP BY '
      '              I.OBRAT_ID,'
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      
        '            HAVING MAX(I.ZASEDENO) + MAX(I.REZERVIRANO) + MAX(I.' +
        'POTRJENO) = 0'
      '            )'
      '            /* end SO1 *******************/'
      '          GROUP BY '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID'
      '          ) SO'
      
        '          /* end SO - proste kapacitete po sobah ***************' +
        '*********************/'
      '            ON SO.OBRAT_ID = TI1.OBRAT_ID '
      '              AND SO.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '          LEFT OUTER JOIN'
      '          (/* Z1 **********************/  '
      '          SELECT '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID, '
      
        '            SUM(DECODE(SIGN(DAN.DATUM - TRUNC(SYSDATE) - OPCIJA ' +
        '+ 1), 1, STEVILO, 0)) AS KOLIKO_S '
      '          FROM '
      '            (/* DAN ******************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN'
      '            /* end DAN ******************/            '
      '            INNER JOIN ZAKUP '
      
        '              ON DAN.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATU' +
        'M_DO - 1 '
      '          WHERE DATUM_DO >= :DatumOd'
      '            AND DATUM_OD <= :DatumDo '
      '            AND COALESCE(ZAKUP.PROSTOR_ID, 0) = 0 '
      '          GROUP BY '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID'
      '          ) Z1'
      '          /* end Z1 **********************/'
      '            ON Z1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND Z1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND Z1.DATUM = TI1.DATUM'
      '          LEFT OUTER JOIN                '
      '          (/* R1 *****************************/   '
      '          SELECT '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID AS OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA AS TIP_PROSTOR_ID, '
      '            SUM(REZERV_DOLOCILA.KOLIKO_SOB) AS KOLIKO_S '
      '          FROM '
      '            REZERVACIJA '
      '            INNER JOIN REZERV_DOLOCILA '
      
        '              ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.RE' +
        'ZERVACIJA_ID'
      '            INNER JOIN '
      '            (/* DAN **************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN            '
      '            /* end DAN **************/'
      
        '              ON DAN.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND' +
        ' REZERV_DOLOCILA.DATUM_KON - 1'
      
        '          WHERE REZERVACIJA.POGODBA_ID = (SELECT DISTINCT ZAKUP.' +
        'POGODBA_ID FROM ZAKUP WHERE ZAKUP.POGODBA_ID = REZERVACIJA.POGOD' +
        'BA_ID AND REZERV_DOLOCILA.DATUM_ZAC BETWEEN DATUM_OD AND DATUM_D' +
        'O) '
      '            AND REZERV_DOLOCILA.DATUM_KON >= :DatumOd'
      '            AND REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo'
      '            AND COALESCE(REZERV_DOLOCILA.STATUS, '#39' '#39') <> '#39'S'#39' '
      '          GROUP BY '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA '
      '          ) R1'
      '          /* end R1 *****************************/ '
      '            ON R1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND R1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND R1.DATUM = TI1.DATUM'
      '        ) P1'
      '        /* end P1 **********************/'
      '      WHERE PROSTIH > 0'
      '      GROUP BY'
      '        OBRAT_ID, '
      '        TIP_PROSTOR_ID'
      #9'  ) P '
      
        '      /* end P - proste kapacitete *****************************' +
        '**/'
      '      ON P.OBRAT_ID = CENIK.OBRAT_ID '
      '        AND P.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      '        AND HSK.HOTEL_ID IN (:HOTEL_ID_replace)'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      '        AND H.DESTINACIJA_ID IN (:DESTINACIJA_ID_replace)'
      
        '  WHERE :StNocitev BETWEEN CENIK_SEST.KOLICINA AND CASE WHEN CEN' +
        'IK_SEST.KOLICINA = 1 THEN 255 ELSE CENIK_SEST.KOLICINA END'
      '    AND P.PROSTIH > 0             '
      '    AND S.SERVICE IN (:POSTREZBA_replace)                  '
      '  GROUP BY '
      '    CENIK.OBRAT_ID, '
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      
        '    COALESCE(POGODBA.POG_PARTNER_ID, 0),                        ' +
        '       '
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV),'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    STORITEV.NAZIV,'
      '    CENIK_SEST.KOLICINA,'
      '    STORITEV.CENA_NA_SOBO,'
      '    STORITEV.ODBITEK_DAN,'
      '    TIP_PROSTOR.STORITEV_ID_DPL,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,'
      '    S.SERVICE, S.OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC'
      '  HAVING COUNT(1) = :StNocitev  --za vsaki dan mora najti ceno')
    Params.Data = {
      0100420007446174756D4F64000B080000002C845D40CB4200000953744E6F63
      697465760003040000000000000007446174756D4F64000B080000002C845D40
      CB4200000953744E6F63697465760003040000000000000007446174756D4F64
      000B080000002C845D40CB420000035745420003040000000000000003574542
      0003040000000000000012504F474F4442415F49445F7265706C616365000102
      003000000012504F474F4442415F49445F7265706C6163650001020030000000
      0E4D454A4E495F43454E494B5F49440003040000000000000007446174756D4F
      64000B080000002C845D40CB42000007446174756D4F64000B080000002C845D
      40CB4200000953744E6F63697465760003040000000000000003574542000304
      00000000000000035745420003040000000000000012504F474F4442415F4944
      5F7265706C616365000102003000000012504F474F4442415F49445F7265706C
      61636500010200300000000E4D454A4E495F43454E494B5F4944000304000000
      0000000007446174756D4F64000B080000002C845D40CB42000007446174756D
      4F64000B080000002C845D40CB4200000953744E6F6369746576000304000000
      0000000003574542000304000000000000000357454200030400000000000000
      12504F474F4442415F49445F7265706C616365000102003000000012504F474F
      4442415F49445F7265706C61636500010200300000000E4D454A4E495F43454E
      494B5F4944000304000000000000000357454200030400000000000000035745
      420003040000000000000012504F474F4442415F49445F7265706C6163650001
      02003000000012504F474F4442415F49445F7265706C61636500010200300000
      000E4D454A4E495F43454E494B5F494400030400000000000000035745420003
      0400000000000000035745420003040000000000000012504F474F4442415F49
      445F7265706C616365000102003000000012504F474F4442415F49445F726570
      6C61636500010200300000000E4D454A4E495F43454E494B5F49440003040000
      00000000000D4D41585F504F475F43454E494B000304000000000000000D4D41
      585F504F475F43454E494B000304000000000000001456525354415F43454E49
      4B415F7265706C616365000102003000000007446174756D4F64000B08000000
      2C845D40CB42000007446174756D4F64000B080000002C845D40CB4200000744
      6174756D4F64000B080000002C845D40CB42000007446174756D446F000B0800
      00002C845D40CB42000007446174756D4F64000B080000002C845D40CB420000
      0357454200030400000000000000035745420003040000000000000016544950
      5F50524F53544F525F49445F7265706C6163650001020030000000165449505F
      50524F53544F525F49445F7265706C616365000102003000000012534B555049
      4E415F49445F7265706C616365000102003000000007446174756D4F64000B08
      0000002C845D40CB42000007446174756D446F000B080000002C845D40CB4200
      0007446174756D4F64000B080000002C845D40CB42000007446174756D446F00
      0B080000002C845D40CB42000007446174756D4F64000B080000002C845D40CB
      4200000953744E6F63697465760003040000000000000007446174756D4F6400
      0B080000002C845D40CB42000007446174756D446F000B080000002C845D40CB
      42000007446174756D4F64000B080000002C845D40CB4200000953744E6F6369
      7465760003040000000000000007446174756D4F64000B080000002C845D40CB
      42000007446174756D446F000B080000002C845D40CB42000010484F54454C5F
      49445F7265706C61636500010200300000001644455354494E4143494A415F49
      445F7265706C61636500010200300000000953744E6F63697465760003040000
      000000000011504F535452455A42415F7265706C616365000102003000000009
      53744E6F636974657600030400000000000000}
    FetchOptions.Unidirectional = True
    ValidateWithMask = True
    Left = 886
    Top = 336
    object sqlPonudbeNAZIV_OBRAT: TStringField
      DisplayLabel = 'Hotel'
      DisplayWidth = 25
      FieldName = 'NAZIV_OBRAT'
      Size = 50
    end
    object sqlPonudbeCENIK_OPIS: TStringField
      DisplayLabel = 'Cenik'
      DisplayWidth = 40
      FieldName = 'CENIK_OPIS'
      Size = 71
    end
    object sqlPonudbeNATIV_TIP_PROSTORA: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 25
      FieldName = 'NATIV_TIP_PROSTORA'
      Size = 30
    end
    object sqlPonudbeNAZIV_STORITVE: TStringField
      DisplayLabel = 'Naziv storitve'
      DisplayWidth = 30
      FieldName = 'NAZIV_STORITVE'
      Size = 30
    end
    object sqlPonudbeSERVICE: TStringField
      DisplayLabel = 'Service'
      DisplayWidth = 2
      FieldName = 'SERVICE'
      Size = 2
    end
    object sqlPonudbeCENA: TFloatField
      DisplayLabel = 'Cena na dan'
      DisplayWidth = 12
      FieldName = 'CENA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPonudbeCENA_IZ_CENIKA: TFloatField
      DisplayLabel = 'Cena paketa'
      DisplayWidth = 12
      FieldName = 'CENA_IZ_CENIKA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPonudbeVrednost: TFloatField
      DisplayWidth = 12
      FieldName = 'Vrednost'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPonudbePROSTIH: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prosto'
      DisplayWidth = 8
      FieldName = 'PROSTIH'
    end
    object sqlPonudbeMIN_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Min_oseb'
      DisplayWidth = 8
      FieldName = 'MIN_OSEB'
    end
    object sqlPonudbeMAX_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Max_oseb'
      DisplayWidth = 8
      FieldName = 'MAX_OSEB'
    end
    object sqlPonudbeSTORITEV_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Storitev'
      DisplayWidth = 8
      FieldName = 'STORITEV_ID'
      Visible = False
    end
    object sqlPonudbeOBRAT_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object sqlPonudbePOGODBA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'POGODBA_ID'
      Visible = False
    end
    object sqlPonudbePARTNER_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'PARTNER_ID'
      Visible = False
    end
    object sqlPonudbeVRSTA_STORITVE: TFloatField
      DisplayWidth = 10
      FieldName = 'VRSTA_STORITVE'
      Visible = False
    end
    object sqlPonudbeTIP_PROSTOR_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object sqlPonudbeCENIK_AI: TFloatField
      DisplayWidth = 10
      FieldName = 'CENIK_AI'
      Visible = False
    end
    object sqlPonudbeCENA_NA_SOBO: TFloatField
      DisplayWidth = 10
      FieldName = 'CENA_NA_SOBO'
      Visible = False
    end
    object sqlPonudbeKATEGORIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'KATEGORIJA_ID'
      Visible = False
    end
    object sqlPonudbeSKUPINA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'SKUPINA_ID'
      Visible = False
    end
    object sqlPonudbeLEGA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'LEGA_ID'
      Visible = False
    end
    object sqlPonudbeOBROKI: TStringField
      DisplayWidth = 120
      FieldName = 'OBROKI'
      Visible = False
      Size = 120
    end
    object sqlPonudbeHOTEL_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'HOTEL_ID'
      Visible = False
    end
    object sqlPonudbeTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
      Visible = False
    end
    object sqlPonudbeTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
      Visible = False
    end
    object sqlPonudbeTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
      Visible = False
    end
  end
  object sqlHoteli: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DISTINCT'
      '  H.HOTEL_ID,'
      '  H.NAZIV AS HOTEL_NAZIV'
      'FROM'
      '  INVERTI I'
      '  JOIN TIP_PROSTOR T'
      '    ON T.TIP_PROSTOR_ID = I.TIP_PROSTOR_ID'
      '    AND T.VRSTA_PROSTORA = 0'
      '  JOIN SKUPINA_PROSTOR S'
      '    ON S.SKUPINA_ID = T.SKUPINA_ID'
      '  JOIN HOTEL_STRM_KAT HSK'
      '    ON HSK.STR_MESTO_ID = I.OBRAT_ID'
      '    AND HSK.KATEGORIJA_ID = T.KATEGORIJA_ID'
      '  JOIN HOTELI H'
      '    ON H.HOTEL_ID = HSK.HOTEL_ID'
      '  JOIN DESTINACIJE D '
      '    ON D.DESTINACIJA_ID = H.DESTINACIJA_ID'
      '    AND H.DESTINACIJA_ID in (:DESTINACIJA_ID_replace)'
      'WHERE I.DATUM >= TRUNC(SYSDATE) '
      '  AND I.PROSTOR_ID = 0 '
      'ORDER BY '
      '  H.HOTEL_ID '
      '')
    Params.Data = {010001001644455354494E4143494A415F49445F7265706C61636500000000}
    Left = 890
    Top = 448
  end
  object sqlH_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DISTINCT'
      '  H.HOTEL_ID,'
      '  H.NAZIV AS HOTEL_NAZIV'
      'FROM'
      '  INVERTI I'
      '  JOIN TIP_PROSTOR T'
      '    ON T.TIP_PROSTOR_ID = I.TIP_PROSTOR_ID'
      '    AND T.VRSTA_PROSTORA = 0'
      '  JOIN SKUPINA_PROSTOR S'
      '    ON S.SKUPINA_ID = T.SKUPINA_ID'
      '  JOIN HOTEL_STRM_KAT HSK'
      '    ON HSK.STR_MESTO_ID = I.OBRAT_ID'
      '    AND HSK.KATEGORIJA_ID = T.KATEGORIJA_ID'
      '  JOIN HOTELI H'
      '    ON H.HOTEL_ID = HSK.HOTEL_ID'
      '  JOIN DESTINACIJE D '
      '    ON D.DESTINACIJA_ID = H.DESTINACIJA_ID'
      '    AND H.DESTINACIJA_ID in (:DESTINACIJA_ID_replace)'
      'WHERE I.DATUM >= TRUNC(SYSDATE) '
      '  AND I.PROSTOR_ID = 0 '
      'ORDER BY '
      '  H.HOTEL_ID '
      '')
    Params.Data = {010001001644455354494E4143494A415F49445F7265706C61636500000000}
    Left = 950
    Top = 448
  end
  object sqlSkupine: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DISTINCT '
      '  S.SKUPINA_ID, '
      '  S.NAZIV AS SKUPINA_NAZIV '
      'FROM '
      '  INVERTI I '
      '  JOIN TIP_PROSTOR T '
      '    ON T.TIP_PROSTOR_ID = I.TIP_PROSTOR_ID '
      '    AND T.VRSTA_PROSTORA = 0 '
      '  JOIN SKUPINA_PROSTOR S '
      '    ON S.SKUPINA_ID = T.SKUPINA_ID '
      '  JOIN HOTEL_STRM_KAT HSK '
      '    ON HSK.STR_MESTO_ID = I.OBRAT_ID '
      '    AND HSK.KATEGORIJA_ID = T.KATEGORIJA_ID '
      '  JOIN HOTELI H '
      '    ON H.HOTEL_ID = HSK.HOTEL_ID '
      '    AND H.HOTEL_ID in (:HOTEL_ID_replace)'
      'WHERE I.DATUM >= TRUNC(SYSDATE) '
      '  AND I.PROSTOR_ID = 0 '
      'ORDER BY '
      '  S.SKUPINA_ID '
      '')
    Params.Data = {0100010010484F54454C5F49445F7265706C61636500000000}
    Left = 896
    Top = 498
  end
  object sqlS_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DISTINCT '
      '  S.SKUPINA_ID, '
      '  S.NAZIV AS SKUPINA_NAZIV '
      'FROM '
      '  INVERTI I '
      '  JOIN TIP_PROSTOR T '
      '    ON T.TIP_PROSTOR_ID = I.TIP_PROSTOR_ID '
      '    AND T.VRSTA_PROSTORA = 0 '
      '  JOIN SKUPINA_PROSTOR S '
      '    ON S.SKUPINA_ID = T.SKUPINA_ID '
      '  JOIN HOTEL_STRM_KAT HSK '
      '    ON HSK.STR_MESTO_ID = I.OBRAT_ID '
      '    AND HSK.KATEGORIJA_ID = T.KATEGORIJA_ID '
      '  JOIN HOTELI H '
      '    ON H.HOTEL_ID = HSK.HOTEL_ID '
      '    AND H.HOTEL_ID in (:HOTEL_ID_replace)'
      'WHERE I.DATUM >= TRUNC(SYSDATE) '
      '  AND I.PROSTOR_ID = 0 '
      'ORDER BY '
      '  S.SKUPINA_ID '
      '')
    Params.Data = {0100010010484F54454C5F49445F7265706C61636500000000}
    Left = 954
    Top = 496
  end
  object sqlPon_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT'
      '    CENIK.OBRAT_ID,'
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID,'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV) as CENIK_OPIS,'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    STORITEV.NAZIV AS NAZIV_STORITVE,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV NATIV_TIP_PROSTORA,'
      #9'MIN(CENIK.CENIK_AI) AS CENIK_AI, '
      
        '    ROUND(AVG(CENIK_VR.CENA) / COALESCE(CENIK_SEST.KOLICINA, 1),' +
        '4) AS CENA, --povprena, ker je cenik lahko lomljen '
      '    ROUND(AVG(CENIK_VR.CENA),4) CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    S.SERVICE, S.OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB '
      '  FROM '
      '    (/* DAN ****************************************/'
      '    SELECT '
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM '
      '    WHERE I < :StNocitev'
      '    ) DAN '
      '    /* end DAN ***************************************/'
      '    INNER JOIN (('
      
        '                SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.D' +
        'AT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV' +
        ', '
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK,'
      '                (SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      '                        PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        '                        MIN(NVL(DRUGA.DAT_VELJ_OD-1,:DatumOd + :' +
        'StNocitev - 1)) as DAT_VELJ_DO'
      '                FROM'
      '                ('
      
        '                SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS D' +
        'AT_VELJ_OD FROM CENIK'
      '                WHERE DAT_VELJ_OD <= :DatumOd'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                GROUP BY POGODBA_ID,OBRAT_ID'
      '                UNION'
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK'
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) PRVA,'
      '                ('
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK '
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1 '
      '                  AND (WEB = :WEB OR -1 = :WEB) '
      '                  AND VRSTA_STORITVE = 3 '
      '                  AND POGODBA_ID IN (999999,999998) '
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) DRUGA'
      '                WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      '                  AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID(+)  '
      '                  AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID(+)'
      
        '                GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DA' +
        'T_VELJ_OD'
      '                ) CTERM'
      '                WHERE CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      '                  AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_OD'
      
        '                  AND (CENIK.WEB = :WEB OR -1 = :WEB)           ' +
        '                         --Marker, da se cenik uporablja za WebR' +
        'ezervacije '
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                )'
      #9#9#9#9'UNION'
      
        #9#9#9#9'SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.DAT_VELJ_OD, ' +
        'CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV, '
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      
        #9#9#9#9'WHERE (CENIK.WEB = :WEB OR -1 = :WEB)                       ' +
        '             --Marker, da se cenik uporablja za WebRezervacije '
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9') CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM '
      '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGOD' +
        'BA_ID),1,:MAX_POG_CENIK,CENIK.POGODBA_ID)'
      
        '        AND VCE.REC_ZDR = 1                                     ' +
        '               --Cenik za recepcijo'
      '        AND VCE.VRSTA in (:VRSTA_CENIKA_replace)'
      
        '        AND ((VCE.VELJA_OD IS NULL)                             ' +
        '               --e ni omejitve prodaje '
      
        '          OR (TRUNC(SYSDATE) BETWEEN VCE.VELJA_OD AND VCE.VELJA_' +
        'DO))           --ali samo e je trenutno v prodaji.'
      
        '        AND ((VCE.PRIHODI_OB IS NULL)                           ' +
        '               --Prihod ni omejen na posamezne dni.  '
      
        '          OR (VCE.PRIHODI_OB LIKE '#39'%'#39'||DECODE(TO_CHAR(TO_DATE('#39'2' +
        '9.06.2005'#39','#39'DD.MM.YYYY'#39'),'#39'D'#39'),'#39'3'#39',TO_CHAR(:DatumOd,'#39'D'#39'),DECODE(T' +
        'O_CHAR(TO_NUMBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1),'#39'0'#39','#39'7'#39',TO_CHAR(TO_NU' +
        'MBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1)))||'#39'%'#39'))--29.6.05 je sreda'
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)                    ' +
        ' '
      '    INNER JOIN CENIK_VR '
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               --1=Prostor (Samo dele~ na noeitev)'
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               --3=Bivanje'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      (/* S - storitev ****************************************/'
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM '
      '        (/* O - obroki ****************************************/'
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        WHERE (C.WEB = :WEB OR -1 = :WEB)'
      '        GROUP BY C.CENIK_AI '
      '        ) O'
      
        '        /* end O - obroki **************************************' +
        '**/                 '
      '      ) S'
      
        '      /* end S - storitev **************************************' +
        '**/'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN (SELECT DISTINCT STORITEV_ID, TIP_PROSTOR_ID FROM' +
        ' TIP_PROSTOR_STORITEV) TIP_PROSTOR_STORITEV'
      '      ON TIP_PROSTOR_STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND (TIP_PROSTOR_STORITEV.TIP_PROSTOR_ID IN (:TIP_PROSTO' +
        'R_ID_replace) OR -1 IN (:TIP_PROSTOR_ID_replace))'
      '    INNER JOIN TIP_PROSTOR'
      
        '      ON TIP_PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR_STORITEV.TIP_P' +
        'ROSTOR_ID'
      
        '        AND TIP_PROSTOR.VRSTA_PROSTORA = 0                      ' +
        '                   --Sobe'
      '        AND TIP_PROSTOR.SKUPINA_ID IN (:SKUPINA_ID_replace)'
      '    INNER JOIN'
      
        '      (/* P - proste kapacitete *******************************/' +
        ' '
      '      SELECT'
      '        P1.OBRAT_ID,'
      '        P1.TIP_PROSTOR_ID,'
      '        MIN(P1.PROSTIH) AS PROSTIH'
      '      FROM        '
      '        ( /* P1 **********************/'
      '        SELECT '
      '          TI1.OBRAT_ID, '
      '          TI1.TIP_PROSTOR_ID,'
      '          LEAST(TI1.PROSTO, SO.PROSTO)'
      
        '          - CASE WHEN COALESCE(R1.KOLIKO_S, 0) > COALESCE(Z1.KOL' +
        'IKO_S, 0) THEN 0'
      
        '                 ELSE COALESCE(Z1.KOLIKO_S, 0) - COALESCE(R1.KOL' +
        'IKO_S, 0)'
      '            END '
      '          AS PROSTIH'
      '        FROM'
      
        '          (/* TI1 Proste kapacitete po tipih prostorov  ********' +
        '******/'
      '          SELECT '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID, '
      '            KAPACITETA '
      
        '            - ( (ZASEDENO + ((ZASEDENO_M + ZASEDENO_Z) / KAPACIT' +
        'ETA_L)) '
      
        '            + (REZERVIRANO + ((REZERVIRANO_M + REZERVIRANO_Z) / ' +
        'KAPACITETA_L)) '
      
        '            + (POTRJENO + ((POTRJENO_M + POTRJENO_Z) / KAPACITET' +
        'A_L)) ) '
      '            AS PROSTO,'
      '            DATUM'
      '          FROM '
      '            INVERTI '
      '          WHERE PROSTOR_ID = 0'
      '            AND DATUM >= :DatumOd'
      '            AND DATUM <= :DatumDo '
      '          ) TI1'
      '          /* end TI1 **************/'
      '          INNER JOIN'
      
        '          (/* SO - proste kapacitete po sobah ******************' +
        '******************/'
      '          SELECT '
      '            OBRAT_ID, '
      '            TIP_PROSTOR_ID, '
      '            COUNT(PROSTOR_ID) AS PROSTO '
      '          FROM '
      '            (/* SO1 *******************/'
      '            SELECT '
      '              I.OBRAT_ID, '
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      '            FROM '
      '              INVERTI I'
      '              LEFT OUTER JOIN BLOKIRANE_SOBE BS '
      '                ON BS.OBRAT_ID = I.OBRAT_ID '
      '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID '
      '                  AND BS.PROSTOR_ID = I.PROSTOR_ID'
      '                  AND BS.VRSTA_PROSTORA = 0 '
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUNC(S' +
        'YSDATE)) OR (BS.OBLIKA=1) )'
      '            WHERE I.DATUM BETWEEN :DatumOd AND :DatumDo'
      '              AND I.PROSTOR_ID > 0'
      '              AND BS.BLOKIRANA_AI IS NULL'
      '            GROUP BY '
      '              I.OBRAT_ID,'
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      
        '            HAVING MAX(I.ZASEDENO) + MAX(I.REZERVIRANO) + MAX(I.' +
        'POTRJENO) = 0'
      '            )'
      '            /* end SO1 *******************/'
      '          GROUP BY '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID'
      '          ) SO'
      
        '          /* end SO - proste kapacitete po sobah ***************' +
        '*********************/'
      '            ON SO.OBRAT_ID = TI1.OBRAT_ID '
      '              AND SO.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '          LEFT OUTER JOIN'
      '          (/* Z1 **********************/  '
      '          SELECT '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID, '
      
        '            SUM(DECODE(SIGN(DAN.DATUM - TRUNC(SYSDATE) - OPCIJA ' +
        '+ 1), 1, STEVILO, 0)) AS KOLIKO_S '
      '          FROM '
      '            (/* DAN ******************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN'
      '            /* end DAN ******************/            '
      '            INNER JOIN ZAKUP '
      
        '              ON DAN.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATU' +
        'M_DO - 1 '
      '          WHERE DATUM_DO >= :DatumOd'
      '            AND DATUM_OD <= :DatumDo '
      '            AND COALESCE(ZAKUP.PROSTOR_ID, 0) = 0 '
      '          GROUP BY '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID'
      '          ) Z1'
      '          /* end Z1 **********************/'
      '            ON Z1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND Z1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND Z1.DATUM = TI1.DATUM'
      '          LEFT OUTER JOIN                '
      '          (/* R1 *****************************/   '
      '          SELECT '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID AS OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA AS TIP_PROSTOR_ID, '
      '            SUM(REZERV_DOLOCILA.KOLIKO_SOB) AS KOLIKO_S '
      '          FROM '
      '            REZERVACIJA '
      '            INNER JOIN REZERV_DOLOCILA '
      
        '              ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.RE' +
        'ZERVACIJA_ID'
      '            INNER JOIN '
      '            (/* DAN **************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN            '
      '            /* end DAN **************/'
      
        '              ON DAN.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND' +
        ' REZERV_DOLOCILA.DATUM_KON - 1'
      
        '          WHERE REZERVACIJA.POGODBA_ID = (SELECT DISTINCT ZAKUP.' +
        'POGODBA_ID FROM ZAKUP WHERE ZAKUP.POGODBA_ID = REZERVACIJA.POGOD' +
        'BA_ID AND REZERV_DOLOCILA.DATUM_ZAC BETWEEN DATUM_OD AND DATUM_D' +
        'O) '
      '            AND REZERV_DOLOCILA.DATUM_KON >= :DatumOd'
      '            AND REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo'
      '            AND COALESCE(REZERV_DOLOCILA.STATUS, '#39' '#39') <> '#39'S'#39' '
      '          GROUP BY '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA '
      '          ) R1'
      '          /* end R1 *****************************/ '
      '            ON R1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND R1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND R1.DATUM = TI1.DATUM'
      '        ) P1'
      '        /* end P1 **********************/'
      '      WHERE PROSTIH > 0'
      '      GROUP BY'
      '        OBRAT_ID, '
      '        TIP_PROSTOR_ID'
      #9'  ) P'
      
        '      /* end P - proste kapacitete *****************************' +
        '**/'
      '      ON P.OBRAT_ID = CENIK.OBRAT_ID '
      '        AND P.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      '        AND HSK.HOTEL_ID IN (:HOTEL_ID_replace)'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      '        AND H.DESTINACIJA_ID IN (:DESTINACIJA_ID_replace)'
      
        '  WHERE :StNocitev BETWEEN CENIK_SEST.KOLICINA AND CASE WHEN CEN' +
        'IK_SEST.KOLICINA = 1 THEN 255 ELSE CENIK_SEST.KOLICINA END'
      '    AND P.PROSTIH > 0'
      
        '    AND (S.SERVICE IN (:POSTREZBA_replace) OR '#39'-1'#39' IN (:POSTREZB' +
        'A_replace))'
      '  GROUP BY'
      '    CENIK.OBRAT_ID, '
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      
        '    COALESCE(POGODBA.POG_PARTNER_ID, 0),                        ' +
        '       '
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV),'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    STORITEV.NAZIV,'
      '    CENIK_SEST.KOLICINA,'
      '    STORITEV.CENA_NA_SOBO,'
      '    STORITEV.ODBITEK_DAN,'
      '    TIP_PROSTOR.STORITEV_ID_DPL,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,'
      '    S.SERVICE, S.OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC'
      '  HAVING COUNT(1) = :StNocitev  --za vsaki dan mora najti ceno')
    Params.Data = {
      0100430007446174756D4F64000B080000002C845D40CB4200000953744E6F63
      697465760003040000000000000007446174756D4F64000B080000002C845D40
      CB4200000953744E6F63697465760003040000000000000007446174756D4F64
      000B080000002C845D40CB420000035745420003040000000000000003574542
      0003040000000000000012504F474F4442415F49445F7265706C616365000102
      003000000012504F474F4442415F49445F7265706C6163650001020030000000
      0E4D454A4E495F43454E494B5F49440000000007446174756D4F64000B080000
      002C845D40CB42000007446174756D4F64000B080000002C845D40CB42000009
      53744E6F63697465760003040000000000000003574542000304000000000000
      00035745420003040000000000000012504F474F4442415F49445F7265706C61
      6365000102003000000012504F474F4442415F49445F7265706C616365000102
      00300000000E4D454A4E495F43454E494B5F49440000000007446174756D4F64
      000B080000002C845D40CB42000007446174756D4F64000B080000002C845D40
      CB4200000953744E6F6369746576000304000000000000000357454200030400
      000000000000035745420003040000000000000012504F474F4442415F49445F
      7265706C616365000102003000000012504F474F4442415F49445F7265706C61
      636500010200300000000E4D454A4E495F43454E494B5F494400000000035745
      4200030400000000000000035745420003040000000000000012504F474F4442
      415F49445F7265706C616365000102003000000012504F474F4442415F49445F
      7265706C61636500010200300000000E4D454A4E495F43454E494B5F49440000
      0000035745420003040000000000000003574542000304000000000000001250
      4F474F4442415F49445F7265706C616365000102003000000012504F474F4442
      415F49445F7265706C61636500010200300000000E4D454A4E495F43454E494B
      5F4944000000000D4D41585F504F475F43454E494B000304000000000000000D
      4D41585F504F475F43454E494B000304000000000000001456525354415F4345
      4E494B415F7265706C6163650000000007446174756D4F64000B080000002C84
      5D40CB42000007446174756D4F64000B080000002C845D40CB42000007446174
      756D4F64000B080000002C845D40CB42000007446174756D446F000B08000000
      2C845D40CB42000007446174756D4F64000B080000002C845D40CB4200000357
      4542000304000000000000000357454200030400000000000000165449505F50
      524F53544F525F49445F7265706C6163650001020030000000165449505F5052
      4F53544F525F49445F7265706C616365000102003000000012534B5550494E41
      5F49445F7265706C616365000102003000000007446174756D4F64000B080000
      002C845D40CB42000007446174756D446F000B080000002C845D40CB42000007
      446174756D4F64000B080000002C845D40CB42000007446174756D446F000B08
      0000002C845D40CB42000007446174756D4F64000B080000002C845D40CB4200
      000953744E6F63697465760003040000000000000007446174756D4F64000B08
      0000002C845D40CB42000007446174756D446F000B080000002C845D40CB4200
      0007446174756D4F64000B080000002C845D40CB4200000953744E6F63697465
      760003040000000000000007446174756D4F64000B080000002C845D40CB4200
      0007446174756D446F000B080000002C845D40CB42000010484F54454C5F4944
      5F7265706C61636500010200300000001644455354494E4143494A415F49445F
      7265706C616365000000000953744E6F63697465760003040000000000000011
      504F535452455A42415F7265706C6163650000000011504F535452455A42415F
      7265706C616365000000000953744E6F636974657600030400000000000000}
    ValidateWithMask = True
    Left = 1006
    Top = 334
  end
  object sqlSubGost: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select GOST.NAZIV, GOST.SPOL, GOST.DAT_ROJSTVA, GOST.DRZAVA_ID, ' +
        'DRZAVA.OZNAKA, LPAD('#39' '#39',10) CRM,'
      
        '       SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NA' +
        'ZIV,'#39'Otrok'#39',null,STATUS_GOSTA.NAZIV)),1,8) as Status,'
      
        '       GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ, GOST.TEL, ' +
        'GOST.FAX, GOST.EMAIL,'
      
        '       GOST.GOST_ID, GOST.POPUST_ID, GOST.ODSTOTEK, SUBSTR(GOST.' +
        'OPOMBA,1,100) as OPOMBA'
      'from GOST, DRZAVA, STATUS_GOSTA'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      '  and GOST.NAZIV like :Naz')
    Params.Data = {01000100034E617A00010F008A54414E44454B45522049474F52000001}
    ValidateWithMask = True
    Left = 892
    Top = 560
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
    object sqlSubGostDAT_ROJSTVA: TDateTimeField
      DisplayWidth = 10
      FieldName = 'DAT_ROJSTVA'

    end
    object sqlSubGostCRM: TStringField
      DisplayWidth = 10
      FieldName = 'CRM'
      Size = 10
    end
    object sqlSubGostSTATUS: TStringField
      DisplayWidth = 8
      FieldName = 'STATUS'
      Size = 8
    end
    object sqlSubGostOPOMBA: TStringField
      DisplayWidth = 100
      FieldName = 'OPOMBA'
      Size = 100
    end
    object sqlSubGostOZNAKA: TStringField
      DisplayWidth = 5
      FieldName = 'OZNAKA'

      Size = 5
    end
    object sqlSubGostTEL: TStringField
      DisplayWidth = 15
      FieldName = 'TEL'

      Size = 50
    end
    object sqlSubGostEMAIL: TStringField
      DisplayWidth = 50
      FieldName = 'EMAIL'

      Size = 50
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
  object wwDataSource1: TwwDataSource
    DataSet = sqlSubGost
    Left = 982
    Top = 554
  end
  object tblPonudbe: TwwClientDataSet
    OnCalcFields = tblPonudbeCalcFields
    ValidateWithMask = True
    Left = 548
    Top = 342
    object tblPonudbeNAZIV_OBRAT: TStringField
      DisplayLabel = 'Hotel'
      DisplayWidth = 25
      FieldName = 'NAZIV_OBRAT'
      Size = 50
    end
    object tblPonudbeCENIK_OPIS: TStringField
      DisplayLabel = 'Cenik'
      DisplayWidth = 40
      FieldName = 'CENIK_OPIS'
      Size = 71
    end
    object tblPonudbeSTORITEV_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Storitev'
      DisplayWidth = 10
      FieldName = 'STORITEV_ID'
    end
    object tblPonudbeNAZIV_STORITVE: TStringField
      DisplayLabel = 'Naziv storitve'
      DisplayWidth = 30
      FieldName = 'NAZIV_STORITVE'
      Size = 30
    end
    object tblPonudbeSERVICE: TStringField
      DisplayLabel = 'Service'
      DisplayWidth = 2
      FieldName = 'SERVICE'
      Size = 2
    end
    object tblPonudbeCENA: TFloatField
      DisplayLabel = 'Cena na dan'
      DisplayWidth = 14
      FieldName = 'CENA'
      DisplayFormat = '##,###,##0.00'
    end
    object tblPonudbeCENA_IZ_CENIKA: TFloatField
      DisplayLabel = 'Cena paketa'
      DisplayWidth = 14
      FieldName = 'CENA_IZ_CENIKA'
      DisplayFormat = '##,###,##0.00'
    end
    object tblPonudbeVrednost: TFloatField
      DisplayWidth = 14
      FieldName = 'Vrednost'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblPonudbeNATIV_TIP_PROSTORA: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 20
      FieldName = 'NATIV_TIP_PROSTORA'
      Size = 30
    end
    object tblPonudbePROSTIH: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prosto'
      DisplayWidth = 10
      FieldName = 'PROSTIH'
    end
    object tblPonudbeMIN_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Min_oseb'
      DisplayWidth = 10
      FieldName = 'MIN_OSEB'
    end
    object tblPonudbeMAX_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Max_oseb'
      DisplayWidth = 10
      FieldName = 'MAX_OSEB'
    end
    object tblPonudbeOBRAT_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object tblPonudbePOGODBA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'POGODBA_ID'
      Visible = False
    end
    object tblPonudbePARTNER_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'PARTNER_ID'
      Visible = False
    end
    object tblPonudbeVRSTA_STORITVE: TFloatField
      DisplayWidth = 10
      FieldName = 'VRSTA_STORITVE'
      Visible = False
    end
    object tblPonudbeTIP_PROSTOR_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object tblPonudbeCENIK_AI: TFloatField
      DisplayWidth = 10
      FieldName = 'CENIK_AI'
      Visible = False
    end
    object tblPonudbeCENA_NA_SOBO: TFloatField
      DisplayWidth = 10
      FieldName = 'CENA_NA_SOBO'
      Visible = False
    end
    object tblPonudbeKATEGORIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'KATEGORIJA_ID'
      Visible = False
    end
    object tblPonudbeSKUPINA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'SKUPINA_ID'
      Visible = False
    end
    object tblPonudbeLEGA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'LEGA_ID'
      Visible = False
    end
    object tblPonudbeOBROKI: TStringField
      DisplayWidth = 120
      FieldName = 'OBROKI'
      Visible = False
      Size = 120
    end
    object tblPonudbeHOTEL_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'HOTEL_ID'
      Visible = False
    end
    object tblPonudbeTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
      Visible = False
    end
    object tblPonudbeTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
      Visible = False
    end
    object tblPonudbeTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
      Visible = False
    end
  end
end
