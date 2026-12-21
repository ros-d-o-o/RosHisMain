object frmDodaj_Placilo: TfrmDodaj_Placilo
  AlignWithMargins = True
  Left = 100
  Top = 75
  BorderIcons = [biSystemMenu]
  Caption = 'frmDodaj_Placilo'
  ClientHeight = 466
  ClientWidth = 545
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object pnlZnesek: TPanel
    Left = 0
    Top = 0
    Width = 545
    Height = 73
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitWidth = 547
    object Label1: TLabel
      Left = 16
      Top = 16
      Width = 74
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Vrsta pla'#269'ila'
    end
    object Label2: TLabel
      Left = 16
      Top = 48
      Width = 74
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Znesek'
      FocusControl = DBEditZnesek
    end
    object lblCrta: TLabel
      Left = 248
      Top = 48
      Width = 12
      Height = 16
      Caption = '---'
      Visible = False
    end
    object DBEditZnesek: TDBEdit
      Left = 96
      Top = 44
      Width = 90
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
      Width = 177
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
      SeqSearchOptions = [ssoEnabled, ssoCaseSensitive]
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = DBLCombVrstaPlacChange
      OnEnter = DBLCombVrstaPlacEnter
      OnExit = DBLCombVrstaPlacExit
      OnKeyDown = DBEditZnesekKeyDown
    end
    object DBEditValuta: TDBEdit
      Left = 196
      Top = 44
      Width = 37
      Height = 24
      DataField = 'OznakaValute'
      DataSource = dmOdjava.dsRacuni_plac
      Enabled = False
      TabOrder = 2
      OnKeyDown = DBEditZnesekKeyDown
    end
    object DBEditZnes: TDBEdit
      Left = 272
      Top = 44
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
      Left = 372
      Top = 44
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
    Width = 545
    Height = 33
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 2
    ExplicitWidth = 547
    object Label4: TLabel
      Left = 16
      Top = 10
      Width = 74
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Partner'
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
      Left = 184
      Top = 6
      Width = 257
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
    Width = 545
    Height = 33
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 3
    ExplicitWidth = 547
    object Label5: TLabel
      Left = 16
      Top = 10
      Width = 74
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = #352'tevilka'
      FocusControl = DBEditStevilka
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
      Left = 282
      Top = 6
      Width = 159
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
    Top = 172
    Width = 545
    Height = 44
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 4
    ExplicitWidth = 547
    object Label3: TLabel
      Left = 16
      Top = 10
      Width = 74
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Zapadlost'
      FocusControl = DBEditStevilka
    end
    object btnRazdeli: TSpeedButton
      Left = 196
      Top = 6
      Width = 24
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555000000
        000055555F77777777775555000FFFFFFFF0555F777F5FFFF55755000F0F0000
        FFF05F777F7F77775557000F0F0FFFFFFFF0777F7F7F5FFFFFF70F0F0F0F0000
        00F07F7F7F7F777777570F0F0F0FFFFFFFF07F7F7F7F5FFFFFF70F0F0F0F0000
        00F07F7F7F7F777777570F0F0F0FFFFFFFF07F7F7F7F5FFF55570F0F0F0F000F
        FFF07F7F7F7F77755FF70F0F0F0FFFFF00007F7F7F7F5FF577770F0F0F0F00FF
        0F057F7F7F7F77557F750F0F0F0FFFFF00557F7F7F7FFFFF77550F0F0F000000
        05557F7F7F77777775550F0F0000000555557F7F7777777555550F0000000555
        55557F7777777555555500000005555555557777777555555555}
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
    Top = 216
    Width = 545
    Height = 33
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 5
    ExplicitWidth = 547
    object Label9: TLabel
      Left = 16
      Top = 10
      Width = 74
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Rezervacija'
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
    Top = 249
    Width = 545
    Height = 113
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 6
    ExplicitWidth = 547
    object Label6: TLabel
      Left = 5
      Top = 34
      Width = 85
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Str. mesto'
      FocusControl = DBEditSM
    end
    object Label7: TLabel
      Left = 5
      Top = 60
      Width = 85
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Likvidator'
      FocusControl = DBEditLikv
    end
    object Label8: TLabel
      Left = 5
      Top = 86
      Width = 85
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Stat. nalog'
      FocusControl = DBEditSN
    end
    object Label11: TLabel
      Left = 5
      Top = 8
      Width = 85
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Vrsta stro'#353'ka'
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
      Left = 184
      Top = 30
      Width = 257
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
      Left = 184
      Top = 56
      Width = 257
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
      Left = 184
      Top = 82
      Width = 257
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
      Left = 184
      Top = 4
      Width = 257
      Height = 24
      DataField = 'NazivVrstaReklame'
      DataSource = dmOdjava.dsRacuni_plac
      Enabled = False
      TabOrder = 1
    end
  end
  object pnlDN: TPanel
    Left = 0
    Top = 362
    Width = 545
    Height = 44
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 7
    ExplicitWidth = 547
    ExplicitHeight = 46
    object Label12: TLabel
      Left = 5
      Top = 8
      Width = 85
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Delovni nalog'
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
      Left = 184
      Top = 4
      Width = 257
      Height = 24
      DataField = 'NazivStatNalog'
      DataSource = dmOdjava.dsRacuni_plac
      Enabled = False
      TabOrder = 1
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 447
    Width = 545
    Height = 19
    Panels = <>
    ExplicitTop = 449
    ExplicitWidth = 547
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 406
    Width = 545
    Height = 41
    Align = alBottom
    TabOrder = 8
    ExplicitTop = 408
    ExplicitWidth = 547
    object BtnOK: TBitBtn
      Left = 88
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      TabOrder = 0
      OnClick = BtnOKClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000010000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333377F3333333333000033334224333333333333
        337337F3333333330000333422224333333333333733337F3333333300003342
        222224333333333373333337F3333333000034222A22224333333337F337F333
        7F33333300003222A3A2224333333337F3737F337F33333300003A2A333A2224
        33333337F73337F337F33333000033A33333A222433333337333337F337F3333
        0000333333333A222433333333333337F337F33300003333333333A222433333
        333333337F337F33000033333333333A222433333333333337F337F300003333
        33333333A222433333333333337F337F00003333333333333A22433333333333
        3337F37F000033333333333333A223333333333333337F730000333333333333
        333A333333333333333337330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object BtnCancel: TBitBtn
      Left = 224
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
      OnClick = BtnCancelClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000010000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333333333000033337733333333333333333F333333333333
        0000333911733333973333333377F333333F3333000033391117333911733333
        37F37F333F77F33300003339111173911117333337F337F3F7337F3300003333
        911117111117333337F3337F733337F3000033333911111111733333337F3337
        3333F7330000333333911111173333333337F333333F73330000333333311111
        7333333333337F3333373333000033333339111173333333333337F333733333
        00003333339111117333333333333733337F3333000033333911171117333333
        33337333337F333300003333911173911173333333373337F337F33300003333
        9117333911173333337F33737F337F33000033333913333391113333337FF733
        37F337F300003333333333333919333333377333337FFF730000333333333333
        3333333333333333333777330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
  end
  object pnlKoponi: TPanel
    Left = 0
    Top = 73
    Width = 545
    Height = 33
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitWidth = 547
    object Label13: TLabel
      Left = 16
      Top = 10
      Width = 74
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Akcija'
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
      Left = 184
      Top = 6
      Width = 257
      Height = 24
      DataField = 'NazivAkcije'
      DataSource = dmOdjava.dsRacuni_plac
      Enabled = False
      TabOrder = 1
    end
  end
end
