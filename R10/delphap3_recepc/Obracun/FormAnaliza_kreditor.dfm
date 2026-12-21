object frmAnaliza_kreditor: TfrmAnaliza_kreditor
  Left = 472
  Top = 27
  Caption = 'Analiza kreditorja'
  ClientHeight = 574
  ClientWidth = 800
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 0
    Top = 235
    Width = 800
    Height = 4
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 253
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 555
    Width = 800
    Height = 19
    Panels = <>
    ExplicitTop = 554
    ExplicitWidth = 796
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 518
    Width = 800
    Height = 37
    Align = alBottom
    TabOrder = 4
    ExplicitTop = 517
    ExplicitWidth = 796
    DesignSize = (
      800
      37)
    object btnCancel: TBitBtn
      Left = 716
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      Kind = bkCancel
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 0
      ExplicitLeft = 712
    end
    object btnTiskaj: TBitBtn
      Left = 7
      Top = 6
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 1
      OnClick = btnTiskajClick
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 800
    Height = 129
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvLowered
    TabOrder = 0
    ExplicitWidth = 796
    object Label4: TLabel
      Left = 22
      Top = 40
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 230
      Top = 40
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 40
      Top = 69
      Width = 50
      Height = 16
      Caption = 'Kreditor:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 428
      Top = 69
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object Label9: TLabel
      Left = 14
      Top = 101
      Width = 76
      Height = 16
      Caption = 'Oblika izpisa:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label17: TLabel
      Left = 376
      Top = 106
      Width = 74
      Height = 16
      Caption = 'Do kreditorja'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object Label6: TLabel
      Left = 373
      Top = 93
      Width = 75
      Height = 16
      Caption = 'Od kreditorja'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object rgOblika: TRadioGroup
      Left = 96
      Top = 96
      Width = 326
      Height = 26
      Columns = 2
      DefaultHeaderFont = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'SINTETI'#268'NI'
        'ANALITI'#268'NI')
      ParentFont = False
      TabOrder = 6
      OnExit = rgOblikaExit
    end
    object EditDatumOd: TMaskEdit
      Left = 96
      Top = 36
      Width = 112
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 0
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 303
      Top = 36
      Width = 119
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 1
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object edOdKred: TEdit
      Left = 96
      Top = 66
      Width = 45
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 148
      Top = 66
      Width = 274
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object edDoKred: TEdit
      Left = 456
      Top = 95
      Width = 53
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
      Text = 'edDoKred'
      Visible = False
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 515
      Top = 95
      Width = 210
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      Text = 'NazivDoKred'
      Visible = False
    end
    object Panel4: TPanel
      Left = 2
      Top = 2
      Width = 796
      Height = 32
      Align = alTop
      Caption = 'Analiza kreditorja'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 7
      ExplicitWidth = 792
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 421
    Width = 800
    Height = 97
    Align = alBottom
    BevelInner = bvLowered
    BevelOuter = bvLowered
    TabOrder = 5
    ExplicitTop = 420
    ExplicitWidth = 796
    object Label2: TLabel
      Left = 7
      Top = 6
      Width = 48
      Height = 16
      Caption = 'SKUPAJ'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 100
      Top = 48
      Width = 42
      Height = 16
      Caption = 'GOSTI:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label11: TLabel
      Left = 148
      Top = 5
      Width = 44
      Height = 16
      Caption = 'Prijave:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 242
      Top = 5
      Width = 71
      Height = 16
      Caption = 'Rezervacije:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label13: TLabel
      Left = 336
      Top = 5
      Width = 43
      Height = 16
      Caption = 'Storno:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 430
      Top = 5
      Width = 54
      Height = 16
      Caption = 'No show:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label15: TLabel
      Left = 85
      Top = 70
      Width = 57
      Height = 16
      Caption = 'NO'#268'ITVE:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label16: TLabel
      Left = 106
      Top = 26
      Width = 36
      Height = 16
      Caption = 'SOBE:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object SkupStorno: TEdit
      Left = 336
      Top = 44
      Width = 75
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object SkupNoShow: TEdit
      Left = 430
      Top = 44
      Width = 75
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object SkupGosti: TEdit
      Left = 148
      Top = 44
      Width = 75
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object SkupRezerv: TEdit
      Left = 242
      Top = 44
      Width = 75
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object SkupGostiN: TEdit
      Left = 148
      Top = 66
      Width = 75
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object SkupRezervN: TEdit
      Left = 242
      Top = 66
      Width = 75
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object SkupStornoN: TEdit
      Left = 336
      Top = 66
      Width = 75
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
    object SkupNoShowN: TEdit
      Left = 430
      Top = 66
      Width = 75
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object SkupGostiS: TEdit
      Left = 148
      Top = 22
      Width = 75
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
    object SkupRezervS: TEdit
      Left = 242
      Top = 22
      Width = 75
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
    end
    object SkupStornoS: TEdit
      Left = 336
      Top = 22
      Width = 75
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 10
    end
    object SkupNoShowS: TEdit
      Left = 430
      Top = 22
      Width = 75
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 11
    end
  end
  object grdPrij_Rez: TwwDBGrid
    Left = 0
    Top = 300
    Width = 800
    Height = 121
    Selected.Strings = (
      'Opis'#9'13'#9'Opis'
      'NAZIV'#9'35'#9'Naziv skupine'
      'SOBE'#9'10'#9'P - sobe'
      'REZ_SOB'#9'9'#9'R - sobe'
      'No_show_s'#9'10'#9'No show'
      'GOSTOV'#9'9'#9'P - gosti'
      'REZ_OSEB'#9'9'#9'R - gosti'
      'No_show_g'#9'9'#9'No show'
      'NOCITEV'#9'9'#9'P - no'#269'itve'
      'REZ_NOCI'#9'9'#9'R - no'#269'itve'
      'No_show_n'#9'9'#9'No show'
      'OpisStatus'#9'7'#9'Status')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 2
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsPrij_Rez
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 3
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnCalcCellColors = grdPrij_RezCalcCellColors
    OnEnter = grdPrij_RezEnter
    ExplicitWidth = 796
    ExplicitHeight = 120
  end
  object Panel1: TPanel
    Left = 0
    Top = 129
    Width = 800
    Height = 20
    Align = alTop
    BevelInner = bvRaised
    Caption = 'PROMET KREDITORJA'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
    ExplicitWidth = 796
  end
  object Panel2: TPanel
    Left = 0
    Top = 239
    Width = 800
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvLowered
    TabOrder = 8
    ExplicitWidth = 796
    object Label7: TLabel
      Left = 162
      Top = 15
      Width = 48
      Height = 16
      Caption = 'SKUPAJ:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object SkupPromet: TMaskEdit
      Left = 378
      Top = 12
      Width = 85
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      Text = '0,00'
    end
    object SkupPopust: TMaskEdit
      Left = 470
      Top = 12
      Width = 85
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Text = '0,00'
    end
    object SkupGostov: TEdit
      Left = 216
      Top = 12
      Width = 76
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      Text = 'SkupGostov'
    end
    object SkupNocitev: TEdit
      Left = 298
      Top = 12
      Width = 66
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      Text = 'SkupNocitev'
    end
    object SkupProcPop: TMaskEdit
      Left = 562
      Top = 12
      Width = 60
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      Text = '0,00'
    end
    object SkupPovpProm: TMaskEdit
      Left = 630
      Top = 12
      Width = 85
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      Text = '0,00'
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 280
    Width = 800
    Height = 20
    Align = alTop
    BevelInner = bvRaised
    Caption = 'PRIMERJAVA PRIJAV IN REZERVACIJ'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 7
    ExplicitWidth = 796
  end
  object sgrdProm_kred: TStringGrid
    Left = 0
    Top = 149
    Width = 800
    Height = 86
    Align = alTop
    ColCount = 7
    DefaultRowHeight = 18
    RowCount = 2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
    ParentFont = False
    TabOrder = 1
    OnEnter = sgrdProm_kredEnter
    ExplicitWidth = 796
    ColWidths = (
      64
      64
      64
      64
      64
      64
      64)
    RowHeights = (
      18
      18)
  end
  object sqlPrij_Rez: TFDQuery
    OnCalcFields = sqlPrij_RezCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select sum(Gostov) as Gostov, sum(Sobe) as Sobe, sum(Nocitev) as' +
        ' Nocitev,'
      '       sum(Sob) as Rez_sob, sum(Oseb) as Rez_oseb,'
      '       sum(Koristi) as K_oseb,'
      '       sum(R_Nocitev) as Rez_noci, sum(K_Nocitev) as K_noci,'
      '       Rezerv, Skupina, Skup_id, Naziv, Status from'
      '('
      '('
      
        'select sum(Gostov) as Gostov, sum(Sobe) as Sobe, sum(Nocitev) as' +
        ' Nocitev,'
      
        #9'   0 as Sob, 0 as Oseb, 0 as Koristi, 0 as R_Nocitev, 0 as K_No' +
        'citev,'
      #9'   Rezerv, Skupina, Skup_id, Naziv, Status'
      'from'
      '(select count(PRIJAVA.PRIJAVA_ID) as Gostov,'
      '       count(distinct(PREMESTITEV.PROSTOR_ID)) as Sobe,'
      '       sum(least(:DoDatumP,PRIJAVA.DAT_ODH)-'
      
        '           greatest(:OdDatum,trunc(PRIJAVA.DAT_PRI))) as Nocitev' +
        ','
      '       decode(PRIJAVA.REZERVACIJA_ID,0,0,1) as Rezerv,'
      '       decode(nvl(PRIJAVA.SKUPINA_ID,0),0,0,1) as Skupina,'
      
        '       nvl(PRIJAVA.SKUPINA_ID,0) as Skup_id , PARTNER.NAZIV as N' +
        'aziv,'
      '       decode(PRIJAVA.PRIJAVLJEN,'#39'S'#39','#39'S'#39','#39' '#39') as Status'
      'from PRIJAVA,PREMESTITEV,PARTNER'
      'where PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID and'
      '      PREMESTITEV.STATUS='#39'A'#39' and'
      '      PREMESTITEV.VRSTA_STORITVE=3 and'
      '      PRIJAVA.DAT_ODH > :OdDatum and'
      '      PRIJAVA.DAT_PRI < :DoDatumP'
      'group by trunc(PRIJAVA.DAT_PRI),trunc(PRIJAVA.DAT_ODH),'
      '         decode(PRIJAVA.REZERVACIJA_ID,0,0,1),'
      '         PRIJAVA.SKUPINA_ID,PARTNER.NAZIV,'
      '         decode(PRIJAVA.PRIJAVLJEN,'#39'S'#39','#39'S'#39','#39' '#39')'
      ')'
      'group by Rezerv, Skupina, Skup_id, Naziv, Status'
      ')'
      'union'
      '(select 0 as Gostov, 0 as Sobe, 0 as Nocitev,'
      '       sum(REZERV_DOLOCILA.KOLIKO_SOB) as Sob,'
      '       sum(REZERV_DOLOCILA.KOLIKO_OSEB) as Oseb,'
      '       sum(REZERV_DOLOCILA.KORISTI_OSEB) as Koristi,'
      '       sum((least(:DoDatumR,REZERV_DOLOCILA.DATUM_KON)-'
      '            greatest(:OdDatum,REZERV_DOLOCILA.DATUM_ZAC)) *'
      '           REZERV_DOLOCILA.KOLIKO_OSEB) as R_Nocitev,'
      '       sum((least(:DoDatumR,REZERV_DOLOCILA.DATUM_KON)-'
      '            greatest(:OdDatum,REZERV_DOLOCILA.DATUM_ZAC)) *'
      '           REZERV_DOLOCILA.KORISTI_OSEB) as K_Nocitev,'
      '       1 as Rezerv,'
      
        '       decode(nvl(REZERV_DOLOCILA.PARTNER_ID,0),0,0,1) as Skupin' +
        'a,'
      
        '       nvl(REZERV_DOLOCILA.PARTNER_ID,0) as Skup_id, PARTNER.NAZ' +
        'IV as Naziv,'
      '       nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') as Status'
      'from REZERV_DOLOCILA,PARTNER'
      'where REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND'
      '      REZERV_DOLOCILA.DATUM_KON > :OdDatum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatumR'
      'group by REZERV_DOLOCILA.PARTNER_ID,PARTNER.NAZIV,'
      '         REZERV_DOLOCILA.STATUS)'
      ')'
      'group by Rezerv, Skupina, Skup_id, Naziv, Status'
      '')
    Left = 664
    Top = 40
    ParamData = <
      item
        Name = 'DoDatumP'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36171d
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36161d
      end
      item
        Name = 'DoDatumR'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36170d
      end>
    object sqlPrij_RezOpis: TStringField
      DisplayWidth = 13
      FieldKind = fkCalculated
      FieldName = 'Opis'
      Calculated = True
    end
    object sqlPrij_RezNAZIV: TStringField
      DisplayLabel = 'Naziv skupine'
      DisplayWidth = 35
      FieldName = 'NAZIV'
      Size = 80
    end
    object sqlPrij_RezSOBE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'P - sobe'
      DisplayWidth = 10
      FieldName = 'SOBE'
    end
    object sqlPrij_RezREZ_SOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'R - sobe'
      DisplayWidth = 9
      FieldName = 'REZ_SOB'
    end
    object sqlPrij_RezNo_show_s: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'No show'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'No_show_s'
      Calculated = True
    end
    object sqlPrij_RezGOSTOV: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'P - gosti'
      DisplayWidth = 9
      FieldName = 'GOSTOV'
    end
    object sqlPrij_RezREZ_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'R - gosti'
      DisplayWidth = 9
      FieldName = 'REZ_OSEB'
    end
    object sqlPrij_RezNo_show_g: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'No show'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'No_show_g'
      Calculated = True
    end
    object sqlPrij_RezNOCITEV: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'P - no'#269'itve'
      DisplayWidth = 9
      FieldName = 'NOCITEV'
    end
    object sqlPrij_RezREZ_NOCI: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'R - no'#269'itve'
      DisplayWidth = 9
      FieldName = 'REZ_NOCI'
    end
    object sqlPrij_RezNo_show_n: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'No show'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'No_show_n'
      Calculated = True
    end
    object sqlPrij_RezOpisStatus: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 7
      FieldKind = fkCalculated
      FieldName = 'OpisStatus'
      Calculated = True
    end
    object sqlPrij_RezK_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'R - koristi'
      DisplayWidth = 9
      FieldName = 'K_OSEB'
      Visible = False
    end
    object sqlPrij_RezK_NOCI: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'R - koristi'
      DisplayWidth = 9
      FieldName = 'K_NOCI'
      Visible = False
    end
    object sqlPrij_RezREZERV: TFloatField
      DisplayWidth = 10
      FieldName = 'REZERV'
      Visible = False
    end
    object sqlPrij_RezSKUPINA: TFloatField
      DisplayWidth = 10
      FieldName = 'SKUPINA'
      Visible = False
    end
    object sqlPrij_RezSKUP_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'SKUP_ID'
      Visible = False
    end
    object sqlPrij_RezSTATUS: TStringField
      DisplayWidth = 1
      FieldName = 'STATUS'
      Visible = False
      Size = 1
    end
  end
  object dsPrij_Rez: TwwDataSource
    DataSet = sqlPrij_Rez
    Left = 704
    Top = 40
  end
  object sqlProm_kred: TFDQuery
    OnCalcFields = sqlProm_kredCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select RACUNI_PLACILA.RACUN_ID,'
      '       RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV,'
      '       sum(RACUNI_PLACILA.ZNESEK) as Bruto,'
      '       sum(RACUNI_PLACILA.NETO_ZNESEK) as Neto'
      'from RACUNI_PLACILA,PARTNER'
      'where RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      '      PARTNER.TIP_PARTNER <> :KK and'
      '      RACUNI_PLACILA.PARTNER_ID >= :OdKred and'
      '      RACUNI_PLACILA.PARTNER_ID <= :DoKred and'
      '      RACUNI_PLACILA.DATUM_PLAC >= :OdDatum and'
      '      RACUNI_PLACILA.DATUM_PLAC <= :DoDatum and'
      '      RACUNI_PLACILA.OBRAT_ID >= :OdObr and'
      '      RACUNI_PLACILA.OBRAT_ID <= :DoObr and'
      '      RACUNI_PLACILA.STATUS <> 3'
      
        'group by RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.PARTNER_ID, PART' +
        'NER.NAZIV'
      'order by RACUNI_PLACILA.PARTNER_ID')
    Left = 752
    Top = 40
    ParamData = <
      item
        Name = 'KK'
        DataType = ftInteger
        Value = 4
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        Value = 99999
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 36088d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 36453d
      end
      item
        Name = 'OdObr'
      end
      item
        Name = 'DoObr'
      end>
    object sqlProm_kredRACUN_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'RACUN_ID'
    end
    object sqlProm_kredPARTNER_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PARTNER_ID'
    end
    object sqlProm_kredNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 80
    end
    object sqlProm_kredBRUTO: TFloatField
      FieldName = 'BRUTO'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlProm_kredNETO: TFloatField
      FieldName = 'NETO'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlProm_kredGostov: TIntegerField
      Alignment = taLeftJustify
      FieldKind = fkCalculated
      FieldName = 'Gostov'
      Calculated = True
    end
    object sqlProm_kredNocitev: TIntegerField
      Alignment = taLeftJustify
      FieldKind = fkCalculated
      FieldName = 'Nocitev'
      Calculated = True
    end
    object sqlProm_kredProm_H: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Prom_H'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlProm_kredProm_D: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Prom_D'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlProm_kredProm_TT: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Prom_TT'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlProm_kredPopust: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Popust'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlProm_kredProc_pop: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Proc_pop'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlProm_kredPovp_prom: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Povp_prom'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
end
