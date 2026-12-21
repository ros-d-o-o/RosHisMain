object frmCenikNovi: TfrmCenikNovi
  Left = 20
  Top = 226
  Width = 1260
  Height = 640
  Caption = 'frmCenikNovi'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OnResize = FormResize
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1252
    Height = 26
    Align = alTop
    TabOrder = 0
    object pnlKategorija: TPanel
      Left = 212
      Top = 1
      Width = 233
      Height = 24
      Align = alLeft
      TabOrder = 0
      object Label1: TLabel
        Left = 2
        Top = 5
        Width = 47
        Height = 13
        Caption = 'Kategorija'
      end
      object cbKategorija: TComboBox
        Left = 53
        Top = 1
        Width = 177
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 0
      end
    end
    object Panel12: TPanel
      Left = 658
      Top = 1
      Width = 448
      Height = 24
      Align = alLeft
      TabOrder = 1
      object Label3: TLabel
        Left = 4
        Top = 5
        Width = 53
        Height = 13
        Caption = 'Razvrsti po'
      end
      object btnRefresh: TSpeedButton
        Left = 418
        Top = 1
        Width = 24
        Height = 22
        Hint = 'Osve~i pregled zasedenosti po tipih prostorov'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
          3333333777333777FF33339993707399933333773337F3777FF3399933000339
          9933377333777F3377F3399333707333993337733337333337FF993333333333
          399377F33333F333377F993333303333399377F33337FF333373993333707333
          333377F333777F333333993333101333333377F333777F3FFFFF993333000399
          999377FF33777F77777F3993330003399993373FF3777F37777F399933000333
          99933773FF777F3F777F339993707399999333773F373F77777F333999999999
          3393333777333777337333333999993333333333377777333333}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRefreshClick
      end
      object Label14: TLabel
        Left = 208
        Top = 5
        Width = 50
        Height = 13
        Caption = 'Prika~o po'
      end
      object Panel7: TPanel
        Left = 59
        Top = 1
        Width = 149
        Height = 21
        BevelOuter = bvNone
        TabOrder = 0
        object rgSort: TRadioGroup
          Left = -2
          Top = -9
          Width = 153
          Height = 32
          Columns = 2
          Ctl3D = True
          ItemIndex = 0
          Items.Strings = (
            'NAZIVU'
            '`IFRI')
          ParentCtl3D = False
          TabOrder = 0
        end
      end
      object Panel1: TPanel
        Left = 261
        Top = 1
        Width = 160
        Height = 21
        BevelOuter = bvNone
        Caption = 'Panel1'
        TabOrder = 1
        object rgPrikazi: TRadioGroup
          Left = -2
          Top = -9
          Width = 165
          Height = 32
          Columns = 2
          Ctl3D = True
          ItemIndex = 0
          Items.Strings = (
            'TERMINIH'
            'DNEVIH')
          ParentCtl3D = False
          TabOrder = 0
        end
      end
    end
    object Panel15: TPanel
      Left = 445
      Top = 1
      Width = 213
      Height = 24
      Align = alLeft
      TabOrder = 2
      object Label2: TLabel
        Left = 2
        Top = 5
        Width = 55
        Height = 13
        Caption = 'Obdobje od'
      end
      object Label4: TLabel
        Left = 127
        Top = 5
        Width = 12
        Height = 13
        Caption = 'do'
      end
      object edDatumOd: TMaskEdit
        Left = 60
        Top = 1
        Width = 65
        Height = 21
        AutoSelect = False
        EditMask = '!99/99/0000;1; '
        MaxLength = 10
        TabOrder = 0
        Text = '  .  .    '
        OnExit = edDatumOdExit
      end
      object edDatumDo: TMaskEdit
        Left = 143
        Top = 1
        Width = 65
        Height = 21
        AutoSelect = False
        EditMask = '!99/99/0000;1; '
        MaxLength = 10
        TabOrder = 1
        Text = '  .  .    '
        OnExit = edDatumDoExit
      end
    end
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 211
      Height = 24
      Align = alLeft
      TabOrder = 3
      object Label13: TLabel
        Left = 2
        Top = 5
        Width = 26
        Height = 13
        Caption = 'Obrat'
      end
      object cbObrat: TComboBox
        Left = 31
        Top = 1
        Width = 177
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 0
        OnChange = cbObratChange
      end
    end
  end
  object StatusBar: TStatusBar
    Left = 0
    Top = 587
    Width = 1252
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
    SimplePanel = False
    SizeGrip = False
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 557
    Width = 1252
    Height = 30
    Align = alBottom
    TabOrder = 2
    object BitBtn1: TBitBtn
      Left = 862
      Top = 3
      Width = 75
      Height = 25
      Caption = 'Close'
      TabOrder = 1
      Kind = bkClose
    end
    object Panel4: TPanel
      Left = 146
      Top = 1
      Width = 633
      Height = 28
      TabOrder = 2
      object Label5: TLabel
        Left = 8
        Top = 7
        Width = 88
        Height = 13
        AutoSize = False
        Caption = 'Zasedena soba'
        Color = clRed
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label6: TLabel
        Left = 360
        Top = 7
        Width = 88
        Height = 13
        AutoSize = False
        Caption = 'Nepotrjena fiksna'
        Color = clLime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label7: TLabel
        Left = 98
        Top = 7
        Width = 88
        Height = 13
        AutoSize = False
        Caption = 'Potrjena rezerv.'
        Color = clYellow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label8: TLabel
        Left = 184
        Top = 7
        Width = 88
        Height = 13
        AutoSize = False
        Caption = 'Potrjena fiksna'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label9: TLabel
        Left = 272
        Top = 7
        Width = 88
        Height = 13
        AutoSize = False
        Caption = 'Nepotrjena rezerv.'
        Color = clGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label11: TLabel
        Left = 448
        Top = 7
        Width = 88
        Height = 13
        AutoSize = False
        Caption = 'Blokirana soba'
        Color = clOlive
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label12: TLabel
        Left = 536
        Top = 7
        Width = 88
        Height = 13
        AutoSize = False
        Caption = 'Zakupljena soba'
        Color = clBlue
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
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
        Text = 'edSearch'
      end
    end
    object btnTiskaj: TBitBtn
      Left = 784
      Top = 3
      Width = 75
      Height = 25
      Caption = 'Tiskaj'
      TabOrder = 0
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
  end
  object Panel16: TPanel
    Left = 0
    Top = 537
    Width = 1252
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
        TabIndex = 0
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
        TabStop = False
      end
    end
    object Panel20: TPanel
      Left = 574
      Top = 0
      Width = 678
      Height = 20
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 1
      object sbL1: TSpeedButton
        Left = 47
        Top = 0
        Width = 79
        Height = 20
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333333333333333333333333333333333003333333333
          003333333333333333330033333333007033333333333FF33333003333330077
          70333333333F77F33333003333007777703333333F7737F33333003300777777
          7033333F773337FFFFFF00007777777770333F77333337777777007777777777
          7033773FF33333FFFFF7000077777777703333773FF337777777003300777777
          70333333773FF7F3333300333300777770333333337737F33333003333330077
          7033333333337733333300333333330070333333333333333333003333333333
          0033333333333333333333333333333333333333333333333333}
        Layout = blGlyphRight
        NumGlyphs = 2
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        Spacing = 0
      end
      object sbL: TSpeedButton
        Left = 127
        Top = 0
        Width = 79
        Height = 20
        Caption = '20'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333333333333333333333333333333333333333333333
          003333333333333333333333333333007033333333333FF33333333333330077
          70333333333F77F33333333333007777703333333F7737F33333333300777777
          7033333F773337FFFFFF33007777777770333F77333337777777007777777777
          7033773FF33333FFFFF7330077777777703333773FF337777777333300777777
          70333333773FF7F3333333333300777770333333337737F33333333333330077
          7033333333337733333333333333330070333333333333333333333333333333
          0033333333333333333333333333333333333333333333333333}
        NumGlyphs = 2
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        Spacing = 0
      end
      object sbR: TSpeedButton
        Left = 226
        Top = 0
        Width = 79
        Height = 20
        Caption = '20'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333333333333333333333333333333333330033333333
          3333333333333333333333070033333333333333333FF3333333330777003333
          3333333333773FF3333333077777003333333333337F773FF333330777777700
          33333FFFFF7F33773FF33307777777770033777777733333773F330777777777
          77007FFFFFFF33333F7733077777777700337777777F333F7733330777777700
          33333333337F3F77333333077777003333333333337F77333333330777003333
          3333333333773333333333070033333333333333333333333333330033333333
          3333333333333333333333333333333333333333333333333333}
        Layout = blGlyphRight
        NumGlyphs = 2
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        Spacing = 0
      end
      object sbR1: TSpeedButton
        Left = 306
        Top = 0
        Width = 79
        Height = 20
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333333333333333333333333333333333330033333333
          3300333333333333333333070033333333003333333FF3333333330777003333
          3300333333773FF3333333077777003333003333337F773FF333330777777700
          33003FFFFF7F33773FF33307777777770000777777733333773F330777777777
          77007FFFFFFF33333F7733077777777700007777777F333F7733330777777700
          33003333337F3F77333333077777003333003333337F77333333330777003333
          3300333333773333333333070033333333003333333333333333330033333333
          3300333333333333333333333333333333333333333333333333}
        NumGlyphs = 2
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        Spacing = 1
      end
    end
  end
  object Panel17: TPanel
    Left = 1232
    Top = 67
    Width = 20
    Height = 470
    Align = alRight
    BevelOuter = bvNone
    TabOrder = 4
    object sbU1: TSpeedButton
      Left = 0
      Top = 5
      Width = 20
      Height = 40
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333777F33333333333333333333333333337F7F333333300000000000
        00333333337F7F33333330777777777770333333337F7F333333330777777777
        03333333337F7F33333333077777777703333333FF7F7FFFF333333077777770
        3333333777737777F333333077777770333333373F3333373333333307777703
        333333337F33337F33333333077777033333333373F333733333333330777033
        3333333337F337F3333333333077703333333333373F37333333333333070333
        33333333337F7F33333333333307033333333333337373333333300000000000
        003333333337F333333330000000000000333333333733333333}
      Layout = blGlyphBottom
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Spacing = 0
    end
    object sbU: TSpeedButton
      Left = 0
      Top = 47
      Width = 20
      Height = 40
      Caption = '20'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333777F33333333333333333333333333337F7F333333300000000000
        00333333337F7F33333330777777777770333333337F7F333333330777777777
        03333333337F7F33333333077777777703333333FF7F7FFFF333333077777770
        3333333777737777F333333077777770333333373F3333373333333307777703
        333333337F33337F33333333077777033333333373F333733333333330777033
        3333333337F337F3333333333077703333333333373F37333333333333070333
        33333333337F7F33333333333307033333333333337373333333333333303333
        333333333337F333333333333330333333333333333733333333}
      Layout = blGlyphTop
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Spacing = 0
    end
    object sbD: TSpeedButton
      Left = 0
      Top = 103
      Width = 20
      Height = 40
      Caption = '20'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333303333
        333333333337F33333333333333033333333333333373F333333333333070333
        33333333337F7F33333333333307033333333333337373F33333333330777033
        3333333337F337F33333333330777033333333333733373F3333333307777703
        333333337F33337F33333333077777033333333373333373F333333077777770
        33333337FFFF3FF7F33333307777777033333337777F77773333330777777777
        03333333337F7F33333333077777777703333333337F7F333333307777777777
        70333333337F7F33333330000000000000333333337F7F333333333333333333
        33333333337F7F33333333333333333333333333337773333333}
      Layout = blGlyphBottom
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Spacing = 0
    end
    object sbD1: TSpeedButton
      Left = 0
      Top = 147
      Width = 20
      Height = 40
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        003333333337F33333333000000000000033333333373F333333333333070333
        33333333337F7F33333333333307033333333333337373F33333333330777033
        3333333337F337F33333333330777033333333333733373F3333333307777703
        333333337F33337F33333333077777033333333373333373F333333077777770
        33333337FFFF3FF7F33333307777777033333337777F77773333330777777777
        03333333337F7F33333333077777777703333333337F7F333333307777777777
        70333333337F7F33333330000000000000333333337F7F333333333333333333
        33333333337F7F33333333333333333333333333337773333333}
      Layout = blGlyphTop
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Spacing = 0
    end
  end
  object Mreza: TStringGrid
    Left = 0
    Top = 67
    Width = 1232
    Height = 470
    Align = alClient
    Color = clGray
    DefaultColWidth = 42
    DefaultRowHeight = 17
    FixedRows = 2
    GridLineWidth = 0
    Options = [goFixedVertLine, goFixedHorzLine, goRangeSelect, goColSizing]
    ParentShowHint = False
    ShowHint = False
    TabOrder = 5
    OnKeyDown = MrezaKeyDown
    OnKeyPress = MrezaKeyPress
    OnSelectCell = MrezaSelectCell
  end
  object Panel3: TPanel
    Left = 0
    Top = 26
    Width = 1252
    Height = 41
    Align = alTop
    TabOrder = 6
    object edCena: TEdit
      Left = 266
      Top = 6
      Width = 63
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      Text = 'edCena'
      OnEnter = edCenaEnter
      OnExit = edCenaExit
      OnKeyDown = edCenaKeyDown
    end
    object edStoritev: TEdit
      Left = 14
      Top = 6
      Width = 251
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
      Text = 'edStoritev'
    end
    object edValuta: TEdit
      Left = 330
      Top = 6
      Width = 35
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
      Text = 'edValuta'
    end
  end
  object sqlOpomnik: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from prazniki'
      'where datum >= :Datum '
      '  and datum <= :DatumDo ')
    Params.Data = {
      0100020005446174756D000B080000002C845D40CB42000007446174756D446F
      000B080000002C845D40CB420000}
    Left = 866
    Top = 272
    object sqlOpomnikDATUM: TDateTimeField
      FieldName = 'DATUM'

    end
    object sqlOpomnikOPIS: TStringField
      FieldName = 'OPIS'

      Size = 40
    end
  end
  object sqlCenik: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select C.POGODBA_ID, C.OBRAT_ID, '
      
        '       C.VRSTA_STORITVE, C.STORITEV_ID, C.NAZIV, VS.NAZIV as NAZ' +
        'IV_VS,'
      '       DATUM.DATUM, CC.CENA, CC.VALUTA_ID, V.OZNAKA,'
      '       C.DAT_VELJ_OD, C.DAT_VELJ_DO, C.CENIK_AI'
      'from CENIK C, CENIK_VR CC, VRSTA_STORITVE VS, VALUTA V, DATUM'
      'where CC.VALUTA_ID = V.VALUTA_ID '
      '  and C.VRSTA_STORITVE = VS.VRSTA_STORITVE'
      '  and C.CENIK_AI = CC.SES_CENIK_AI'
      '  and C.OBRAT_ID = :Obrat'
      '  and C.POGODBA_ID = :Pog'
      '  and DATUM.DATUM between C.DAT_VELJ_OD and C.DAT_VELJ_DO'
      '  and DATUM.DATUM between :OdDat and :DoDat')
    Params.Data = {
      01000400054F627261740003040000000000000003506F670003040000000000
      0000054F64446174000904005A950A00000005446F446174000904005A950A00
      0000}
    Left = 858
    Top = 154
    object sqlCenikPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'

    end
    object sqlCenikOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'

    end
    object sqlCenikVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'

    end
    object sqlCenikSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'

    end
    object sqlCenikNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 30
    end
    object sqlCenikDATUM: TDateTimeField
      FieldName = 'DATUM'

    end
    object sqlCenikCENA: TFloatField
      FieldName = 'CENA'

    end
    object sqlCenikVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'

    end
    object sqlCenikDAT_VELJ_OD: TDateTimeField
      FieldName = 'DAT_VELJ_OD'

    end
    object sqlCenikDAT_VELJ_DO: TDateTimeField
      FieldName = 'DAT_VELJ_DO'

    end
    object sqlCenikCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'

    end
    object sqlCenikNAZIV_VS: TStringField
      FieldName = 'NAZIV_VS'

      Size = 30
    end
    object sqlCenikOZNAKA: TStringField
      FieldName = 'OZNAKA'

      Size = 5
    end
  end
  object sqlTermini: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select distinct DATUM.DATUM, C.DAT_VELJ_OD, C.DAT_VELJ_DO '
      'from CENIK C, DATUM'
      'where C.OBRAT_ID = :Obrat '
      '  and C.POGODBA_ID = :Pog'
      '  and DATUM.DATUM between C.DAT_VELJ_OD and C.DAT_VELJ_DO'
      '  and DATUM.DATUM between :OdDat and :DoDat')
    Params.Data = {
      01000400054F627261740003040000000000000003506F670003040000000000
      0000054F64446174000904005A950A00000005446F446174000904005A950A00
      0000}
    Left = 858
    Top = 92
    object sqlTerminiDATUM: TDateTimeField
      FieldName = 'DATUM'

    end
    object sqlTerminiDAT_VELJ_OD: TDateTimeField
      FieldName = 'DAT_VELJ_OD'

    end
    object sqlTerminiDAT_VELJ_DO: TDateTimeField
      FieldName = 'DAT_VELJ_DO'

    end
  end
end
