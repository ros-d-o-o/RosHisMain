object frmPodatkiSobe: TfrmPodatkiSobe
  Left = 7
  Top = 38
  Caption = 'frmPodatkiSobe'
  ClientHeight = 692
  ClientWidth = 1058
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  WindowState = wsMaximized
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1058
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
    object Label4: TLabel
      Left = 112
      Top = 8
      Width = 62
      Height = 13
      Caption = 'IME GOSTA:'
    end
    object DBText1: TDBText
      Left = 405
      Top = 6
      Width = 451
      Height = 13
      DataField = 'OPOMBAGOSTA'
      DataSource = dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBText2: TDBText
      Left = 44
      Top = 6
      Width = 55
      Height = 16
      DataField = 'SOBA'
      DataSource = dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBEdit4: TDBEdit
      Left = 179
      Top = 3
      Width = 215
      Height = 21
      TabStop = False
      DataField = 'IMEGOSTA'
      DataSource = dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object Panel14: TPanel
      Left = 657
      Top = 1
      Width = 400
      Height = 26
      Align = alRight
      TabOrder = 1
      object SpeedButton5: TSpeedButton
        Left = 303
        Top = 0
        Width = 95
        Height = 25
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
      object SpeedButton4: TSpeedButton
        Left = 212
        Top = 0
        Width = 90
        Height = 25
        Caption = 'PZ prijavnica'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          55555555FFFFFFFF5555555000000005555555577777777FF555550999999900
          55555575555555775F55509999999901055557F55555557F75F5001111111101
          105577FFFFFFFF7FF75F00000000000011057777777777775F755070FFFFFF0F
          01105777F555557F75F75500FFFFFF0FF0105577F555FF7F57575550FF700008
          8F0055575FF7777555775555000888888F005555777FFFFFFF77555550000000
          0F055555577777777F7F555550FFFFFF0F05555557F5FFF57F7F555550F000FF
          0005555557F777557775555550FFFFFF0555555557F555FF7F55555550FF7000
          05555555575FF777755555555500055555555555557775555555}
        NumGlyphs = 2
        OnClick = SpeedButton4Click
      end
      object Button1: TSpeedButton
        Left = 121
        Top = 0
        Width = 90
        Height = 25
        Caption = 'Prijavnica'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
          0003377777777777777308888888888888807F33333333333337088888888888
          88807FFFFFFFFFFFFFF7000000000000000077777777777777770F8F8F8F8F8F
          8F807F333333333333F708F8F8F8F8F8F9F07F333333333337370F8F8F8F8F8F
          8F807FFFFFFFFFFFFFF7000000000000000077777777777777773330FFFFFFFF
          03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
          03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
          33333337F3F37F3733333330F08F0F0333333337F7337F7333333330FFFF0033
          33333337FFFF7733333333300000033333333337777773333333}
        NumGlyphs = 2
        OnClick = Button1Click
      end
      object btnZamenjajGosat: TSpeedButton
        Left = 1
        Top = 0
        Width = 120
        Height = 25
        Caption = 'Zamenjava gosta'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333333333333333333FF3FFFF3FFF33FF003000030003
          300077377773777F377703330033370337037FFF77F3377FF77F700007333300
          0003777777333377777F303003333330370337F77F333337377F303073333333
          070337F77F333333777F3700733333333003377773333333377F330033333333
          30033377F3333333377F33073333333333033377333333333373333333333333
          33333333FF3333333FF3333973333333793333377FF3333377F3333999333339
          993333377733333777F33339933333339933333773FF333377F3333939733379
          39333337377FFF77373333333399999333333333337777733333}
        NumGlyphs = 2
        OnClick = btnZamenjajGosatClick
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 28
    Width = 1058
    Height = 121
    Align = alTop
    TabOrder = 1
    object grdGosti: TwwDBGrid
      Left = 1
      Top = 1
      Width = 956
      Height = 119
      Selected.Strings = (
        'IMEGOSTA'#9'30'#9'Ime gosta'
        'DRZAVA'#9'5'#9'Dr'#382'ava'
        'CRM'#9'10'#9'PZ'
        'STATUS'#9'8'#9'Status'
        'NASLOV'#9'28'#9'Naslov'
        'KRAJ'#9'28'#9'Kraj'#9'F'
        'ROJEN'#9'30'#9'Rojen'
        'OPOMBAGOSTA'#9'255'#9'Opomba'
        'PRIJAVA'#9'10'#9'Prijava'
        'GOST'#9'10'#9'Gost')
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      OnRowChanged = grdGostiRowChanged
      FixedCols = 0
      ShowHorzScrollBar = True
      Align = alClient
      BorderStyle = bsNone
      DataSource = dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
      ParentFont = False
      TabOrder = 0
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      TitleLines = 1
      TitleButtons = False
      OnCalcCellColors = grdGostiCalcCellColors
    end
    object Panel2: TPanel
      Left = 957
      Top = 1
      Width = 100
      Height = 119
      Align = alRight
      TabOrder = 1
      object btnPayTV: TSpeedButton
        Left = 4
        Top = 67
        Width = 92
        Height = 25
        Caption = 'Pay TV         '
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
          3333333333333333333333333333333333333FFFFFFFFFFFFFFF000000000000
          0000777777777777777707FFFFFFFFFFFF70773FF33333333F770F77FFFFFFFF
          77F07F773FF3333F77370FFF77FFFF77FFF07F33773FFF7733370FFFFF0000FF
          FFF07F333F77773FF3370FFF70EEEE07FFF07F3F773333773FF70F707FFFFFF7
          07F07F77333333337737007EEEEEEEEEE70077FFFFFFFFFFFF77077777777777
          77707777777777777777307EEEEEEEEEE7033773FF333333F77333707FFFFFF7
          0733333773FF33F773333333707EE707333333333773F7733333333333700733
          3333333333377333333333333333333333333333333333333333}
        NumGlyphs = 2
        ParentFont = False
        OnClick = btnPayTVClick
      end
      object btnPodatGosta: TSpeedButton
        Left = 4
        Top = 17
        Width = 92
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
      object Label2: TLabel
        Left = 4
        Top = 2
        Width = 37
        Height = 13
        Caption = 'Gostov:'
      end
      object SumSob: TLabel
        Left = 50
        Top = 2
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
      object btnVsebinaGosta: TSpeedButton
        Left = 4
        Top = 42
        Width = 92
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
      object btnCNS: TSpeedButton
        Left = 4
        Top = 92
        Width = 92
        Height = 25
        Caption = 'C N S           '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555000555
          55555555008880055555555088CCC880555555508C888C8055555508CCCCCCC8
          05555508CECCCCC805555508CEECCCC8055555508C444C805555555088FFF880
          5555555508FFF80555555555508F805555555555508F805555555555508F8055
          55555555508F8055555555550888880555555555500000555555}
        ParentFont = False
        OnClick = btnCNSClick
      end
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 149
    Width = 1058
    Height = 162
    Align = alTop
    Enabled = False
    TabOrder = 2
    object Label8: TLabel
      Left = 5
      Top = 5
      Width = 88
      Height = 16
      Caption = 'Rezervacije:'
      FocusControl = REZERVACIJA_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 178
      Top = 5
      Width = 63
      Height = 16
      Caption = 'Dolo'#269'ilo:'
      FocusControl = POSTAVKA_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 5
      Top = 26
      Width = 61
      Height = 16
      Caption = 'Skupina:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 5
      Top = 47
      Width = 71
      Height = 16
      Caption = 'Tip gosta:'
      FocusControl = TIP_GOST_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object prihodOd: TLabel
      Left = 5
      Top = 94
      Width = 50
      Height = 16
      Caption = 'Prihod:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 273
      Top = 94
      Width = 51
      Height = 16
      Caption = 'Odhod:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 5
      Top = 117
      Width = 56
      Height = 16
      Caption = 'Opomba:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label13: TLabel
      Left = 505
      Top = 5
      Width = 64
      Height = 16
      Caption = 'Dokument:'
      FocusControl = DBEdit5
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 505
      Top = 26
      Width = 41
      Height = 16
      Caption = 'Avans:'
      FocusControl = DBEdit6
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label20: TLabel
      Left = 505
      Top = 70
      Width = 50
      Height = 16
      Caption = 'Zaseda:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object DBText3: TDBText
      Left = 509
      Top = 49
      Width = 333
      Height = 17
      DataField = 'Veza'
      DataSource = dsGosti
    end
    object Label27: TLabel
      Left = 5
      Top = 70
      Width = 90
      Height = 16
      Caption = 'Tip program:'
      FocusControl = TIP_PROGRAM_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label36: TLabel
      Left = 5
      Top = 140
      Width = 58
      Height = 16
      Caption = 'Garancija'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object DBText4: TDBText
      Left = 286
      Top = 143
      Width = 367
      Height = 17
      DataField = 'NAZIV'
      DataSource = dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object REZERVACIJA_ID: TDBEdit
      Left = 98
      Top = 3
      Width = 74
      Height = 24
      TabStop = False
      DataField = 'REZERVACIJA_ID'
      DataSource = dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object POSTAVKA_ID: TDBEdit
      Left = 245
      Top = 3
      Width = 74
      Height = 24
      TabStop = False
      DataField = 'POSTAVKA_ID'
      DataSource = dsGosti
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
      Left = 98
      Top = 24
      Width = 74
      Height = 24
      TabStop = False
      DataField = 'SKUPINA_ID'
      DataSource = dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object TIP_GOST_ID: TDBEdit
      Left = 98
      Top = 45
      Width = 74
      Height = 24
      TabStop = False
      DataField = 'TIP_GOST_ID'
      DataSource = dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object DAT_PRI: TDBEdit
      Left = 98
      Top = 92
      Width = 74
      Height = 24
      TabStop = False
      AutoSelect = False
      DataField = 'PRIHOD'
      DataSource = dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object DAT_ODH: TDBEdit
      Left = 327
      Top = 92
      Width = 74
      Height = 24
      TabStop = False
      AutoSelect = False
      DataField = 'ODHOD'
      DataSource = dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object DBEdit1: TDBEdit
      Left = 176
      Top = 24
      Width = 319
      Height = 24
      TabStop = False
      DataField = 'SKUPINA'
      DataSource = dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
    end
    object DBEdit3: TDBEdit
      Left = 176
      Top = 45
      Width = 319
      Height = 24
      TabStop = False
      DataField = 'TIPGOSTA'
      DataSource = dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 10
    end
    object DBEdit5: TDBEdit
      Left = 572
      Top = 3
      Width = 270
      Height = 21
      TabStop = False
      DataField = 'Placilo'
      DataSource = dsGosti
      TabOrder = 12
    end
    object DBEdit6: TDBEdit
      Left = 572
      Top = 24
      Width = 270
      Height = 21
      DataField = 'Avans'
      DataSource = dsGosti
      TabOrder = 13
    end
    object ALI_ZASEDA_LEZ: TwwDBComboBox
      Left = 572
      Top = 67
      Width = 120
      Height = 24
      TabStop = False
      ShowButton = True
      Style = csDropDownList
      MapList = True
      AllowClearKey = False
      DataField = 'ALI_ZASEDA_LEZ'
      DataSource = dsGosti
      DropDownCount = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemHeight = 0
      Items.Strings = (
        'Sobo'#9'N'
        'Le'#382'i'#353#269'e'#9'D')
      ParentFont = False
      Sorted = False
      TabOrder = 14
      UnboundDataType = wwDefault
    end
    object TIP_PROGRAM_ID: TDBEdit
      Left = 98
      Top = 68
      Width = 74
      Height = 24
      TabStop = False
      DataField = 'TIP_PROGRAM_ID'
      DataSource = dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object DBEdit8: TDBEdit
      Left = 176
      Top = 68
      Width = 319
      Height = 24
      TabStop = False
      DataField = 'TIPPROGRAMA'
      DataSource = dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 11
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 97
      Top = 139
      Width = 180
      Height = 21
      DataField = 'PLACILO_ID'
      DataSource = dsGosti
      KeyField = 'TIP_PLACILO_ID'
      ListField = 'TIP_PLACILO'
      ListSource = dmPrijave.dsDokument
      TabOrder = 15
    end
    object pnlPZ: TPanel
      Left = 928
      Top = 0
      Width = 127
      Height = 89
      TabOrder = 16
      object lbl_R: TLabel
        Left = 4
        Top = 8
        Width = 48
        Height = 13
        Caption = 'PZ status:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object lbl_R_vr: TLabel
        Left = 4
        Top = 25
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
        Top = 48
        Width = 66
        Height = 13
        Caption = 'Stanje kapljic:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object lbl_K_vr: TLabel
        Left = 4
        Top = 65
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
    end
    object TIP_OBROK_O: TwwDBComboBox
      Left = 405
      Top = 92
      Width = 90
      Height = 24
      ShowButton = True
      Style = csDropDownList
      MapList = True
      AllowClearKey = False
      DataField = 'TIP_OBROK_O'
      DataSource = dsGosti
      DropDownCount = 4
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemHeight = 0
      Items.Strings = (
        'No'#269'itev'#9'N'
        'Zajtrk'#9'Z'
        'Kosilo'#9'K'
        'Ve'#269'erja'#9'V')
      ParentFont = False
      Sorted = False
      TabOrder = 8
      UnboundDataType = wwDefault
    end
    object TIP_OBROK_P: TwwDBComboBox
      Left = 176
      Top = 92
      Width = 90
      Height = 24
      ShowButton = True
      Style = csDropDownList
      MapList = True
      AllowClearKey = False
      DataField = 'TIP_OBROK_P'
      DataSource = dsGosti
      DropDownCount = 4
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemHeight = 0
      Items.Strings = (
        'No'#269'itev'#9'N'
        'Zajtrk'#9'Z'
        'Kosilo'#9'K'
        'Ve'#269'erja'#9'V')
      ParentFont = False
      Sorted = False
      TabOrder = 6
      UnboundDataType = wwDefault
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 673
    Width = 1058
    Height = 19
    Panels = <>
  end
  object Panel3: TPanel
    Left = 0
    Top = 644
    Width = 1058
    Height = 29
    Align = alBottom
    TabOrder = 4
    object Label25: TLabel
      Left = 6
      Top = 6
      Width = 62
      Height = 16
      Caption = 'Po gostu'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object BitBtn1: TBitBtn
      Left = 943
      Top = 2
      Width = 75
      Height = 25
      TabOrder = 6
      Kind = bkCancel
    end
    object btnOdjava: TBitBtn
      Left = 72
      Top = 2
      Width = 102
      Height = 25
      Hint = 'Odjava gostov iz sobe'
      Caption = 'Hotelski ra'#269'un'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = btnOdjavaClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033BBBBBBBBBB
        BB33337777777777777F33BB00BBBBBBBB33337F77333333F37F33BB0BBBBBB0
        BB33337F73F33337FF7F33BBB0BBBB000B33337F37FF3377737F33BBB00BB00B
        BB33337F377F3773337F33BBBB0B00BBBB33337F337F7733337F33BBBB000BBB
        BB33337F33777F33337F33EEEE000EEEEE33337F3F777FFF337F33EE0E80000E
        EE33337F73F77773337F33EEE0800EEEEE33337F37377F33337F33EEEE000EEE
        EE33337F33777F33337F33EEEEE00EEEEE33337F33377FF3337F33EEEEEE00EE
        EE33337F333377F3337F33EEEEEE00EEEE33337F33337733337F33EEEEEEEEEE
        EE33337FFFFFFFFFFF7F33EEEEEEEEEEEE333377777777777773}
      NumGlyphs = 2
    end
    object btnProsti: TBitBtn
      Left = 278
      Top = 2
      Width = 102
      Height = 25
      Hint = 'Prosti ra'#269'un po sobe (dodatne storitve)'
      Caption = 'Prosti ra'#269'un'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = btnProstiClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555775777777
        57705557757777775FF7555555555555000755555555555F777F555555555550
        87075555555555F7577F5555555555088805555555555F755F75555555555033
        805555555555F755F75555555555033B05555555555F755F75555555555033B0
        5555555555F755F75555555555033B05555555555F755F75555555555033B055
        55555555F755F75555555555033B05555555555F755F75555555555033B05555
        555555F75FF75555555555030B05555555555F7F7F75555555555000B0555555
        5555F777F7555555555501900555555555557777755555555555099055555555
        5555777755555555555550055555555555555775555555555555}
      NumGlyphs = 2
    end
    object btnPosamStor: TBitBtn
      Left = 381
      Top = 2
      Width = 102
      Height = 25
      Hint = 'Sestava ra'#269'una za posamezne dodatne storitve'
      Caption = 'Posamezne stor.'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = btnPosamStorClick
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
    end
    object btnOdjavaModul: TBitBtn
      Left = 570
      Top = 2
      Width = 96
      Height = 25
      Hint = 'Vhod v modul odjava gosta'
      Caption = 'Modul odjava'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = btnOdjavaModulClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00500000000055
        555557777777775F55550FFFFFFFFF0555557F5555555F7FFF5F0FEEEEEE0000
        05007F555555777775770FFFFFF0BFBFB00E7F5F5557FFF557770F0EEEE000FB
        FB0E7F75FF57775555770FF00F0FBFBFBF0E7F57757FFFF555770FE0B00000FB
        FB0E7F575777775555770FFF0FBFBFBFBF0E7F5575FFFFFFF5770FEEE0000000
        FB0E7F555777777755770FFFFF0B00BFB0007F55557577FFF7770FEEEEE0B000
        05557F555557577775550FFFFFFF0B0555557FF5F5F57575F55500F0F0F0F0B0
        555577F7F7F7F7F75F5550707070700B055557F7F7F7F7757FF5507070707050
        9055575757575757775505050505055505557575757575557555}
      NumGlyphs = 2
    end
    object btnDeljeni: TBitBtn
      Left = 175
      Top = 2
      Width = 102
      Height = 25
      Hint = 'Deljeni ra'#269'un in odjava gostov iz sobe'
      Caption = 'Deljeni ra'#269'un'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = btnDeljeniClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        0000377777777777777707FFFFFFFFFFFF70773FF33333333F770F77FFFFFFFF
        77F07F773FFFFFFF77F70FFF7700000000007F337777777777770FFFFF0BBBBB
        BBB07F333F7F3FF33FF70FFF700B00BB00B07F3F777F77F377370F707F0BB0B0
        0BB07F77337F37F77337007EEE0BB0B0BBB077FFFF7F37F7F3370777770EE000
        EEE07777777F3777F3F7307EEE0E0E00E0E03773FF7F7377F73733707F0EE000
        0EE03337737F377773373333700EEE00EEE03333377F3377FF373333330EEEE0
        0EE03333337F33377F373333330EEEE00EE03333337F333773373333330EEEEE
        EEE03333337FFFFFFFF733333300000000003333337777777777}
      NumGlyphs = 2
    end
    object Panel12: TPanel
      Left = 671
      Top = 0
      Width = 268
      Height = 29
      BevelOuter = bvLowered
      TabOrder = 7
      object btnTiskaj: TBitBtn
        Left = 5
        Top = 2
        Width = 75
        Height = 25
        Caption = 'Tiskaj'
        TabOrder = 0
        OnClick = btnTiskajClick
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
      object btnTiskajGosti: TBitBtn
        Left = 81
        Top = 2
        Width = 75
        Height = 25
        Caption = 'Gosti'
        TabOrder = 1
        OnClick = btnTiskajGostiClick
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
      object btnRacuniSobe: TBitBtn
        Left = 157
        Top = 2
        Width = 105
        Height = 25
        Caption = 'Pregled ra'#269'.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = btnRacuniSobeClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00303333333333
          333337F3333333333333303333333333333337F33FFFFF3FF3FF303300000300
          300337FF77777F77377330000BBB0333333337777F337F33333330330BB00333
          333337F373F773333333303330033333333337F3377333333333303333333333
          333337F33FFFFF3FF3FF303300000300300337FF77777F77377330000BBB0333
          333337777F337F33333330330BB00333333337F373F773333333303330033333
          333337F3377333333333303333333333333337FFFF3FF3FFF333000003003000
          333377777F77377733330BBB0333333333337F337F33333333330BB003333333
          333373F773333333333330033333333333333773333333333333}
        NumGlyphs = 2
      end
    end
    object btnInfo: TBitBtn
      Left = 484
      Top = 2
      Width = 85
      Height = 25
      Hint = 'Informativni ra'#269'un'
      Caption = 'Info ra'#269'un'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = btnInfoClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333CCCCC33
        33333FFFF77777FFFFFFCCCCCC808CCCCCC3777777F7F777777F008888070888
        8003777777777777777F0F0770F7F0770F0373F33337F333337370FFFFF7FFFF
        F07337F33337F33337F370FFFB99FBFFF07337F33377F33337F330FFBF99BFBF
        F033373F337733333733370BFBF7FBFB0733337F333FF3337F33370FBF98BFBF
        0733337F3377FF337F333B0BFB990BFB03333373FF777FFF73333FB000B99000
        B33333377737777733333BFBFBFB99FBF33333333FF377F333333FBF99BF99BF
        B333333377F377F3333333FB99FB99FB3333333377FF77333333333FB9999FB3
        333333333777733333333333FBFBFB3333333333333333333333}
      NumGlyphs = 2
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 311
    Width = 1058
    Height = 28
    Align = alTop
    TabOrder = 5
    object Panel8: TPanel
      Left = 1
      Top = 1
      Width = 528
      Height = 26
      Align = alLeft
      TabOrder = 0
      object Label3: TLabel
        Left = 5
        Top = 7
        Width = 71
        Height = 13
        Caption = 'Prika'#382'i storitve:'
      end
      object cbHotel: TCheckBox
        Left = 83
        Top = 5
        Width = 81
        Height = 17
        Caption = 'HOTELSKE'
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = cbHotelClick
      end
      object cbDodatne: TCheckBox
        Left = 163
        Top = 5
        Width = 81
        Height = 17
        Caption = 'DODATNE'
        Checked = True
        State = cbChecked
        TabOrder = 1
        OnClick = cbDodatneClick
      end
      object cbHotRac: TCheckBox
        Left = 323
        Top = 5
        Width = 100
        Height = 17
        Caption = 'HOTELSKI RA'#268'.'
        Checked = True
        State = cbChecked
        TabOrder = 2
        OnClick = cbHotRacClick
      end
      object cbProstRac: TCheckBox
        Left = 427
        Top = 5
        Width = 90
        Height = 17
        Caption = 'PROSTI RA'#268'.'
        Checked = True
        State = cbChecked
        TabOrder = 3
        OnClick = cbProstRacClick
      end
      object cbPaketne: TCheckBox
        Left = 237
        Top = 5
        Width = 81
        Height = 17
        Caption = 'PAKETNE'
        Checked = True
        State = cbChecked
        TabOrder = 4
        OnClick = cbPaketneClick
      end
    end
    object Panel9: TPanel
      Left = 529
      Top = 1
      Width = 528
      Height = 26
      Align = alClient
      TabOrder = 1
      object Label7: TLabel
        Left = 5
        Top = 7
        Width = 85
        Height = 13
        Caption = 'Prika'#382'i storitve za:'
      end
      object Label12: TLabel
        Left = 197
        Top = 7
        Width = 34
        Height = 13
        Caption = 'Prika'#382'i:'
      end
      object cbVsiGosti: TCheckBox
        Left = 99
        Top = 5
        Width = 81
        Height = 17
        Caption = 'VSE GOSTE'
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = cbVsiGostiClick
      end
      object cbImeGosta: TCheckBox
        Left = 239
        Top = 5
        Width = 81
        Height = 17
        Caption = 'IME GOSTA'
        TabOrder = 1
        OnClick = cbImeGostaClick
      end
    end
  end
  object Panel6: TPanel
    Left = 0
    Top = 339
    Width = 1058
    Height = 242
    Align = alClient
    TabOrder = 6
    object grdStoritve: TwwDBGrid
      Left = 1
      Top = 1
      Width = 956
      Height = 240
      DisableThemes = True
      Selected.Strings = (
        'STORITEV'#9'6'#9'Storitev'#9#9
        'NAZIV'#9'30'#9'Naziv'#9#9
        'DATUM'#9'9'#9'Datum'#9#9
        'DatumDo'#9'9'#9'Datum do'#9#9
        'Kolicina'#9'7'#9'Koli'#269'ina'#9#9
        'Cena'#9'10'#9'Cena'#9#9
        'Znesek'#9'11'#9'Znesek'#9#9
        'OZNAKA'#9'5'#9'Valuta'#9#9
        'OBRACUN'#9'14'#9'Na'#269'in obra'#269'una'#9#9
        'ImeGosta'#9'30'#9'Ime gosta'#9'F'#9
        'Oblika_stor'#9'10'#9'Oblika'#9#9
        'Aktivna'#9'5'#9'Aktivna'#9#9
        'VRSTA'#9'14'#9'Vrsta'#9#9
        'Cenik'#9'20'#9'Cenik'#9'F'#9
        'OBRAT'#9'25'#9'Obrat'#9'F'#9
        'GastRac'#9'10'#9'GastRac'#9#9
        'Placilo'#9'20'#9'Pla'#269'ano'#9#9
        'NAZIV_OSEBJE'#9'25'#9'Receptor'#9'F'#9
        'IZPIS_DANE'#9'10'#9'IZPIS_DANE'#9'F'#9)
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      OnRowChanged = grdStoritveRowChanged
      FixedCols = 0
      ShowHorzScrollBar = True
      Align = alClient
      BorderStyle = bsNone
      DataSource = dsDodstor
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
      ParentFont = False
      TabOrder = 0
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      TitleLines = 1
      TitleButtons = False
      OnCalcCellColors = grdStoritveCalcCellColors
      OnKeyDown = grdStoritveKeyDown
    end
    object Panel7: TPanel
      Left = 957
      Top = 1
      Width = 100
      Height = 240
      Align = alRight
      TabOrder = 1
      object btnNovaStor: TSpeedButton
        Left = 4
        Top = 36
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
        OnClick = btnNovaStorClick
      end
      object btnSpremStor: TSpeedButton
        Left = 4
        Top = 64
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
        OnClick = btnSpremStorClick
      end
      object btnBrisanjeStor: TSpeedButton
        Left = 4
        Top = 92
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
        OnClick = btnBrisanjeStorClick
      end
      object btnTelefon: TSpeedButton
        Left = 4
        Top = 120
        Width = 92
        Height = 25
        Caption = 'Telefon        '
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
          003333377777777777F3333091111111103333F7F3F3F3F3F7F3311098080808
          10333777F737373737F313309999999910337F373F3F3F3F3733133309808089
          03337FFF7F7373737FFF1000109999901000777777FFFFF77777701110000000
          111037F337777777F3373099901111109990373F373333373337330999999999
          99033373FFFFFFFFFF7333310000000001333337777777777733333333333333
          3333333333333333333333333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333333333333}
        NumGlyphs = 2
        OnClick = btnTelefonClick
      end
      object btnPrenos: TSpeedButton
        Left = 4
        Top = 148
        Width = 92
        Height = 25
        Caption = 'Prenos stor. '
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
          333333333333337FF3333333333333903333333333333377FF33333333333399
          03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
          99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
          99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
          03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
          33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
          33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
          3333777777333333333333333333333333333333333333333333}
        NumGlyphs = 2
        OnClick = btnPrenosClick
      end
      object SpeedButton1: TSpeedButton
        Left = 4
        Top = 8
        Width = 92
        Height = 25
        Caption = 'SPREMEMBE'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
          333333333333337FF3333333333333903333333333333377FF33333333333399
          03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
          99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
          99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
          03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
          33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
          33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
          3333777777333333333333333333333333333333333333333333}
        NumGlyphs = 2
        Visible = False
        OnClick = SpeedButton1Click
      end
      object SpeedButton2: TSpeedButton
        Left = 4
        Top = 185
        Width = 92
        Height = 25
        Hint = 'Storniranje operacije '#39'Odjava gosta in prenos stro'#353'kov'#39
        Caption = 'STORNO'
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
        ParentShowHint = False
        ShowHint = True
        OnClick = SpeedButton2Click
      end
    end
  end
  object Panel10: TPanel
    Left = 0
    Top = 581
    Width = 1058
    Height = 63
    Align = alBottom
    TabOrder = 7
    object Panel_H: TPanel
      Left = 1
      Top = 1
      Width = 400
      Height = 61
      TabOrder = 0
      object Label18: TLabel
        Left = 40
        Top = 30
        Width = 81
        Height = 13
        Caption = 'HOTELSKI RA'#268'.'
      end
      object Label15: TLabel
        Left = 127
        Top = 8
        Width = 47
        Height = 13
        Caption = 'Kori'#353#269'eno'
      end
      object Label16: TLabel
        Left = 207
        Top = 8
        Width = 39
        Height = 13
        Caption = 'Pla'#269'ano'
      end
      object Label17: TLabel
        Left = 286
        Top = 8
        Width = 22
        Height = 13
        Caption = 'Dolg'
      end
      object edKoristi_H: TEdit
        Left = 127
        Top = 24
        Width = 73
        Height = 24
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        Text = '0'
      end
      object edPlaca_H: TEdit
        Left = 207
        Top = 24
        Width = 73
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
        Text = '0'
      end
      object edDolg_H: TEdit
        Left = 286
        Top = 24
        Width = 73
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
        Text = '0'
      end
    end
    object Panel_P: TPanel
      Left = 401
      Top = 1
      Width = 400
      Height = 61
      TabOrder = 1
      object Label19: TLabel
        Left = 46
        Top = 30
        Width = 68
        Height = 13
        Caption = 'PROSTI RA'#268'.'
      end
      object Label21: TLabel
        Left = 121
        Top = 8
        Width = 47
        Height = 13
        Caption = 'Kori'#353#269'eno'
      end
      object Label22: TLabel
        Left = 201
        Top = 8
        Width = 39
        Height = 13
        Caption = 'Pla'#269'ano'
      end
      object Label23: TLabel
        Left = 280
        Top = 8
        Width = 22
        Height = 13
        Caption = 'Dolg'
      end
      object edKoristi_P: TEdit
        Left = 121
        Top = 24
        Width = 73
        Height = 24
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        Text = '0'
      end
      object edPlaca_P: TEdit
        Left = 201
        Top = 24
        Width = 73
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
        Text = '0'
      end
      object edDolg_P: TEdit
        Left = 280
        Top = 24
        Width = 73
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
        Text = '0'
      end
    end
  end
  object pnlBonus: TPanel
    Left = 500
    Top = 239
    Width = 344
    Height = 28
    TabOrder = 8
    object Label24: TLabel
      Left = 4
      Top = 6
      Width = 64
      Height = 16
      Caption = 'Posrednik:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object edPosrednik: TEdit
      Left = 72
      Top = 2
      Width = 270
      Height = 24
      Hint = 'Izbira posrednika:  ( F2 - seznam gostov;   F4 - podatki gosta )'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ReadOnly = True
      ShowHint = True
      TabOrder = 0
      OnKeyDown = edPosrednikKeyDown
    end
  end
  object pnlDokument: TPanel
    Left = 500
    Top = 149
    Width = 344
    Height = 25
    Caption = 'pnlDokument'
    TabOrder = 9
    object Label26: TLabel
      Left = 4
      Top = 6
      Width = 64
      Height = 16
      Caption = 'Dokument:'
      FocusControl = DBEdit5
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object edDokument: TEdit
      Left = 72
      Top = 2
      Width = 270
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ReadOnly = True
      ShowHint = True
      TabOrder = 0
      OnKeyDown = edDokumentKeyDown
    end
  end
  object Panel11: TPanel
    Left = 97
    Top = 265
    Width = 846
    Height = 24
    Caption = 'Panel11'
    TabOrder = 10
    object SpeedButton3: TSpeedButton
      Left = 821
      Top = 1
      Width = 24
      Height = 22
      Hint = 'Opomba iz rezervacije in pogodbe'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333FF3333333333333C0C333333333333F777F3333333333CC0F0C3
        333333333777377F33333333C30F0F0C333333337F737377F333333C00FFF0F0
        C33333F7773337377F333CC0FFFFFF0F0C3337773F33337377F3C30F0FFFFFF0
        F0C37F7373F33337377F00FFF0FFFFFF0F0C7733373F333373770FFFFF0FFFFF
        F0F073F33373F333373730FFFFF0FFFFFF03373F33373F333F73330FFFFF0FFF
        00333373F33373FF77333330FFFFF000333333373F333777333333330FFF0333
        3333333373FF7333333333333000333333333333377733333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = SpeedButton3Click
    end
    object edOpomba: TEdit
      Left = 2
      Top = 1
      Width = 817
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 255
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnExit = edOpombaExit
    end
  end
  object pnlOpomba: TPanel
    Left = 690
    Top = 294
    Width = 213
    Height = 113
    BevelInner = bvRaised
    BevelWidth = 2
    Caption = 'pnlOpomba'
    TabOrder = 11
    Visible = False
    object Memo1: TMemo
      Left = 4
      Top = 27
      Width = 205
      Height = 82
      Align = alClient
      Lines.Strings = (
        'Memo1')
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 0
      OnEnter = Memo1Enter
      OnExit = Memo1Exit
    end
    object Panel13: TPanel
      Left = 4
      Top = 4
      Width = 205
      Height = 23
      Align = alTop
      Caption = 'OPOMBA IZ REZERVACIJE IN POGODBE'
      TabOrder = 1
    end
  end
  object pnlRez: TPanel
    Left = 846
    Top = 150
    Width = 207
    Height = 114
    BevelInner = bvRaised
    BevelOuter = bvNone
    TabOrder = 12
    object Panel15: TPanel
      Left = 1
      Top = 1
      Width = 205
      Height = 112
      Align = alClient
      BevelInner = bvLowered
      BevelOuter = bvLowered
      TabOrder = 0
      object Label28: TLabel
        Left = 5
        Top = 6
        Width = 62
        Height = 13
        Caption = 'Rezervacija :'
      end
      object lblRezOdDo: TLabel
        Left = 70
        Top = 6
        Width = 9
        Height = 13
        Caption = '---'
      end
      object Label29: TLabel
        Left = 5
        Top = 24
        Width = 62
        Height = 13
        Caption = 'Tip prostora :'
      end
      object lblRezTP: TLabel
        Left = 70
        Top = 24
        Width = 9
        Height = 13
        Caption = '---'
      end
      object Label30: TLabel
        Left = 5
        Top = 42
        Width = 58
        Height = 13
        Caption = #352'tevilo sob :'
      end
      object lblRezSob: TLabel
        Left = 70
        Top = 42
        Width = 9
        Height = 13
        Caption = '---'
      end
      object Label31: TLabel
        Left = 5
        Top = 60
        Width = 42
        Height = 13
        Caption = 'Storitev :'
      end
      object lblRezStor: TLabel
        Left = 70
        Top = 60
        Width = 9
        Height = 13
        Caption = '---'
      end
      object btnSpreminjanjeR: TSpeedButton
        Left = 2
        Top = 88
        Width = 100
        Height = 22
        Caption = 'Vsebina rez.'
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
        OnClick = btnSpreminjanjeRClick
      end
      object btnSpreminjanjeDolocila: TSpeedButton
        Left = 103
        Top = 88
        Width = 100
        Height = 22
        Caption = 'Vsebina dol.'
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
        OnClick = btnSpreminjanjeDolocilaClick
      end
      object Label32: TLabel
        Left = 93
        Top = 42
        Width = 31
        Height = 13
        Caption = 'Oseb :'
      end
      object lblRezOseb: TLabel
        Left = 127
        Top = 42
        Width = 9
        Height = 13
        Caption = '---'
      end
    end
  end
  object sqlGosti: TFDQuery
    OnCalcFields = sqlGostiCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        '(select '#39'D'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drza' +
        'va,'
      
        '       LPAD('#39' '#39',10) CRM, SUBSTR(decode(GOST.STALNOST,1,null,deco' +
        'de(STATUS_GOSTA.NAZIV,'#39'Otrok'#39',null,STATUS_GOSTA.NAZIV)),1,8) as ' +
        'Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      
        '       GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS' +
        '_KRAJ) as Kraj,'
      
        '       SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39' || ' +
        'GOST.KRAJ_ROJSTVA),1,30) as Rojen,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1.0 AS CNT'
      
        'from PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, TIP_GOST, TIP_P' +
        'ROGRAM, OSEBJE, STATUS_GOSTA'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      
        '  AND PREMESTITEV.VRSTA_STORITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D' +
        #39
      '  AND PREMESTITEV.STATUS='#39'A'#39
      '  AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat)'
      'union all'
      
        '(select '#39'N'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drza' +
        'va,'
      
        '       LPAD('#39' '#39',10) CRM, SUBSTR(decode(GOST.STALNOST,1,null,deco' +
        'de(STATUS_GOSTA.NAZIV,'#39'Otrok'#39',null,STATUS_GOSTA.NAZIV)),1,8) as ' +
        'Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      '       GOST.NAS_ULICA Naslov,'
      '       (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS_KRAJ) as Kraj,'
      
        '       SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39' || ' +
        'GOST.KRAJ_ROJSTVA),1,30) as Rojen,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1 AS CNT'
      
        'from PRIJAVA_ODJAVA, PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA,' +
        ' TIP_GOST, TIP_PROGRAM, OSEBJE, STATUS_GOSTA'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PREMESTITEV.VRSTA_STORITVE=3'
      '  AND PREMESTITEV.STATUS='#39'A'#39
      '  AND PRIJAVA_ODJAVA.PRIJAVA_ID_ODJ=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA_ODJAVA.PRIJAVA_ID in (select PRIJAVA.PRIJAVA_ID'
      '                                    from PREMESTITEV,PRIJAVA'
      
        '                                    where PRIJAVA.PRIJAVA_ID=PRE' +
        'MESTITEV.PRIJAVA_ID'
      
        '                                      AND PRIJAVA.OBRAT_ID=PREME' +
        'STITEV.OBRAT_ID'
      
        '                                      AND PREMESTITEV.VRSTA_STOR' +
        'ITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D'#39
      '                                      AND PREMESTITEV.STATUS='#39'A'#39
      
        '                                      AND PREMESTITEV.PROSTOR_ID' +
        '=:Soba'
      
        '                                      AND PREMESTITEV.OBRAT_ID=:' +
        'Obrat))'
      'ORDER BY PRIJAVA')
    ValidateWithMask = True
    Left = 446
    Top = 36
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
        Value = 116
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 2101011
      end
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
        Value = 116
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 2101011
      end>
    object sqlGostiIMEGOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 30
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object sqlGostiDRZAVA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      DisplayWidth = 5
      FieldName = 'DRZAVA'
      Size = 5
    end
    object sqlGostiCRM: TStringField
      DisplayLabel = 'PZ'
      DisplayWidth = 10
      FieldName = 'CRM'
      Size = 10
    end
    object sqlGostiSTATUS: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 8
      FieldName = 'STATUS'
      Size = 8
    end
    object sqlGostiNASLOV: TStringField
      DisplayLabel = 'Naslov'
      DisplayWidth = 28
      FieldName = 'NASLOV'
      Size = 30
    end
    object sqlGostiKRAJ: TStringField
      DisplayLabel = 'Kraj'
      DisplayWidth = 28
      FieldName = 'KRAJ'
      Size = 40
    end
    object sqlGostiROJEN: TStringField
      DisplayLabel = 'Rojen'
      DisplayWidth = 30
      FieldName = 'ROJEN'
      Size = 30
    end
    object sqlGostiOPOMBAGOSTA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 255
      FieldName = 'OPOMBAGOSTA'
      Size = 255
    end
    object sqlGostiPRIJAVA: TFloatField
      DisplayLabel = 'Prijava'
      DisplayWidth = 10
      FieldName = 'PRIJAVA'
    end
    object sqlGostiGOST: TFloatField
      DisplayLabel = 'Gost'
      DisplayWidth = 10
      FieldName = 'GOST'
    end
    object sqlGostiSKUPINA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'SKUPINA_ID'
      Visible = False
    end
    object sqlGostiSKUPINA: TStringField
      DisplayWidth = 40
      FieldName = 'SKUPINA'
      Visible = False
      Size = 80
    end
    object sqlGostiPRIHOD: TDateTimeField
      DisplayWidth = 10
      FieldName = 'PRIHOD'
      Visible = False
    end
    object sqlGostiODHOD: TDateTimeField
      DisplayWidth = 10
      FieldName = 'ODHOD'
      Visible = False
    end
    object sqlGostiREZERVACIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'REZERVACIJA_ID'
      Visible = False
    end
    object sqlGostiPOSTAVKA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'POSTAVKA_ID'
      Visible = False
    end
    object sqlGostiTIP_GOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_GOST_ID'
      Visible = False
    end
    object sqlGostiOPOMBAPRIJ: TStringField
      DisplayWidth = 255
      FieldName = 'OPOMBAPRIJ'
      Visible = False
      Size = 255
    end
    object sqlGostiSOBA: TFloatField
      FieldName = 'SOBA'
      Visible = False
    end
    object sqlGostiTIPGOSTA: TStringField
      FieldName = 'TIPGOSTA'
      Visible = False
      Size = 30
    end
    object sqlGostiCNT: TFloatField
      FieldName = 'CNT'
      Visible = False
    end
    object sqlGostiPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Visible = False
      Size = 1
    end
    object sqlGostiPlacilo: TStringField
      FieldKind = fkCalculated
      FieldName = 'Placilo'
      Visible = False
      Size = 40
      Calculated = True
    end
    object sqlGostiAvans: TStringField
      FieldKind = fkCalculated
      FieldName = 'Avans'
      Visible = False
      Size = 40
      Calculated = True
    end
    object sqlGostiALI_ZASEDA_LEZ: TStringField
      FieldName = 'ALI_ZASEDA_LEZ'
      Visible = False
      Size = 1
    end
    object sqlGostiVeza: TStringField
      DisplayWidth = 100
      FieldKind = fkCalculated
      FieldName = 'Veza'
      Visible = False
      Size = 100
      Calculated = True
    end
    object sqlGostiFIKSNA_CENA: TStringField
      FieldName = 'FIKSNA_CENA'
      Visible = False
      Size = 1
    end
    object sqlGostiTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
      Visible = False
    end
    object sqlGostiTIPPROGRAMA: TStringField
      FieldName = 'TIPPROGRAMA'
      Visible = False
      Size = 30
    end
    object sqlGostiPRIJ_ODJ: TStringField
      FieldName = 'PRIJ_ODJ'
      Visible = False
      Size = 1
    end
    object sqlGostiPLACILO_ID: TFloatField
      FieldName = 'PLACILO_ID'
      Visible = False
    end
    object sqlGostiNAZIV: TStringField
      FieldName = 'NAZIV'
      Visible = False
      Size = 50
    end
    object sqlGostiTIP_OBROK_P: TStringField
      FieldName = 'TIP_OBROK_P'
      Size = 1
    end
    object sqlGostiTIP_OBROK_O: TStringField
      FieldName = 'TIP_OBROK_O'
      Size = 1
    end
  end
  object dsGosti: TwwDataSource
    DataSet = sqlGosti
    OnDataChange = dsGostiDataChange
    Left = 504
    Top = 36
  end
  object sqlNeGosti: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM'
      
        '(select cast('#39'D'#39' as varchar(1)) as PRIJ_ODJ, MAX(GOST.NAZIV) Ime' +
        'Gosta, MAX(DRZAVA.OZNAKA) Drzava,'
      '       LPAD('#39' '#39',10) CRM, LPAD('#39' '#39',8) as Status,'
      
        '       MAX(PRIJAVA.SKUPINA_ID) SKUPINA_ID, MAX(PARTNER.NAZIV) Sk' +
        'upina,'
      
        '       MAX(PREMESTITEV.PROSTOR_ID) Soba, MAX(TRUNC(PRIJAVA.DAT_P' +
        'RI)) Prihod, MAX(PRIJAVA.DAT_ODH) Odhod,'
      
        '       Max(PRIJAVA.TIP_OBROK_P) TIP_OBROK_P, Max(PRIJAVA.TIP_OBR' +
        'OK_O) TIP_OBROK_O,'
      
        '       MAX(PRIJAVA.REZERVACIJA_ID) REZERVACIJA_ID, MAX(PRIJAVA.P' +
        'OSTAVKA_ID) POSTAVKA_ID,'
      
        '       MAX(PRIJAVA.TIP_GOST_ID) TIP_GOST_ID, MAX(TIP_GOST.NAZIV)' +
        ' TipGosta,'
      
        '       MAX(PRIJAVA.TIP_PROGRAM_ID) TIP_PROGRAM_ID, MAX(TIP_PROGR' +
        'AM.NAZIV) TipPrograma,'
      '       MAX(GOST.NAS_ULICA) Naslov,'
      
        '       MAX(cast((GOST.NAS_POSTA || '#39' '#39' || GOST.NAS_KRAJ) as varc' +
        'har(40))) Kraj,'
      
        '       MAX(cast(SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') |' +
        '| '#39' '#39' || GOST.KRAJ_ROJSTVA),1,30) as varchar(30))) Rojen,'
      
        '       MAX(PRIJAVA.OPOMBA) OpombaPrij, MAX(GOST.OPOMBA) OpombaGo' +
        'sta, MAX(PRIJAVA.ALI_ZASEDA_LEZ) ALI_ZASEDA_LEZ,'
      '       MAX(PRIJAVA.FIKSNA_CENA) FIKSNA_CENA,'
      
        '       MAX(PRIJAVA.PRIJAVLJEN) Prijavljen, MAX(PRIJAVA.PRIJAVA_I' +
        'D) Prijava, MAX(PRIJAVA.PLACILO_ID) PLACILO_ID,'
      
        '       MAX(OSEBJE.NAZIV) NAZIV, GOST.GOST_ID Gost, COUNT(*) AS C' +
        'NT'
      
        'from PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, TIP_GOST, TIP_P' +
        'ROGRAM, OSEBJE'
      'where PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat'
      '  AND PREMESTITEV.VRSTA_STORITVE=3'
      '  AND PREMESTITEV.PRIJAVLJEN='#39'N'#39' AND PRIJAVA.DAT_ODH>=:Danes'
      '  AND PREMESTITEV.STATUS='#39'A'#39' AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      ' GROUP BY GOST.GOST_ID ) Tabela'
      'WHERE CNT = 1 AND Prijavljen<>'#39'D'#39
      'ORDER BY PRIJAVA'
      '')
    ValidateWithMask = True
    Left = 808
    Top = 40
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 2101011
      end
      item
        DataType = ftDateTime
        Name = 'Danes'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
        Value = 116
      end>
  end
  object sqlDodStor: TFDQuery
    OnCalcFields = sqlDodStorCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID STORI' +
        'TEV, STORITEV.NAZIV NAZIV,'
      '       PREMESTITEV.PRIJAVLJEN, PREMESTITEV.KOLICINA KOLIKO,'
      
        '       PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VAL' +
        'UTA_ID,VALUTA.OZNAKA,'
      '       PREMESTITEV.DAT_ZAC DATUM, VRSTA_STORITVE.NAZIV VRSTA,'
      
        '       decode(PREMESTITEV.NAC_OBR_STORITEV,0,'#39'hotelski ra'#269'un'#39',1,' +
        #39'prosti ra'#269'un'#39','#39'---'#39') OBRACUN,'
      
        '       decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'#39'koli'#269'inska'#39',' +
        '1,'#39'trajajo'#269'a'#39','#39'---'#39') OBLIKA,'
      
        '       PREMESTITEV.NAC_OBR_STORITEV NAC_OBR,PREMESTITEV.OBLIKA_S' +
        'TORITVE,PREMESTITEV.DAT_KON KONEC,'
      
        '       PREMESTITEV.PREMESTITEV_ID, PREMESTITEV.PRIJAVA_ID, PREME' +
        'STITEV.CENIK_AI, PREMESTITEV.POPUST_ODS,'
      
        '       PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID,PREMESTITEV.' +
        'POGODBA_ID,PREMESTITEV.STATUS , PREMESTITEV.IZPIS_DANE,'
      
        '       PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREM' +
        'ESTITEV.RACUN_ZAP_PLACILO,'
      
        '       STR_MESTO.NAZIV OBRAT, OSEBJE.NAZIV NAZIV_OSEBJE, '#39'N'#39' as ' +
        'FIKSNA_CENA'
      
        'from PREMESTITEV, VALUTA, VRSTA_STORITVE, STORITEV, STR_MESTO, O' +
        'SEBJE'
      'where PREMESTITEV.PRIJAVA_ID=1'
      '      and PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'
      
        '      and PREMESTITEV.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORIT' +
        'VE(+)'
      '      and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+)'
      '      and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID(+)'
      '      and PREMESTITEV.OSEBA_ID=STR_MESTO.STR_MESTO_ID(+)'
      '      and PREMESTITEV.RECEPTOR_ID=OSEBJE.OSEBA_ID(+)'
      'order by PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID'
      '')
    ValidateWithMask = True
    Left = 556
    Top = 320
    object sqlDodStorSTORITEV: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Storitev'
      DisplayWidth = 6
      FieldName = 'STORITEV'
      ProviderFlags = []
    end
    object sqlDodStorNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      ProviderFlags = []
      Size = 30
    end
    object sqlDodStorDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 9
      FieldName = 'DATUM'
      ProviderFlags = []
    end
    object sqlDodStorDatumDo: TStringField
      DisplayLabel = 'Datum do'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'DatumDo'
      ProviderFlags = []
      Calculated = True
    end
    object sqlDodStorKolicina: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      DisplayWidth = 7
      FieldKind = fkCalculated
      FieldName = 'Kolicina'
      ProviderFlags = []
      Calculated = True
    end
    object sqlDodStorCena: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Cena'
      ProviderFlags = []
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlDodStorZnesek: TFloatField
      DisplayWidth = 11
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      ProviderFlags = []
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlDodStorOZNAKA: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      ProviderFlags = []
      Size = 5
    end
    object sqlDodStorOBRACUN: TStringField
      DisplayLabel = 'Na'#269'in obra'#269'una'
      DisplayWidth = 14
      FieldName = 'OBRACUN'
      ProviderFlags = []
      Size = 14
    end
    object sqlDodStorImeGosta: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      ProviderFlags = []
      Size = 30
      Calculated = True
    end
    object sqlDodStorOblika_stor: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Oblika_stor'
      ProviderFlags = []
      Calculated = True
    end
    object sqlDodStorAktivna: TStringField
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'Aktivna'
      ProviderFlags = []
      Calculated = True
    end
    object sqlDodStorVRSTA: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 14
      FieldName = 'VRSTA'
      ProviderFlags = []
      Size = 30
    end
    object sqlDodStorCenik: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Cenik'
      ProviderFlags = []
      Size = 30
      Calculated = True
    end
    object sqlDodStorOBRAT: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 25
      FieldName = 'OBRAT'
      ProviderFlags = []
      Size = 30
    end
    object sqlDodStorGastRac: TFloatField
      FieldKind = fkCalculated
      FieldName = 'GastRac'
      ProviderFlags = []
      Calculated = True
    end
    object sqlDodStorPlacilo: TStringField
      DisplayLabel = 'Pla'#269'ano'
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Placilo'
      ProviderFlags = []
      Calculated = True
    end
    object sqlDodStorNAZIV_OSEBJE: TStringField
      DisplayLabel = 'Receptor'
      DisplayWidth = 25
      FieldName = 'NAZIV_OSEBJE'
      ProviderFlags = []
      Size = 50
    end
    object sqlDodStorOBLIKA: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldName = 'OBLIKA'
      ProviderFlags = []
      Visible = False
      Size = 10
    end
    object sqlDodStorKONEC: TDateTimeField
      DisplayLabel = 'Datum do'
      DisplayWidth = 9
      FieldName = 'KONEC'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorNAC_OBR: TFloatField
      DisplayWidth = 10
      FieldName = 'NAC_OBR'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorPREMESTITEV_ID: TFloatField
      DisplayWidth = 16
      FieldName = 'PREMESTITEV_ID'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorDAT_PLACILO: TDateTimeField
      FieldName = 'DAT_PLACILO'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorRACUN_ZAP_PLACILO: TFloatField
      FieldName = 'RACUN_ZAP_PLACILO'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorRACUN_ID_PLACILO: TFloatField
      FieldName = 'RACUN_ID_PLACILO'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      ProviderFlags = []
      Visible = False
      Size = 1
    end
    object sqlDodStorCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorKOLIKO: TFloatField
      FieldName = 'KOLIKO'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorSTATUS: TStringField
      DisplayLabel = 'Oblika'
      FieldName = 'STATUS'
      ProviderFlags = []
      Visible = False
      Size = 1
    end
    object sqlDodStorOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorPOPUST_ODS: TFloatField
      FieldName = 'POPUST_ODS'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'
      ProviderFlags = []
    end
    object sqlDodStorRECEPTOR_ID: TFloatField
      FieldName = 'RECEPTOR_ID'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorFIKSNA_CENA: TStringField
      FieldName = 'FIKSNA_CENA'
      ProviderFlags = []
      Visible = False
      FixedChar = True
      Size = 1
    end
  end
  object dsDodstor: TwwDataSource
    DataSet = cdsStor_prikaz
    Left = 610
    Top = 320
  end
  object sqlJaGosti: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        '(select '#39'D'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drza' +
        'va,'
      '       LPAD('#39' '#39',10) CRM, LPAD('#39' '#39',8) as Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      
        '       GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS' +
        '_KRAJ) as Kraj,'
      
        '       SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39' || ' +
        'GOST.KRAJ_ROJSTVA),1,30) as Rojen,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1.0 AS CNT'
      
        'from PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, TIP_GOST, TIP_P' +
        'ROGRAM, OSEBJE'
      'where nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      
        '  AND PREMESTITEV.VRSTA_STORITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D' +
        #39
      '  AND PREMESTITEV.STATUS='#39'A'#39
      '  AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat)'
      'union all'
      
        '(select '#39'N'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drza' +
        'va,'
      '       LPAD('#39' '#39',10) CRM, LPAD('#39' '#39',8) as Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      '       GOST.NAS_ULICA Naslov,'
      '       (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS_KRAJ) as Kraj,'
      
        '       SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39' || ' +
        'GOST.KRAJ_ROJSTVA),1,30) as Rojen,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1 AS CNT'
      
        'from PRIJAVA_ODJAVA, PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA,' +
        ' TIP_GOST, TIP_PROGRAM, OSEBJE'
      'where PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PREMESTITEV.VRSTA_STORITVE=3'
      '  AND PREMESTITEV.STATUS='#39'A'#39
      '  AND PRIJAVA_ODJAVA.PRIJAVA_ID_ODJ=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA_ODJAVA.PRIJAVA_ID in (select PRIJAVA.PRIJAVA_ID'
      '                                    from PREMESTITEV,PRIJAVA'
      
        '                                    where PRIJAVA.PRIJAVA_ID=PRE' +
        'MESTITEV.PRIJAVA_ID'
      
        '                                      AND PRIJAVA.OBRAT_ID=PREME' +
        'STITEV.OBRAT_ID'
      
        '                                      AND PREMESTITEV.VRSTA_STOR' +
        'ITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D'#39
      '                                      AND PREMESTITEV.STATUS='#39'A'#39
      
        '                                      AND PREMESTITEV.PROSTOR_ID' +
        '=:Soba'
      
        '                                      AND PREMESTITEV.OBRAT_ID=:' +
        'Obrat))'
      'ORDER BY PRIJAVA')
    ValidateWithMask = True
    Left = 726
    Top = 40
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
        Value = 116
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 2101011
      end
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
        Value = 116
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 2101011
      end>
  end
  object sqlNeG_MsSQL: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from ('
      
        'select '#39'D'#39' as PRIJ_ODJ, MAX(GOST.NAZIV) ImeGosta, MAX(DRZAVA.OZN' +
        'AKA) Drzava,'
      '       '#39'          '#39' CRM,'
      
        '       Max(SUBSTRING(CASE GOST.STALNOST WHEN 1 THEN null ELSE CA' +
        'SE STATUS_GOSTA.NAZIV WHEN '#39'Otrok'#39' THEN null ELSE STATUS_GOSTA.N' +
        'AZIV END END ,1,8)) as Status,'
      
        '       MAX(PRIJAVA.SKUPINA_ID) SKUPINA_ID, MAX(PARTNER.NAZIV) Sk' +
        'upina,'
      
        '       MAX(PREMESTITEV.PROSTOR_ID) Soba, MAX( CAST(ROUND(CAST(PR' +
        'IJAVA.DAT_PRI AS DECIMAL),0,1) AS DATETIME) ) Prihod, MAX(PRIJAV' +
        'A.DAT_ODH) Odhod,'
      
        '       Max(PRIJAVA.TIP_OBROK_P) TIP_OBROK_P, Max(PRIJAVA.TIP_OBR' +
        'OK_O) TIP_OBROK_O,'
      
        '       MAX(PRIJAVA.REZERVACIJA_ID) REZERVACIJA_ID, MAX(PRIJAVA.P' +
        'OSTAVKA_ID) POSTAVKA_ID,'
      
        '       MAX(PRIJAVA.TIP_GOST_ID) TIP_GOST_ID, MAX(TIP_GOST.NAZIV)' +
        ' TipGosta,'
      
        '       MAX(PRIJAVA.TIP_PROGRAM_ID) TIP_PROGRAM_ID, MAX(TIP_PROGR' +
        'AM.NAZIV) TipPrograma,'
      
        '       MAX(GOST.NAS_ULICA) Naslov, MAX((GOST.NAS_POSTA + '#39' '#39' + G' +
        'OST.NAS_KRAJ)) Kraj,'
      
        '       MAX(SUBSTRING((CONVERT(VARCHAR,GOST.DAT_ROJSTVA,104) + '#39' ' +
        #39' + GOST.KRAJ_ROJSTVA),1,30)) Rojen,'
      
        '       MAX(PRIJAVA.OPOMBA) OpombaPrij, MAX(GOST.OPOMBA) OpombaGo' +
        'sta, MAX(PRIJAVA.ALI_ZASEDA_LEZ) ALI_ZASEDA_LEZ, MAX(PRIJAVA.FIK' +
        'SNA_CENA) FIKSNA_CENA,'
      
        '       MAX(PRIJAVA.PRIJAVLJEN) Prijavljen, MAX(PRIJAVA.PRIJAVA_I' +
        'D) Prijava, MAX(PRIJAVA.PLACILO_ID) PLACILO_ID,'
      
        '       MAX(OSEBJE.NAZIV) NAZIV, GOST.GOST_ID Gost,  CAST(COUNT(*' +
        ') AS FLOAT ) AS CNT'
      
        'from   PRIJAVA  LEFT OUTER JOIN PARTNER ON PRIJAVA.SKUPINA_ID=PA' +
        'RTNER.PARTNER_ID'
      
        '                LEFT OUTER JOIN TIP_GOST ON PRIJAVA.TIP_GOST_ID=' +
        'TIP_GOST.TIP_GOST_ID'
      
        '                LEFT OUTER JOIN OSEBJE ON PRIJAVA.OSEBA_ID=OSEBJ' +
        'E.OSEBA_ID'
      
        '                LEFT OUTER JOIN TIP_PROGRAM ON PRIJAVA.TIP_PROGR' +
        'AM_ID=TIP_PROGRAM.TIP_PROGRAM_ID,'
      
        '       GOST  LEFT OUTER JOIN DRZAVA ON GOST.DRZAVA_ID=DRZAVA.DRZ' +
        'AVA_ID ,PREMESTITEV, STATUS_GOSTA'
      'WHERE GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat'
      '  AND PREMESTITEV.VRSTA_STORITVE=3'
      '  AND (PREMESTITEV.PRIJAVLJEN='#39'D'#39' OR'
      '      (PREMESTITEV.PRIJAVLJEN='#39'N'#39' AND PRIJAVA.DAT_ODH>=:Danes))'
      '  AND PREMESTITEV.STATUS='#39'A'#39' AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      
        '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND GOST.GOST_ID' +
        '=PRIJAVA.GOST_ID'
      'GROUP BY GOST.GOST_ID ) c'
      'WHERE C.CNT = 1 AND C.Prijavljen<>'#39'D'#39
      'ORDER BY C.PRIJAVA'
      '')
    ValidateWithMask = True
    Left = 816
    Top = 88
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 2101011
      end
      item
        DataType = ftDateTime
        Name = 'Danes'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
        Value = 116
      end>
  end
  object sqlRacun: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RACUN_ID,DATUM_RACUNA,HOTEL_PROST,OBRAT_ID,'
      '       ZNESEK_RACUNA,DOLG_RACUNA,'
      
        '       VR_PROC_POPUST_1,VR_PROC_POPUST_2,VR_PROC_POPUST_3,VR_PRO' +
        'C_POPUST_4,'
      
        '       ZNESEK_POPUST_1,ZNESEK_POPUST_2,ZNESEK_POPUST_3,ZNESEK_PO' +
        'PUST_4'
      'from RACUNI'
      'where (STATUS = 1 or STATUS = 2) and'
      '      PRIJAVA_ID = :Prijava')
    Left = 556
    Top = 380
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Prijava'
        ParamType = ptUnknown
      end>
    object sqlRacunRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacunDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
    end
    object sqlRacunZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
    end
    object sqlRacunDOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
    end
    object sqlRacunVR_PROC_POPUST_1: TFloatField
      FieldName = 'VR_PROC_POPUST_1'
    end
    object sqlRacunVR_PROC_POPUST_2: TFloatField
      FieldName = 'VR_PROC_POPUST_2'
    end
    object sqlRacunVR_PROC_POPUST_3: TFloatField
      FieldName = 'VR_PROC_POPUST_3'
    end
    object sqlRacunVR_PROC_POPUST_4: TFloatField
      FieldName = 'VR_PROC_POPUST_4'
    end
    object sqlRacunZNESEK_POPUST_1: TFloatField
      FieldName = 'ZNESEK_POPUST_1'
    end
    object sqlRacunZNESEK_POPUST_2: TFloatField
      FieldName = 'ZNESEK_POPUST_2'
    end
    object sqlRacunZNESEK_POPUST_3: TFloatField
      FieldName = 'ZNESEK_POPUST_3'
    end
    object sqlRacunZNESEK_POPUST_4: TFloatField
      FieldName = 'ZNESEK_POPUST_4'
    end
    object sqlRacunHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'

    end
    object sqlRacunOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'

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
    Left = 612
    Top = 380
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Prijava'
        ParamType = ptUnknown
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
  object sqlJaG_MsSQL: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select '#39'D'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drzav' +
        'a,'
      '       '#39'          '#39' CRM,'
      
        '       SUBSTRING(CASE GOST.STALNOST WHEN 1 THEN null ELSE CASE S' +
        'TATUS_GOSTA.NAZIV WHEN '#39'Otrok'#39' THEN null ELSE STATUS_GOSTA.NAZIV' +
        ' END END ,1,8) as Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      
        '       GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS' +
        '_KRAJ) Kraj,'
      
        '       SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39' || ' +
        'GOST.KRAJ_ROJSTVA),1,30) Rojen,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1.0 AS CNT'
      
        'from PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, TIP_GOST, TIP_P' +
        'ROGRAM, OSEBJE, STATUS_GOSTA'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat'
      
        '  AND PREMESTITEV.VRSTA_STORITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D' +
        #39
      '  AND PREMESTITEV.STATUS='#39'A'#39' AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      
        '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND GOST.GOST_ID' +
        '=PRIJAVA.GOST_ID'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+))'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '')
    ValidateWithMask = True
    Left = 730
    Top = 90
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 2101011
      end
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
        Value = 116
      end>
  end
  object cdsStor_prikaz: TwwClientDataSet
    Aggregates = <>
    Params = <>
    OnCalcFields = cdsStor_prikazCalcFields
    ValidateWithMask = True
    Left = 472
    Top = 323
    object cdsStor_prikazSTORITEV: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Storitev'
      DisplayWidth = 6
      FieldName = 'STORITEV'
    end
    object cdsStor_prikazNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object cdsStor_prikazDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 9
      FieldName = 'DATUM'
    end
    object cdsStor_prikazDatumDo: TStringField
      DisplayLabel = 'Datum do'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'DatumDo'
      Calculated = True
    end
    object cdsStor_prikazKolicina: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      DisplayWidth = 7
      FieldKind = fkCalculated
      FieldName = 'Kolicina'
      Calculated = True
    end
    object cdsStor_prikazCena: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object cdsStor_prikazZnesek: TFloatField
      DisplayWidth = 11
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object cdsStor_prikazOZNAKA: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Size = 5
    end
    object cdsStor_prikazOBRACUN: TStringField
      DisplayLabel = 'Na'#269'in obra'#269'una'
      DisplayWidth = 14
      FieldName = 'OBRACUN'
      Size = 14
    end
    object cdsStor_prikazImeGosta: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Size = 30
      Calculated = True
    end
    object cdsStor_prikazOblika_stor: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Oblika_stor'
      Calculated = True
    end
    object cdsStor_prikazAktivna: TStringField
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'Aktivna'
      Calculated = True
    end
    object cdsStor_prikazVRSTA: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 14
      FieldName = 'VRSTA'
      Size = 30
    end
    object cdsStor_prikazCenik: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Cenik'
      Size = 30
      Calculated = True
    end
    object cdsStor_prikazOBRAT: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 25
      FieldName = 'OBRAT'
      Size = 30
    end
    object cdsStor_prikazGastRac: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'GastRac'
      Calculated = True
    end
    object cdsStor_prikazPlacilo: TStringField
      DisplayLabel = 'Pla'#269'ano'
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Placilo'
      Calculated = True
    end
    object cdsStor_prikazNAZIV_OSEBJE: TStringField
      DisplayLabel = 'Receptor'
      DisplayWidth = 25
      FieldName = 'NAZIV_OSEBJE'
      Size = 50
    end
    object cdsStor_prikazOBLIKA: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldName = 'OBLIKA'
      Visible = False
      Size = 10
    end
    object cdsStor_prikazKONEC: TDateTimeField
      DisplayLabel = 'Datum do'
      DisplayWidth = 9
      FieldName = 'KONEC'
      Visible = False
    end
    object cdsStor_prikazNAC_OBR: TFloatField
      DisplayWidth = 10
      FieldName = 'NAC_OBR'
      Visible = False
    end
    object cdsStor_prikazPREMESTITEV_ID: TFloatField
      DisplayWidth = 16
      FieldName = 'PREMESTITEV_ID'
      Visible = False
    end
    object cdsStor_prikazOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Visible = False
    end
    object cdsStor_prikazPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Visible = False
    end
    object cdsStor_prikazDAT_PLACILO: TDateTimeField
      FieldName = 'DAT_PLACILO'
      Visible = False
    end
    object cdsStor_prikazRACUN_ZAP_PLACILO: TFloatField
      FieldName = 'RACUN_ZAP_PLACILO'
      Visible = False
    end
    object cdsStor_prikazRACUN_ID_PLACILO: TFloatField
      FieldName = 'RACUN_ID_PLACILO'
      Visible = False
    end
    object cdsStor_prikazVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Visible = False
    end
    object cdsStor_prikazPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Visible = False
      Size = 1
    end
    object cdsStor_prikazCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      Visible = False
    end
    object cdsStor_prikazCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
      Visible = False
    end
    object cdsStor_prikazVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Visible = False
    end
    object cdsStor_prikazKOLIKO: TFloatField
      FieldName = 'KOLIKO'
      Visible = False
    end
    object cdsStor_prikazSTATUS: TStringField
      DisplayLabel = 'Oblika'
      FieldName = 'STATUS'
      Visible = False
      Size = 1
    end
    object cdsStor_prikazOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
      Visible = False
    end
    object cdsStor_prikazPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Visible = False
    end
    object cdsStor_prikazCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      Visible = False
    end
    object cdsStor_prikazPOPUST_ODS: TFloatField
      FieldName = 'POPUST_ODS'
      Visible = False
    end
    object cdsStor_prikazIZPIS_DANE: TFloatField
      DisplayWidth = 10
      FieldName = 'IZPIS_DANE'
    end
    object cdsStor_prikazRECEPTOR_ID: TFloatField
      FieldName = 'RECEPTOR_ID'
      Visible = False
    end
    object cdsStor_prikazFIKSNA_CENA: TStringField
      FieldName = 'FIKSNA_CENA'
      Visible = False
      FixedChar = True
      Size = 1
    end
  end
  object sqlLomljenCenik: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT  PRVA.CENA as CENA, PRVA.CENIK_AI, PRVA.DAT_VELJ_OD as DA' +
        'T_VELJ_OD,'
      '  MIN(NVL(DRUGA.DAT_VELJ_OD,:Dat_do)) as DAT_VELJ_DO'
      'FROM'
      '('
      
        'select CENIK.CENIK_AI,To_date(:Dat_od) as dat_velj_od,CENIK_VR.C' +
        'ENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'
      '                           where DAT_VELJ_OD <= :Dat_od'
      '                           and OBRAT_ID <> :Obrat'
      '                           and POGODBA_ID=:Pog)'
      'union'
      'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,CENIK_VR.CENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD >= :Dat_od'
      '  and CENIK.DAT_VELJ_OD <  :Dat_do'
      ') PRVA,'
      '('
      'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,CENIK_VR.CENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD >= :Dat_od'
      '  and CENIK.DAT_VELJ_OD <  :Dat_do'
      ') DRUGA'
      'WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      'GROUP BY PRVA.DAT_VELJ_OD, PRVA.CENA, PRVA.CENIK_AI'
      'ORDER BY PRVA.DAT_VELJ_OD'
      '')
    Left = 474
    Top = 380
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Val'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Val'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Val'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
      end>
    object sqlLomljenCenikCENA: TFloatField
      FieldName = 'CENA'
    end
    object sqlLomljenCenikCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object sqlLomljenCenikDAT_VELJ_OD: TDateTimeField
      FieldName = 'DAT_VELJ_OD'
    end
    object sqlLomljenCenikDAT_VELJ_DO: TDateTimeField
      FieldName = 'DAT_VELJ_DO'
    end
  end
  object cdsStor_osnova: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ValidateWithMask = True
    Left = 378
    Top = 323
    object cdsStor_osnovaSTORITEV: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Storitev'
      DisplayWidth = 6
      FieldName = 'STORITEV'
      ProviderFlags = []
    end
    object cdsStor_osnovaNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      ProviderFlags = []
      Size = 30
    end
    object cdsStor_osnovaDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 9
      FieldName = 'DATUM'
      ProviderFlags = []
    end
    object cdsStor_osnovaDatumDo: TStringField
      DisplayLabel = 'Datum do'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'DatumDo'
      ProviderFlags = []
      Calculated = True
    end
    object cdsStor_osnovaKolicina: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      DisplayWidth = 7
      FieldKind = fkCalculated
      FieldName = 'Kolicina'
      ProviderFlags = []
      Calculated = True
    end
    object cdsStor_osnovaCena: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Cena'
      ProviderFlags = []
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object cdsStor_osnovaZnesek: TFloatField
      DisplayWidth = 11
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      ProviderFlags = []
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object cdsStor_osnovaOZNAKA: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      ProviderFlags = []
      Size = 5
    end
    object cdsStor_osnovaOBRACUN: TStringField
      DisplayLabel = 'Na'#269'in obra'#269'una'
      DisplayWidth = 14
      FieldName = 'OBRACUN'
      ProviderFlags = []
      Size = 14
    end
    object cdsStor_osnovaImeGosta: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      ProviderFlags = []
      Size = 30
      Calculated = True
    end
    object cdsStor_osnovaOblika_stor: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Oblika_stor'
      ProviderFlags = []
      Calculated = True
    end
    object cdsStor_osnovaAktivna: TStringField
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'Aktivna'
      ProviderFlags = []
      Calculated = True
    end
    object cdsStor_osnovaVRSTA: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 14
      FieldName = 'VRSTA'
      ProviderFlags = []
      Size = 30
    end
    object cdsStor_osnovaCenik: TStringField
      FieldKind = fkCalculated
      FieldName = 'Cenik'
      ProviderFlags = []
      Calculated = True
    end
    object cdsStor_osnovaOBRAT: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 25
      FieldName = 'OBRAT'
      ProviderFlags = []
      Size = 30
    end
    object cdsStor_osnovaGastRac: TFloatField
      FieldKind = fkCalculated
      FieldName = 'GastRac'
      ProviderFlags = []
      Calculated = True
    end
    object cdsStor_osnovaPlacilo: TStringField
      DisplayLabel = 'Pla'#269'ano'
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Placilo'
      ProviderFlags = []
      Calculated = True
    end
    object cdsStor_osnovaNAZIV_OSEBJE: TStringField
      DisplayLabel = 'Receptor'
      DisplayWidth = 25
      FieldName = 'NAZIV_OSEBJE'
      ProviderFlags = []
      Size = 50
    end
    object cdsStor_osnovaOBLIKA: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldName = 'OBLIKA'
      ProviderFlags = []
      Visible = False
      Size = 10
    end
    object cdsStor_osnovaKONEC: TDateTimeField
      DisplayLabel = 'Datum do'
      DisplayWidth = 9
      FieldName = 'KONEC'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaNAC_OBR: TFloatField
      DisplayWidth = 10
      FieldName = 'NAC_OBR'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaPREMESTITEV_ID: TFloatField
      DisplayWidth = 16
      FieldName = 'PREMESTITEV_ID'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaDAT_PLACILO: TDateTimeField
      FieldName = 'DAT_PLACILO'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaRACUN_ZAP_PLACILO: TFloatField
      FieldName = 'RACUN_ZAP_PLACILO'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaRACUN_ID_PLACILO: TFloatField
      FieldName = 'RACUN_ID_PLACILO'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      ProviderFlags = []
      Visible = False
      Size = 1
    end
    object cdsStor_osnovaCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaKOLIKO: TFloatField
      FieldName = 'KOLIKO'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaSTATUS: TStringField
      DisplayLabel = 'Oblika'
      FieldName = 'STATUS'
      ProviderFlags = []
      Visible = False
      Size = 1
    end
    object cdsStor_osnovaOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaPOPUST_ODS: TFloatField
      FieldName = 'POPUST_ODS'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'
      ProviderFlags = []
    end
    object cdsStor_osnovaRECEPTOR_ID: TFloatField
      FieldName = 'RECEPTOR_ID'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaFIKSNA_CENA: TStringField
      FieldName = 'FIKSNA_CENA'
      ProviderFlags = []
      Visible = False
      FixedChar = True
      Size = 1
    end
  end
  object popRacuni: TPopupMenu
    Left = 842
    Top = 513
    object Recepcija1: TMenuItem
      Caption = 'RECEPCIJA'
      OnClick = Recepcija1Click
    end
    object Gastronomija1: TMenuItem
      Caption = 'GASTRONOMIJA'
      OnClick = Gastronomija1Click
    end
    object GASTRONOMIJAPAKETI1: TMenuItem
      Caption = 'GASTRONOMIJA - PAKETI'
      OnClick = GASTRONOMIJAPAKETI1Click
    end
  end
  object sqlJaGostiCRM: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        '(select '#39'D'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drza' +
        'va,'
      
        '       SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) CRM, ' +
        'SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'#39'Ot' +
        'rok'#39',null,STATUS_GOSTA.NAZIV)),1,8) as Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      
        '       GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS' +
        '_KRAJ) as Kraj,'
      
        '       SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39' || ' +
        'GOST.KRAJ_ROJSTVA),1,30) as Rojen,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1.0 AS CNT'
      
        'from PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, TIP_GOST, TIP_P' +
        'ROGRAM, OSEBJE, STATUS_GOSTA,CRMRAZRED'
      
        'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_C' +
        'LANSTVA=CRMRAZRED.CRM_RAZRED_ID(+)'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      
        '  AND PREMESTITEV.VRSTA_STORITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D' +
        #39
      '  AND PREMESTITEV.STATUS='#39'A'#39
      '  AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat)'
      'union all'
      
        '(select '#39'N'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drza' +
        'va,'
      
        '       SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) CRM, ' +
        'SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'#39'Ot' +
        'rok'#39',null,STATUS_GOSTA.NAZIV)),1,8) as Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      '       GOST.NAS_ULICA Naslov,'
      '       (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS_KRAJ) as Kraj,'
      
        '       SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39' || ' +
        'GOST.KRAJ_ROJSTVA),1,30) as Rojen,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1 AS CNT'
      
        'from PRIJAVA_ODJAVA, PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA,' +
        ' TIP_GOST, TIP_PROGRAM, OSEBJE, STATUS_GOSTA,CRMRAZRED'
      
        'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_C' +
        'LANSTVA=CRMRAZRED.CRM_RAZRED_ID(+)'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PREMESTITEV.VRSTA_STORITVE=3'
      '  AND PREMESTITEV.STATUS='#39'A'#39
      '  AND PRIJAVA_ODJAVA.PRIJAVA_ID_ODJ=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA_ODJAVA.PRIJAVA_ID in (select PRIJAVA.PRIJAVA_ID'
      '                                    from PREMESTITEV,PRIJAVA'
      
        '                                    where PRIJAVA.PRIJAVA_ID=PRE' +
        'MESTITEV.PRIJAVA_ID'
      
        '                                      AND PRIJAVA.OBRAT_ID=PREME' +
        'STITEV.OBRAT_ID'
      
        '                                      AND PREMESTITEV.VRSTA_STOR' +
        'ITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D'#39
      '                                      AND PREMESTITEV.STATUS='#39'A'#39
      
        '                                      AND PREMESTITEV.PROSTOR_ID' +
        '=:Soba'
      
        '                                      AND PREMESTITEV.OBRAT_ID=:' +
        'Obrat))'
      'ORDER BY PRIJAVA')
    ValidateWithMask = True
    Left = 588
    Top = 42
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
        Value = 116
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 2101011
      end
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
        Value = 116
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 2101011
      end>
  end
  object sqlNeGostiCRM: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM'
      
        '(select cast('#39'D'#39' as varchar(1)) as PRIJ_ODJ, MAX(GOST.NAZIV) Ime' +
        'Gosta, MAX(DRZAVA.OZNAKA) Drzava,'
      
        '       MAX(cast(SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,' +
        '10) as varchar(10))) CRM,'
      
        '       MAX(cast(SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS' +
        '_GOSTA.NAZIV,'#39'Otrok'#39',null,STATUS_GOSTA.NAZIV)),1,8) as varchar(8' +
        '))) as Status,'
      
        '       MAX(PRIJAVA.SKUPINA_ID) SKUPINA_ID, MAX(PARTNER.NAZIV) Sk' +
        'upina,'
      
        '       MAX(PREMESTITEV.PROSTOR_ID) Soba, MAX(TRUNC(PRIJAVA.DAT_P' +
        'RI)) Prihod, MAX(PRIJAVA.DAT_ODH) Odhod,'
      
        '       Max(PRIJAVA.TIP_OBROK_P) TIP_OBROK_P, Max(PRIJAVA.TIP_OBR' +
        'OK_O) TIP_OBROK_O,'
      
        '       MAX(PRIJAVA.REZERVACIJA_ID) REZERVACIJA_ID, MAX(PRIJAVA.P' +
        'OSTAVKA_ID) POSTAVKA_ID,'
      
        '       MAX(PRIJAVA.TIP_GOST_ID) TIP_GOST_ID, MAX(TIP_GOST.NAZIV)' +
        ' TipGosta,'
      
        '       MAX(PRIJAVA.TIP_PROGRAM_ID) TIP_PROGRAM_ID, MAX(TIP_PROGR' +
        'AM.NAZIV) TipPrograma,'
      '       MAX(GOST.NAS_ULICA) Naslov,'
      
        '       MAX(cast((GOST.NAS_POSTA || '#39' '#39' || GOST.NAS_KRAJ) as varc' +
        'har(40))) Kraj,'
      
        '       MAX(cast(SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') |' +
        '| '#39' '#39' || GOST.KRAJ_ROJSTVA),1,30) as varchar(30))) Rojen,'
      
        '       MAX(PRIJAVA.OPOMBA) OpombaPrij, MAX(GOST.OPOMBA) OpombaGo' +
        'sta, MAX(PRIJAVA.ALI_ZASEDA_LEZ) ALI_ZASEDA_LEZ,'
      '       MAX(PRIJAVA.FIKSNA_CENA) FIKSNA_CENA,'
      
        '       MAX(PRIJAVA.PRIJAVLJEN) Prijavljen, MAX(PRIJAVA.PRIJAVA_I' +
        'D) Prijava, MAX(PRIJAVA.PLACILO_ID) PLACILO_ID,'
      
        '       MAX(OSEBJE.NAZIV) NAZIV, GOST.GOST_ID Gost, COUNT(*) AS C' +
        'NT'
      
        'from PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, TIP_GOST, TIP_P' +
        'ROGRAM, OSEBJE, STATUS_GOSTA,CRMRAZRED'
      
        'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_C' +
        'LANSTVA=CRMRAZRED.CRM_RAZRED_ID(+)'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat'
      '  AND PREMESTITEV.VRSTA_STORITVE=3'
      '  AND PREMESTITEV.PRIJAVLJEN='#39'N'#39' AND PRIJAVA.DAT_ODH>=:Danes'
      '  AND PREMESTITEV.STATUS='#39'A'#39' AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      ' GROUP BY GOST.GOST_ID ) Tabela'
      'WHERE CNT = 1 AND Prijavljen<>'#39'D'#39
      'ORDER BY PRIJAVA'
      '')
    ValidateWithMask = True
    Left = 656
    Top = 42
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 2101011
      end
      item
        DataType = ftDateTime
        Name = 'Danes'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
        Value = 116
      end>
  end
  object sqlJaGosti_S: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        '(select '#39'D'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drza' +
        'va,'
      
        '       LPAD('#39' '#39',10) CRM, SUBSTR(decode(GOST.STALNOST,1,null,deco' +
        'de(STATUS_GOSTA.NAZIV,'#39'Otrok'#39',null,STATUS_GOSTA.NAZIV)),1,8) as ' +
        'Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      
        '       GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS' +
        '_KRAJ) as Kraj,'
      
        '       SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39' || ' +
        'GOST.KRAJ_ROJSTVA),1,30) as Rojen,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1.0 AS CNT'
      
        'from PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, TIP_GOST, TIP_P' +
        'ROGRAM, OSEBJE, STATUS_GOSTA'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      
        '  AND PREMESTITEV.VRSTA_STORITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D' +
        #39
      '  AND PREMESTITEV.STATUS='#39'A'#39
      '  AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat)'
      'union all'
      
        '(select '#39'N'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drza' +
        'va,'
      
        '       LPAD('#39' '#39',10) CRM, SUBSTR(decode(GOST.STALNOST,1,null,deco' +
        'de(STATUS_GOSTA.NAZIV,'#39'Otrok'#39',null,STATUS_GOSTA.NAZIV)),1,8) as ' +
        'Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      '       GOST.NAS_ULICA Naslov,'
      '       (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS_KRAJ) as Kraj,'
      
        '       SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39' || ' +
        'GOST.KRAJ_ROJSTVA),1,30) as Rojen,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1 AS CNT'
      
        'from PRIJAVA_ODJAVA, PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA,' +
        ' TIP_GOST, TIP_PROGRAM, OSEBJE, STATUS_GOSTA'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PREMESTITEV.VRSTA_STORITVE=3'
      '  AND PREMESTITEV.STATUS='#39'A'#39
      '  AND PRIJAVA_ODJAVA.PRIJAVA_ID_ODJ=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA_ODJAVA.PRIJAVA_ID in (select PRIJAVA.PRIJAVA_ID'
      '                                    from PREMESTITEV,PRIJAVA'
      
        '                                    where PRIJAVA.PRIJAVA_ID=PRE' +
        'MESTITEV.PRIJAVA_ID'
      
        '                                      AND PRIJAVA.OBRAT_ID=PREME' +
        'STITEV.OBRAT_ID'
      
        '                                      AND PREMESTITEV.VRSTA_STOR' +
        'ITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D'#39
      '                                      AND PREMESTITEV.STATUS='#39'A'#39
      
        '                                      AND PREMESTITEV.PROSTOR_ID' +
        '=:Soba'
      
        '                                      AND PREMESTITEV.OBRAT_ID=:' +
        'Obrat))'
      'ORDER BY PRIJAVA')
    ValidateWithMask = True
    Left = 584
    Top = 90
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
        Value = 116
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 2101011
      end
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
        Value = 116
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 2101011
      end>
  end
  object sqlNeGosti_S: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM'
      
        '(select cast('#39'D'#39' as varchar(1)) as PRIJ_ODJ, MAX(GOST.NAZIV) Ime' +
        'Gosta, MAX(DRZAVA.OZNAKA) Drzava,'
      '       LPAD('#39' '#39',10) CRM,'
      
        '       MAX(cast(SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS' +
        '_GOSTA.NAZIV,'#39'Otrok'#39',null,STATUS_GOSTA.NAZIV)),1,8) as varchar(8' +
        '))) as Status,'
      
        '       MAX(PRIJAVA.SKUPINA_ID) SKUPINA_ID, MAX(PARTNER.NAZIV) Sk' +
        'upina,'
      
        '       MAX(PREMESTITEV.PROSTOR_ID) Soba, MAX(TRUNC(PRIJAVA.DAT_P' +
        'RI)) Prihod, MAX(PRIJAVA.DAT_ODH) Odhod,'
      
        '       Max(PRIJAVA.TIP_OBROK_P) TIP_OBROK_P, Max(PRIJAVA.TIP_OBR' +
        'OK_O) TIP_OBROK_O,'
      
        '       MAX(PRIJAVA.REZERVACIJA_ID) REZERVACIJA_ID, MAX(PRIJAVA.P' +
        'OSTAVKA_ID) POSTAVKA_ID,'
      
        '       MAX(PRIJAVA.TIP_GOST_ID) TIP_GOST_ID, MAX(TIP_GOST.NAZIV)' +
        ' TipGosta,'
      
        '       MAX(PRIJAVA.TIP_PROGRAM_ID) TIP_PROGRAM_ID, MAX(TIP_PROGR' +
        'AM.NAZIV) TipPrograma,'
      '       MAX(GOST.NAS_ULICA) Naslov,'
      
        '       MAX(cast((GOST.NAS_POSTA || '#39' '#39' || GOST.NAS_KRAJ) as varc' +
        'har(40))) Kraj,'
      
        '       MAX(cast(SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') |' +
        '| '#39' '#39' || GOST.KRAJ_ROJSTVA),1,30) as varchar(30))) Rojen,'
      
        '       MAX(PRIJAVA.OPOMBA) OpombaPrij, MAX(GOST.OPOMBA) OpombaGo' +
        'sta, MAX(PRIJAVA.ALI_ZASEDA_LEZ) ALI_ZASEDA_LEZ,'
      '       MAX(PRIJAVA.FIKSNA_CENA) FIKSNA_CENA,'
      
        '       MAX(PRIJAVA.PRIJAVLJEN) Prijavljen, MAX(PRIJAVA.PRIJAVA_I' +
        'D) Prijava, MAX(PRIJAVA.PLACILO_ID) PLACILO_ID,'
      
        '       MAX(OSEBJE.NAZIV) NAZIV, GOST.GOST_ID Gost, COUNT(*) AS C' +
        'NT'
      
        'from PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, TIP_GOST, TIP_P' +
        'ROGRAM, OSEBJE, STATUS_GOSTA'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat'
      '  AND PREMESTITEV.VRSTA_STORITVE=3'
      '  AND PREMESTITEV.PRIJAVLJEN='#39'N'#39' AND PRIJAVA.DAT_ODH>=:Danes'
      '  AND PREMESTITEV.STATUS='#39'A'#39' AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      ' GROUP BY GOST.GOST_ID ) Tabela'
      'WHERE CNT = 1 AND Prijavljen<>'#39'D'#39
      'ORDER BY PRIJAVA'
      '')
    ValidateWithMask = True
    Left = 650
    Top = 90
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 2101011
      end
      item
        DataType = ftDateTime
        Name = 'Danes'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
        Value = 116
      end>
  end
end
