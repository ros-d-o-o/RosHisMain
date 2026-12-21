object frmPrijave_Rezerv: TfrmPrijave_Rezerv
  Left = 20
  Top = 32
  Caption = 'Prijave in rezervacije'
  ClientHeight = 490
  ClientWidth = 908
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 471
    Width = 908
    Height = 19
    Panels = <>
    ExplicitTop = 470
    ExplicitWidth = 904
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 434
    Width = 908
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 433
    ExplicitWidth = 904
    DesignSize = (
      908
      37)
    object btnCancel: TBitBtn
      Left = 828
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 824
    end
    object btnTiskaj: TBitBtn
      Left = 8
      Top = 6
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnTiskajClick
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 908
    Height = 189
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 904
    object Label4: TLabel
      Left = 32
      Top = 42
      Width = 68
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 33
      Top = 72
      Width = 67
      Height = 16
      Alignment = taRightJustify
      Caption = 'Do datuma:'
    end
    object Label3: TLabel
      Left = 20
      Top = 134
      Width = 80
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od kreditorja:'
      Visible = False
    end
    object Label7: TLabel
      Left = 21
      Top = 164
      Width = 79
      Height = 16
      Alignment = taRightJustify
      Caption = 'Do kreditorja:'
      Visible = False
    end
    object Label8: TLabel
      Left = 383
      Top = 164
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object Label9: TLabel
      Left = 24
      Top = 105
      Width = 76
      Height = 16
      Alignment = taRightJustify
      Caption = 'Oblika izpisa:'
    end
    object rgOblika: TRadioGroup
      Left = 106
      Top = 99
      Width = 271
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
        'SINTETI'#268'NI'
        'ANALITI'#268'NI')
      TabOrder = 2
      OnClick = rgOblikaClick
    end
    object EditDatumOd: TMaskEdit
      Left = 106
      Top = 39
      Width = 135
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
      Left = 106
      Top = 69
      Width = 135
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
      Left = 106
      Top = 131
      Width = 57
      Height = 24
      ReadOnly = True
      TabOrder = 3
      Visible = False
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 169
      Top = 131
      Width = 208
      Height = 24
      Enabled = False
      TabOrder = 4
      Visible = False
    end
    object edDoKred: TEdit
      Left = 106
      Top = 161
      Width = 57
      Height = 24
      ReadOnly = True
      TabOrder = 5
      Visible = False
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 169
      Top = 161
      Width = 208
      Height = 24
      Enabled = False
      TabOrder = 6
      Visible = False
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 906
      Height = 32
      Align = alTop
      Caption = 'Prijave in rezervacije'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 7
      ExplicitWidth = 902
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 337
    Width = 908
    Height = 97
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 336
    ExplicitWidth = 904
    object Label2: TLabel
      Left = 8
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
    end
    object Label11: TLabel
      Left = 148
      Top = 5
      Width = 44
      Height = 16
      Caption = 'Prijave:'
    end
    object Label12: TLabel
      Left = 242
      Top = 5
      Width = 71
      Height = 16
      Caption = 'Rezervacije:'
    end
    object Label13: TLabel
      Left = 336
      Top = 5
      Width = 43
      Height = 16
      Caption = 'Storno:'
    end
    object Label14: TLabel
      Left = 430
      Top = 5
      Width = 61
      Height = 16
      Caption = 'Non show:'
    end
    object Label15: TLabel
      Left = 85
      Top = 70
      Width = 57
      Height = 16
      Caption = 'NO'#268'ITVE:'
    end
    object Label16: TLabel
      Left = 106
      Top = 26
      Width = 36
      Height = 16
      Caption = 'SOBE:'
    end
    object SkupStorno: TEdit
      Left = 336
      Top = 44
      Width = 75
      Height = 24
      Enabled = False
      TabOrder = 0
    end
    object SkupNoShow: TEdit
      Left = 430
      Top = 44
      Width = 75
      Height = 24
      Enabled = False
      TabOrder = 1
    end
    object SkupGosti: TEdit
      Left = 148
      Top = 44
      Width = 75
      Height = 24
      Enabled = False
      TabOrder = 2
    end
    object SkupRezerv: TEdit
      Left = 242
      Top = 44
      Width = 75
      Height = 24
      Enabled = False
      TabOrder = 3
    end
    object SkupGostiN: TEdit
      Left = 148
      Top = 66
      Width = 75
      Height = 24
      Enabled = False
      TabOrder = 4
    end
    object SkupRezervN: TEdit
      Left = 242
      Top = 66
      Width = 75
      Height = 24
      Enabled = False
      TabOrder = 5
    end
    object SkupStornoN: TEdit
      Left = 336
      Top = 66
      Width = 75
      Height = 24
      Enabled = False
      TabOrder = 6
    end
    object SkupNoShowN: TEdit
      Left = 430
      Top = 66
      Width = 75
      Height = 24
      Enabled = False
      TabOrder = 7
    end
    object SkupGostiS: TEdit
      Left = 148
      Top = 22
      Width = 75
      Height = 24
      Enabled = False
      TabOrder = 8
    end
    object SkupRezervS: TEdit
      Left = 242
      Top = 22
      Width = 75
      Height = 24
      Enabled = False
      TabOrder = 9
    end
    object SkupStornoS: TEdit
      Left = 336
      Top = 22
      Width = 75
      Height = 24
      Enabled = False
      TabOrder = 10
    end
    object SkupNoShowS: TEdit
      Left = 430
      Top = 22
      Width = 75
      Height = 24
      Enabled = False
      TabOrder = 11
    end
  end
  object grdPrij_Rez: TwwDBGrid
    Left = 0
    Top = 189
    Width = 908
    Height = 148
    Selected.Strings = (
      'Opis'#9'13'#9'Opis'
      'NAZIV'#9'35'#9'Naziv skupine'
      'SOBE'#9'10'#9'P - sobe'
      'REZ_SOB'#9'9'#9'R - sobe'
      'No_show_s'#9'10'#9'Non show'
      'GOSTOV'#9'9'#9'P - gosti'
      'REZ_OSEB'#9'9'#9'R - gosti'
      'No_show_g'#9'9'#9'Non show'
      'NOCITEV'#9'9'#9'P - no'#269'itve'
      'REZ_NOCI'#9'9'#9'R - no'#269'itve'
      'No_show_n'#9'9'#9'Non show'#9'F'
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
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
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
    ExplicitWidth = 904
    ExplicitHeight = 147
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
      ') R'
      'group by Rezerv, Skupina, Skup_id, Naziv, Status'
      '')
    Left = 562
    Top = 48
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
      DisplayLabel = 'Non show'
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
      DisplayLabel = 'Non show'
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
      DisplayLabel = 'Non show'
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
    Left = 624
    Top = 48
  end
end
