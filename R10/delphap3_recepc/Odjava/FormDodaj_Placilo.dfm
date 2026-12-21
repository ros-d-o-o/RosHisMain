object frmDodaj_Placilo: TfrmDodaj_Placilo
  AlignWithMargins = True
  Left = 100
  Top = 75
  BorderIcons = [biSystemMenu]
  Caption = 'Dodajanje Pla'#269'ila'
  ClientHeight = 499
  ClientWidth = 537
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  Scaled = False
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 16
  object pnlZnesek: TPanel
    Left = 0
    Top = 0
    Width = 537
    Height = 73
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitWidth = 533
    object Label1: TLabel
      Left = 5
      Top = 16
      Width = 85
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Vrsta pla'#269'ila:'
    end
    object Label2: TLabel
      Left = 16
      Top = 48
      Width = 74
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Znesek:'
      FocusControl = DBEditZnesek
    end
    object lblCrta: TLabel
      Left = 260
      Top = 51
      Width = 12
      Height = 16
      Caption = '---'
      Visible = False
    end
    object DBEditZnesek: TDBEdit
      Left = 96
      Top = 43
      Width = 105
      Height = 24
      DataField = 'DEVIZNI_ZNESEK'
      DataSource = dmOdjava.dsRacuni_plac
      TabOrder = 1
      OnEnter = DBEditZnesekEnter
      OnExit = DBEditZnesekExit
      OnKeyDown = DBEditZnesekKeyDown
    end
    object DBLCombVrstaPlac: TwwDBLookupCombo
      Left = 96
      Top = 13
      Width = 184
      Height = 24
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'TIP_PLACILO'#9'20'#9'Tip pla'#269'ila')
      DataField = 'TIP_PLACILO_ID'
      DataSource = dmOdjava.dsRacuni_plac
      LookupTable = dmOdjava.wtblTip_placil
      LookupField = 'TIP_PLACILO_ID'
      Options = [loRowLines]
      Style = csDropDownList
      TabOrder = 0
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = DBLCombVrstaPlacChange
      OnEnter = DBLCombVrstaPlacEnter
      OnExit = DBLCombVrstaPlacExit
      OnKeyDown = DBEditZnesekKeyDown
    end
    object DBEditValuta: TDBEdit
      Left = 207
      Top = 43
      Width = 37
      Height = 24
      DataField = 'OznakaValute'
      DataSource = dmOdjava.dsRacuni_plac
      Enabled = False
      TabOrder = 2
      OnKeyDown = DBEditZnesekKeyDown
    end
    object DBEditZnes: TDBEdit
      Left = 286
      Top = 43
      Width = 90
      Height = 24
      DataField = 'ZNESEK'
      DataSource = dmOdjava.dsRacuni_plac
      Enabled = False
      TabOrder = 3
      Visible = False
      OnExit = DBEditZnesekExit
      OnKeyDown = DBEditZnesekKeyDown
    end
    object EditValuta: TEdit
      Left = 382
      Top = 43
      Width = 37
      Height = 24
      Enabled = False
      TabOrder = 4
      Text = 'SIT'
      Visible = False
    end
  end
  object pnlPartner: TPanel
    Left = 0
    Top = 106
    Width = 537
    Height = 33
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 2
    ExplicitWidth = 533
    object Label4: TLabel
      Left = 16
      Top = 10
      Width = 74
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Partner:'
      FocusControl = DBEditPartner
    end
    object DBEditPartner: TDBEdit
      Left = 96
      Top = 6
      Width = 64
      Height = 24
      DataField = 'PARTNER_ID'
      DataSource = dmOdjava.dsRacuni_plac
      TabOrder = 0
      OnEnter = DBEditPartnerEnter
      OnExit = DBEditPartnerExit
      OnKeyDown = DBEditZnesekKeyDown
    end
    object DBNazivPartnerja: TDBEdit
      Left = 166
      Top = 6
      Width = 275
      Height = 24
      DataField = 'NazivPartnerja'
      DataSource = dmOdjava.dsRacuni_plac
      Enabled = False
      TabOrder = 1
    end
  end
  object pnlStevilka: TPanel
    Left = 0
    Top = 139
    Width = 537
    Height = 70
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 3
    ExplicitWidth = 533
    object Label5: TLabel
      Left = 16
      Top = 10
      Width = 74
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = #352'tevilka:'
      FocusControl = DBEditStevilka
    end
    object btnCirajKartico: TSpeedButton
      Left = 448
      Top = 6
      Width = 87
      Height = 24
      Caption = #268'itaj kartico'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000000000000000000000000000000000009D8E84A24B14
        A05728A05627A05627A05627A05627A05627A05627A05627A05627A05627A056
        27A157289E4D1BAA7757AF9582CF590FCA6423C86322C96525CB6525CA6422CA
        6422CA6422CA6422CA6422C76121CB6828CA6423D05D16A06B49B0998BC65F1F
        C36A32E37C3CD25C17BA571AC46B32C46A32C46A32C36931C36931F18643BA43
        00C26831C76427A87557AF9889CB601ED27235662D0A9A8F84E0976AC16227C5
        6A31C56A31C66A31D370343C1100E4E1DDC5682DC25713A87759AE998ADB6821
        79401EA35B2DD35304D8A484CF8A5DBC591BBC591BCB70376E3A19C06A35BE3F
        00E0B597D3804DA16843BA9E8C883C0E7C4220D66D2BCE8E63CD885BCB6628EB
        9C67EB9C67B13F00C36E3B5E3016E47D3CBA5B20EBBEA1A77656B99D8D90410F
        914F25C55916EBD0C0D05B13B45E28602B0A602B0AFFEEE2B73900CC6F34512B
        15D66E2CD5895AB89D8EB79C8D994413985228C45816F1D5C294420E6F3B1CE2
        7633E27633BD4F08EBD3C3D46A283D1F0CDB6E2DD2814DB89F8EB79C8D994413
        985228C45816F1D5C294420E6F3B1CE27633E27633BD4F08EBD3C3D46A283D1F
        0CDB6E2DD2814DB89F8EB89D8C934211995227CA6729CA865C7F3C14D86E2EA6
        6033A66033B55B24DB7432B8886CBF6731C26023DB966AAE8A71B29B8BC55D1C
        592E16EB7F3DB65517C66123DA986ED48D60D48D606F3615A3521FDF7938C55B
        19CC8254E0A27BA16842AF9889CF621FD17035100907F67322DAA686CF865AC4
        6325C46325D07034512E178A3603DC8C59DEAD90C15612A77555AF9889C75E1D
        C36A32FF8430817E7CD67C43BC5818C46A31C46A31C46931EE7A32AD7C5CCD9B
        79B84702C96425A87556B29B8CC76021C36B34BB6835D3631EBD6128C46D36C3
        6B34C36B34C46B34BF6934CD6829BF5A1AC5703BC76427A87658998071D44D00
        CB570DCC570CCB570ECC570ECC560CCC560CCC560CCC560CCC570CCB570DCC58
        0ECB560DD14F00A66439EDD9CCA48D7EB09A8DAF998CAF998CAF998CAF998CAF
        998CAF998CAF998CAF998CAF998CAF998CAF9A8CAE9584ACA4A1}
      ParentFont = False
      Visible = False
      OnClick = btnCirajKarticoClick
    end
    object btnPrintQMBills: TSpeedButton
      Left = 96
      Top = 36
      Width = 184
      Height = 30
      Caption = 'Print QR kodo mBills'
      OnClick = btnPrintQMBillsClick
    end
    object btnCheckStatusMBills: TSpeedButton
      Left = 286
      Top = 36
      Width = 184
      Height = 30
      Caption = 'Preveri ali je pla'#269'ilo prispelo'
      OnClick = btnCheckStatusMBillsClick
    end
    object DBEditStevilka: TDBEdit
      Left = 96
      Top = 6
      Width = 184
      Height = 24
      DataField = 'STEVILKA'
      DataSource = dmOdjava.dsRacuni_plac
      TabOrder = 0
      OnExit = DBEditStevilkaExit
      OnKeyDown = DBEditZnesekKeyDown
      OnKeyPress = DBEditStevilkaKeyPress
    end
    object ed_VK: TEdit
      Left = 286
      Top = 6
      Width = 156
      Height = 24
      CharCase = ecUpperCase
      TabOrder = 1
      Visible = False
      OnExit = DBEditStevilkaExit
      OnKeyPress = DBEditStevilkaKeyPress
    end
  end
  object pnlDatum: TPanel
    Left = 0
    Top = 209
    Width = 537
    Height = 44
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 4
    ExplicitWidth = 533
    object Label3: TLabel
      Left = 16
      Top = 10
      Width = 74
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Zapadlost:'
      FocusControl = DBEditStevilka
    end
    object btnRazdeli: TSpeedButton
      Left = 196
      Top = 6
      Width = 24
      Height = 24
      ImageIndex = 176
      Images = frmStylesRcp.IkoneRcp
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      NumGlyphs = 2
      ParentFont = False
      OnClick = btnRazdeliClick
    end
    object lblRazdeli: TLabel
      Left = 226
      Top = 10
      Width = 92
      Height = 13
      Caption = 'F2 - Razdeli obroke'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object DBEdit1: TDBEdit
      Left = 96
      Top = 6
      Width = 90
      Height = 24
      DataField = 'DATUM_UPDATE'
      DataSource = dmOdjava.dsRacuni_plac
      TabOrder = 0
      OnKeyDown = DBEditZnesekKeyDown
    end
  end
  object pnlRezervacija: TPanel
    Left = 0
    Top = 253
    Width = 537
    Height = 33
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 5
    ExplicitWidth = 533
    object Label9: TLabel
      Left = 16
      Top = 10
      Width = 74
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Rezervacija:'
      FocusControl = DBEdit2
    end
    object Label10: TLabel
      Left = 290
      Top = 10
      Width = 126
      Height = 16
      Caption = 'F2 - izbira rezervacije'
    end
    object DBEdit2: TDBEdit
      Left = 96
      Top = 6
      Width = 184
      Height = 24
      DataField = 'REZERVACIJA_ID'
      DataSource = dmOdjava.dsRacuni_plac
      ReadOnly = True
      TabOrder = 0
      OnExit = DBEdit2Exit
      OnKeyDown = DBEditZnesekKeyDown
    end
  end
  object pnlHit: TPanel
    Left = 0
    Top = 286
    Width = 537
    Height = 113
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 6
    ExplicitWidth = 533
    object Label6: TLabel
      Left = 5
      Top = 34
      Width = 85
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Str. mesto:'
      FocusControl = DBEditSM
    end
    object Label7: TLabel
      Left = 5
      Top = 60
      Width = 85
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Likvidator:'
      FocusControl = DBEditLikv
    end
    object Label8: TLabel
      Left = 5
      Top = 86
      Width = 85
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Stat. nalog:'
      FocusControl = DBEditSN
    end
    object Label11: TLabel
      Left = 5
      Top = 8
      Width = 85
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Vrsta stro'#353'ka:'
      FocusControl = DBEditVR
    end
    object DBEditSM: TDBEdit
      Left = 96
      Top = 30
      Width = 64
      Height = 24
      DataField = 'STR_MESTO'
      DataSource = dmOdjava.dsRacuni_plac
      TabOrder = 2
      OnExit = DBEditSMExit
      OnKeyDown = DBEditZnesekKeyDown
    end
    object DBEdit3: TDBEdit
      Left = 166
      Top = 30
      Width = 275
      Height = 24
      DataField = 'NazivStrMesto'
      DataSource = dmOdjava.dsRacuni_plac
      Enabled = False
      TabOrder = 3
    end
    object DBEditLikv: TDBEdit
      Left = 96
      Top = 56
      Width = 64
      Height = 24
      DataField = 'LIKVIDATOR'
      DataSource = dmOdjava.dsRacuni_plac
      TabOrder = 4
      OnExit = DBEditLikvExit
      OnKeyDown = DBEditZnesekKeyDown
    end
    object DBEdit5: TDBEdit
      Left = 166
      Top = 56
      Width = 275
      Height = 24
      DataField = 'NazivLikvidator'
      DataSource = dmOdjava.dsRacuni_plac
      Enabled = False
      TabOrder = 5
    end
    object DBEditSN: TDBEdit
      Left = 96
      Top = 82
      Width = 64
      Height = 24
      DataField = 'STAT_NALOG'
      DataSource = dmOdjava.dsRacuni_plac
      TabOrder = 6
      OnExit = DBEditSNExit
      OnKeyDown = DBEditZnesekKeyDown
    end
    object DBEdit7: TDBEdit
      Left = 166
      Top = 82
      Width = 275
      Height = 24
      DataField = 'NazivStatNalog'
      DataSource = dmOdjava.dsRacuni_plac
      Enabled = False
      TabOrder = 7
    end
    object DBEditVR: TDBEdit
      Left = 96
      Top = 4
      Width = 64
      Height = 24
      DataField = 'VRSTA_REKLAME'
      DataSource = dmOdjava.dsRacuni_plac
      TabOrder = 0
      OnExit = DBEditVRExit
      OnKeyDown = DBEditZnesekKeyDown
    end
    object DBEdit6: TDBEdit
      Left = 166
      Top = 4
      Width = 275
      Height = 24
      DataField = 'NazivVrstaReklame'
      DataSource = dmOdjava.dsRacuni_plac
      Enabled = False
      TabOrder = 1
    end
  end
  object pnlDN: TPanel
    Left = 0
    Top = 399
    Width = 537
    Height = 43
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 7
    ExplicitWidth = 533
    ExplicitHeight = 42
    object Label12: TLabel
      Left = 5
      Top = 8
      Width = 85
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Delovni nalog:'
      FocusControl = DBEditDN
    end
    object DBEditDN: TDBEdit
      Left = 96
      Top = 4
      Width = 64
      Height = 24
      DataField = 'STAT_NALOG'
      DataSource = dmOdjava.dsRacuni_plac
      TabOrder = 0
      OnExit = DBEditDNExit
      OnKeyDown = DBEditZnesekKeyDown
    end
    object DBEdit8: TDBEdit
      Left = 166
      Top = 4
      Width = 275
      Height = 24
      DataField = 'NazivStatNalog'
      DataSource = dmOdjava.dsRacuni_plac
      Enabled = False
      TabOrder = 1
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 480
    Width = 537
    Height = 19
    Panels = <>
    ExplicitTop = 479
    ExplicitWidth = 533
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 442
    Width = 537
    Height = 38
    Align = alBottom
    TabOrder = 8
    ExplicitTop = 441
    ExplicitWidth = 533
    DesignSize = (
      537
      38)
    object BtnOK: TBitBtn
      Left = 327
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
      ExplicitLeft = 323
    end
    object BtnCancel: TBitBtn
      Left = 408
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Prekli'#269'i'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 2
      NumGlyphs = 2
      TabOrder = 1
      OnClick = BtnCancelClick
      ExplicitLeft = 404
    end
  end
  object pnlKoponi: TPanel
    Left = 0
    Top = 73
    Width = 537
    Height = 33
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitWidth = 533
    object Label13: TLabel
      Left = 16
      Top = 11
      Width = 74
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Akcija:'
      FocusControl = DBEditKupon
    end
    object DBEditKupon: TDBEdit
      Left = 96
      Top = 6
      Width = 64
      Height = 24
      DataField = 'VRSTA_REKLAME'
      DataSource = dmOdjava.dsRacuni_plac
      TabOrder = 0
      OnExit = DBEditKuponExit
      OnKeyDown = DBEditZnesekKeyDown
    end
    object DBEdit9: TDBEdit
      Left = 166
      Top = 6
      Width = 275
      Height = 24
      DataField = 'NazivAkcije'
      DataSource = dmOdjava.dsRacuni_plac
      Enabled = False
      TabOrder = 1
    end
  end
end
