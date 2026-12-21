object frmStat_gosti: TfrmStat_gosti
  Left = 368
  Top = 10
  ActiveControl = pnl_SMS
  Caption = 'STATISTIKA GOSTOV'
  ClientHeight = 878
  ClientWidth = 1085
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 859
    Width = 1085
    Height = 19
    Panels = <>
    ExplicitTop = 858
    ExplicitWidth = 1081
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 823
    Width = 1085
    Height = 36
    Align = alBottom
    TabOrder = 9
    ExplicitTop = 822
    ExplicitWidth = 1081
    DesignSize = (
      1085
      36)
    object btnVsebinaGosta: TSpeedButton
      Left = 278
      Top = 6
      Width = 105
      Height = 25
      Caption = 'Vsebina gosta'
      ImageIndex = 385
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      OnClick = btnVsebinaGostaClick
    end
    object btnPodatGosta: TSpeedButton
      Left = 389
      Top = 6
      Width = 105
      Height = 25
      Caption = 'Podatki gosta'
      ImageIndex = 386
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      OnClick = btnPodatGostaClick
    end
    object btnCancel: TBitBtn
      Left = 1000
      Top = 5
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 996
    end
    object btnTiskaj: TBitBtn
      Left = 93
      Top = 6
      Width = 80
      Height = 25
      Caption = 'Tiskaj'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnTiskajClick
    end
    object BitBtn1: TBitBtn
      Left = 9
      Top = 6
      Width = 80
      Height = 25
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 177
      Top = 6
      Width = 80
      Height = 25
      Caption = 'Po'#353'lji SMS'
      ImageIndex = 437
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 3
      OnClick = BitBtn2Click
    end
  end
  object grdGosti: TDBGrid
    Left = 0
    Top = 680
    Width = 1085
    Height = 113
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsGosti
    DrawingStyle = gdsClassic
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick]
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
        Expanded = False
        FieldName = 'GOST_ID'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Priimek_G'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Ime_G'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAS_ULICA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAS_POSTA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAS_KRAJ'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OZNAKA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SPOL'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DAT_ROJSTVA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV_S'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV_D'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TEL'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TEL_GSM'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EMAIL'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SPOROCILA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SporocPrek'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_SPREMEMBE'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OSEBA_SPREMEMBE'
        Visible = True
      end
      item
        Expanded = False
        Visible = True
      end>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 82
    Width = 1085
    Height = 191
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitWidth = 1081
    object Label3: TLabel
      Left = 70
      Top = 6
      Width = 56
      Height = 13
      Alignment = taRightJustify
      Caption = 'Vrsta gosta:'
    end
    object Label2: TLabel
      Left = 64
      Top = 31
      Width = 62
      Height = 13
      Alignment = taRightJustify
      Caption = 'Status gosta:'
    end
    object Label16: TLabel
      Left = 79
      Top = 53
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Tip gosta:'
    end
    object Label19: TLabel
      Left = 61
      Top = 79
      Width = 65
      Height = 13
      Alignment = taRightJustify
      Caption = 'Tip programa:'
    end
    object Label27: TLabel
      Left = 67
      Top = 125
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Tip prostora:'
    end
    object Label28: TLabel
      Left = 360
      Top = 127
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Tip prostora:'
      Visible = False
    end
    object lblStoritve: TLabel
      Left = 632
      Top = 151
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
      Left = 56
      Top = 101
      Width = 70
      Height = 13
      Alignment = taRightJustify
      Caption = 'Prodajni kanal:'
    end
    object Label48: TLabel
      Left = 760
      Top = 55
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object Label1: TLabel
      Left = 760
      Top = 31
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object Label17: TLabel
      Left = 760
      Top = 79
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object Label20: TLabel
      Left = 760
      Top = 103
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object Label5: TLabel
      Left = 40
      Top = 152
      Width = 86
      Height = 13
      Alignment = taRightJustify
      Caption = 'Po'#353'iljanje sporo'#269'il:'
    end
    object Label35: TLabel
      Left = 95
      Top = 175
      Width = 31
      Height = 13
      Alignment = taRightJustify
      Caption = 'E-mail:'
    end
    object rgEmail: TRadioGroup
      Left = 132
      Top = 168
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'VPISAN')
      ParentBackground = False
      ParentColor = False
      TabOrder = 17
      OnClick = rgEmailClick
    end
    object rgSporocila: TRadioGroup
      Left = 132
      Top = 144
      Width = 393
      Height = 26
      Color = clBtnFace
      Columns = 4
      DefaultHeaderFont = False
      Enabled = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'DA'
        'DA + ??'
        'NE')
      ParentBackground = False
      ParentColor = False
      TabOrder = 16
      OnClick = rgSporocilaClick
    end
    object rgTip_prostora: TRadioGroup
      Left = 132
      Top = 120
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      ParentBackground = False
      ParentColor = False
      TabOrder = 13
      OnClick = rgTip_prostoraClick
    end
    object rgProdKanal: TRadioGroup
      Left = 132
      Top = 96
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      ParentBackground = False
      ParentColor = False
      TabOrder = 11
      OnClick = rgProdKanalClick
    end
    object rgTip_program: TRadioGroup
      Left = 132
      Top = 72
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      ParentBackground = False
      ParentColor = False
      TabOrder = 9
      OnClick = rgTip_programClick
    end
    object rgTip_gosta: TRadioGroup
      Left = 132
      Top = 48
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      ParentBackground = False
      ParentColor = False
      TabOrder = 7
      OnClick = rgTip_gostaClick
    end
    object rgStatus: TRadioGroup
      Left = 132
      Top = 24
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      ParentBackground = False
      ParentColor = False
      TabOrder = 3
      OnClick = rgStatusClick
    end
    object rgVrsta: TRadioGroup
      Left = 132
      Top = 0
      Width = 295
      Height = 26
      Color = clBtnFace
      Columns = 3
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'DOMA'#268'I'
        'TUJI')
      ParentBackground = False
      ParentColor = False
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
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbDrzavaChange
    end
    object cbDrzava: TCheckBox
      Left = 434
      Top = 6
      Width = 81
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Izbira dr'#382'ave'
      TabOrder = 1
      Visible = False
      OnClick = cbDrzavaClick
    end
    object cbStoritve: TCheckBox
      Left = 632
      Top = 127
      Width = 175
      Height = 17
      Caption = 'Omejitev na pripadajo'#269'e storitve'
      TabOrder = 15
      Visible = False
      OnClick = cbStoritveClick
    end
    object edTipiG: TEdit
      Left = 344
      Top = 52
      Width = 410
      Height = 21
      ReadOnly = True
      TabOrder = 8
      Visible = False
      OnKeyDown = edTipiGKeyDown
    end
    object edStatG: TEdit
      Left = 344
      Top = 28
      Width = 410
      Height = 21
      ReadOnly = True
      TabOrder = 4
      Visible = False
      OnKeyDown = edStatGKeyDown
    end
    object edTipiP: TEdit
      Left = 344
      Top = 76
      Width = 410
      Height = 21
      ReadOnly = True
      TabOrder = 10
      Visible = False
      OnKeyDown = edTipiPKeyDown
    end
    object edTipiPK: TEdit
      Left = 344
      Top = 100
      Width = 410
      Height = 21
      ReadOnly = True
      TabOrder = 12
      Visible = False
      OnKeyDown = edTipiPKKeyDown
    end
    object Panel3: TPanel
      Left = 531
      Top = 164
      Width = 193
      Height = 5
      BevelOuter = bvNone
      TabOrder = 18
    end
    object cmbTip_prostora: TwwDBLookupCombo
      Left = 426
      Top = 123
      Width = 200
      Height = 21
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'30'#9'Naziv tipa gosta'#9'F')
      LookupTable = sqlTip_prostora
      LookupField = 'NAZIV'
      Style = csDropDownList
      TabOrder = 14
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbTip_prostoraChange
      OnExit = cmbTip_prostoraExit
    end
    object cbClan: TCheckBox
      Left = 840
      Top = 30
      Width = 111
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Datum v'#269'lanitve po'
      TabOrder = 5
      Visible = False
      OnClick = cbClanClick
    end
    object edDatumClan: TwwDBDateTimePicker
      Left = 957
      Top = 28
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 6
      UnboundDataType = wwDTEdtDate
      Visible = False
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 793
    Width = 1085
    Height = 30
    Align = alBottom
    TabOrder = 8
    ExplicitTop = 792
    ExplicitWidth = 1081
    object Label7: TLabel
      Left = 284
      Top = 9
      Width = 93
      Height = 13
      Caption = #352'TEVILO GOSTOV'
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
    Top = 604
    Width = 1085
    Height = 25
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 5
    ExplicitWidth = 1081
    object Label30: TLabel
      Left = 52
      Top = 6
      Width = 74
      Height = 13
      Alignment = taRightJustify
      Caption = 'Izbira kreditorja:'
    end
    object Label31: TLabel
      Left = 399
      Top = 7
      Width = 36
      Height = 13
      Alignment = taRightJustify
      Caption = 'Kreditor'
      Visible = False
    end
    object Label32: TLabel
      Left = 763
      Top = 6
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object edOdKred: TEdit
      Left = 441
      Top = 2
      Width = 45
      Height = 21
      ReadOnly = True
      TabOrder = 1
      Text = 'edOdKred'
      Visible = False
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 492
      Top = 2
      Width = 265
      Height = 21
      Enabled = False
      TabOrder = 2
      Text = 'NazivOdKred'
      Visible = False
    end
    object rgKredit: TRadioGroup
      Left = 132
      Top = 0
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      ParentBackground = False
      ParentColor = False
      TabOrder = 0
      OnClick = rgKreditClick
    end
  end
  object pnlCenik: TPanel
    Left = 0
    Top = 629
    Width = 1085
    Height = 51
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 6
    ExplicitWidth = 1081
    object Label29: TLabel
      Left = 63
      Top = 6
      Width = 63
      Height = 13
      Alignment = taRightJustify
      Caption = 'Izbira cenika:'
    end
    object Label33: TLabel
      Left = 361
      Top = 6
      Width = 75
      Height = 13
      Alignment = taRightJustify
      Caption = 'Cenik, pogodba'
      Visible = False
    end
    object Label34: TLabel
      Left = 620
      Top = 6
      Width = 195
      Height = 13
      Caption = '(F2 - seznam ali niz pogodb: '#353't.1, '#353't.2, ..  )'
      Visible = False
    end
    object Label56: TLabel
      Left = 45
      Top = 32
      Width = 81
      Height = 13
      Alignment = taRightJustify
      Caption = 'Dodatne storitve:'
    end
    object Label57: TLabel
      Left = 762
      Top = 29
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object rgDodStor: TRadioGroup
      Left = 132
      Top = 24
      Width = 200
      Height = 26
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSE'
        'IZBRANE')
      TabOrder = 2
      OnClick = rgDodStorClick
    end
    object edSifCeniki: TEdit
      Left = 441
      Top = 1
      Width = 173
      Height = 21
      TabOrder = 1
      Visible = False
      OnExit = edSifCenikiExit
      OnKeyDown = edSifCenikiKeyDown
    end
    object edDodStor: TEdit
      Left = 346
      Top = 26
      Width = 410
      Height = 21
      ReadOnly = True
      TabOrder = 3
      Visible = False
      OnKeyDown = edDodStorKeyDown
    end
    object rgCenik: TRadioGroup
      Left = 132
      Top = 0
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'RACK ceniki')
      ParentBackground = False
      ParentColor = False
      TabOrder = 0
      OnClick = rgCenikClick
    end
  end
  object pnlPonudbe: TPanel
    Left = 0
    Top = 273
    Width = 1085
    Height = 49
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 2
    ExplicitWidth = 1081
    object Label39: TLabel
      Left = 37
      Top = 30
      Width = 89
      Height = 13
      Alignment = taRightJustify
      Caption = 'Dodatne ponudbe:'
    end
    object Label38: TLabel
      Left = 760
      Top = 30
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object Label40: TLabel
      Left = 16
      Top = 6
      Width = 110
      Height = 13
      Alignment = taRightJustify
      Caption = 'Po'#353'iljanje sporo'#269'il prek:'
    end
    object rgPonudbe: TRadioGroup
      Left = 132
      Top = 24
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      ParentBackground = False
      ParentColor = False
      TabOrder = 1
      OnClick = rgPonudbeClick
    end
    object edPonudbe: TEdit
      Left = 344
      Top = 28
      Width = 410
      Height = 21
      ReadOnly = True
      TabOrder = 2
      Visible = False
      OnKeyDown = edPonudbeKeyDown
    end
    object rgVia: TRadioGroup
      Left = 132
      Top = 0
      Width = 393
      Height = 26
      Color = clBtnFace
      Columns = 4
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'PO'#352'TA'
        'E-MAIL'
        'TELEFON')
      ParentBackground = False
      ParentColor = False
      TabOrder = 0
      OnClick = rgViaClick
    end
  end
  object pnlPromet: TPanel
    Left = 0
    Top = 372
    Width = 1085
    Height = 232
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 4
    ExplicitWidth = 1081
    object Label4: TLabel
      Left = 31
      Top = 6
      Width = 95
      Height = 13
      Alignment = taRightJustify
      Caption = 'Izbira rojstnega dne:'
    end
    object Label10: TLabel
      Left = 359
      Top = 6
      Width = 76
      Height = 13
      Alignment = taRightJustify
      Caption = 'Rojstni dan med'
      Visible = False
    end
    object Label6: TLabel
      Left = 484
      Top = 7
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label8: TLabel
      Left = 53
      Top = 56
      Width = 73
      Height = 13
      Alignment = taRightJustify
      Caption = 'Zadnje bivanje:'
    end
    object Label11: TLabel
      Left = 342
      Top = 53
      Width = 94
      Height = 13
      Alignment = taRightJustify
      Caption = 'Zadnje bivanje pred'
    end
    object Label18: TLabel
      Left = 704
      Top = 53
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label15: TLabel
      Left = 523
      Top = 76
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label9: TLabel
      Left = 30
      Top = 146
      Width = 96
      Height = 13
      Alignment = taRightJustify
      Caption = 'Prikaz '#353'tevila bivanj:'
    end
    object Label12: TLabel
      Left = 377
      Top = 146
      Width = 58
      Height = 13
      Alignment = taRightJustify
      Caption = 'Bivanja med'
      Visible = False
    end
    object Label13: TLabel
      Left = 484
      Top = 144
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label21: TLabel
      Left = 53
      Top = 169
      Width = 73
      Height = 13
      Alignment = taRightJustify
      Caption = 'Prikaz prometa:'
    end
    object Label23: TLabel
      Left = 376
      Top = 169
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'No'#269'itve med'
      Visible = False
    end
    object Label24: TLabel
      Left = 484
      Top = 169
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label25: TLabel
      Left = 374
      Top = 193
      Width = 62
      Height = 13
      Alignment = taRightJustify
      Caption = 'Prometa med'
      Visible = False
    end
    object Label26: TLabel
      Left = 523
      Top = 193
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label41: TLabel
      Left = 554
      Top = 144
      Width = 101
      Height = 13
      Caption = 'Gostove no'#269'itve med'
      Visible = False
    end
    object Label42: TLabel
      Left = 704
      Top = 144
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label43: TLabel
      Left = 70
      Top = 99
      Width = 56
      Height = 13
      Alignment = taRightJustify
      Caption = 'Izlo'#269'i goste:'
    end
    object Label44: TLabel
      Left = 523
      Top = 99
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label45: TLabel
      Left = 377
      Top = 99
      Width = 58
      Height = 13
      Alignment = taRightJustify
      Caption = 'Bivanje med'
      Visible = False
    end
    object Label46: TLabel
      Left = 35
      Top = 123
      Width = 91
      Height = 13
      Alignment = taRightJustify
      Caption = 'Datum spremembe:'
    end
    object Label47: TLabel
      Left = 362
      Top = 123
      Width = 73
      Height = 13
      Alignment = taRightJustify
      Caption = 'Spremenjeni po'
      Visible = False
    end
    object Label51: TLabel
      Left = 29
      Top = 29
      Width = 97
      Height = 13
      Alignment = taRightJustify
      Caption = 'Izbira starost gostov:'
    end
    object Label52: TLabel
      Left = 379
      Top = 30
      Width = 56
      Height = 13
      Alignment = taRightJustify
      Caption = 'Starost med'
      Visible = False
    end
    object Label53: TLabel
      Left = 484
      Top = 31
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object rgZadnjeBivanje: TRadioGroup
      Left = 132
      Top = 48
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'OMEJITEV')
      ParentBackground = False
      ParentColor = False
      TabOrder = 6
      OnClick = rgZadnjeBivanjeClick
    end
    object rgStarost: TRadioGroup
      Left = 132
      Top = 24
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      ParentBackground = False
      ParentColor = False
      TabOrder = 3
      OnClick = rgStarostClick
    end
    object rgPromet: TRadioGroup
      Left = 132
      Top = 164
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'NE'
        'DA')
      ParentBackground = False
      ParentColor = False
      TabOrder = 23
      OnClick = rgPrometClick
    end
    object rgBivanja: TRadioGroup
      Left = 132
      Top = 140
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'NE'
        'DA')
      ParentBackground = False
      ParentColor = False
      TabOrder = 20
      OnClick = rgBivanjaClick
    end
    object rgSpremembe: TRadioGroup
      Left = 132
      Top = 116
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'OMEJITEV')
      ParentBackground = False
      ParentColor = False
      TabOrder = 18
      OnClick = rgSpremembeClick
    end
    object EditDatumOd: TMaskEdit
      Left = 441
      Top = 3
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
      Text = '  . /.'
      Visible = False
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 499
      Top = 3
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
      Text = '  . /.'
      Visible = False
      OnExit = EditDatumDoExit
    end
    object edLeta: TEdit
      Left = 441
      Top = 49
      Width = 55
      Height = 21
      TabOrder = 7
      Text = '3'
      OnChange = edLetaChange
    end
    object Edit1: TEdit
      Left = 499
      Top = 49
      Width = 40
      Height = 21
      Enabled = False
      TabOrder = 8
      Text = 'leta'
    end
    object cbDatum: TCheckBox
      Left = 545
      Top = 49
      Width = 112
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Datumsko obdobje'
      TabOrder = 9
      OnClick = cbDatumClick
    end
    object EditDatumBivaOd: TMaskEdit
      Left = 661
      Top = 49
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
      TabOrder = 10
      Text = '  . /.'
      Visible = False
      OnExit = EditDatumBivaOdExit
    end
    object EditDatumBivaDo: TMaskEdit
      Left = 719
      Top = 49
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
      TabOrder = 11
      Text = '  . /.'
      Visible = False
      OnExit = EditDatumBivaDoExit
    end
    object edDatumBivaOd: TwwDBDateTimePicker
      Left = 441
      Top = 72
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 12
      UnboundDataType = wwDTEdtDate
      OnChange = edDatumBivaOdChange
    end
    object edDatumBivaDo: TwwDBDateTimePicker
      Left = 538
      Top = 72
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
    end
    object cbSamoNovi: TCheckBox
      Left = 639
      Top = 72
      Width = 110
      Height = 17
      Caption = 'Samo novi gosti'
      TabOrder = 14
      OnClick = cbDatumClick
    end
    object edBivaOd: TEdit
      Left = 441
      Top = 142
      Width = 40
      Height = 21
      TabOrder = 21
      Text = '0'
      Visible = False
      OnChange = edBivaOdChange
    end
    object edBivaDo: TEdit
      Left = 497
      Top = 142
      Width = 40
      Height = 21
      TabOrder = 22
      Text = '0'
      Visible = False
      OnChange = edBivaDoChange
    end
    object edNocOd: TEdit
      Left = 441
      Top = 166
      Width = 40
      Height = 21
      TabOrder = 24
      Text = '0'
      Visible = False
      OnChange = edNocOdChange
    end
    object edNocDo: TEdit
      Left = 497
      Top = 166
      Width = 40
      Height = 21
      TabOrder = 25
      Text = '0'
      Visible = False
      OnChange = edNocDoChange
    end
    object edPromOd: TEdit
      Left = 441
      Top = 190
      Width = 80
      Height = 21
      TabOrder = 26
      Text = '0'
      Visible = False
      OnChange = edPromOdChange
      OnEnter = edPromOdEnter
      OnExit = edPromOdExit
    end
    object edPromDo: TEdit
      Left = 538
      Top = 190
      Width = 80
      Height = 21
      TabOrder = 27
      Text = '0'
      Visible = False
      OnChange = edPromDoChange
      OnEnter = edPromDoEnter
      OnExit = edPromDoExit
    end
    object cbPromLetno: TCheckBox
      Left = 624
      Top = 212
      Width = 90
      Height = 17
      Caption = 'Promet na leto'
      TabOrder = 28
      Visible = False
    end
    object rgRojstniDan: TRadioGroup
      Left = 132
      Top = 0
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      ParentBackground = False
      ParentColor = False
      TabOrder = 0
      OnClick = rgRojstniDanClick
    end
    object edStNocOd: TEdit
      Left = 661
      Top = 142
      Width = 40
      Height = 21
      TabOrder = 29
      Text = '0'
      Visible = False
      OnChange = edStNocOdChange
    end
    object edStNocDo: TEdit
      Left = 717
      Top = 142
      Width = 40
      Height = 21
      TabOrder = 30
      Text = '0'
      Visible = False
      OnChange = edStNocDoChange
    end
    object rgIzloci: TRadioGroup
      Left = 132
      Top = 92
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      Ctl3D = True
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZLO'#268'I')
      ParentBackground = False
      ParentColor = False
      ParentCtl3D = False
      TabOrder = 15
      OnClick = rgIzlociClick
    end
    object edDatumIzlociOd: TwwDBDateTimePicker
      Left = 441
      Top = 96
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
      OnChange = edDatumBivaOdChange
    end
    object edDatumIzlociDo: TwwDBDateTimePicker
      Left = 538
      Top = 96
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 17
      UnboundDataType = wwDTEdtDate
      Visible = False
    end
    object edDatumSpremembe: TwwDBDateTimePicker
      Left = 441
      Top = 119
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 19
      UnboundDataType = wwDTEdtDate
      Visible = False
    end
    object Panel2: TPanel
      Left = 132
      Top = 80
      Width = 200
      Height = 13
      BevelOuter = bvNone
      TabOrder = 31
    end
    object cbPromRacuni: TCheckBox
      Left = 624
      Top = 189
      Width = 138
      Height = 17
      Caption = 'Promet samo iz ra'#269'unov'
      Checked = True
      State = cbChecked
      TabOrder = 32
      Visible = False
    end
    object edStarostOd: TEdit
      Left = 441
      Top = 26
      Width = 40
      Height = 21
      TabOrder = 4
      Text = '0'
      Visible = False
      OnChange = edStarostOdChange
    end
    object edStarostDo: TEdit
      Left = 499
      Top = 26
      Width = 40
      Height = 21
      TabOrder = 5
      Text = '0'
      Visible = False
      OnChange = edStarostDoChange
    end
    object cbJeBilPrijavljen: TCheckBox
      Left = 565
      Top = 6
      Width = 90
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Je bil v hotelu'
      TabOrder = 33
      Visible = False
    end
  end
  object pnlCRM: TPanel
    Left = 0
    Top = 322
    Width = 1085
    Height = 50
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 3
    ExplicitWidth = 1081
    object Label37: TLabel
      Left = 85
      Top = 32
      Width = 41
      Height = 13
      Alignment = taRightJustify
      Caption = #268'lan PZ:'
    end
    object Label50: TLabel
      Left = 37
      Top = 6
      Width = 89
      Height = 13
      Alignment = taRightJustify
      Caption = 'Obrazec podpisan:'
    end
    object rgCRM: TRadioGroup
      Left = 132
      Top = 24
      Width = 295
      Height = 26
      Color = clBtnFace
      Columns = 3
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'DA'
        'NE')
      ParentBackground = False
      ParentColor = False
      TabOrder = 1
      OnClick = rgCRMClick
    end
    object rgObrazec: TRadioGroup
      Left = 132
      Top = 0
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'DA')
      ParentBackground = False
      ParentColor = False
      TabOrder = 0
      OnClick = rgObrazecClick
    end
    object Panel4: TPanel
      Left = 338
      Top = 17
      Width = 95
      Height = 5
      BevelOuter = bvNone
      TabOrder = 2
    end
  end
  object pnlObrat: TPanel
    Left = 0
    Top = 0
    Width = 1085
    Height = 53
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1081
    object Label22: TLabel
      Left = 66
      Top = 8
      Width = 60
      Height = 14
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Destinacija:'
    end
    object Label49: TLabel
      Left = 66
      Top = 34
      Width = 60
      Height = 14
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Obrat:'
    end
    object rgObrat: TRadioGroup
      Left = 132
      Top = 26
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      ParentBackground = False
      ParentColor = False
      TabOrder = 2
      OnClick = rgObratClick
    end
    object cbDestinac: TComboBox
      Left = 344
      Top = 5
      Width = 254
      Height = 21
      Style = csDropDownList
      DropDownCount = 10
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
      DropDownCount = 45
      TabOrder = 3
      OnChange = cbObratChange
    end
    object rgDest: TRadioGroup
      Left = 132
      Top = 2
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSE'
        'IZBRANA')
      ParentBackground = False
      ParentColor = False
      TabOrder = 0
      OnClick = rgDestClick
    end
  end
  object pnlKategorij: TPanel
    Left = 0
    Top = 53
    Width = 1085
    Height = 29
    Align = alTop
    TabOrder = 11
    ExplicitWidth = 1081
    object Label54: TLabel
      Left = 66
      Top = 6
      Width = 60
      Height = 14
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Kategorija:'
    end
    object Label55: TLabel
      Left = 760
      Top = 6
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object rgKategorija: TRadioGroup
      Left = 132
      Top = 1
      Width = 200
      Height = 26
      Color = clBtnFace
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSE'
        'IZBRANE')
      ParentBackground = False
      ParentColor = False
      TabOrder = 0
      OnClick = rgKategorijaClick
    end
    object edKategorij: TEdit
      Left = 344
      Top = 3
      Width = 410
      Height = 21
      ReadOnly = True
      TabOrder = 1
      Visible = False
      OnKeyDown = edKategorijKeyDown
    end
  end
  object pnl_SMS: TROS_L_okno
    Left = 651
    Top = 423
    Width = 461
    Height = 257
    Caption = 'Po'#353'lji SMS'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 12
    object Panel5: TPanel
      Left = 1
      Top = 198
      Width = 455
      Height = 38
      Align = alBottom
      TabOrder = 0
      DesignSize = (
        455
        38)
      object BtnOK: TBitBtn
        Left = 223
        Top = 6
        Width = 75
        Height = 25
        Anchors = [akRight, akBottom]
        Caption = 'Potrdi'
        ImageIndex = 3
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        TabOrder = 0
        OnClick = BtnOKClick
      end
      object BitBtn3: TBitBtn
        Left = 323
        Top = 6
        Width = 75
        Height = 25
        Anchors = [akRight, akBottom]
        Cancel = True
        Caption = 'Prekli'#269'i'
        ImageIndex = 4
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        TabOrder = 1
        OnClick = BitBtn3Click
      end
    end
    object Panel8: TPanel
      Left = 1
      Top = 1
      Width = 455
      Height = 197
      Align = alClient
      TabOrder = 1
      object Label59: TLabel
        Left = 10
        Top = 13
        Width = 58
        Height = 16
        Alignment = taRightJustify
        Caption = 'Sporo'#269'ilo:'
      end
      object cxMemo1: TcxMemo
        Left = 80
        Top = 13
        Properties.MaxLength = 250
        TabOrder = 0
        Height = 168
        Width = 337
      end
    end
  end
  object sqlGosti: TFDQuery
    OnCalcFields = sqlGostiCalcFields
    Filtered = True
    OnFilterRecord = sqlGostiFilterRecord
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select GOST.GOST_ID, GOST.NAZIV, GOST.PRIIMEK, GOST.IME,'
      '       GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ,'
      
        '       GOST.SPOL, GOST.DAT_ROJSTVA, GOST.SPOROCILA, GOST.SPOROCI' +
        'LA_PREK, GOST.PRIPADNOST, GOST.TEL, GOST.TEL_GSM, GOST.EMAIL,'
      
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
      
        '         GOST.SPOL, GOST.DAT_ROJSTVA, GOST.SPOROCILA, GOST.SPORO' +
        'CILA_PREK, GOST.PRIPADNOST, GOST.TEL, GOST.TEL_GSM, GOST.EMAIL,'
      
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
      FieldKind = fkCalculated
      FieldName = 'Priimek_G'
      Size = 30
      Calculated = True
    end
    object sqlGostiIme_G: TStringField
      DisplayLabel = 'Ime'
      DisplayWidth = 23
      FieldKind = fkCalculated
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
      DisplayLabel = 'No'#269'itve'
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
      DisplayLabel = 'Po'#353'ta'
      FieldName = 'NAS_POSTA'
      Size = 9
    end
    object sqlGostiNAS_KRAJ: TStringField
      DisplayLabel = 'Naziv po'#353'te'
      DisplayWidth = 25
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object sqlGostiOZNAKA: TStringField
      DisplayLabel = 'Dr'#382'ava'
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
      DisplayLabel = #352'tevilo bivanj'
      FieldName = 'BIVANJA'
    end
    object sqlGostiST_NOCI: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352'tevilo no'#269'itev'
      FieldName = 'ST_NOCI'
    end
    object sqlGostiNAZIV_D: TStringField
      DisplayLabel = 'Naziv dr'#382'ave'
      FieldName = 'NAZIV_D'
      Size = 40
    end
    object sqlGostiTEL: TStringField
      DisplayLabel = 'Telefon'
      DisplayWidth = 30
      FieldName = 'TEL'
      Size = 50
    end
    object sqlGostiTEL_GSM: TStringField
      DisplayLabel = 'GSM'
      DisplayWidth = 30
      FieldName = 'TEL_GSM'
      Size = 50
    end
    object sqlGostiEMAIL: TStringField
      DisplayLabel = 'E-mail'
      FieldName = 'EMAIL'
      Size = 50
    end
    object sqlGostiSPOROCILA: TStringField
      DisplayLabel = 'Sporo'#269'ila'
      FieldName = 'SPOROCILA'
      Size = 1
    end
    object sqlGostiSporocPrek: TStringField
      DisplayLabel = 'Sporo'#269'ila prek'
      FieldKind = fkCalculated
      FieldName = 'SporocPrek'
      Size = 30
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
    object sqlGostiSPREJET_OBRAZEC: TStringField
      DisplayLabel = 'Obrazec podpisan'
      FieldName = 'SPREJET_OBRAZEC'
      Visible = False
      Size = 1
    end
    object sqlGostiCRM_STATUS: TStringField
      DisplayLabel = 'PZ status'
      FieldKind = fkCalculated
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
    object sqlGostiSPOROCILA_PREK: TStringField
      FieldName = 'SPOROCILA_PREK'
      Visible = False
      Size = 5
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
