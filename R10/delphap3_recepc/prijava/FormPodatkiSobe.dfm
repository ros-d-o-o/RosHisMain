object frmPodatkiSobe: TfrmPodatkiSobe
  Left = 29
  Top = 21
  Width = 792
  Height = 594
  Caption = 'frmPodatkiSobe'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 784
    Height = 28
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 4
      Top = 8
      Width = 32
      Height = 13
      Caption = 'SOBA:'
    end
    object lblSoba: TLabel
      Left = 44
      Top = 6
      Width = 55
      Height = 16
      Caption = 'lblSoba'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 131
      Top = 8
      Width = 62
      Height = 13
      Caption = 'IME GOSTA:'
    end
    object lblStatus: TLabel
      Left = 416
      Top = 6
      Width = 93
      Height = 13
      Caption = 'Status - opomba'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object podatki1: TEdit
      Left = 194
      Top = 3
      Width = 215
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'PODATKI1'
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 28
    Width = 784
    Height = 97
    Align = alTop
    TabOrder = 1
    object grdGosti: TwwDBGrid
      Left = 1
      Top = 1
      Width = 682
      Height = 95
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      Align = alClient
      DataSource = dsGosti
      TabOrder = 0
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      TitleLines = 1
      TitleButtons = False
      IndicatorColor = icBlack
    end
    object Panel2: TPanel
      Left = 683
      Top = 1
      Width = 100
      Height = 95
      Align = alRight
      TabOrder = 1
      object btnNoviGost: TSpeedButton
        Left = 4
        Top = 29
        Width = 92
        Height = 25
        Caption = 'Novi gost'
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
      end
      object btnPodatGosta: TSpeedButton
        Left = 4
        Top = 57
        Width = 92
        Height = 25
        Caption = 'Podatki gosta'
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
      end
      object Label2: TLabel
        Left = 4
        Top = 8
        Width = 37
        Height = 13
        Caption = 'Gostov:'
      end
      object SumSob: TLabel
        Left = 50
        Top = 8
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
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 125
    Width = 784
    Height = 164
    Align = alTop
    Enabled = False
    TabOrder = 2
    object Label8: TLabel
      Left = 16
      Top = 8
      Width = 92
      Height = 16
      Caption = 'Rezervacije :'
      FocusControl = REZERVACIJA_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 212
      Top = 8
      Width = 67
      Height = 16
      Caption = 'Doloilo :'
      FocusControl = POSTAVKA_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 16
      Top = 29
      Width = 65
      Height = 16
      Caption = 'Skupina :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 16
      Top = 50
      Width = 75
      Height = 16
      Caption = 'Tip gosta :'
      FocusControl = TIP_GOST_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label31: TLabel
      Left = 16
      Top = 71
      Width = 103
      Height = 16
      Caption = 'Tip programa :'
      FocusControl = TIP_PROGRAM_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object prihodOd: TLabel
      Left = 16
      Top = 92
      Width = 54
      Height = 16
      Caption = 'Prihod :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label19: TLabel
      Left = 508
      Top = 92
      Width = 55
      Height = 16
      Caption = 'Odhod :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label23: TLabel
      Left = 16
      Top = 118
      Width = 94
      Height = 16
      Caption = 'Tip prostora :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label24: TLabel
      Left = 16
      Top = 139
      Width = 59
      Height = 16
      Caption = 'Prostor :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label20: TLabel
      Left = 210
      Top = 139
      Width = 62
      Height = 16
      Caption = 'Zaseda :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 354
      Top = 92
      Width = 74
      Height = 16
      Caption = '`tevilo dni'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object REZERVACIJA_ID: TDBEdit
      Left = 124
      Top = 6
      Width = 74
      Height = 24
      DataField = 'REZERVACIJA_ID'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object POSTAVKA_ID: TDBEdit
      Left = 284
      Top = 6
      Width = 74
      Height = 24
      DataField = 'POSTAVKA_ID'
      DataSource = dmPrijave.dsPrijave
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object SKUPINA_ID: TDBEdit
      Left = 124
      Top = 27
      Width = 74
      Height = 24
      DataField = 'SKUPINA_ID'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object skupina: TEdit
      Left = 210
      Top = 27
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      Text = 'skupina'
    end
    object TIP_GOST_ID: TDBEdit
      Left = 124
      Top = 48
      Width = 74
      Height = 24
      DataField = 'TIP_GOST_ID'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object tip_gosta: TEdit
      Left = 210
      Top = 48
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      Text = 'tip_gosta'
    end
    object TIP_PROGRAM_ID: TDBEdit
      Left = 124
      Top = 69
      Width = 74
      Height = 24
      DataField = 'TIP_PROGRAM_ID'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
    object tip_program: TEdit
      Left = 210
      Top = 69
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
      Text = 'tip_program'
    end
    object DAT_PRI: TDBEdit
      Left = 124
      Top = 90
      Width = 74
      Height = 24
      AutoSelect = False
      DataField = 'DAT_PRI'
      DataSource = dmPrijave.dsPrijave
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
    object DAT_ODH: TDBEdit
      Left = 572
      Top = 90
      Width = 74
      Height = 24
      AutoSelect = False
      DataField = 'DAT_ODH'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
    end
    object TIP_OBROK_P: TwwDBComboBox
      Left = 210
      Top = 90
      Width = 120
      Height = 24
      ShowButton = True
      Style = csDropDownList
      MapList = True
      AllowClearKey = False
      DataField = 'TIP_OBROK_P'
      DataSource = dmPrijave.dsPrijave
      DropDownCount = 4
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemHeight = 0
      Items.Strings = (
        'Noitev'#9'N'
        'Zajtrk'#9'Z'
        'Kosilo'#9'K'
        'Veerja'#9'V')
      ParentFont = False
      Sorted = False
      TabOrder = 10
      UnboundDataType = wwDefault
    end
    object TIP_OBROK_O: TwwDBComboBox
      Left = 654
      Top = 90
      Width = 120
      Height = 24
      ShowButton = True
      Style = csDropDownList
      MapList = True
      AllowClearKey = False
      DataField = 'TIP_OBROK_O'
      DataSource = dmPrijave.dsPrijave
      DropDownCount = 4
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemHeight = 0
      Items.Strings = (
        'Noitev'#9'N'
        'Zajtrk'#9'Z'
        'Kosilo'#9'K'
        'Veerja'#9'V')
      ParentFont = False
      Sorted = False
      TabOrder = 11
      UnboundDataType = wwDefault
    end
    object TIP_PROSTOR_ID: TEdit
      Left = 124
      Top = 116
      Width = 74
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 12
      Text = 'TIP_PROSTOR_ID'
    end
    object TIPPROSTORA: TEdit
      Left = 210
      Top = 116
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 13
      Text = 'TIPPROSTORA'
    end
    object PROSTOR_ID: TEdit
      Left = 124
      Top = 137
      Width = 74
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 14
      Text = 'PROSTOR_ID'
    end
    object ALI_ZASEDA_LEZ: TwwDBComboBox
      Left = 284
      Top = 137
      Width = 120
      Height = 24
      ShowButton = True
      Style = csDropDownList
      MapList = True
      AllowClearKey = False
      DataField = 'ALI_ZASEDA_LEZ'
      DataSource = dmPrijave.dsPrijave
      DropDownCount = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemHeight = 0
      Items.Strings = (
        'Sobo'#9'N'
        'Le~iae'#9'D')
      ParentFont = False
      Sorted = False
      TabOrder = 15
      UnboundDataType = wwDefault
    end
    object edDni: TEdit
      Left = 432
      Top = 90
      Width = 41
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 16
      Text = 'edDni'
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 548
    Width = 784
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object Panel3: TPanel
    Left = 0
    Top = 520
    Width = 784
    Height = 28
    Align = alBottom
    TabOrder = 4
  end
  object Panel4: TPanel
    Left = 0
    Top = 289
    Width = 784
    Height = 28
    Align = alTop
    TabOrder = 5
    object Panel8: TPanel
      Left = 1
      Top = 1
      Width = 252
      Height = 26
      Align = alLeft
      TabOrder = 0
      object Label3: TLabel
        Left = 5
        Top = 7
        Width = 71
        Height = 13
        Caption = 'Prika~i storitve:'
      end
      object cbHotel: TCheckBox
        Left = 83
        Top = 5
        Width = 81
        Height = 17
        Caption = 'HOTELSKE'
        State = cbChecked
        TabOrder = 0
      end
      object cbDodatne: TCheckBox
        Left = 167
        Top = 5
        Width = 81
        Height = 17
        Caption = 'DODATNE'
        State = cbChecked
        TabOrder = 1
      end
    end
    object Panel9: TPanel
      Left = 253
      Top = 1
      Width = 530
      Height = 26
      Align = alClient
      TabOrder = 1
    end
  end
  object Panel6: TPanel
    Left = 0
    Top = 317
    Width = 784
    Height = 108
    Align = alClient
    TabOrder = 6
    object grdStoritve: TwwDBGrid
      Left = 1
      Top = 1
      Width = 682
      Height = 106
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      Align = alClient
      DataSource = dsGosti
      TabOrder = 0
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      TitleLines = 1
      TitleButtons = False
      IndicatorColor = icBlack
    end
    object Panel7: TPanel
      Left = 683
      Top = 1
      Width = 100
      Height = 106
      Align = alRight
      TabOrder = 1
      object btnNovaStor: TSpeedButton
        Left = 4
        Top = 21
        Width = 92
        Height = 25
        Caption = 'Nova storitev'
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
      end
      object btnSpremStor: TSpeedButton
        Left = 4
        Top = 49
        Width = 92
        Height = 25
        Caption = 'Spreminjanje'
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
      end
      object btnBrisanjeStor: TSpeedButton
        Left = 4
        Top = 77
        Width = 92
        Height = 25
        Caption = 'Brisanje stor.'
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
      end
    end
  end
  object Panel10: TPanel
    Left = 0
    Top = 425
    Width = 784
    Height = 95
    Align = alBottom
    TabOrder = 7
    object Label28: TLabel
      Left = 4
      Top = 11
      Width = 48
      Height = 16
      Caption = 'Popust :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label21: TLabel
      Left = 316
      Top = 9
      Width = 12
      Height = 16
      Caption = '%'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label18: TLabel
      Left = 578
      Top = 12
      Width = 40
      Height = 16
      Caption = 'Cenik :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label29: TLabel
      Left = 329
      Top = 12
      Width = 30
      Height = 16
      Caption = 'J.sk.:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label32: TLabel
      Left = 5
      Top = 34
      Width = 59
      Height = 16
      Caption = 'Opomba :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object POPUST_ID: TEdit
      Left = 52
      Top = 7
      Width = 49
      Height = 21
      TabOrder = 0
      Text = 'POPUST_ID'
    end
    object POPUST: TEdit
      Left = 102
      Top = 7
      Width = 159
      Height = 21
      Enabled = False
      TabOrder = 1
      Text = 'POPUST'
    end
    object POPUST_ODS: TEdit
      Left = 266
      Top = 7
      Width = 47
      Height = 21
      Enabled = False
      TabOrder = 2
      Text = 'POPUST_ODS'
    end
    object cmbFiksnaCena: TwwDBComboBox
      Left = 620
      Top = 8
      Width = 153
      Height = 21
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
      TabOrder = 3
      UnboundDataType = wwDefault
    end
    object JEZIKOVNA_SKUPINA: TEdit
      Left = 368
      Top = 8
      Width = 45
      Height = 21
      TabOrder = 4
      Text = 'JEZIKOVNA_SKUPINA'
    end
    object JEZIKOVNASKUPINA: TEdit
      Left = 422
      Top = 8
      Width = 119
      Height = 21
      Enabled = False
      TabOrder = 5
      Text = 'JEZIKOVNASKUPINA'
    end
    object DBEdit1: TDBEdit
      Left = 102
      Top = 34
      Width = 439
      Height = 21
      DataField = 'OPOMBA'
      DataSource = dmPrijave.dsPrijave
      TabOrder = 6
    end
  end
  object sqlGosti: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drzava, PARTNER.NAZIV ' +
        'Skupina,'
      '       TRUNC(PRIJAVA.DAT_PRI) Prihod, PRIJAVA.DAT_ODH Odhod,'
      
        '       GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '#39#39' '#39#39' || GOST.N' +
        'AS_KRAJ) Kraj,'
      
        '       SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39#39'DD.MM.YYYY'#39#39') || '#39#39' '#39#39 +
        ' || GOST.KRAJ_ROJSTVA),1,30) Rojen,'
      '       GOST.OPOMBA Opomba,'
      '       PRIJAVA.PRIJAVA_ID Prijava, GOST.GOST_ID Gost'
      'from PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA'
      'where PREMESTITEV.OBRAT_ID=:Obrat'
      
        '  AND PREMESTITEV.VRSTA_STORITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D' +
        #39
      '  AND PREMESTITEV.STATUS='#39'A'#39' AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      
        '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND GOST.GOST_ID' +
        '=PRIJAVA.GOST_ID'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)'
      '  AND PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+)'
      '  AND PREMESTITEV.VRSTA_STORITVE = 3'
      'ORDER BY PRIJAVA.PRIJAVA_ID')
    Params.Data = {01000200054F627261740000000004536F626100000000}
    ValidateWithMask = True
    Left = 388
    Top = 40
  end
  object dsGosti: TwwDataSource
    DataSet = sqlGosti
    Left = 468
    Top = 40
  end
end
