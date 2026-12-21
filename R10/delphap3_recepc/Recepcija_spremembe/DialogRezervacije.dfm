object dlgRezervacije: TdlgRezervacije
  Left = 383
  Top = 106
  Width = 839
  Height = 730
  BorderIcons = [biSystemMenu]
  Caption = 'dlgRezervacije'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnActivate = FormActivate
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 684
    Width = 831
    Height = 19
    Panels = <>
    SimplePanel = False
    SizeGrip = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 653
    Width = 831
    Height = 31
    Align = alBottom
    TabOrder = 3
    object BitBtn1: TBitBtn
      Left = 404
      Top = 3
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      Glyph.Data = {
        BE060000424DBE06000000000000360400002800000024000000120000000100
        0800000000008802000000000000000000000001000000010000000000000000
        80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
        A600000000000000000000000000000000000000000000000000000000000000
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
        000000000000000000000000000000000000F0FBFF00A4A0A000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00030303030303
        0303030303030303030303030303030303030303030303030303030303030303
        03030303030303030303030303030303030303030303FF030303030303030303
        03030303030303040403030303030303030303030303030303F8F8FF03030303
        03030303030303030303040202040303030303030303030303030303F80303F8
        FF030303030303030303030303040202020204030303030303030303030303F8
        03030303F8FF0303030303030303030304020202020202040303030303030303
        0303F8030303030303F8FF030303030303030304020202FA0202020204030303
        0303030303F8FF0303F8FF030303F8FF03030303030303020202FA03FA020202
        040303030303030303F8FF03F803F8FF0303F8FF03030303030303FA02FA0303
        03FA0202020403030303030303F8FFF8030303F8FF0303F8FF03030303030303
        FA0303030303FA0202020403030303030303F80303030303F8FF0303F8FF0303
        0303030303030303030303FA0202020403030303030303030303030303F8FF03
        03F8FF03030303030303030303030303FA020202040303030303030303030303
        0303F8FF0303F8FF03030303030303030303030303FA02020204030303030303
        03030303030303F8FF0303F8FF03030303030303030303030303FA0202020403
        030303030303030303030303F8FF0303F8FF03030303030303030303030303FA
        0202040303030303030303030303030303F8FF03F8FF03030303030303030303
        03030303FA0202030303030303030303030303030303F8FFF803030303030303
        030303030303030303FA0303030303030303030303030303030303F803030303
        0303030303030303030303030303030303030303030303030303030303030303
        0303}
      NumGlyphs = 2
    end
    object btnCancel: TBitBtn
      Left = 498
      Top = 3
      Width = 75
      Height = 25
      TabOrder = 1
      Kind = bkCancel
    end
    object Panel6: TPanel
      Left = 1
      Top = 1
      Width = 380
      Height = 29
      TabOrder = 2
      object Label28: TLabel
        Left = 92
        Top = 7
        Width = 19
        Height = 13
        Caption = 'Sob'
      end
      object SumSob: TLabel
        Left = 115
        Top = 7
        Width = 30
        Height = 13
        Alignment = taCenter
        AutoSize = False
        Caption = '0'
        Color = clLime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Label29: TLabel
        Left = 158
        Top = 7
        Width = 25
        Height = 13
        Caption = 'Oseb'
      end
      object SumOseb: TLabel
        Left = 186
        Top = 7
        Width = 30
        Height = 13
        Alignment = taCenter
        AutoSize = False
        Caption = '0'
        Color = clLime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Label30: TLabel
        Left = 12
        Top = 7
        Width = 32
        Height = 13
        Caption = 'Doloil'
      end
      object SumDol: TLabel
        Left = 48
        Top = 7
        Width = 30
        Height = 13
        Alignment = taCenter
        AutoSize = False
        Caption = '0'
        Color = clLime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Label31: TLabel
        Left = 230
        Top = 7
        Width = 42
        Height = 13
        Caption = 'Vrednost'
      end
      object VredRez: TLabel
        Left = 276
        Top = 7
        Width = 89
        Height = 13
        Alignment = taCenter
        AutoSize = False
        Caption = '0'
        Color = clLime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
    end
  end
  object pnlDolocila: TPanel
    Left = 0
    Top = 452
    Width = 831
    Height = 201
    Align = alClient
    TabOrder = 2
    OnEnter = pnlDolocilaEnter
    object grdDolocila: TDBGrid
      Left = 1
      Top = 32
      Width = 829
      Height = 168
      Align = alClient
      DataSource = dmDolocila.dsDolocila
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnDblClick = grdDolocilaDblClick
      OnKeyDown = grdDolocilaKeyDown
      OnKeyPress = grdDolocilaKeyPress
      Columns = <
        item
          FieldName = 'STATUS'
          Title.Caption = 'Stat.'
          Width = 23
        end
        item
          FieldName = 'NAZIV_OSEBA'
          Title.Caption = 'Gost'
          Width = 180
        end
        item
          FieldName = 'Naziv tipa gosta'
          Title.Caption = 'Tipa gosta'
          Width = 100
        end
        item
          FieldName = 'Obrat'
          Width = 110
        end
        item
          FieldName = 'Naziv tipa prostora'
          Title.Caption = 'Tip prostora'
          Width = 140
        end
        item
          FieldName = 'KOLIKO_SOB'
          Title.Caption = '`t. sob'
          Width = 45
        end
        item
          FieldName = 'SteviloOseb'
          Title.Caption = '`t. oseb'
          Width = 55
        end
        item
          Alignment = taLeftJustify
          FieldName = 'FizicnaSoba'
          Title.Caption = 'Soba'
          Width = 45
        end
        item
          FieldName = 'DATUM_ZAC'
          Title.Caption = 'Obdobje od'
        end
        item
          FieldName = 'DATUM_KON'
          Title.Caption = 'Obdobje do'
        end
        item
          FieldName = 'Zadnja sprememba'
        end
        item
          FieldName = 'DATUM_UPDATE'
          Title.Caption = 'Datum'
          Width = 90
        end>
    end
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 829
      Height = 31
      Align = alTop
      TabOrder = 1
      object btnNovi: TSpeedButton
        Left = 411
        Top = 3
        Width = 75
        Height = 25
        Caption = 'Novo'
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
        OnClick = btnNoviClick
      end
      object btnSpreminjanje: TSpeedButton
        Left = 486
        Top = 3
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
        OnClick = btnSpreminjanjeClick
      end
      object Label8: TLabel
        Left = 90
        Top = 7
        Width = 102
        Height = 16
        Caption = 'D O L O  I L A'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object btnKopiranje: TSpeedButton
        Left = 636
        Top = 3
        Width = 75
        Height = 25
        Caption = 'Kopiraj'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF003333330B7FFF
          FFB0333333777F3333773333330B7FFFFFB0333333777F3333773333330B7FFF
          FFB0333333777F3333773333330B7FFFFFB03FFFFF777FFFFF77000000000077
          007077777777777777770FFFFFFFF00077B07F33333337FFFF770FFFFFFFF000
          7BB07F3FF3FFF77FF7770F00F000F00090077F77377737777F770FFFFFFFF039
          99337F3FFFF3F7F777FF0F0000F0F09999937F7777373777777F0FFFFFFFF999
          99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
          99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
          93337FFFF7737777733300000033333333337777773333333333}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = False
        OnClick = btnKopiranjeClick
      end
      object btnRazbij: TSpeedButton
        Left = 711
        Top = 3
        Width = 75
        Height = 25
        Caption = 'Razbij'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF003FF0000000F0
          000033F77777773777773FFF0CCC0FF09990333F73F37337F33733FFF0C0FFF0
          99903333F7373337F337333FFF0FFFF0999033333F73FFF7FFF73333FFF000F0
          0000333333F77737777733333F07B70FFFFF3333337F337F33333333330BBB0F
          FFFF3333337F337F333333333307B70FFFFF33333373FF733F333333333000FF
          0FFF3333333777337FF3333333333FF000FF33FFFFF3333777FF300000333300
          000F377777F33377777F30EEE0333000000037F337F33777777730EEE0333330
          00FF37F337F3333777F330EEE033333000FF37FFF7F3333777F3300000333330
          00FF3777773333F77733333333333000033F3333333337777333}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = False
        OnClick = btnRazbijClick
      end
      object fldSearch: TEdit
        Left = 8
        Top = 5
        Width = 60
        Height = 21
        Enabled = False
        TabOrder = 0
        Text = 'fldSearch'
        Visible = False
      end
      object btnStorno: TBitBtn
        Left = 561
        Top = 3
        Width = 75
        Height = 25
        Caption = 'Storno'
        TabOrder = 1
        TabStop = False
        OnClick = btnStornoClick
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
      end
      object btnWord: TBitBtn
        Left = 261
        Top = 3
        Width = 75
        Height = 25
        Caption = 'Word'
        TabOrder = 2
        OnClick = btnWordClick
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000010000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          77777777777777777777700007000077777770EEE00EEE07777770EEE00EEE07
          777770EEEE0EEEE0777770EEEE0EEEE0777770EE0EEEE0EE077770EE00EEE00E
          077770EE00EEE00EE07770EE070EE070E07770EE070EE070EE070EEEE070E00E
          EEE0000000700070000077777777777777777777777777777777}
      end
      object btnMail: TBitBtn
        Left = 336
        Top = 3
        Width = 75
        Height = 25
        Caption = 'E-mail'
        TabOrder = 3
        OnClick = btnMailClick
        Glyph.Data = {
          B6010000424DB601000000000000760000002800000020000000140000000100
          0400000000004001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC4CCFF
          FFFFFFFFFF8888FFFFFFFFFFFC4CC6CFFFFFFFFFF888878FFFFFFFFFF4FFC66C
          F4FFFFFFF8FF8778F8FF700000000C6E440077777777787788777FFBFFBFFFCE
          E4F07FF8FF8FFF8778F77FFFFBFBFBCEE4B07FFFF8F8FF8778F77FFFFFFFFCCC
          C4F07FFFFFFFF88888F77FFFFBFBFBFBFFB07FFFF8F8FFFFFFF77FFFFFFFFBFF
          BFF07FFFFFFFFFFFFFF77F44444BFBFB91B07F88888FFF8F87F77FCCC4FFFFFF
          99F07F8888FFFFFF88F77FCC64FBFFBFBFB07F8878FFFFFFFFF777CC66477777
          77707788778877777777FFCFC6E4FF4FFFFFFF8F8778FF8FFFFFFFFFFCEE447F
          FFFFFFFFF877887FFFFFFFFFFFFEEEFFFFFFFFFFFFF777FFFFFF}
        NumGlyphs = 2
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 831
    Height = 377
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object Label32: TLabel
      Left = 368
      Top = 316
      Width = 70
      Height = 13
      Caption = 'Procent plaila'
    end
    object Label34: TLabel
      Left = 366
      Top = 314
      Width = 44
      Height = 13
      Caption = 'Prodajnik'
      FocusControl = edProdajnik
    end
    object btnProdajnik: TSpeedButton
      Left = 714
      Top = 310
      Width = 21
      Height = 21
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
      OnClick = btnProdajnikClick
    end
    object Label10: TLabel
      Left = 8
      Top = 56
      Width = 31
      Height = 13
      Caption = 'Datum'
    end
    object Label11: TLabel
      Left = 8
      Top = 126
      Width = 34
      Height = 13
      Caption = 'Partner'
    end
    object Naslov: TLabel
      Left = 8
      Top = 173
      Width = 33
      Height = 13
      Caption = 'Naslov'
    end
    object Label16: TLabel
      Left = 8
      Top = 246
      Width = 21
      Height = 13
      Caption = 'Spol'
    end
    object Label18: TLabel
      Left = 8
      Top = 149
      Width = 31
      Height = 13
      Caption = 'Oseba'
    end
    object lblPogodba: TLabel
      Left = 8
      Top = 102
      Width = 43
      Height = 13
      Caption = 'Pogodba'
    end
    object Label2: TLabel
      Left = 8
      Top = 31
      Width = 30
      Height = 13
      Caption = 'Status'
    end
    object btnPogodba: TSpeedButton
      Left = 140
      Top = 98
      Width = 21
      Height = 21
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
      OnClick = btnPogodbaClick
    end
    object Label3: TLabel
      Left = 8
      Top = 194
      Width = 27
      Height = 13
      Caption = 'Poata'
    end
    object lblOpcija: TLabel
      Left = 8
      Top = 79
      Width = 30
      Height = 13
      Caption = 'Opcija'
    end
    object btnPosta: TSpeedButton
      Left = 327
      Top = 190
      Width = 21
      Height = 21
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
      OnClick = btnPostaClick
    end
    object Label7: TLabel
      Left = 8
      Top = 8
      Width = 26
      Height = 13
      Caption = 'Obrat'
    end
    object btnPartner: TSpeedButton
      Left = 327
      Top = 122
      Width = 21
      Height = 21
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
      OnClick = btnPartnerClick
    end
    object btnGost: TSpeedButton
      Left = 327
      Top = 145
      Width = 21
      Height = 21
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
      OnClick = btnGostClick
    end
    object Label1: TLabel
      Left = 8
      Top = 272
      Width = 36
      Height = 13
      Caption = 'Telefon'
    end
    object Label13: TLabel
      Left = 180
      Top = 272
      Width = 35
      Height = 13
      Caption = 'Telefax'
    end
    object Label14: TLabel
      Left = 8
      Top = 293
      Width = 28
      Height = 13
      Caption = 'E-mail'
    end
    object Label15: TLabel
      Left = 184
      Top = 102
      Width = 66
      Height = 13
      Caption = 'Odobrenih dni'
    end
    object Label24: TLabel
      Left = 8
      Top = 215
      Width = 34
      Height = 13
      Caption = 'Dr~ava'
    end
    object btnDrzava: TSpeedButton
      Left = 327
      Top = 211
      Width = 21
      Height = 21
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
      OnClick = btnDrzavaClick
    end
    object Label26: TLabel
      Left = 8
      Top = 314
      Width = 49
      Height = 13
      Caption = 'Dokument'
    end
    object Label35: TLabel
      Left = 349
      Top = 149
      Width = 15
      Height = 13
      Hint = '(F4) - vpis novega gosta / podatki o gostu'
      Caption = 'F4'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
    end
    object Label36: TLabel
      Left = 8
      Top = 336
      Width = 35
      Height = 13
      Caption = 'Planik'
    end
    object btnPlacnik: TSpeedButton
      Left = 328
      Top = 333
      Width = 22
      Height = 21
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
      OnClick = btnPlacnikClick
    end
    object btnBarva: TSpeedButton
      Left = 584
      Top = 333
      Width = 85
      Height = 21
      Caption = 'Briai barvo'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00393333339333
        339933FF33338F3333F83993888998888993388FFFF88FFFF883339900000000
        9933338888888888883333399FFFFFF998333338F33333338F33333099FFFF99
        08333338F3FF3FFF8F333330F990099F08333338F88388838F333330FF9F99FF
        08333FF8F3FFFF3F8FFF9990F009900F09938888F8888383888F3990FFF99FFF
        09993888F3FF3FFF88883330F090090003333338F883888883333330F99F0990
        33333338F3FF8F38F3333330990F0F9933333338F8838F88FF3333399FFF0039
        93333338FFFF88388FF33399000003339933338888888F3388FF399333399333
        3993388333388333388399333339333333998333333833333338}
      NumGlyphs = 2
      OnClick = btnBarvaClick
    end
    object SpeedButton1: TSpeedButton
      Left = 328
      Top = 311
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
      OnClick = SpeedButton1Click
    end
    object Label37: TLabel
      Left = 8
      Top = 358
      Width = 50
      Height = 13
      Caption = 'Referenca'
    end
    object pnlFakt: TPanel
      Left = 394
      Top = 213
      Width = 305
      Height = 94
      Caption = 'pnlFakt'
      TabOrder = 27
      object Label21: TLabel
        Left = 12
        Top = 4
        Width = 95
        Height = 16
        Caption = 'F A K T U R A'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Panel5: TPanel
        Left = 8
        Top = 24
        Width = 281
        Height = 60
        BevelOuter = bvLowered
        TabOrder = 0
        object Label22: TLabel
          Left = 8
          Top = 13
          Width = 64
          Height = 13
          Caption = 'Delna faktura'
        end
        object Label23: TLabel
          Left = 8
          Top = 37
          Width = 73
          Height = 13
          Caption = 'Konna faktura'
        end
        object cbDF1: TwwDBComboBox
          Left = 96
          Top = 7
          Width = 49
          Height = 21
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
          Left = 152
          Top = 7
          Width = 49
          Height = 21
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
          Left = 216
          Top = 7
          Width = 49
          Height = 21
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
          Left = 96
          Top = 31
          Width = 49
          Height = 21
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
    object pnlNapot: TPanel
      Left = 394
      Top = 61
      Width = 401
      Height = 149
      TabOrder = 26
      object Label27: TLabel
        Left = 6
        Top = 8
        Width = 45
        Height = 13
        Caption = 'Naa znak'
      end
      object Label17: TLabel
        Left = 6
        Top = 32
        Width = 81
        Height = 13
        Caption = 'ZZZS zdravljenje'
      end
      object Label19: TLabel
        Left = 6
        Top = 56
        Width = 81
        Height = 13
        Caption = 'Nain zdravljenja'
      end
      object Label20: TLabel
        Left = 6
        Top = 80
        Width = 57
        Height = 13
        Caption = 'Participacija'
      end
      object Label33: TLabel
        Left = 6
        Top = 104
        Width = 90
        Height = 13
        Caption = 'Obisk pri zdravniku'
      end
      object Label4: TLabel
        Left = 6
        Top = 128
        Width = 50
        Height = 13
        Caption = 'Ambulanta'
      end
      object DBEdit5: TDBEdit
        Left = 104
        Top = 4
        Width = 173
        Height = 21
        TabStop = False
        DataField = 'NAS_ZNAK'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 0
        OnExit = edPogodbaExit
        OnKeyDown = edPogodbaKeyDown
      end
      object cbZZZS_zdrav: TwwDBComboBox
        Left = 104
        Top = 28
        Width = 173
        Height = 21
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
        TabOrder = 1
        UnboundDataType = wwDefault
      end
      object cbStatusZdrav: TwwDBComboBox
        Left = 104
        Top = 52
        Width = 173
        Height = 21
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
          'zdraviliako'#9'Z')
        Sorted = False
        TabOrder = 2
        UnboundDataType = wwDefault
        OnExit = cbStatusZdravExit
      end
      object cbParticipac: TwwDBComboBox
        Left = 104
        Top = 76
        Width = 173
        Height = 21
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
        TabOrder = 4
        UnboundDataType = wwDefault
      end
      object DatZdravnik: TwwDBDateTimePicker
        Left = 104
        Top = 100
        Width = 97
        Height = 21
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'MS Sans Serif'
        CalendarAttributes.Font.Style = []
        DataField = 'DAT_ZDRAVNIK'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        Epoch = 1950
        ShowButton = True
        TabOrder = 5
        UnboundDataType = wwDTEdtDate
        DisplayFormat = 'DD.MM.YYYY'
        OnKeyDown = DatZdravnikKeyDown
      end
      object uraZdravnik: TwwDBDateTimePicker
        Left = 205
        Top = 100
        Width = 71
        Height = 21
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'MS Sans Serif'
        CalendarAttributes.Font.Style = []
        DataField = 'DAT_ZDRAVNIK'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        Epoch = 1950
        ShowButton = True
        TabOrder = 6
        UnboundDataType = wwDTEdtTime
        DisplayFormat = 'hh:mm'
        OnKeyDown = DatZdravnikKeyDown
      end
      object edOpisZdrav: TDBEdit
        Left = 276
        Top = 52
        Width = 117
        Height = 21
        DataField = 'OPIS_ZDRAV'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 3
        OnExit = edPogodbaExit
        OnKeyDown = edPogodbaKeyDown
      end
      object DBEdit6: TDBEdit
        Left = 104
        Top = 124
        Width = 173
        Height = 21
        DataField = 'AMBULANTA'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 7
        OnExit = edPogodbaExit
        OnKeyDown = edPogodbaKeyDown
      end
    end
    object pnlProvizija: TPanel
      Left = 387
      Top = 2
      Width = 422
      Height = 89
      Enabled = False
      Caption = 'pnlProvizija'
      TabOrder = 29
      object Label5: TLabel
        Left = 12
        Top = 20
        Width = 117
        Height = 13
        Caption = 'Nain obrauna provizije'
      end
      object Label6: TLabel
        Left = 12
        Top = 56
        Width = 39
        Height = 13
        Caption = 'Provizija'
        FocusControl = DBEdit2
      end
      object Label12: TLabel
        Left = 112
        Top = 56
        Width = 8
        Height = 13
        Caption = '%'
      end
      object lblDrugaProvizija: TLabel
        Left = 136
        Top = 56
        Width = 70
        Height = 13
        Caption = 'Druga provizija'
        FocusControl = fldDrugaProvizija
      end
      object lblProcent: TLabel
        Left = 268
        Top = 56
        Width = 8
        Height = 13
        Caption = '%'
      end
      object DBRadioGroup1: TDBRadioGroup
        Left = 140
        Top = 8
        Width = 185
        Height = 33
        Caption = 'DBRadioGroup1'
        Columns = 2
        DataField = 'NAC_OBRAC_PRO'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        Items.Strings = (
          'Bruto'
          'Neto')
        TabOrder = 0
        Values.Strings = (
          '0'
          '1')
      end
      object DBEdit2: TDBEdit
        Left = 60
        Top = 52
        Width = 45
        Height = 21
        TabStop = False
        DataField = 'ZNE_PROVIZIJA1'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 1
      end
      object fldDrugaProvizija: TDBEdit
        Left = 216
        Top = 52
        Width = 45
        Height = 21
        TabStop = False
        DataField = 'ZNE_PROVIZIJA2'
        DataSource = dmGlaveRezervacij.dsGlaveRezervacij
        TabOrder = 2
      end
    end
    object edOpombe: TDBMemo
      Left = 394
      Top = 6
      Width = 425
      Height = 54
      DataField = 'OPOMBA'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      MaxLength = 500
      ScrollBars = ssVertical
      TabOrder = 25
    end
    object pnlPlacila: TPanel
      Left = 394
      Top = 189
      Width = 425
      Height = 119
      TabOrder = 30
      OnEnter = pnlDolocilaEnter
      object Panel4: TPanel
        Left = 1
        Top = 1
        Width = 423
        Height = 31
        Align = alTop
        Caption = 'Panel3'
        TabOrder = 0
        object btnDodajanjePlacila: TSpeedButton
          Left = 189
          Top = 3
          Width = 75
          Height = 25
          Caption = 'Novo'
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
          OnClick = btnDodajanjePlacilaClick
        end
        object btnSpreminjanjePlacila: TSpeedButton
          Left = 264
          Top = 3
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
          OnClick = btnSpreminjanjePlacilaClick
        end
        object btnBrisanjePlacila: TSpeedButton
          Left = 340
          Top = 3
          Width = 75
          Height = 25
          Caption = 'Brisanje'
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            80000080000000808000800000008000800080800000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00393333339333
            339933FF33338F3333F83993888998888993388FFFF88FFFF883339900000000
            9933338888888888883333399FFFFFF998333338F33333338F33333099FFFF99
            08333338F3FF3FFF8F333330F990099F08333338F88388838F333330FF9F99FF
            08333FF8F3FFFF3F8FFF9990F009900F09938888F8888383888F3990FFF99FFF
            09993888F3FF3FFF88883330F090090003333338F883888883333330F99F0990
            33333338F3FF8F38F3333330990F0F9933333338F8838F88FF3333399FFF0039
            93333338FFFF88388FF33399000003339933338888888F3388FF399333399333
            3993388333388333388399333339333333998333333833333338}
          NumGlyphs = 2
          OnClick = btnBrisanjePlacilaClick
        end
        object Label9: TLabel
          Left = 16
          Top = 9
          Width = 75
          Height = 13
          Caption = 'P L A  I L A'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object grdPlacila: TDBGrid
        Left = 1
        Top = 32
        Width = 423
        Height = 86
        Align = alClient
        DataSource = dmPlacilaRez.dsPlacila
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        OnDblClick = grdPlacilaDblClick
        OnKeyDown = grdPlacilaKeyDown
        Columns = <
          item
            FieldName = 'Naziv_placila'
            Title.Caption = 'Vrsta plaila'
            Width = 93
          end
          item
            FieldName = 'Partner'
            Width = 188
          end
          item
            FieldName = 'DEVIZNI_ZNESEK'
            Title.Caption = 'Znesek'
            Width = 72
          end
          item
            FieldName = 'Valuta'
            Title.Caption = 'Val'
            Width = 28
          end
          item
            FieldName = 'DEVIZNI_NETO_ZNESEK'
            Title.Caption = 'Neto znesek'
          end
          item
            FieldName = 'DATUM_UPDATE'
            Title.Caption = 'Datum vpisa'
          end
          item
            FieldName = 'RACUN_ID'
            Title.Caption = 'Raun'
          end
          item
            FieldName = 'DATUM_PLAC'
            Title.Caption = 'Datum rauna'
          end>
      end
    end
    object pnlPopProv: TPanel
      Left = 394
      Top = 62
      Width = 425
      Height = 123
      TabOrder = 28
      OnEnter = pnlPopProvEnter
      object Panel7: TPanel
        Left = 1
        Top = 1
        Width = 423
        Height = 31
        Align = alTop
        Caption = 'Panel3'
        TabOrder = 0
        object btnDodajanjePopust: TSpeedButton
          Left = 188
          Top = 3
          Width = 75
          Height = 25
          Caption = 'Novo'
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
          OnClick = btnDodajanjePopustClick
        end
        object btnSpreminjanjePopust: TSpeedButton
          Left = 264
          Top = 3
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
          OnClick = btnSpreminjanjePopustClick
        end
        object btnBrisanjePopust: TSpeedButton
          Left = 340
          Top = 3
          Width = 75
          Height = 25
          Caption = 'Brisanje'
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            80000080000000808000800000008000800080800000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00393333339333
            339933FF33338F3333F83993888998888993388FFFF88FFFF883339900000000
            9933338888888888883333399FFFFFF998333338F33333338F33333099FFFF99
            08333338F3FF3FFF8F333330F990099F08333338F88388838F333330FF9F99FF
            08333FF8F3FFFF3F8FFF9990F009900F09938888F8888383888F3990FFF99FFF
            09993888F3FF3FFF88883330F090090003333338F883888883333330F99F0990
            33333338F3FF8F38F3333330990F0F9933333338F8838F88FF3333399FFF0039
            93333338FFFF88388FF33399000003339933338888888F3388FF399333399333
            3993388333388333388399333339333333998333333833333338}
          NumGlyphs = 2
          OnClick = btnBrisanjePopustClick
        end
        object Label25: TLabel
          Left = 16
          Top = 9
          Width = 123
          Height = 13
          Caption = 'POPUST, PROVIZIJA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object grdPopust: TDBGrid
        Left = 1
        Top = 32
        Width = 423
        Height = 90
        Align = alClient
        DataSource = frmPogPopust.dsPopust
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        OnDblClick = grdPopustDblClick
        OnKeyDown = grdPopustKeyDown
        Columns = <
          item
            FieldName = 'POPUST_ID'
            Title.Caption = 'Popust'
            Width = 46
          end
          item
            FieldName = 'NazivPopusta'
            Title.Caption = 'Naziv popusta'
            Width = 169
          end
          item
            FieldName = 'ODSTOTEK'
            Title.Caption = 'Procent'
          end
          item
            FieldName = 'ZNESEK'
            Title.Caption = 'Zneskovno'
            Width = 72
          end
          item
            FieldName = 'Valuta'
            Title.Caption = 'Val'
            Width = 28
          end>
      end
    end
    object edNazivProdajnik: TEdit
      Left = 494
      Top = 310
      Width = 215
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 32
      Text = 'edNazivProdajnik'
    end
    object edZnes_avans: TDBEdit
      Left = 442
      Top = 310
      Width = 90
      Height = 21
      DataField = 'ZNES_AVANS'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 34
    end
    object edProdajnik: TDBEdit
      Left = 418
      Top = 310
      Width = 72
      Height = 21
      DataField = 'NOSILEC_ID'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 31
      OnExit = edProdajnikExit
      OnKeyDown = edProdajnikKeyDown
    end
    object edSpol: TDBRadioGroup
      Left = 72
      Top = 232
      Width = 255
      Height = 33
      Columns = 3
      DataField = 'SPOL'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      Items.Strings = (
        'Moaki'
        '}enski'
        'Nepodan')
      TabOrder = 15
      Values.Strings = (
        'M'
        'Z'
        ' ')
    end
    object edDatum: TDBEdit
      Left = 72
      Top = 52
      Width = 64
      Height = 21
      AutoSelect = False
      DataField = 'DAT_REZERVACIJA'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 2
      OnExit = edDatumExit
    end
    object edPartner: TDBEdit
      Left = 72
      Top = 122
      Width = 64
      Height = 21
      DataField = 'PARTNER_ID'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 6
      OnExit = edPartnerExit
      OnKeyDown = edPartnerKeyDown
    end
    object edPogodba: TDBEdit
      Left = 72
      Top = 98
      Width = 64
      Height = 21
      DataField = 'POGODBA_ID'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 5
      OnEnter = edPogodbaEnter
      OnExit = edPogodbaExit
      OnKeyDown = edPogodbaKeyDown
    end
    object edOseba: TDBEdit
      Left = 72
      Top = 145
      Width = 253
      Height = 21
      CharCase = ecUpperCase
      DataField = 'NAZIV_OSEBA'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 8
      OnChange = edOsebaChange
      OnEnter = edOsebaEnter
      OnExit = edOsebaExit
      OnKeyDown = edOsebaKeyDown
    end
    object edNaslov: TDBEdit
      Left = 72
      Top = 169
      Width = 184
      Height = 21
      CharCase = ecUpperCase
      DataField = 'NAS_ULICA'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 10
    end
    object edPosta: TDBEdit
      Left = 140
      Top = 190
      Width = 185
      Height = 21
      CharCase = ecUpperCase
      DataField = 'NAS_POSTA'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 12
      OnKeyDown = edPostaIDKeyDown
    end
    object cbStatus: TComboBox
      Left = 72
      Top = 27
      Width = 181
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      Items.Strings = (
        'Nepotrjena'
        'Potrjena'
        'Pogodbena'
        'Informativna'
        'Ponudba'
        'Napotnica')
      TabOrder = 1
      OnChange = cbStatusChange
      OnExit = cbStatusExit
    end
    object edOpcija: TDBEdit
      Left = 72
      Top = 75
      Width = 64
      Height = 21
      AutoSelect = False
      DataField = 'DAT_OPCIJA'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 3
      OnChange = edOpcijaChange
      OnExit = edOpcijaExit
    end
    object edPostaID: TDBEdit
      Left = 72
      Top = 190
      Width = 64
      Height = 21
      CharCase = ecUpperCase
      DataField = 'POSTA_ID'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 11
      OnKeyDown = edPostaIDKeyDown
    end
    object cbObrat: TComboBox
      Left = 72
      Top = 4
      Width = 181
      Height = 21
      ItemHeight = 13
      TabOrder = 0
      Text = 'cbObrat'
      OnChange = cbObratChange
    end
    object edNazivPartnerja: TEdit
      Left = 140
      Top = 122
      Width = 185
      Height = 21
      Enabled = False
      TabOrder = 7
      Text = 'edNazivPartnerja'
    end
    object dbTel: TDBEdit
      Left = 72
      Top = 268
      Width = 102
      Height = 21
      DataField = 'TEL'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 16
    end
    object DBEdit1: TDBEdit
      Left = 223
      Top = 268
      Width = 102
      Height = 21
      DataField = 'FAX'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 17
    end
    object DBEdit3: TDBEdit
      Left = 72
      Top = 289
      Width = 152
      Height = 21
      DataField = 'EMAIL'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 18
    end
    object edSteviloDni: TDBEdit
      Left = 258
      Top = 98
      Width = 66
      Height = 21
      DataField = 'STEVILO_DNI'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 4
    end
    object edDrzava: TDBEdit
      Left = 72
      Top = 211
      Width = 64
      Height = 21
      DataField = 'DRZAVA_ID'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 13
      OnExit = edDrzavaExit
      OnKeyDown = edDrzavaKeyDown
    end
    object edNazivDrzava: TEdit
      Left = 140
      Top = 211
      Width = 185
      Height = 21
      Enabled = False
      TabOrder = 14
      Text = 'edNazivDrzava'
    end
    object DBEdit4: TDBEdit
      Left = 223
      Top = 310
      Width = 102
      Height = 21
      DataField = 'DOKUMENT'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 20
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 72
      Top = 310
      Width = 152
      Height = 21
      DataField = 'PLACILO_ID'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      KeyField = 'TIP_PLACILO_ID'
      ListField = 'TIP_PLACILO'
      ListSource = dsDokument
      TabOrder = 19
    end
    object cbProcAvans: TwwDBComboBox
      Left = 446
      Top = 310
      Width = 61
      Height = 21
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
      TabOrder = 33
      UnboundDataType = wwDefault
    end
    object edPlacnik: TDBEdit
      Left = 72
      Top = 332
      Width = 64
      Height = 21
      DataField = 'NAR_PARTNER_ID'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 22
      OnExit = edPlacnikExit
      OnKeyDown = edPlacnikKeyDown
    end
    object edNazivPlacnika: TEdit
      Left = 140
      Top = 332
      Width = 185
      Height = 21
      Enabled = False
      TabOrder = 23
      Text = 'edNazivPlacnika'
    end
    object pnlBarva: TPanel
      Left = 394
      Top = 333
      Width = 189
      Height = 21
      Caption = 'B a r v a'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 35
      OnClick = pnlBarvaClick
    end
    object pnlOpomba: TPanel
      Left = 606
      Top = 180
      Width = 211
      Height = 113
      BevelInner = bvRaised
      BevelWidth = 2
      Caption = 'pnlOpomba'
      TabOrder = 21
      Visible = False
      object Memo1: TMemo
        Left = 4
        Top = 27
        Width = 203
        Height = 82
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
      object Panel8: TPanel
        Left = 4
        Top = 4
        Width = 203
        Height = 23
        Align = alTop
        Caption = 'Podatki'
        TabOrder = 1
      end
    end
    object Panel9: TPanel
      Left = 258
      Top = 4
      Width = 127
      Height = 90
      TabOrder = 36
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
    object grdSubGost: TwwDBGrid
      Left = 72
      Top = 166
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
      TabOrder = 9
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
    object edTujaSif: TDBEdit
      Left = 72
      Top = 354
      Width = 253
      Height = 21
      DataField = 'TUJA_SIFRA'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 24
    end
  end
  object pnlDokum: TPanel
    Left = 0
    Top = 377
    Width = 831
    Height = 75
    Align = alTop
    BevelOuter = bvLowered
    TabOrder = 1
    object Label38: TLabel
      Left = 8
      Top = 6
      Width = 49
      Height = 13
      Caption = 'Dokument'
    end
    object btn_W1: TSpeedButton
      Left = 608
      Top = 4
      Width = 22
      Height = 23
      Hint = 'Vsebina dokumenta'
      Glyph.Data = {
        26040000424D2604000000000000360000002800000012000000120000000100
        180000000000F003000000000000000000000000000000000000A46336BC8D6F
        B88667B78467B68467B48267B48267B4836AB3826AB27E66B17C64B07C65B17D
        66B17E67B17E67B3816AAB7359AD91840000BF9170FFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFF6EBE7F2E5DFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFAFFFFFFFF
        FCFBCF9B86AA8D800000BD8D69FFFFFFFFFFFFFEFEFDFCF8F7F5ECE8F4EAE5F7
        F0EDFEFEFDFFFFFFFDFBFBF1E4DFE0C3B5DCBAACF9F5F3FFFFFFB56B4AAA8F83
        0000BF8F6BFFFFFFFFFFFFFEFCFBFEFDFEFFFFFFFFFFFFFFFFFFFEFEFEF7F0EC
        F5ECE9F4EAE7FFFFFFFFFFFFEFE0D9FFFFFFE2C1B3B08A790000C0936FFFF2EA
        FFFFFFFFFFFFFDFBFAF3E4DDF3E4DDFEFCFCFFFFFFF9F2EFF3E5DEF7EEE9FEFE
        FEF4E9E4E4CBC0FFFFFFF7ECE6BDA1950000C29672FADECCFEFFFFFFFFFFDCB0
        97A229009F2500F1E3DCFFFFFFC37A599B2100A23100FFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFD1CDCB0000C49A74F8D6C0FAEDE5FFFFFFCA814EB34C06B04500DB
        AF92FFFFFFA83B02A93F0D9E2800FCFBF9FFFFFFFFFFFFFFFFFFFFFFFFF9FDFF
        0000C59A75F8D6C1F4D8C6FFFFFFC56F28BB5806B85305CB8551FFFFFFA83700
        AC450FA43200DDB4A2FFFFFFFEFEFEF1E7E0D6AB94BFA79A0000C69B73FCE5D6
        EEC3A7FAF3ECC66B14C86F1CBE5C01C6742EEED7C6AF4300AF4609A73A03C884
        67E6D1C2CB8D69C36736E2C4B7A687780000C79B73FDE9DDF5D6C4EBC49DC869
        00DC9E58D08330C7701CCC8140B34A00DAAC8DAC4207B45A2EEECEBED67D51D8
        8357E8D0C3A88A7A0000C89D72FDEADFF6DBCCE2A967CF6F00E9C18CE2AF74C6
        6802C4650DB64E00EDD5C4B65117A43400ECD3C7DA8A60DA8960E8D0C3A98A7B
        0000C89E72FEECE1F8E0D5DD9430D57900F1D5AAE8B17FCA6D00C6690BBE5F0E
        F5E3D6C1642DA43300DDB6A3E5AD90DD8F66E9D1C5AA8B7B0000CCA47BFFF3ED
        FBE7E1D88000DD8A08F7E7C8EBBC97D0780DC66704CD8442F1D7C7C06731A73B
        02BE714CF4D8C8E4A381E9D3C8AA8C7A0000D3AF89FDF8F4F5D7BDD47300DD8C
        0EF9EDDEF4D2C0CF7913C25B00D9A16EE1B192A73600A63800AC491BF5E4DCED
        BEA3EBD8CCAA8C7A0000D8BA98EEDED0FAE1C9EBB678EDBF8AF7E1D1F6D9C8E7
        B484E0A672EAC3A6EBC2AAD7966FD69673D49373EECDBAF0C4ACECD7CCAB8D7A
        0000FFFFFFCA9F70EEE2D5FFFAF9FCEAE1F9DECAF8DBC6F6DBCBF7D9C8F6D5C0
        F5D2BDF5D5C0F4D5BEF4D3BDF2CCB6F3CDB5EEDDD1AB8C790000FFFFFFFAF5F1
        D0AA81D9BB9CECDDCDEFDECFEEDCCDEDDCCCECDBCCECDBCCECDACBEBD9CBEBD9
        CAEAD8CAEAD7CAEBDACDDBBDAAB697820000FFFFFFFFFFFFFFFFFFEFE4D7E2CB
        B3DDC3A7DCC0A4DBBFA5DBBEA4DABEA4D9BDA3D9BCA3D8BBA3D7BAA3D6B9A3D6
        B7A2D4B49FF4ECE70000}
      ParentShowHint = False
      ShowHint = True
      OnClick = btn_W1Click
    end
    object btnBrowse1: TSpeedButton
      Left = 585
      Top = 4
      Width = 22
      Height = 22
      Hint = 'Poiai dokument'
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
      OnClick = btnBrowse1Clic
    end
    object btnBrowse2: TSpeedButton
      Left = 585
      Top = 26
      Width = 22
      Height = 22
      Hint = 'Poiai dokument'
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
      OnClick = btnBrowse2Click
    end
    object btnBrowse3: TSpeedButton
      Left = 585
      Top = 48
      Width = 22
      Height = 22
      Hint = 'Poiai dokument'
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
      OnClick = btnBrowse3Click
    end
    object btn_W2: TSpeedButton
      Left = 608
      Top = 26
      Width = 22
      Height = 23
      Hint = 'Vsebina dokumenta'
      Glyph.Data = {
        26040000424D2604000000000000360000002800000012000000120000000100
        180000000000F003000000000000000000000000000000000000A46336BC8D6F
        B88667B78467B68467B48267B48267B4836AB3826AB27E66B17C64B07C65B17D
        66B17E67B17E67B3816AAB7359AD91840000BF9170FFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFF6EBE7F2E5DFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFAFFFFFFFF
        FCFBCF9B86AA8D800000BD8D69FFFFFFFFFFFFFEFEFDFCF8F7F5ECE8F4EAE5F7
        F0EDFEFEFDFFFFFFFDFBFBF1E4DFE0C3B5DCBAACF9F5F3FFFFFFB56B4AAA8F83
        0000BF8F6BFFFFFFFFFFFFFEFCFBFEFDFEFFFFFFFFFFFFFFFFFFFEFEFEF7F0EC
        F5ECE9F4EAE7FFFFFFFFFFFFEFE0D9FFFFFFE2C1B3B08A790000C0936FFFF2EA
        FFFFFFFFFFFFFDFBFAF3E4DDF3E4DDFEFCFCFFFFFFF9F2EFF3E5DEF7EEE9FEFE
        FEF4E9E4E4CBC0FFFFFFF7ECE6BDA1950000C29672FADECCFEFFFFFFFFFFDCB0
        97A229009F2500F1E3DCFFFFFFC37A599B2100A23100FFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFD1CDCB0000C49A74F8D6C0FAEDE5FFFFFFCA814EB34C06B04500DB
        AF92FFFFFFA83B02A93F0D9E2800FCFBF9FFFFFFFFFFFFFFFFFFFFFFFFF9FDFF
        0000C59A75F8D6C1F4D8C6FFFFFFC56F28BB5806B85305CB8551FFFFFFA83700
        AC450FA43200DDB4A2FFFFFFFEFEFEF1E7E0D6AB94BFA79A0000C69B73FCE5D6
        EEC3A7FAF3ECC66B14C86F1CBE5C01C6742EEED7C6AF4300AF4609A73A03C884
        67E6D1C2CB8D69C36736E2C4B7A687780000C79B73FDE9DDF5D6C4EBC49DC869
        00DC9E58D08330C7701CCC8140B34A00DAAC8DAC4207B45A2EEECEBED67D51D8
        8357E8D0C3A88A7A0000C89D72FDEADFF6DBCCE2A967CF6F00E9C18CE2AF74C6
        6802C4650DB64E00EDD5C4B65117A43400ECD3C7DA8A60DA8960E8D0C3A98A7B
        0000C89E72FEECE1F8E0D5DD9430D57900F1D5AAE8B17FCA6D00C6690BBE5F0E
        F5E3D6C1642DA43300DDB6A3E5AD90DD8F66E9D1C5AA8B7B0000CCA47BFFF3ED
        FBE7E1D88000DD8A08F7E7C8EBBC97D0780DC66704CD8442F1D7C7C06731A73B
        02BE714CF4D8C8E4A381E9D3C8AA8C7A0000D3AF89FDF8F4F5D7BDD47300DD8C
        0EF9EDDEF4D2C0CF7913C25B00D9A16EE1B192A73600A63800AC491BF5E4DCED
        BEA3EBD8CCAA8C7A0000D8BA98EEDED0FAE1C9EBB678EDBF8AF7E1D1F6D9C8E7
        B484E0A672EAC3A6EBC2AAD7966FD69673D49373EECDBAF0C4ACECD7CCAB8D7A
        0000FFFFFFCA9F70EEE2D5FFFAF9FCEAE1F9DECAF8DBC6F6DBCBF7D9C8F6D5C0
        F5D2BDF5D5C0F4D5BEF4D3BDF2CCB6F3CDB5EEDDD1AB8C790000FFFFFFFAF5F1
        D0AA81D9BB9CECDDCDEFDECFEEDCCDEDDCCCECDBCCECDBCCECDACBEBD9CBEBD9
        CAEAD8CAEAD7CAEBDACDDBBDAAB697820000FFFFFFFFFFFFFFFFFFEFE4D7E2CB
        B3DDC3A7DCC0A4DBBFA5DBBEA4DABEA4D9BDA3D9BCA3D8BBA3D7BAA3D6B9A3D6
        B7A2D4B49FF4ECE70000}
      ParentShowHint = False
      ShowHint = True
      OnClick = btn_W2Click
    end
    object btn_W3: TSpeedButton
      Left = 608
      Top = 48
      Width = 22
      Height = 23
      Hint = 'Vsebina dokumenta'
      Glyph.Data = {
        26040000424D2604000000000000360000002800000012000000120000000100
        180000000000F003000000000000000000000000000000000000A46336BC8D6F
        B88667B78467B68467B48267B48267B4836AB3826AB27E66B17C64B07C65B17D
        66B17E67B17E67B3816AAB7359AD91840000BF9170FFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFF6EBE7F2E5DFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFAFFFFFFFF
        FCFBCF9B86AA8D800000BD8D69FFFFFFFFFFFFFEFEFDFCF8F7F5ECE8F4EAE5F7
        F0EDFEFEFDFFFFFFFDFBFBF1E4DFE0C3B5DCBAACF9F5F3FFFFFFB56B4AAA8F83
        0000BF8F6BFFFFFFFFFFFFFEFCFBFEFDFEFFFFFFFFFFFFFFFFFFFEFEFEF7F0EC
        F5ECE9F4EAE7FFFFFFFFFFFFEFE0D9FFFFFFE2C1B3B08A790000C0936FFFF2EA
        FFFFFFFFFFFFFDFBFAF3E4DDF3E4DDFEFCFCFFFFFFF9F2EFF3E5DEF7EEE9FEFE
        FEF4E9E4E4CBC0FFFFFFF7ECE6BDA1950000C29672FADECCFEFFFFFFFFFFDCB0
        97A229009F2500F1E3DCFFFFFFC37A599B2100A23100FFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFD1CDCB0000C49A74F8D6C0FAEDE5FFFFFFCA814EB34C06B04500DB
        AF92FFFFFFA83B02A93F0D9E2800FCFBF9FFFFFFFFFFFFFFFFFFFFFFFFF9FDFF
        0000C59A75F8D6C1F4D8C6FFFFFFC56F28BB5806B85305CB8551FFFFFFA83700
        AC450FA43200DDB4A2FFFFFFFEFEFEF1E7E0D6AB94BFA79A0000C69B73FCE5D6
        EEC3A7FAF3ECC66B14C86F1CBE5C01C6742EEED7C6AF4300AF4609A73A03C884
        67E6D1C2CB8D69C36736E2C4B7A687780000C79B73FDE9DDF5D6C4EBC49DC869
        00DC9E58D08330C7701CCC8140B34A00DAAC8DAC4207B45A2EEECEBED67D51D8
        8357E8D0C3A88A7A0000C89D72FDEADFF6DBCCE2A967CF6F00E9C18CE2AF74C6
        6802C4650DB64E00EDD5C4B65117A43400ECD3C7DA8A60DA8960E8D0C3A98A7B
        0000C89E72FEECE1F8E0D5DD9430D57900F1D5AAE8B17FCA6D00C6690BBE5F0E
        F5E3D6C1642DA43300DDB6A3E5AD90DD8F66E9D1C5AA8B7B0000CCA47BFFF3ED
        FBE7E1D88000DD8A08F7E7C8EBBC97D0780DC66704CD8442F1D7C7C06731A73B
        02BE714CF4D8C8E4A381E9D3C8AA8C7A0000D3AF89FDF8F4F5D7BDD47300DD8C
        0EF9EDDEF4D2C0CF7913C25B00D9A16EE1B192A73600A63800AC491BF5E4DCED
        BEA3EBD8CCAA8C7A0000D8BA98EEDED0FAE1C9EBB678EDBF8AF7E1D1F6D9C8E7
        B484E0A672EAC3A6EBC2AAD7966FD69673D49373EECDBAF0C4ACECD7CCAB8D7A
        0000FFFFFFCA9F70EEE2D5FFFAF9FCEAE1F9DECAF8DBC6F6DBCBF7D9C8F6D5C0
        F5D2BDF5D5C0F4D5BEF4D3BDF2CCB6F3CDB5EEDDD1AB8C790000FFFFFFFAF5F1
        D0AA81D9BB9CECDDCDEFDECFEEDCCDEDDCCCECDBCCECDBCCECDACBEBD9CBEBD9
        CAEAD8CAEAD7CAEBDACDDBBDAAB697820000FFFFFFFFFFFFFFFFFFEFE4D7E2CB
        B3DDC3A7DCC0A4DBBFA5DBBEA4DABEA4D9BDA3D9BCA3D8BBA3D7BAA3D6B9A3D6
        B7A2D4B49FF4ECE70000}
      ParentShowHint = False
      ShowHint = True
      OnClick = btn_W3Click
    end
    object edDok_1: TDBEdit
      Left = 71
      Top = 4
      Width = 511
      Height = 21
      DataField = 'POT_DOKUMENT_1'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 0
    end
    object edDok_2: TDBEdit
      Left = 71
      Top = 26
      Width = 511
      Height = 21
      DataField = 'POT_DOKUMENT_2'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 1
    end
    object edDok_3: TDBEdit
      Left = 71
      Top = 48
      Width = 511
      Height = 21
      DataField = 'POT_DOKUMENT_3'
      DataSource = dmGlaveRezervacij.dsGlaveRezervacij
      TabOrder = 2
    end
  end
  object sqlDokument: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select 0 as TIP_PLACILO_ID,'#39'----------'#39' as TIP_PLACILO from dual'
      'union'
      'select TIP_PLACILO_ID,TIP_PLACILO from PLACILO'
      'where ZAVEZANEC=1')
    Left = 656
    Top = 12
    object sqlDokumentTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'

    end
    object sqlDokumentTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'

    end
  end
  object dsDokument: TDataSource
    DataSet = sqlDokument
    Left = 688
    Top = 14
  end
  object popWord: TPopupMenu
    Left = 392
    Top = 8
    object miObvestilo: TMenuItem
      Caption = 'Obvestilo'
      Hint = 'Izpis obvestila o rezervaciji'
      OnClick = miObvestiloClick
    end
    object Obvestilorezervacija1: TMenuItem
      Caption = 'Obvestilo - rezervacija'
      OnClick = Obvestilorezervacija1Click
    end
    object Obvestilodoloilo1: TMenuItem
      Caption = 'Obvestilo - doloilo'
      OnClick = Obvestilodoloilo1Click
    end
    object Obvestilovsadoloilo1: TMenuItem
      Caption = 'Obvestilo - vsa doloila'
      OnClick = Obvestilovsadoloilo1Click
    end
    object Ponudba1: TMenuItem
      Caption = 'Ponudba'
      OnClick = Ponudba1Click
    end
    object Potrdilo1: TMenuItem
      Caption = 'Potrdilo'
      Hint = 'Izpis potrdila - blagajniaki prejemek'
      OnClick = Potrdilo1Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object Polonica1: TMenuItem
      Caption = 'Polo~nica - potrditev'
      OnClick = Polonica1Click
    end
    object Polonicaakajoi1: TMenuItem
      Caption = 'Polo~nica - akajoi'
      OnClick = Polonicaakajoi1Click
    end
  end
  object clr: TColorDialog
    Ctl3D = True
    Left = 748
    Top = 312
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
    Left = 610
    Top = 58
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
    Left = 688
    Top = 56
  end
end
