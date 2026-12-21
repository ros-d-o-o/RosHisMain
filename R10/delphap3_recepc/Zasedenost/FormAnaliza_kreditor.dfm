object frmAnaliza_kreditor: TfrmAnaliza_kreditor
  Left = 432
  Top = 231
  Width = 808
  Height = 608
  Caption = 'frmAnaliza_kreditor'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object Label6: TLabel
    Left = 24
    Top = 112
    Width = 60
    Height = 13
    Caption = 'Od kreditorja'
  end
  object Splitter1: TSplitter
    Left = 0
    Top = 253
    Width = 800
    Height = 4
    Cursor = crVSplit
    Align = alTop
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 555
    Width = 800
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 512
    Width = 800
    Height = 43
    Align = alBottom
    TabOrder = 3
    object btnCancel: TBitBtn
      Left = 440
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkCancel
    end
    object btnTiskaj: TBitBtn
      Left = 312
      Top = 8
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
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
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 800
    Height = 121
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 320
      Top = 8
      Width = 135
      Height = 13
      Caption = 'ANALIZA KREDITORJA'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 24
      Top = 40
      Width = 52
      Height = 13
      Caption = 'Od datuma'
    end
    object Label5: TLabel
      Left = 216
      Top = 40
      Width = 52
      Height = 13
      Caption = 'Do datuma'
    end
    object Label3: TLabel
      Left = 24
      Top = 64
      Width = 36
      Height = 13
      Caption = 'Kreditor'
    end
    object Label8: TLabel
      Left = 384
      Top = 64
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object Label9: TLabel
      Left = 24
      Top = 96
      Width = 59
      Height = 13
      Caption = 'Oblika izpisa'
    end
    object Label17: TLabel
      Left = 376
      Top = 100
      Width = 60
      Height = 13
      Caption = 'Do kreditorja'
      Visible = False
    end
    object rgOblika: TRadioGroup
      Left = 96
      Top = 84
      Width = 271
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'SINTETINI'
        'ANALITINI')
      TabOrder = 6
      OnExit = rgOblikaExit
    end
    object EditDatumOd: TMaskEdit
      Left = 96
      Top = 36
      Width = 81
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 0
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 285
      Top = 36
      Width = 81
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 1
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object edOdKred: TEdit
      Left = 96
      Top = 60
      Width = 45
      Height = 21
      ReadOnly = True
      TabOrder = 2
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 156
      Top = 60
      Width = 210
      Height = 21
      Enabled = False
      TabOrder = 3
    end
    object edDoKred: TEdit
      Left = 448
      Top = 92
      Width = 45
      Height = 21
      ReadOnly = True
      TabOrder = 4
      Text = 'edDoKred'
      Visible = False
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 508
      Top = 92
      Width = 210
      Height = 21
      Enabled = False
      TabOrder = 5
      Text = 'NazivDoKred'
      Visible = False
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 415
    Width = 800
    Height = 97
    Align = alBottom
    BevelInner = bvLowered
    BevelOuter = bvLowered
    TabOrder = 4
    object Label2: TLabel
      Left = 20
      Top = 26
      Width = 53
      Height = 13
      Caption = 'SKUPAJ ---'
    end
    object Label10: TLabel
      Left = 84
      Top = 48
      Width = 33
      Height = 13
      Caption = 'GOSTI'
    end
    object Label11: TLabel
      Left = 148
      Top = 5
      Width = 32
      Height = 13
      Caption = 'Prijave'
    end
    object Label12: TLabel
      Left = 242
      Top = 5
      Width = 56
      Height = 13
      Caption = 'Rezervacije'
    end
    object Label13: TLabel
      Left = 336
      Top = 5
      Width = 31
      Height = 13
      Caption = 'Storno'
    end
    object Label14: TLabel
      Left = 430
      Top = 5
      Width = 42
      Height = 13
      Caption = 'No show'
    end
    object Label15: TLabel
      Left = 84
      Top = 70
      Width = 47
      Height = 13
      Caption = 'NOITVE'
    end
    object Label16: TLabel
      Left = 84
      Top = 26
      Width = 29
      Height = 13
      Caption = 'SOBE'
    end
    object SkupStorno: TEdit
      Left = 336
      Top = 44
      Width = 60
      Height = 21
      Enabled = False
      TabOrder = 0
    end
    object SkupNoShow: TEdit
      Left = 430
      Top = 44
      Width = 60
      Height = 21
      Enabled = False
      TabOrder = 1
    end
    object SkupGosti: TEdit
      Left = 148
      Top = 44
      Width = 60
      Height = 21
      Enabled = False
      TabOrder = 2
    end
    object SkupRezerv: TEdit
      Left = 242
      Top = 44
      Width = 60
      Height = 21
      Enabled = False
      TabOrder = 3
    end
    object SkupGostiN: TEdit
      Left = 148
      Top = 66
      Width = 60
      Height = 21
      Enabled = False
      TabOrder = 4
    end
    object SkupRezervN: TEdit
      Left = 242
      Top = 66
      Width = 60
      Height = 21
      Enabled = False
      TabOrder = 5
    end
    object SkupStornoN: TEdit
      Left = 336
      Top = 66
      Width = 60
      Height = 21
      Enabled = False
      TabOrder = 6
    end
    object SkupNoShowN: TEdit
      Left = 430
      Top = 66
      Width = 60
      Height = 21
      Enabled = False
      TabOrder = 7
    end
    object SkupGostiS: TEdit
      Left = 148
      Top = 22
      Width = 60
      Height = 21
      Enabled = False
      TabOrder = 8
    end
    object SkupRezervS: TEdit
      Left = 242
      Top = 22
      Width = 60
      Height = 21
      Enabled = False
      TabOrder = 9
    end
    object SkupStornoS: TEdit
      Left = 336
      Top = 22
      Width = 60
      Height = 21
      Enabled = False
      TabOrder = 10
    end
    object SkupNoShowS: TEdit
      Left = 430
      Top = 22
      Width = 60
      Height = 21
      Enabled = False
      TabOrder = 11
    end
  end
  object grdPrij_Rez: TwwDBGrid
    Left = 0
    Top = 318
    Width = 800
    Height = 97
    Selected.Strings = (
      'Opis'#9'13'#9'Opis'
      'NAZIV'#9'35'#9'Naziv skupine'
      'SOBE'#9'10'#9'P - sobe'
      'REZ_SOB'#9'9'#9'R - sobe'
      'No_show_s'#9'10'#9'No show'
      'GOSTOV'#9'9'#9'P - gosti'
      'REZ_OSEB'#9'9'#9'R - gosti'
      'No_show_g'#9'9'#9'No show'
      'NOCITEV'#9'9'#9'P - noitve'
      'REZ_NOCI'#9'9'#9'R - noitve'
      'No_show_n'#9'9'#9'No show'
      'OpisStatus'#9'7'#9'Status')
    TitleColor = clBtnFace
    FixedCols = 2
    ShowHorzScrollBar = True
    Align = alClient
    DataSource = dsPrij_Rez
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnCalcCellColors = grdPrij_RezCalcCellColors
    OnEnter = grdPrij_RezEnter
    IndicatorColor = icBlack
  end
  object sgrdProm_kred: TAlignedStringGrid
    Left = 0
    Top = 141
    Width = 800
    Height = 112
    Align = alTop
    ColCount = 7
    DefaultRowHeight = 18
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
    TabOrder = 1
    OnEnter = sgrdProm_kredEnter
    OnGetAlignment = sgrdProm_kredGetAlignment
  end
  object Panel1: TPanel
    Left = 0
    Top = 121
    Width = 800
    Height = 20
    Align = alTop
    BevelInner = bvRaised
    Caption = 'PROMET KREDITORJA'
    TabOrder = 6
  end
  object Panel2: TPanel
    Left = 0
    Top = 257
    Width = 800
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvLowered
    TabOrder = 7
    object Label7: TLabel
      Left = 172
      Top = 16
      Width = 41
      Height = 13
      Caption = 'SKUPAJ'
    end
    object SkupPromet: TMaskEdit
      Left = 378
      Top = 12
      Width = 85
      Height = 21
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 0
      Text = '0,00'
    end
    object SkupPopust: TMaskEdit
      Left = 470
      Top = 12
      Width = 85
      Height = 21
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 1
      Text = '0,00'
    end
    object SkupGostov: TEdit
      Left = 258
      Top = 12
      Width = 50
      Height = 21
      Enabled = False
      TabOrder = 2
      Text = 'SkupGostov'
    end
    object SkupNocitev: TEdit
      Left = 314
      Top = 12
      Width = 50
      Height = 21
      Enabled = False
      TabOrder = 3
      Text = 'SkupNocitev'
    end
    object SkupProcPop: TMaskEdit
      Left = 562
      Top = 12
      Width = 60
      Height = 21
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 4
      Text = '0,00'
    end
    object SkupPovpProm: TMaskEdit
      Left = 630
      Top = 12
      Width = 85
      Height = 21
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 5
      Text = '0,00'
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 298
    Width = 800
    Height = 20
    Align = alTop
    BevelInner = bvRaised
    Caption = 'PRIMERJAVA PRIJAV IN REZERVACIJ'
    TabOrder = 8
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
    Params.Data = {
      01000A0008446F446174756D50000B08000000A6F82EACCC420001074F644461
      74756D000B08000000DA3815ACCC420001074F64446174756D000B08000000DA
      3815ACCC42000108446F446174756D50000B08000000A6F82EACCC4200010844
      6F446174756D52000B0800000078652CACCC420001074F64446174756D000B08
      000000DA3815ACCC42000108446F446174756D52000B0800000078652CACCC42
      0001074F64446174756D000B08000000DA3815ACCC420001074F64446174756D
      000B08000000DA3815ACCC42000108446F446174756D52000B0800000078652C
      ACCC420001}
    ValidateWithMask = True
    Left = 560
    Top = 8
    object sqlPrij_RezOpis: TStringField
      DisplayWidth = 13
      FieldName = 'Opis'
      Calculated = True
    end
    object sqlPrij_RezNAZIV: TStringField
      DisplayLabel = 'Naziv skupine'
      DisplayWidth = 35
      FieldName = 'NAZIV'
      Size = 40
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
      FieldName = 'No_show_g'
      Calculated = True
    end
    object sqlPrij_RezNOCITEV: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'P - noitve'
      DisplayWidth = 9
      FieldName = 'NOCITEV'
    end
    object sqlPrij_RezREZ_NOCI: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'R - noitve'
      DisplayWidth = 9
      FieldName = 'REZ_NOCI'
    end
    object sqlPrij_RezNo_show_n: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'No show'
      DisplayWidth = 9
      FieldName = 'No_show_n'
      Calculated = True
    end
    object sqlPrij_RezOpisStatus: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 7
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
    Left = 624
    Top = 8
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
    Params.Data = {
      01000700024B4B00030400040000000001064F644B7265640003040001000000
      000106446F4B726564000304009F8601000001074F64446174756D000B080000
      00BC4059ABCC42000107446F446174756D000B08000000521905AFCC42000105
      4F644F62720000000005446F4F627200000000}
    Left = 560
    Top = 64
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
      Size = 40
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
      FieldName = 'Gostov'
      Calculated = True
    end
    object sqlProm_kredNocitev: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'Nocitev'
      Calculated = True
    end
    object sqlProm_kredProm_H: TFloatField
      FieldName = 'Prom_H'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlProm_kredProm_D: TFloatField
      FieldName = 'Prom_D'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlProm_kredProm_TT: TFloatField
      FieldName = 'Prom_TT'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlProm_kredPopust: TFloatField
      FieldName = 'Popust'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlProm_kredProc_pop: TFloatField
      FieldName = 'Proc_pop'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlProm_kredPovp_prom: TFloatField
      FieldName = 'Povp_prom'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
end
