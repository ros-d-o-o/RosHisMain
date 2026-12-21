object frmStat_gosti: TfrmStat_gosti
  Left = 239
  Top = 0
  Width = 905
  Height = 912
  Caption = 'STATISTIKA GOSTOV'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 866
    Width = 897
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 836
    Width = 897
    Height = 30
    Align = alBottom
    TabOrder = 9
    object btnVsebinaGosta: TSpeedButton
      Left = 608
      Top = 2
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
    object btnPodatGosta: TSpeedButton
      Left = 708
      Top = 2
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
    object btnCancel: TBitBtn
      Left = 440
      Top = 2
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkCancel
    end
    object btnTiskaj: TBitBtn
      Left = 312
      Top = 2
      Width = 75
      Height = 25
      Caption = 'Tiskaj'
      TabOrder = 1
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
    object BitBtn1: TBitBtn
      Left = 216
      Top = 2
      Width = 75
      Height = 25
      Caption = 'Excel'
      TabOrder = 2
      OnClick = BitBtn1Click
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        77777777777777700000000000000006666008888888806EEF0770E6666606EE
        F077770E66606EEF06077770E606EEF000077777006EEF077777777706EEF007
        777777706EEF068077777706EEF0E6680777706EEF070E6680770FFFF07770EE
        EE07000007777700000777777777777777777777777777777777}
    end
  end
  object grdGosti: TDBGrid
    Left = 0
    Top = 640
    Width = 897
    Height = 166
    Align = alClient
    DataSource = dsGosti
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 7
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDrawColumnCell = grdGostiDrawColumnCell
    OnEnter = grdGostiEnter
    OnKeyPress = grdGostiKeyPress
    OnTitleClick = grdGostiTitleClick
    Columns = <
      item
        FieldName = 'GOST_ID'
      end
      item
        FieldName = 'Priimek_G'
      end
      item
        FieldName = 'Ime_G'
      end
      item
        FieldName = 'NAS_ULICA'
      end
      item
        FieldName = 'NAS_POSTA'
      end
      item
        FieldName = 'NAS_KRAJ'
      end
      item
        FieldName = 'OZNAKA'
      end
      item
        FieldName = 'SPOL'
      end
      item
        FieldName = 'DAT_ROJSTVA'
      end
      item
        FieldName = 'NAZIV_S'
      end
      item
        FieldName = 'NAZIV_D'
      end
      item
        FieldName = 'TEL'
      end
      item
        FieldName = 'EMAIL'
      end
      item
        FieldName = 'SPOROCILA'
      end
      item
        FieldName = 'SporocPrek'
        Width = 80
      end
      item
        FieldName = 'DATUM_SPREMEMBE'
        Width = 100
      end
      item
        FieldName = 'OSEBA_SPREMEMBE'
      end>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 56
    Width = 897
    Height = 216
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    object Label3: TLabel
      Left = 20
      Top = 10
      Width = 53
      Height = 13
      Caption = 'Vrsta gosta'
    end
    object Label2: TLabel
      Left = 20
      Top = 37
      Width = 59
      Height = 13
      Caption = 'Status gosta'
    end
    object Label16: TLabel
      Left = 20
      Top = 62
      Width = 44
      Height = 13
      Caption = 'Tip gosta'
    end
    object Label19: TLabel
      Left = 20
      Top = 88
      Width = 62
      Height = 13
      Caption = 'Tip programa'
    end
    object Label27: TLabel
      Left = 20
      Top = 142
      Width = 56
      Height = 13
      Caption = 'Tip prostora'
    end
    object Label28: TLabel
      Left = 362
      Top = 142
      Width = 56
      Height = 13
      Alignment = taRightJustify
      Caption = 'Tip prostora'
      Visible = False
    end
    object lblStoritve: TLabel
      Left = 633
      Top = 163
      Width = 46
      Height = 13
      Caption = 'lblStoritve'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object Label36: TLabel
      Left = 20
      Top = 115
      Width = 67
      Height = 13
      Caption = 'Prodajni kanal'
    end
    object Label48: TLabel
      Left = 762
      Top = 62
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object Label1: TLabel
      Left = 762
      Top = 37
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object Label17: TLabel
      Left = 762
      Top = 88
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object Label20: TLabel
      Left = 762
      Top = 115
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object Label5: TLabel
      Left = 20
      Top = 177
      Width = 83
      Height = 13
      Caption = 'Poailjanje sporoil'
    end
    object Label35: TLabel
      Left = 20
      Top = 204
      Width = 28
      Height = 13
      Caption = 'E-mail'
    end
    object rgEmail: TRadioGroup
      Left = 132
      Top = 184
      Width = 200
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'PODAN')
      TabOrder = 15
      OnClick = rgEmailClick
    end
    object rgSporocila: TRadioGroup
      Left = 132
      Top = 157
      Width = 295
      Height = 33
      Color = clBtnFace
      Columns = 3
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'DA'
        'DA + ??')
      ParentColor = False
      TabOrder = 14
      OnClick = rgSporocilaClick
    end
    object rgTip_prostora: TRadioGroup
      Left = 132
      Top = 130
      Width = 200
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      TabOrder = 11
      OnClick = rgTip_prostoraClick
    end
    object rgProdKanal: TRadioGroup
      Left = 132
      Top = 103
      Width = 200
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      TabOrder = 9
      OnClick = rgProdKanalClick
    end
    object rgTip_program: TRadioGroup
      Left = 132
      Top = 76
      Width = 200
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      TabOrder = 7
      OnClick = rgTip_programClick
    end
    object rgTip_gosta: TRadioGroup
      Left = 132
      Top = 49
      Width = 200
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      TabOrder = 5
      OnClick = rgTip_gostaClick
    end
    object rgStatus: TRadioGroup
      Left = 132
      Top = 22
      Width = 200
      Height = 33
      Color = clBtnFace
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      ParentColor = False
      TabOrder = 3
      OnClick = rgStatusClick
    end
    object rgVrsta: TRadioGroup
      Left = 132
      Top = -5
      Width = 295
      Height = 33
      Columns = 3
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'DOMAI'
        'TUJI')
      TabOrder = 0
      OnClick = rgVrstaClick
    end
    object cmbDrzava: TwwDBLookupCombo
      Left = 520
      Top = 4
      Width = 234
      Height = 21
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'40'#9'Drzava'#9'F'
        'OZNAKA'#9'5'#9'Oznaka'#9'F')
      LookupTable = sqlDrzava
      LookupField = 'NAZIV'
      Options = [loColLines, loRowLines]
      Style = csDropDownList
      TabOrder = 2
      Visible = False
      AutoDropDown = False
      ShowButton = True
      AllowClearKey = False
      OnChange = cmbDrzavaChange
    end
    object cbDrzava: TCheckBox
      Left = 434
      Top = 6
      Width = 81
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Izbira dr~ave'
      TabOrder = 1
      Visible = False
      OnClick = cbDrzavaClick
    end
    object cbStoritve: TCheckBox
      Left = 632
      Top = 142
      Width = 175
      Height = 17
      Caption = 'Omejitev na pripadajoe storitve'
      TabOrder = 13
      Visible = False
      OnClick = cbStoritveClick
    end
    object edTipiG: TEdit
      Left = 344
      Top = 58
      Width = 410
      Height = 21
      ReadOnly = True
      TabOrder = 6
      Visible = False
      OnKeyDown = edTipiGKeyDown
    end
    object edStatG: TEdit
      Left = 344
      Top = 33
      Width = 410
      Height = 21
      ReadOnly = True
      TabOrder = 4
      Visible = False
      OnKeyDown = edStatGKeyDown
    end
    object edTipiP: TEdit
      Left = 344
      Top = 84
      Width = 410
      Height = 21
      ReadOnly = True
      TabOrder = 8
      Visible = False
      OnKeyDown = edTipiPKeyDown
    end
    object edTipiPK: TEdit
      Left = 344
      Top = 111
      Width = 410
      Height = 21
      ReadOnly = True
      TabOrder = 10
      Visible = False
      OnKeyDown = edTipiPKKeyDown
    end
    object Panel3: TPanel
      Left = 332
      Top = 156
      Width = 95
      Height = 5
      BevelOuter = bvNone
      TabOrder = 16
    end
    object cmbTip_prostora: TwwDBLookupCombo
      Left = 426
      Top = 140
      Width = 200
      Height = 21
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'30'#9'Naziv tipa gosta'#9'F')
      LookupTable = sqlTip_prostora
      LookupField = 'NAZIV'
      Style = csDropDownList
      TabOrder = 12
      Visible = False
      AutoDropDown = False
      ShowButton = True
      AllowClearKey = False
      OnChange = cmbTip_prostoraChange
      OnExit = cmbTip_prostoraExit
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 806
    Width = 897
    Height = 30
    Align = alBottom
    TabOrder = 8
    object Label7: TLabel
      Left = 284
      Top = 9
      Width = 93
      Height = 13
      Caption = '`TEVILO GOSTOV'
    end
    object SteviloGostov: TMaskEdit
      Left = 392
      Top = 5
      Width = 57
      Height = 21
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 0
      Text = '0'
    end
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 261
      Height = 30
      TabOrder = 1
      object Label14: TLabel
        Left = 9
        Top = 9
        Width = 109
        Height = 13
        Caption = 'Iskanje gosta po imenu'
      end
      object edtSearch: TEdit
        Left = 128
        Top = 5
        Width = 121
        Height = 21
        CharCase = ecUpperCase
        Enabled = False
        TabOrder = 0
      end
    end
  end
  object pnlPartner: TPanel
    Left = 0
    Top = 583
    Width = 897
    Height = 26
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 5
    object Label30: TLabel
      Left = 20
      Top = 10
      Width = 71
      Height = 13
      Caption = 'Izbira kreditorja'
    end
    object Label31: TLabel
      Left = 400
      Top = 10
      Width = 36
      Height = 13
      Alignment = taRightJustify
      Caption = 'Kreditor'
      Visible = False
    end
    object Label32: TLabel
      Left = 762
      Top = 10
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object edOdKred: TEdit
      Left = 441
      Top = 6
      Width = 45
      Height = 21
      ReadOnly = True
      TabOrder = 1
      Text = 'edOdKred'
      Visible = False
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 496
      Top = 6
      Width = 261
      Height = 21
      Enabled = False
      TabOrder = 2
      Text = 'NazivOdKred'
      Visible = False
    end
    object rgKredit: TRadioGroup
      Left = 132
      Top = -5
      Width = 200
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      TabOrder = 0
      OnClick = rgKreditClick
    end
  end
  object pnlCenik: TPanel
    Left = 0
    Top = 609
    Width = 897
    Height = 31
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 6
    object Label29: TLabel
      Left = 20
      Top = 12
      Width = 60
      Height = 13
      Caption = 'Izbira cenika'
    end
    object Label33: TLabel
      Left = 361
      Top = 12
      Width = 75
      Height = 13
      Alignment = taRightJustify
      Caption = 'Cenik, pogodba'
      Visible = False
    end
    object Label34: TLabel
      Left = 624
      Top = 12
      Width = 195
      Height = 13
      Caption = '(F2 - seznam ali niz pogodb: at.1, at.2, ..  )'
      Visible = False
    end
    object rgCenik: TRadioGroup
      Left = 132
      Top = -5
      Width = 200
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'RACK ceniki')
      TabOrder = 0
      OnClick = rgCenikClick
    end
    object edSifCeniki: TEdit
      Left = 441
      Top = 8
      Width = 173
      Height = 21
      TabOrder = 1
      Visible = False
      OnExit = edSifCenikiExit
      OnKeyDown = edSifCenikiKeyDown
    end
  end
  object pnlPonudbe: TPanel
    Left = 0
    Top = 272
    Width = 897
    Height = 54
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 2
    object Label39: TLabel
      Left = 20
      Top = 37
      Width = 86
      Height = 13
      Caption = 'Dodatne ponudbe'
    end
    object Label38: TLabel
      Left = 762
      Top = 37
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object Label40: TLabel
      Left = 20
      Top = 12
      Width = 107
      Height = 13
      Caption = 'Poailjanje sporoil prek'
    end
    object rgPonudbe: TRadioGroup
      Left = 132
      Top = 22
      Width = 200
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      TabOrder = 1
      OnClick = rgPonudbeClick
    end
    object edPonudbe: TEdit
      Left = 344
      Top = 32
      Width = 410
      Height = 21
      ReadOnly = True
      TabOrder = 2
      Visible = False
      OnKeyDown = edPonudbeKeyDown
    end
    object rgVia: TRadioGroup
      Left = 132
      Top = -5
      Width = 295
      Height = 33
      Columns = 3
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'PO`TA'
        'E-MAIL')
      TabOrder = 0
      OnClick = rgViaClick
    end
  end
  object pnlPromet: TPanel
    Left = 0
    Top = 380
    Width = 897
    Height = 203
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 4
    object Label4: TLabel
      Left = 20
      Top = 11
      Width = 92
      Height = 13
      Caption = 'Izbira rojstnega dne'
    end
    object Label10: TLabel
      Left = 360
      Top = 11
      Width = 76
      Height = 13
      Alignment = taRightJustify
      Caption = 'Rojstni dan med'
      Visible = False
    end
    object Label6: TLabel
      Left = 484
      Top = 12
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label8: TLabel
      Left = 20
      Top = 39
      Width = 70
      Height = 13
      Caption = 'Zadnje bivanje'
    end
    object Label11: TLabel
      Left = 342
      Top = 38
      Width = 94
      Height = 13
      Alignment = taRightJustify
      Caption = 'Zadnje bivanje pred'
    end
    object Label18: TLabel
      Left = 704
      Top = 38
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label15: TLabel
      Left = 523
      Top = 61
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label9: TLabel
      Left = 20
      Top = 137
      Width = 93
      Height = 13
      Caption = 'Prikaz atevila bivanj'
    end
    object Label12: TLabel
      Left = 378
      Top = 137
      Width = 58
      Height = 13
      Alignment = taRightJustify
      Caption = 'Bivanja med'
      Visible = False
    end
    object Label13: TLabel
      Left = 484
      Top = 137
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label21: TLabel
      Left = 20
      Top = 169
      Width = 70
      Height = 13
      Caption = 'Prikaz prometa'
    end
    object Label23: TLabel
      Left = 376
      Top = 164
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Noitve med'
      Visible = False
    end
    object Label24: TLabel
      Left = 484
      Top = 164
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label25: TLabel
      Left = 374
      Top = 186
      Width = 62
      Height = 13
      Alignment = taRightJustify
      Caption = 'Prometa med'
      Visible = False
    end
    object Label26: TLabel
      Left = 522
      Top = 186
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label41: TLabel
      Left = 545
      Top = 137
      Width = 101
      Height = 13
      Caption = 'Gostove noitve med'
      Visible = False
    end
    object Label42: TLabel
      Left = 704
      Top = 137
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label43: TLabel
      Left = 20
      Top = 83
      Width = 53
      Height = 13
      Caption = 'Izloi goste'
    end
    object Label44: TLabel
      Left = 523
      Top = 83
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label45: TLabel
      Left = 378
      Top = 83
      Width = 58
      Height = 13
      Alignment = taRightJustify
      Caption = 'Bivanje med'
      Visible = False
    end
    object Label46: TLabel
      Left = 20
      Top = 110
      Width = 88
      Height = 13
      Caption = 'Datum spremembe'
    end
    object Label47: TLabel
      Left = 363
      Top = 110
      Width = 73
      Height = 13
      Alignment = taRightJustify
      Caption = 'Spremenjeni po'
      Visible = False
    end
    object rgPromet: TRadioGroup
      Left = 132
      Top = 151
      Width = 200
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'NE'
        'DA')
      TabOrder = 20
      OnClick = rgPrometClick
    end
    object rgBivanja: TRadioGroup
      Left = 132
      Top = 124
      Width = 200
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'NE'
        'DA')
      TabOrder = 17
      OnClick = rgBivanjaClick
    end
    object rgSpremembe: TRadioGroup
      Left = 132
      Top = 97
      Width = 200
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'OMEJITEV')
      TabOrder = 15
      OnClick = rgSpremembeClick
    end
    object rgZadnjeBivanje: TRadioGroup
      Left = 132
      Top = 22
      Width = 200
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'OMEJITEV')
      TabOrder = 3
      OnClick = rgZadnjeBivanjeClick
    end
    object EditDatumOd: TMaskEdit
      Left = 441
      Top = 7
      Width = 40
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 6
      ParentFont = False
      TabOrder = 1
      Text = '  .  .'
      Visible = False
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 497
      Top = 7
      Width = 40
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 6
      ParentFont = False
      TabOrder = 2
      Text = '  .  .'
      Visible = False
      OnExit = EditDatumDoExit
    end
    object edLeta: TEdit
      Left = 441
      Top = 34
      Width = 55
      Height = 21
      TabOrder = 4
      Text = '3'
      OnChange = edLetaChange
    end
    object Edit1: TEdit
      Left = 497
      Top = 34
      Width = 40
      Height = 21
      Enabled = False
      TabOrder = 5
      Text = 'leta'
    end
    object cbDatum: TCheckBox
      Left = 542
      Top = 36
      Width = 110
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Datumsko obdobje'
      TabOrder = 6
      OnClick = cbDatumClick
    end
    object EditDatumBivaOd: TMaskEdit
      Left = 661
      Top = 34
      Width = 40
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 6
      ParentFont = False
      TabOrder = 7
      Text = '  .  .'
      Visible = False
      OnExit = EditDatumBivaOdExit
    end
    object EditDatumBivaDo: TMaskEdit
      Left = 717
      Top = 34
      Width = 40
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 6
      ParentFont = False
      TabOrder = 8
      Text = '  .  .'
      Visible = False
      OnExit = EditDatumBivaDoExit
    end
    object edDatumBivaOd: TwwDBDateTimePicker
      Left = 441
      Top = 57
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 9
      UnboundDataType = wwDTEdtDate
      OnChange = edDatumBivaOdChange
    end
    object edDatumBivaDo: TwwDBDateTimePicker
      Left = 535
      Top = 57
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 10
      UnboundDataType = wwDTEdtDate
    end
    object cbSamoNovi: TCheckBox
      Left = 639
      Top = 58
      Width = 110
      Height = 17
      Caption = 'Samo novi gosti'
      TabOrder = 11
      OnClick = cbDatumClick
    end
    object edBivaOd: TEdit
      Left = 441
      Top = 133
      Width = 40
      Height = 21
      TabOrder = 18
      Text = '0'
      Visible = False
      OnChange = edBivaOdChange
    end
    object edBivaDo: TEdit
      Left = 497
      Top = 133
      Width = 40
      Height = 21
      TabOrder = 19
      Text = '0'
      Visible = False
      OnChange = edBivaDoChange
    end
    object edNocOd: TEdit
      Left = 441
      Top = 160
      Width = 40
      Height = 21
      TabOrder = 21
      Text = '0'
      Visible = False
      OnChange = edNocOdChange
    end
    object edNocDo: TEdit
      Left = 497
      Top = 160
      Width = 40
      Height = 21
      TabOrder = 22
      Text = '0'
      Visible = False
      OnChange = edNocDoChange
    end
    object edPromOd: TEdit
      Left = 441
      Top = 182
      Width = 80
      Height = 21
      TabOrder = 23
      Text = '0'
      Visible = False
      OnChange = edPromOdChange
      OnEnter = edPromOdEnter
      OnExit = edPromOdExit
    end
    object edPromDo: TEdit
      Left = 535
      Top = 182
      Width = 80
      Height = 21
      TabOrder = 24
      Text = '0'
      Visible = False
      OnChange = edPromDoChange
      OnEnter = edPromDoEnter
      OnExit = edPromDoExit
    end
    object cbPromLetno: TCheckBox
      Left = 639
      Top = 183
      Width = 90
      Height = 17
      Caption = 'Promet na leto'
      TabOrder = 25
      Visible = False
      OnClick = cbDatumClick
    end
    object rgRojstniDan: TRadioGroup
      Left = 132
      Top = -5
      Width = 200
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      TabOrder = 0
      OnClick = rgRojstniDanClick
    end
    object edStNocOd: TEdit
      Left = 661
      Top = 133
      Width = 40
      Height = 21
      TabOrder = 26
      Text = '0'
      Visible = False
      OnChange = edStNocOdChange
    end
    object edStNocDo: TEdit
      Left = 717
      Top = 133
      Width = 40
      Height = 21
      TabOrder = 27
      Text = '0'
      Visible = False
      OnChange = edStNocDoChange
    end
    object rgIzloci: TRadioGroup
      Left = 132
      Top = 70
      Width = 200
      Height = 33
      Color = clBtnFace
      Columns = 2
      Ctl3D = True
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZLOI')
      ParentColor = False
      ParentCtl3D = False
      TabOrder = 12
      OnClick = rgIzlociClick
    end
    object edDatumIzlociOd: TwwDBDateTimePicker
      Left = 441
      Top = 79
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 13
      UnboundDataType = wwDTEdtDate
      Visible = False
      OnChange = edDatumBivaOdChange
    end
    object edDatumIzlociDo: TwwDBDateTimePicker
      Left = 535
      Top = 79
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 14
      UnboundDataType = wwDTEdtDate
      Visible = False
    end
    object edDatumSpremembe: TwwDBDateTimePicker
      Left = 441
      Top = 106
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 16
      UnboundDataType = wwDTEdtDate
      Visible = False
    end
    object Panel2: TPanel
      Left = 132
      Top = 62
      Width = 200
      Height = 13
      BevelOuter = bvNone
      TabOrder = 28
    end
  end
  object pnlCRM: TPanel
    Left = 0
    Top = 326
    Width = 897
    Height = 54
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 3
    object Label37: TLabel
      Left = 20
      Top = 37
      Width = 38
      Height = 13
      Caption = 'lan PZ'
    end
    object Label50: TLabel
      Left = 20
      Top = 12
      Width = 86
      Height = 13
      Caption = 'Obrazec podpisan'
    end
    object rgCRM: TRadioGroup
      Left = 132
      Top = 22
      Width = 295
      Height = 33
      Color = clBtnFace
      Columns = 3
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'DA'
        'NE')
      ParentColor = False
      TabOrder = 1
      OnClick = rgCRMClick
    end
    object rgObrazec: TRadioGroup
      Left = 132
      Top = -5
      Width = 200
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'DA')
      TabOrder = 0
      OnClick = rgObrazecClick
    end
    object Panel4: TPanel
      Left = 332
      Top = 21
      Width = 95
      Height = 5
      BevelOuter = bvNone
      TabOrder = 2
    end
  end
  object pnlObrat: TPanel
    Left = 0
    Top = 0
    Width = 897
    Height = 56
    Align = alTop
    TabOrder = 0
    object Label22: TLabel
      Left = 20
      Top = 10
      Width = 60
      Height = 14
      AutoSize = False
      Caption = 'Destinacija'
    end
    object Label49: TLabel
      Left = 20
      Top = 37
      Width = 60
      Height = 14
      AutoSize = False
      Caption = 'Obrat'
    end
    object rgObrat: TRadioGroup
      Left = 132
      Top = 22
      Width = 200
      Height = 33
      Color = clBtnFace
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      ParentColor = False
      TabOrder = 2
      OnClick = rgObratClick
    end
    object cbDestinac: TComboBox
      Left = 344
      Top = 4
      Width = 254
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 1
      Visible = False
      OnChange = cbDestinacChange
    end
    object cbObrat: TComboBox
      Left = 344
      Top = 30
      Width = 254
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 3
      OnChange = cbObratChange
    end
    object rgDest: TRadioGroup
      Left = 132
      Top = -5
      Width = 200
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSE'
        'IZBRANA')
      TabOrder = 0
      OnClick = rgDestClick
    end
  end
  object sqlGosti: TFDQuery
    Filtered = True
    OnCalcFields = sqlGostiCalcFields
    OnFilterRecord = sqlGostiFilterRecord
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select GOST.GOST_ID, GOST.NAZIV, GOST.PRIIMEK, GOST.IME,'
      '       GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ,'
      
        '       GOST.SPOL, GOST.DAT_ROJSTVA, GOST.SPOROCILA, GOST.INTERES' +
        ', GOST.PRIPADNOST, GOST.TEL, GOST.EMAIL,'
      
        '       GOST.SPREJET_OBRAZEC, GOST.CRM, GOST.STANJE, GOST.NIVO_CL' +
        'ANSTVA, rpad('#39' '#39', 250) as PONUDBE,'
      '       GOST.DATUM_SPREMEMBE, OSEBJE.NAZIV as OSEBA_SPREMEMBE,'
      
        '       DRZAVA.OZNAKA, DRZAVA.NAZIV as NAZIV_D, STATUS_GOSTA.NAZI' +
        'V as NAZIV_S,'
      '       trunc(MAX(PRIJAVA.DAT_PRI)) as DATUM_PRI,'
      '       MAX(PRIJAVA.DAT_ODH) as DATUM_ODH,'
      '       COUNT(PRIJAVA.PRIJAVA_ID) as BIVANJA,'
      '       SUM(PRIJAVA.DAT_ODH-trunc(PRIJAVA.DAT_PRI)) as ST_NOCI,'
      
        '       0.0 as Znesek,0.0 as Popust,0.0 as Nocitve,0.0 as Promet_' +
        'H,0.0 as Promet_D,0.0 as Promet_Z,'
      
        '       0.0 as Prom_0,0.0 as Prom_1,0.0 as Prom_2,0.0 as Prom_3,0' +
        '.0 as Prom_4,0.0 as Prom_5'
      'from GOST,DRZAVA,STATUS_GOSTA,OSEBJE,PRIJAVA'
      'where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID(+) and'
      '      GOST.OSEBA_ID_SPREMEMBE = OSEBJE.OSEBA_ID(+) and'
      '      GOST.GOST_ID = PRIJAVA.GOST_ID(+) and'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      'group by GOST.GOST_ID, GOST.NAZIV, GOST.PRIIMEK, GOST.IME,'
      '         GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ,'
      
        '         GOST.SPOL, GOST.DAT_ROJSTVA, GOST.SPOROCILA, GOST.INTER' +
        'ES, GOST.PRIPADNOST, GOST.TEL, GOST.EMAIL,'
      
        '         GOST.SPREJET_OBRAZEC, GOST.CRM, GOST.STANJE, GOST.NIVO_' +
        'CLANSTVA, OPOMBA2,'
      '         GOST.DATUM_SPREMEMBE, OSEBJE.NAZIV,'
      '         DRZAVA.OZNAKA, DRZAVA.NAZIV, STATUS_GOSTA.NAZIV'
      'order by GOST.NAZIV')
    Left = 604
    Top = 4
    object sqlGostiGOST_ID: TFloatField
      DisplayLabel = 'ID'
      FieldName = 'GOST_ID'
    end
    object sqlGostiPriimek_G: TStringField
      DisplayLabel = 'Priimek'
      DisplayWidth = 23
      FieldName = 'Priimek_G'
      Size = 30
      Calculated = True
    end
    object sqlGostiIme_G: TStringField
      DisplayLabel = 'Ime'
      DisplayWidth = 23
      FieldName = 'Ime_G'
      Size = 30
      Calculated = True
    end
    object sqlGostiNAZIV: TStringField
      DisplayLabel = 'Naziv gosta'
      FieldName = 'NAZIV'

      Visible = False
      Size = 50
    end
    object sqlGostiNOCITVE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Noitve'
      FieldName = 'NOCITVE'
    end
    object sqlGostiZNESEK: TFloatField
      DisplayLabel = 'Promet'
      DisplayWidth = 12
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlGostiPOPUST: TFloatField
      DisplayLabel = 'Popust'
      DisplayWidth = 12
      FieldName = 'POPUST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlGostiPROMET_H: TFloatField
      DisplayLabel = 'Hotelske stor.'
      DisplayWidth = 12
      FieldName = 'PROMET_H'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlGostiPROMET_D: TFloatField
      DisplayLabel = 'Dodatne stor.'
      DisplayWidth = 12
      FieldName = 'PROMET_D'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlGostiPROMET_Z: TFloatField
      DisplayLabel = 'Termalne stor.'
      DisplayWidth = 12
      FieldName = 'PROMET_Z'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlGostiNAS_ULICA: TStringField
      DisplayLabel = 'Naslov'
      FieldName = 'NAS_ULICA'

      Size = 30
    end
    object sqlGostiNAS_POSTA: TStringField
      DisplayLabel = 'Poata'
      FieldName = 'NAS_POSTA'

      Size = 9
    end
    object sqlGostiNAS_KRAJ: TStringField
      DisplayLabel = 'Naziv poate'
      DisplayWidth = 25
      FieldName = 'NAS_KRAJ'

      Size = 30
    end
    object sqlGostiOZNAKA: TStringField
      DisplayLabel = 'Dr~ava'
      FieldName = 'OZNAKA'

      Size = 5
    end
    object sqlGostiSPOL: TStringField
      DisplayLabel = 'Spol'
      FieldName = 'SPOL'

      Size = 1
    end
    object sqlGostiDAT_ROJSTVA: TDateTimeField
      DisplayLabel = 'Datum rojstva'
      FieldName = 'DAT_ROJSTVA'

    end
    object sqlGostiNAZIV_S: TStringField
      DisplayLabel = 'Status gosta'
      FieldName = 'NAZIV_S'
      Size = 30
    end
    object sqlGostiBIVANJA: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '`tevilo bivanj'
      FieldName = 'BIVANJA'
    end
    object sqlGostiST_NOCI: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '`tevilo noitev'
      FieldName = 'ST_NOCI'
    end
    object sqlGostiNAZIV_D: TStringField
      DisplayLabel = 'Naziv dr~ave'
      FieldName = 'NAZIV_D'
      Size = 40
    end
    object sqlGostiTEL: TStringField
      DisplayLabel = 'Telefon'
      FieldName = 'TEL'
      Size = 50
    end
    object sqlGostiEMAIL: TStringField
      DisplayLabel = 'E-mail'
      FieldName = 'EMAIL'
      Size = 50
    end
    object sqlGostiSPOROCILA: TStringField
      DisplayLabel = 'Sporoila'
      FieldName = 'SPOROCILA'

      Size = 1
    end
    object sqlGostiSporocPrek: TStringField
      DisplayLabel = 'Sporoila prek'
      FieldName = 'SporocPrek'
      Calculated = True
    end
    object sqlGostiDATUM_PRI: TDateTimeField
      FieldName = 'DATUM_PRI'
      Visible = False
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlGostiDATUM_ODH: TDateTimeField
      FieldName = 'DATUM_ODH'
      Visible = False
    end
    object sqlGostiPROM_0: TFloatField
      FieldName = 'PROM_0'
      Visible = False
    end
    object sqlGostiPROM_1: TFloatField
      FieldName = 'PROM_1'
      Visible = False
    end
    object sqlGostiPROM_2: TFloatField
      FieldName = 'PROM_2'
      Visible = False
    end
    object sqlGostiPROM_3: TFloatField
      FieldName = 'PROM_3'
      Visible = False
    end
    object sqlGostiPROM_4: TFloatField
      FieldName = 'PROM_4'
      Visible = False
    end
    object sqlGostiPROM_5: TFloatField
      FieldName = 'PROM_5'
      Visible = False
    end
    object sqlGostiPRIPADNOST: TStringField
      DisplayLabel = 'Pripadnost'
      FieldName = 'PRIPADNOST'
    end
    object sqlGostiINTERES: TFloatField
      FieldName = 'INTERES'
      Visible = False
    end
    object sqlGostiSPREJET_OBRAZEC: TStringField
      DisplayLabel = 'Obrazec podpisan'
      FieldName = 'SPREJET_OBRAZEC'
      Visible = False
      Size = 1
    end
    object sqlGostiCRM_STATUS: TStringField
      DisplayLabel = 'PZ status'
      FieldName = 'CRM_STATUS'
      Visible = False
      Calculated = True
    end
    object sqlGostiCRM: TFloatField
      DisplayLabel = 'PZ'
      FieldName = 'CRM'
      Visible = False
    end
    object sqlGostiSTANJE: TFloatField
      DisplayLabel = 'Stanje'
      FieldName = 'STANJE'
      Visible = False
    end
    object sqlGostiNIVO_CLANSTVA: TFloatField
      FieldName = 'NIVO_CLANSTVA'
      Visible = False
    end
    object sqlGostiPONUDBE: TStringField
      DisplayLabel = 'Ponudbe'
      DisplayWidth = 150
      FieldName = 'PONUDBE'
      Visible = False
      Size = 250
    end
    object sqlGostiPRIIMEK: TStringField
      FieldName = 'PRIIMEK'
      Visible = False
      Size = 40
    end
    object sqlGostiIME: TStringField
      FieldName = 'IME'
      Visible = False
      Size = 40
    end
    object sqlGostiDATUM_SPREMEMBE: TDateTimeField
      DisplayLabel = 'Datum spremembe'
      DisplayWidth = 19
      FieldName = 'DATUM_SPREMEMBE'
    end
    object sqlGostiOSEBA_SPREMEMBE: TStringField
      DisplayLabel = 'Oseba spremembe'
      FieldName = 'OSEBA_SPREMEMBE'
      Size = 50
    end
  end
  object dsGosti: TDataSource
    DataSet = sqlGosti
    Left = 674
    Top = 4
  end
  object sqlDrzava: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from DRZAVA'
      'order by NAZIV')
    ValidateWithMask = True
    Left = 762
    Top = 14
    object sqlDrzavaNAZIV: TStringField
      DisplayLabel = 'Drzava'
      DisplayWidth = 40
      FieldName = 'NAZIV'

      Size = 40
    end
    object sqlDrzavaOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      DisplayWidth = 5
      FieldName = 'OZNAKA'

      Size = 5
    end
    object sqlDrzavaDRZAVA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'DRZAVA_ID'

      Visible = False
    end
    object sqlDrzavaPRIVZET_JEZIK_SK: TFloatField
      DisplayWidth = 10
      FieldName = 'PRIVZET_JEZIK_SK'

      Visible = False
    end
    object sqlDrzavaVALUTA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'VALUTA_ID'

      Visible = False
    end
    object sqlDrzavaDRZAVA_ID_SURS: TFloatField
      DisplayWidth = 10
      FieldName = 'DRZAVA_ID_SURS'

      Visible = False
    end
    object sqlDrzavaNAZIV_SURS: TStringField
      DisplayWidth = 40
      FieldName = 'NAZIV_SURS'

      Visible = False
      Size = 40
    end
    object sqlDrzavaTITULA_M: TStringField
      DisplayWidth = 20
      FieldName = 'TITULA_M'

      Visible = False
    end
    object sqlDrzavaTITULA_Z: TStringField
      DisplayWidth = 20
      FieldName = 'TITULA_Z'

      Visible = False
    end
    object sqlDrzavaNAGOVOR_M: TStringField
      DisplayWidth = 30
      FieldName = 'NAGOVOR_M'

      Visible = False
      Size = 30
    end
    object sqlDrzavaNAGOVOR_Z: TStringField
      DisplayWidth = 30
      FieldName = 'NAGOVOR_Z'

      Visible = False
      Size = 30
    end
    object sqlDrzavaNARODNOST: TStringField
      DisplayWidth = 30
      FieldName = 'NARODNOST'

      Visible = False
      Size = 30
    end
  end
  object sqlTip_prostora: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select TIP_PROSTOR_ID,NAZIV from TIP_PROSTOR'
      'where VRSTA_PROSTORA=0'
      'order by NAZIV')
    ValidateWithMask = True
    Left = 846
    Top = 8
    object sqlTip_prostoraTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'

    end
    object sqlTip_prostoraNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 30
    end
  end
end
