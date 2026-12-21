inherited dlgPrijave: TdlgPrijave
  Left = 261
  Top = 49
  Caption = '     PRIJAVE GOSTOV'
  ClientHeight = 762
  ClientWidth = 1280
  OnActivate = FormActivate
  OnPaint = FormPaint
  OnShow = FormShow
  ExplicitWidth = 1286
  ExplicitHeight = 791
  PixelsPerInch = 96
  TextHeight = 16
  inherited StatusBar: TStatusBar
    Top = 743
    Width = 1280
    Panels = <
      item
        Text = 'Obrat :'
        Width = 250
      end
      item
        Text = 'Receptor :'
        Width = 250
      end
      item
        Width = 50
      end>
    ExplicitTop = 743
    ExplicitWidth = 1280
  end
  inherited pnlButtons: TPanel
    Top = 716
    Width = 1280
    Height = 27
    OnEnter = pnlButtonsEnter
    ExplicitTop = 716
    ExplicitWidth = 1280
    ExplicitHeight = 27
    object btnOpomba: TSpeedButton [0]
      Left = 1185
      Top = 0
      Width = 95
      Height = 27
      Align = alRight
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
      OnClick = btnOpombaClick
      ExplicitLeft = 695
      ExplicitHeight = 25
    end
    inherited btnOk: TBitBtn
      Left = 320
      Top = 1
      ExplicitLeft = 320
      ExplicitTop = 1
    end
    inherited btnCancel: TBitBtn
      Left = 488
      Top = 1
      TabOrder = 4
      ExplicitLeft = 488
      ExplicitTop = 1
    end
    object btnOK_vpis: TBitBtn
      Left = 156
      Top = 1
      Width = 100
      Height = 25
      Caption = 'Vpis'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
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
      ModalResult = 1
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 1
      OnClick = btnOK_vpisClick
    end
    object btnOK_ohrani: TBitBtn
      Left = 256
      Top = 1
      Width = 100
      Height = 25
      Caption = 'Ohrani'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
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
      ModalResult = 1
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 2
      OnClick = btnOK_ohraniClick
    end
    object Button1: TBitBtn
      Left = 590
      Top = 1
      Width = 90
      Height = 25
      Caption = 'Nalepka'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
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
      ParentFont = False
      TabOrder = 5
      OnClick = Button1Click
    end
    object btnOK_vpis_prijavnica: TBitBtn
      Left = 356
      Top = 1
      Width = 130
      Height = 25
      Caption = 'Vpis + Prijavnica'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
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
      ModalResult = 1
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 3
      OnClick = btnOK_vpis_prijavnicaClick
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1280
    Height = 25
    Align = alTop
    BevelOuter = bvNone
    Color = 12477460
    ParentBackground = False
    TabOrder = 2
    object Label1: TLabel
      Left = 14
      Top = 4
      Width = 127
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = #352'tevilka prijave :'
      FocusControl = PRIJAVA_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object SpeedButton1: TSpeedButton
      Left = 278
      Top = 2
      Width = 123
      Height = 21
      Hint = 'Izbira gost iz seznama pripravljenih klju'#269'ev'
      Caption = 'F3 - Klju'#269'i sob'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        5000555555555555577755555555555550B0555555555555F7F7555555555550
        00B05555555555577757555555555550B3B05555555555F7F557555555555000
        3B0555555555577755755555555500B3B0555555555577555755555555550B3B
        055555FFFF5F7F5575555700050003B05555577775777557555570BBB00B3B05
        555577555775557555550BBBBBB3B05555557F555555575555550BBBBBBB0555
        55557F55FF557F5555550BB003BB075555557F577F5575F5555577B003BBB055
        555575F7755557F5555550BB33BBB0555555575F555557F555555507BBBB0755
        55555575FFFF7755555555570000755555555557777775555555}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = SpeedButton1Click
    end
    object lblF4: TSpeedButton
      Left = 410
      Top = 2
      Width = 120
      Height = 21
      Caption = 'F4 - podatki gosta'
      NumGlyphs = 2
      OnClick = lblF4Click
    end
    object lblF5: TSpeedButton
      Left = 530
      Top = 2
      Width = 120
      Height = 21
      Caption = 'F5 - vsebina gosta'
      NumGlyphs = 2
      OnClick = lblF5Click
    end
    object lblF7: TSpeedButton
      Left = 650
      Top = 2
      Width = 120
      Height = 21
      Caption = 'PZ opomba'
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
      OnClick = lblF7Click
    end
    object PRIJAVA_ID: TDBEdit
      Left = 150
      Top = 1
      Width = 103
      Height = 24
      DataField = 'PRIJAVA_ID'
      DataSource = dmPrijave.dsPrijave
      Enabled = False
      TabOrder = 0
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 25
    Width = 1280
    Height = 691
    Align = alClient
    TabOrder = 3
    object Panel7: TPanel
      Left = 0
      Top = 242
      Width = 1276
      Height = 348
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 3
      object prihodOd: TLabel
        Left = 16
        Top = 6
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
        Left = 106
        Top = 6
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
      object Label14: TLabel
        Left = 646
        Top = 6
        Width = 36
        Height = 20
        Caption = 'Ura :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Visible = False
      end
      object Label16: TLabel
        Left = 391
        Top = 6
        Width = 102
        Height = 20
        Caption = 'Prva storitev :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label19: TLabel
        Left = 16
        Top = 28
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
        Left = 106
        Top = 28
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
      object Label15: TLabel
        Left = 646
        Top = 28
        Width = 36
        Height = 20
        Caption = 'Ura :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Visible = False
      end
      object Label17: TLabel
        Left = 376
        Top = 30
        Width = 117
        Height = 20
        Caption = 'Zadnja storitev :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label23: TLabel
        Left = 12
        Top = 54
        Width = 153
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
        Left = 12
        Top = 80
        Width = 153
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
      object Label20: TLabel
        Left = 430
        Top = 80
        Width = 63
        Height = 20
        Caption = 'Zaseda :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label30: TLabel
        Left = 644
        Top = 82
        Width = 98
        Height = 16
        Caption = 'Koli'#269'ina paketa :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Visible = False
      end
      object Label22: TLabel
        Left = 12
        Top = 108
        Width = 153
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
      object Label34: TLabel
        Left = 442
        Top = 108
        Width = 51
        Height = 20
        Caption = 'Cenik :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label25: TLabel
        Left = 12
        Top = 131
        Width = 153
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
        Left = 728
        Top = 135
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
      object Label26: TLabel
        Left = 12
        Top = 160
        Width = 153
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Dajatev 1 :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object ov2: TLabel
        Left = 728
        Top = 164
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
      object Label27: TLabel
        Left = 12
        Top = 182
        Width = 153
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Dajatev 2 :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object ov3: TLabel
        Left = 728
        Top = 186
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
      object Label28: TLabel
        Left = 12
        Top = 210
        Width = 153
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Popust :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label21: TLabel
        Left = 632
        Top = 212
        Width = 15
        Height = 20
        Caption = '%'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object ov4: TLabel
        Left = 728
        Top = 214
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
      object Label33: TLabel
        Left = 12
        Top = 233
        Width = 153
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Postre'#382'ba :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label18: TLabel
        Left = 342
        Top = 233
        Width = 151
        Height = 20
        Caption = 'Sprememba cenika :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label29: TLabel
        Left = 12
        Top = 256
        Width = 153
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Jezikovna skupina :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label32: TLabel
        Left = 12
        Top = 279
        Width = 153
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
      object StDni: TLabel
        Left = 308
        Top = 8
        Width = 65
        Height = 16
        AutoSize = False
        Caption = #352't. dni'
      end
      object Label36: TLabel
        Left = 12
        Top = 302
        Width = 153
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Garancija :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object LegaSobe: TLabel
        Left = 272
        Top = 84
        Width = 153
        Height = 16
        AutoSize = False
        Caption = 'LegaSobe'
      end
      object Label37: TLabel
        Left = 404
        Top = 302
        Width = 89
        Height = 20
        Caption = 'Pripadnost :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label38: TLabel
        Left = 12
        Top = 325
        Width = 153
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Prodajnik :'
        FocusControl = edProdajnik
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object DAT_PRI: TDBEdit
        Left = 176
        Top = 6
        Width = 74
        Height = 24
        AutoSelect = False
        DataField = 'DAT_PRI'
        DataSource = dmPrijave.dsPrijave
        Enabled = False
        TabOrder = 0
        OnChange = DAT_PRIChange
        OnEnter = DAT_PRIEnter
        OnExit = DAT_PRIExit
      end
      object CAS_PRI: TEdit
        Left = 695
        Top = 6
        Width = 41
        Height = 24
        Enabled = False
        TabOrder = 1
        Text = 'CAS_PRI'
        Visible = False
      end
      object TIP_OBROK_P: TwwDBComboBox
        Left = 495
        Top = 6
        Width = 138
        Height = 24
        ShowButton = True
        Style = csDropDownList
        MapList = True
        AllowClearKey = False
        DataField = 'TIP_OBROK_P'
        DataSource = dmPrijave.dsPrijave
        DropDownCount = 4
        ItemHeight = 0
        Items.Strings = (
          'No'#269'itev'#9'N'
          'Zajtrk'#9'Z'
          'Kosilo'#9'K'
          'Ve'#269'erja'#9'V')
        Sorted = False
        TabOrder = 2
        UnboundDataType = wwDefault
      end
      object DAT_ODH: TDBEdit
        Left = 176
        Top = 28
        Width = 74
        Height = 24
        AutoSelect = False
        DataField = 'DAT_ODH'
        DataSource = dmPrijave.dsPrijave
        TabOrder = 3
        OnExit = DAT_ODHExit
      end
      object CAS_ODH: TwwDBEdit
        Left = 695
        Top = 28
        Width = 41
        Height = 24
        AutoSelect = False
        Enabled = False
        MaxLength = 10
        Picture.PictureMask = '{0#,1#,2{0,1,2,3}}:{0,1,2,3,4,5}#:00'
        TabOrder = 4
        UnboundDataType = wwDefault
        Visible = False
        WantReturns = False
        WordWrap = False
      end
      object TIP_OBROK_O: TwwDBComboBox
        Left = 495
        Top = 28
        Width = 138
        Height = 24
        ShowButton = True
        Style = csDropDownList
        MapList = True
        AllowClearKey = False
        DataField = 'TIP_OBROK_O'
        DataSource = dmPrijave.dsPrijave
        DropDownCount = 4
        ItemHeight = 0
        Items.Strings = (
          'No'#269'itev'#9'N'
          'Zajtrk'#9'Z'
          'Kosilo'#9'K'
          'Ve'#269'erja'#9'V')
        Sorted = False
        TabOrder = 5
        UnboundDataType = wwDefault
      end
      object TIP_PROSTOR_ID: TEdit
        Left = 176
        Top = 58
        Width = 74
        Height = 24
        TabOrder = 6
        Text = 'TIP_PROSTOR_ID'
        OnChange = TIP_PROSTOR_IDChange
        OnExit = TIP_PROSTOR_IDExit
        OnKeyDown = TIP_PROSTOR_IDKeyDown
      end
      object TIPPROSTORA: TEdit
        Left = 270
        Top = 58
        Width = 363
        Height = 24
        Enabled = False
        TabOrder = 7
        Text = 'TIPPROSTORA'
      end
      object PROSTOR_ID: TEdit
        Left = 176
        Top = 80
        Width = 74
        Height = 24
        TabOrder = 8
        Text = 'PROSTOR_ID'
        OnExit = PROSTOR_IDExit
        OnKeyDown = PROSTOR_IDKeyDown
      end
      object ALI_ZASEDA_LEZ: TwwDBComboBox
        Left = 495
        Top = 81
        Width = 138
        Height = 24
        ShowButton = True
        Style = csDropDownList
        MapList = True
        AllowClearKey = False
        DataField = 'ALI_ZASEDA_LEZ'
        DataSource = dmPrijave.dsPrijave
        DropDownCount = 2
        ItemHeight = 0
        Items.Strings = (
          'Sobo'#9'N'
          'Le'#382'i'#353#269'e'#9'D')
        Sorted = False
        TabOrder = 9
        UnboundDataType = wwDefault
      end
      object KOLICINA: TEdit
        Left = 744
        Top = 80
        Width = 26
        Height = 24
        Enabled = False
        TabOrder = 10
        Text = 'KOLICINA'
        Visible = False
      end
      object VALUTA_ID: TEdit
        Left = 176
        Top = 108
        Width = 74
        Height = 24
        TabOrder = 11
        Text = 'VALUTA_ID'
        OnChange = VALUTA_IDChange
        OnExit = VALUTA_IDExit
        OnKeyDown = VALUTA_IDKeyDown
      end
      object VALUTA: TEdit
        Left = 270
        Top = 108
        Width = 165
        Height = 24
        Enabled = False
        TabOrder = 12
        Text = 'VALUTA'
      end
      object cbPogodbaID: TwwDBLookupCombo
        Left = 495
        Top = 108
        Width = 138
        Height = 24
        DropDownAlignment = taLeftJustify
        Selected.Strings = (
          'NAZIV'#9'20'#9'NAZIV'#9'F')
        LookupTable = sqlCeniki
        LookupField = 'NAZIV'
        Style = csDropDownList
        TabOrder = 13
        AutoDropDown = True
        ShowButton = True
        PreciseEditRegion = False
        AllowClearKey = False
        OnChange = cbPogodbaIDChange
        OnEnter = cbPogodbaIDEnter
        OnExit = cbPogodbaIDExit
      end
      object STORITEV_ID: TEdit
        Left = 176
        Top = 131
        Width = 74
        Height = 24
        TabOrder = 14
        Text = 'STORITEV_ID'
        OnChange = STORITEV_IDChange
        OnExit = STORITEV_IDExit
        OnKeyDown = STORITEV_IDKeyDown
      end
      object STORITEV: TEdit
        Left = 270
        Top = 131
        Width = 363
        Height = 24
        Enabled = False
        TabOrder = 15
        Text = 'STORITEV'
      end
      object CenaStoritve_B: TEdit
        Left = 646
        Top = 132
        Width = 74
        Height = 24
        Enabled = False
        TabOrder = 16
        Text = 'CenaStoritve_B'
      end
      object DAJATEV1_ID: TEdit
        Left = 176
        Top = 160
        Width = 74
        Height = 24
        TabOrder = 17
        Text = 'DAJATEV1_ID'
        OnChange = DAJATEV1_IDChange
        OnExit = DAJATEV1_IDExit
        OnKeyDown = DAJATEV1_IDKeyDown
      end
      object DAJATEV1: TEdit
        Left = 270
        Top = 160
        Width = 363
        Height = 24
        Enabled = False
        TabOrder = 18
        Text = 'DAJATEV1'
      end
      object CenaDajatve1: TEdit
        Left = 646
        Top = 160
        Width = 74
        Height = 24
        Enabled = False
        TabOrder = 19
        Text = 'CenaDajatve1'
      end
      object DAJATEV2_ID: TEdit
        Left = 176
        Top = 182
        Width = 74
        Height = 24
        TabOrder = 20
        Text = 'DAJATEV2_ID'
        OnChange = DAJATEV2_IDChange
        OnExit = DAJATEV2_IDExit
        OnKeyDown = DAJATEV2_IDKeyDown
      end
      object cbPrijavnina: TComboBox
        Left = 190
        Top = 180
        Width = 74
        Height = 24
        TabOrder = 21
        Text = 'NE'
        Visible = False
        Items.Strings = (
          'NE'
          'DA')
      end
      object DAJATEV2: TEdit
        Left = 270
        Top = 182
        Width = 363
        Height = 24
        Enabled = False
        TabOrder = 22
        Text = 'DAJATEV2'
      end
      object CenaDajatve2: TEdit
        Left = 646
        Top = 182
        Width = 74
        Height = 24
        Enabled = False
        TabOrder = 23
        Text = 'CenaDajatve2'
      end
      object POPUST_ID: TEdit
        Left = 176
        Top = 210
        Width = 74
        Height = 24
        TabOrder = 24
        Text = 'POPUST_ID'
        OnChange = POPUST_IDChange
        OnExit = POPUST_IDExit
        OnKeyDown = POPUST_IDKeyDown
      end
      object POPUST: TEdit
        Left = 270
        Top = 210
        Width = 309
        Height = 24
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 25
        Text = 'POPUST'
      end
      object POPUST_ODS: TEdit
        Left = 582
        Top = 210
        Width = 50
        Height = 24
        Enabled = False
        TabOrder = 26
        Text = 'POPUST_ODS'
        OnChange = POPUST_ODSChange
        OnExit = POPUST_ODSExit
      end
      object ZnizanaCena_B: TEdit
        Left = 646
        Top = 210
        Width = 74
        Height = 24
        Enabled = False
        TabOrder = 27
        Text = 'ZnizanaCena_B'
        OnExit = ZnizanaCena_BExit
      end
      object cbObroki: TComboBox
        Left = 176
        Top = 233
        Width = 74
        Height = 24
        TabOrder = 28
        Text = 'cbObroki'
        OnEnter = cbObrokiEnter
        OnExit = cbObrokiExit
        Items.Strings = (
          '-- --'
          'BB'
          'HB - K'
          'HB - V'
          'FB')
      end
      object cmbFiksnaCena: TwwDBComboBox
        Left = 495
        Top = 233
        Width = 138
        Height = 24
        ShowButton = True
        Style = csDropDownList
        MapList = True
        AllowClearKey = False
        DataField = 'FIKSNA_CENA'
        DataSource = dmPrijave.dsPrijave
        DropDownCount = 2
        ItemHeight = 0
        Items.Strings = (
          'Sprememba cene'#9'N'
          'Fiksna cena'#9'D')
        Sorted = False
        TabOrder = 29
        UnboundDataType = wwDefault
      end
      object JEZIKOVNA_SKUPINA: TEdit
        Left = 176
        Top = 256
        Width = 74
        Height = 24
        TabOrder = 30
        Text = 'JEZIKOVNA_SKUPINA'
        OnChange = JEZIKOVNA_SKUPINAChange
        OnExit = JEZIKOVNA_SKUPINAExit
        OnKeyDown = JEZIKOVNA_SKUPINAKeyDown
      end
      object JEZIKOVNASKUPINA: TEdit
        Left = 270
        Top = 256
        Width = 363
        Height = 24
        Enabled = False
        TabOrder = 31
        Text = 'JEZIKOVNASKUPINA'
      end
      object DBEdit1: TDBEdit
        Left = 176
        Top = 279
        Width = 457
        Height = 24
        DataField = 'OPOMBA'
        DataSource = dmPrijave.dsPrijave
        TabOrder = 32
      end
      object wwDBDateTimePicker1: TwwDBDateTimePicker
        Left = 270
        Top = 6
        Width = 30
        Height = 24
        TabStop = False
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'MS Sans Serif'
        CalendarAttributes.Font.Style = []
        DataField = 'DAT_PRI'
        DataSource = dmPrijave.dsPrijave
        Epoch = 1950
        Enabled = False
        ReadOnly = True
        ShowButton = False
        TabOrder = 33
        DisplayFormat = 'ddd'
      end
      object wwDBDateTimePicker2: TwwDBDateTimePicker
        Left = 270
        Top = 28
        Width = 30
        Height = 24
        TabStop = False
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'MS Sans Serif'
        CalendarAttributes.Font.Style = []
        DataField = 'DAT_ODH'
        DataSource = dmPrijave.dsPrijave
        Epoch = 1950
        Enabled = False
        ReadOnly = True
        ShowButton = False
        TabOrder = 34
        DisplayFormat = 'ddd'
      end
      object edDni: TEdit
        Left = 308
        Top = 28
        Width = 33
        Height = 24
        TabStop = False
        Enabled = False
        ReadOnly = True
        TabOrder = 35
        Text = 'edDni'
      end
      object DBLookupComboBox1: TDBLookupComboBox
        Left = 176
        Top = 302
        Width = 180
        Height = 24
        DataField = 'PLACILO_ID'
        DataSource = dmPrijave.dsPrijave
        KeyField = 'TIP_PLACILO_ID'
        ListField = 'TIP_PLACILO'
        ListSource = dmPrijave.dsDokument
        TabOrder = 36
        OnExit = DBLookupComboBox1Exit
      end
      object DBEdit2: TDBEdit
        Left = 495
        Top = 302
        Width = 138
        Height = 24
        TabStop = False
        DataField = 'PRIPADNOST'
        DataSource = dmPrijave.dsPrijave
        TabOrder = 37
      end
      object edProdajnik: TDBEdit
        Left = 176
        Top = 325
        Width = 74
        Height = 24
        DataField = 'NOSILEC_ID'
        DataSource = dmPrijave.dsPrijave
        TabOrder = 38
        OnChange = edProdajnikChange
        OnExit = edProdajnikExit
        OnKeyDown = edProdajnikKeyDown
      end
      object edNazivProdajnik: TEdit
        Left = 270
        Top = 325
        Width = 363
        Height = 24
        Enabled = False
        TabOrder = 39
        Text = 'edNazivProdajnik'
      end
    end
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 1276
      Height = 124
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object Panel3: TPanel
        Left = 273
        Top = 0
        Width = 1003
        Height = 124
        Align = alClient
        BevelOuter = bvLowered
        TabOrder = 0
        object Label3: TLabel
          Left = 3
          Top = 3
          Width = 113
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Priimek in ime :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label4: TLabel
          Left = 3
          Top = 29
          Width = 113
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Naslov :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label5: TLabel
          Left = 3
          Top = 49
          Width = 113
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Kraj :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label6: TLabel
          Left = 3
          Top = 69
          Width = 113
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Rojen :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label7: TLabel
          Left = 3
          Top = 100
          Width = 113
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Opomba :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object podatki2: TEdit
          Left = 122
          Top = 29
          Width = 379
          Height = 21
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object podatki3: TEdit
          Left = 122
          Top = 49
          Width = 379
          Height = 21
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
        end
        object podatki4: TEdit
          Left = 122
          Top = 69
          Width = 379
          Height = 21
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
        end
        object podatki5: TEdit
          Left = 122
          Top = 100
          Width = 379
          Height = 21
          TabStop = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 4
        end
        object pnlIme: TPanel
          Left = 122
          Top = 3
          Width = 379
          Height = 24
          TabOrder = 0
          OnEnter = pnlImeEnter
          OnExit = pnlImeExit
          object podatki1: TEdit
            Left = 0
            Top = 0
            Width = 379
            Height = 24
            CharCase = ecUpperCase
            TabOrder = 2
            Text = 'PODATKI1'
            OnExit = podatki1Exit
            OnKeyDown = podatki1KeyDown
          end
          object Edit1: TEdit
            Left = 0
            Top = 0
            Width = 195
            Height = 24
            CharCase = ecUpperCase
            TabOrder = 0
            Text = 'EDIT1'
            OnExit = Edit1Exit
            OnKeyDown = podatki1KeyDown
          end
          object Edit2: TEdit
            Left = 195
            Top = 0
            Width = 184
            Height = 24
            CharCase = ecUpperCase
            TabOrder = 1
            Text = 'EDIT2'
            OnExit = Edit2Exit
            OnKeyDown = podatki1KeyDown
          end
        end
        object pnlHitriGost: TPanel
          Left = 103
          Top = 29
          Width = 523
          Height = 72
          BevelOuter = bvNone
          ParentBackground = False
          TabOrder = 5
          OnEnter = pnlHitriGostEnter
          OnExit = pnlHitriGostExit
          object Label43: TLabel
            Left = 57
            Top = 28
            Width = 58
            Height = 16
            Alignment = taRightJustify
            Caption = 'Dr'#382'ava :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label44: TLabel
            Left = 2
            Top = 4
            Width = 113
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Spol gosta :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label45: TLabel
            Left = 300
            Top = 4
            Width = 113
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Datum rojstva :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label53: TLabel
            Left = 2
            Top = 52
            Width = 113
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Dokument :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Podatki6: TComboBox
            Left = 121
            Top = 0
            Width = 70
            Height = 24
            Style = csDropDownList
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            OnExit = Podatki6Exit
            OnKeyDown = Podatki6KeyDown
            Items.Strings = (
              'Mo'#353'ki'
              #381'enska')
          end
          object Podatki7: TMaskEdit
            Left = 419
            Top = 0
            Width = 81
            Height = 24
            AutoSelect = False
            EditMask = '!99/99/0000;1; '
            MaxLength = 10
            TabOrder = 1
            Text = '  /  /    '
            OnExit = Podatki7Exit
            OnKeyDown = Podatki6KeyDown
          end
          object Podatki8: TEdit
            Left = 121
            Top = 24
            Width = 70
            Height = 24
            TabOrder = 2
            OnExit = Podatki8Exit
            OnKeyDown = Podatki8KeyDown
          end
          object Podatki9: TEdit
            Left = 196
            Top = 24
            Width = 304
            Height = 24
            Enabled = False
            TabOrder = 3
          end
          object Podatki10: TwwDBComboBox
            Left = 121
            Top = 48
            Width = 233
            Height = 24
            ShowButton = True
            Style = csDropDownList
            MapList = True
            AllowClearKey = False
            DropDownCount = 4
            ItemHeight = 0
            Items.Strings = (
              'Osebna izkaznica'#9'OI'
              'Potni list'#9'PL'
              'Vozni'#353'ko dovoljenje'#9'VD'
              'Osebna izkaznica za tujce'#9'OT'
              'Propustnica'#9'PR'
              'Diplomatski potni list'#9'DP'
              'Otrok - brez dokumenta'#9'BD')
            Sorted = False
            TabOrder = 4
            UnboundDataType = wwDefault
            OnExit = Podatki10Exit
            OnKeyDown = Podatki6KeyDown
          end
          object Podatki11: TEdit
            Left = 360
            Top = 48
            Width = 140
            Height = 24
            TabOrder = 5
            OnExit = Podatki11Exit
            OnKeyDown = Podatki6KeyDown
          end
        end
      end
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 273
        Height = 124
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 1
        object Label2: TLabel
          Left = 12
          Top = 3
          Width = 127
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = #352'tevilka gosta :'
          FocusControl = GOST_ID
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object lbl_K_vr: TLabel
          Left = 148
          Top = 49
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
          Left = 12
          Top = 49
          Width = 127
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Stanje kapljic :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object lbl_R: TLabel
          Left = 12
          Top = 29
          Width = 127
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'PZ status :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object lbl_R_vr: TLabel
          Left = 148
          Top = 29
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
        object GOST_ID: TDBEdit
          Left = 148
          Top = 3
          Width = 103
          Height = 21
          DataField = 'GOST_ID'
          DataSource = dmPrijave.dsPrijave
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnChange = GOST_IDChange
        end
      end
    end
    object Panel5: TPanel
      Left = 0
      Top = 124
      Width = 1276
      Height = 94
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      object Label8: TLabel
        Left = 12
        Top = 3
        Width = 153
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = #352'tevilka rezervacije :'
        FocusControl = REZERVACIJA_ID
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label9: TLabel
        Left = 270
        Top = 3
        Width = 70
        Height = 20
        Caption = 'Dolo'#269'ilo :'
        FocusControl = POSTAVKA_ID
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label10: TLabel
        Left = 12
        Top = 26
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
        Left = 12
        Top = 49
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
        Left = 12
        Top = 71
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
      object Label39: TLabel
        Left = 479
        Top = 3
        Width = 74
        Height = 20
        Caption = 'Pogodba :'
        FocusControl = DBEdit3
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object REZERVACIJA_ID: TDBEdit
        Left = 176
        Top = 3
        Width = 74
        Height = 24
        DataField = 'REZERVACIJA_ID'
        DataSource = dmPrijave.dsPrijave
        TabOrder = 0
        OnChange = REZERVACIJA_IDChange
        OnExit = REZERVACIJA_IDExit
        OnKeyDown = REZERVACIJA_IDKeyDown
      end
      object POSTAVKA_ID: TDBEdit
        Left = 348
        Top = 3
        Width = 74
        Height = 24
        DataField = 'POSTAVKA_ID'
        DataSource = dmPrijave.dsPrijave
        Enabled = False
        TabOrder = 1
      end
      object SKUPINA_ID: TDBEdit
        Left = 176
        Top = 26
        Width = 74
        Height = 24
        DataField = 'SKUPINA_ID'
        DataSource = dmPrijave.dsPrijave
        TabOrder = 3
        OnChange = SKUPINA_IDChange
        OnExit = SKUPINA_IDExit
        OnKeyDown = SKUPINA_IDKeyDown
      end
      object TIP_GOST_ID: TDBEdit
        Left = 176
        Top = 49
        Width = 74
        Height = 24
        DataField = 'TIP_GOST_ID'
        DataSource = dmPrijave.dsPrijave
        TabOrder = 5
        OnChange = TIP_GOST_IDChange
        OnExit = TIP_GOST_IDExit
        OnKeyDown = TIP_GOST_IDKeyDown
      end
      object tip_gosta: TEdit
        Left = 270
        Top = 49
        Width = 363
        Height = 24
        Enabled = False
        TabOrder = 6
        Text = 'tip_gosta'
      end
      object TIP_PROGRAM_ID: TDBEdit
        Left = 176
        Top = 71
        Width = 74
        Height = 24
        DataField = 'TIP_PROGRAM_ID'
        DataSource = dmPrijave.dsPrijave
        TabOrder = 7
        OnChange = TIP_PROGRAM_IDChange
        OnExit = TIP_PROGRAM_IDExit
        OnKeyDown = TIP_PROGRAM_IDKeyDown
      end
      object tip_program: TEdit
        Left = 270
        Top = 71
        Width = 363
        Height = 24
        Enabled = False
        TabOrder = 8
        Text = 'tip_program'
      end
      object DBEdit3: TDBEdit
        Left = 559
        Top = 3
        Width = 74
        Height = 24
        DataField = 'POGODBA_ID'
        DataSource = dmPrijave.dsPrijave
        TabOrder = 2
        OnExit = DBEdit3Exit
        OnKeyDown = DBEdit3KeyDown
      end
      object skupina: TEdit
        Left = 270
        Top = 26
        Width = 363
        Height = 24
        Enabled = False
        TabOrder = 4
        Text = 'skupina'
      end
    end
    object Panel6: TPanel
      Left = 0
      Top = 218
      Width = 1276
      Height = 24
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 2
      object Label35: TLabel
        Left = 12
        Top = 0
        Width = 153
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Prodajni kanal :'
        FocusControl = TIP_PK_ID
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object tip_prodkanal: TEdit
        Left = 270
        Top = 0
        Width = 363
        Height = 24
        Enabled = False
        TabOrder = 1
        Text = 'tip_prodkanal'
      end
      object TIP_PK_ID: TDBEdit
        Left = 176
        Top = 0
        Width = 74
        Height = 24
        DataField = 'TIP_PK_ID'
        DataSource = dmPrijave.dsPrijave
        TabOrder = 0
        OnChange = TIP_PK_IDChange
        OnExit = TIP_PK_IDExit
        OnKeyDown = TIP_PK_IDKeyDown
      end
    end
    object Panel8: TPanel
      Left = 0
      Top = 614
      Width = 1276
      Height = 18
      Align = alTop
      BevelInner = bvRaised
      TabOrder = 4
      object btnDS: TButton
        Left = 2
        Top = 1
        Width = 791
        Height = 17
        Caption = 'D O D A T N E    S T O R I T V E'
        TabOrder = 0
        TabStop = False
        OnClick = btnDSClick
      end
    end
    object grdDodatne: TStringGrid
      Left = 0
      Top = 632
      Width = 1276
      Height = 55
      Align = alClient
      ColCount = 16
      DefaultRowHeight = 20
      RowCount = 2
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
      ScrollBars = ssVertical
      TabOrder = 6
      OnKeyDown = grdDodatneKeyDown
      ColWidths = (
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64)
      RowHeights = (
        20
        20)
    end
    object pnlKK: TPanel
      Left = 0
      Top = 590
      Width = 1276
      Height = 24
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 5
      OnEnter = pnlKKEnter
      OnExit = pnlKKExit
      object Label40: TLabel
        Left = 558
        Top = 2
        Width = 27
        Height = 16
        Caption = 'CVC'
      end
      object Label41: TLabel
        Left = 404
        Top = 2
        Width = 63
        Height = 16
        Caption = 'Veljavnost'
      end
      object SpeedButton2: TSpeedButton
        Left = 646
        Top = 0
        Width = 22
        Height = 21
        Hint = 'Dodatni podatki dokumenta'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000003
          333333333F777773FF333333008888800333333377333F3773F3333077870787
          7033333733337F33373F3308888707888803337F33337F33337F330777880887
          7703337F33337FF3337F3308888000888803337F333777F3337F330777700077
          7703337F33377733337FB3088888888888033373FFFFFFFFFF733B3000000000
          0033333777777777773333BBBB3333080333333333F3337F7F33BBBB707BB308
          03333333373F337F7F3333BB08033308033333337F7F337F7F333B3B08033308
          033333337F73FF737F33B33B778000877333333373F777337333333B30888880
          33333333373FFFF73333333B3300000333333333337777733333}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = SpeedButton2Click
      end
      object Label42: TLabel
        Left = 12
        Top = 0
        Width = 153
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Kreditna kartica :'
        FocusControl = TIP_PK_ID
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object DBEdit7: TcxDBTextEdit
        Left = 176
        Top = 0
        DataBinding.DataField = 'KK_1'
        DataBinding.DataSource = dmPrijave.dsPrijave
        Properties.HideSelection = False
        Properties.PasswordChar = '*'
        TabOrder = 0
        OnExit = DBEdit7Exit
        OnKeyPress = DBEdit7KeyPress
        Width = 224
      end
      object DBEdit8: TcxDBTextEdit
        Left = 587
        Top = 0
        DataBinding.DataField = 'KK_2'
        DataBinding.DataSource = dmPrijave.dsPrijave
        Properties.HideSelection = False
        Properties.MaxLength = 5
        Properties.PasswordChar = '*'
        TabOrder = 2
        OnKeyPress = DBEdit8KeyPress
        Width = 46
      end
      object DBEdit9: TcxDBTextEdit
        Left = 468
        Top = 0
        DataBinding.DataField = 'KK_VELJ'
        DataBinding.DataSource = dmPrijave.dsPrijave
        Properties.HideSelection = False
        Properties.PasswordChar = '*'
        TabOrder = 1
        OnKeyPress = DBEdit9KeyPress
        Width = 86
      end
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
    Left = 654
    Top = 136
    ParamData = <
      item
        Name = 'Prijava'
        DataType = ftInteger
      end>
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
  object sqlCeniki: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select NAZIV,CENIK_ID'
      'from VRSTA_CENIKA'
      'where VRSTA<=2'
      '  and REC_ZDR=1'
      '  and (CENIK_ID in (999999,999998,:MaxPogCen) OR'
      '       CENIK_ID in (select distinct POGODBA_ID from CENIK'
      '                     where CENIK.OBRAT_ID = :Obrat'
      '                       and CENIK.DAT_VELJ_OD <= :DatDo'
      '                       and CENIK.DAT_VELJ_DO >= :DatOd'
      '                       and CENIK.POGODBA_ID >= :MaxPogCen))'
      'order by NAZIV')
    Left = 738
    Top = 145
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
  object popGost: TPopupMenu
    Left = 926
    Top = 160
    object miHotelska: TMenuItem
      Caption = 'Hotelska recepcija'
      OnClick = miHotelskaClick
    end
    object miIgralniska: TMenuItem
      Caption = 'Igralni'#353'ka recepcija'
      OnClick = miIgralniskaClick
    end
  end
end
