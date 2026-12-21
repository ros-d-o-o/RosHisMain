object frmProm_PZDU: TfrmProm_PZDU
  Left = 400
  Top = 132
  Caption = 'Promet'
  ClientHeight = 587
  ClientWidth = 812
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 568
    Width = 812
    Height = 19
    Panels = <>
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 525
    Width = 812
    Height = 43
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    object btnCancel: TBitBtn
      Left = 497
      Top = 8
      Width = 75
      Height = 25
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnTiskaj: TBitBtn
      Left = 298
      Top = 8
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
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
      TabOrder = 1
      OnClick = btnTiskajClick
    end
    object BitBtn1: TBitBtn
      Left = 216
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Excel'
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        77777777777777700000000000000006666008888888806EEF0770E6666606EE
        F077770E66606EEF06077770E606EEF000077777006EEF077777777706EEF007
        777777706EEF068077777706EEF0E6680777706EEF070E6680770FFFF07770EE
        EE07000007777700000777777777777777777777777777777777}
      TabOrder = 2
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 380
      Top = 8
      Width = 101
      Height = 25
      Caption = '&Tiskaj opombe'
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
      TabOrder = 3
      OnClick = BitBtn2Click
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 812
    Height = 321
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label4: TLabel
      Left = 43
      Top = 102
      Width = 63
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od datuma'
    end
    object Label5: TLabel
      Left = 284
      Top = 103
      Width = 62
      Height = 16
      Alignment = taRightJustify
      Caption = 'Do datuma'
    end
    object Label3: TLabel
      Left = 70
      Top = 162
      Width = 36
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od DU'
    end
    object Label7: TLabel
      Left = 71
      Top = 192
      Width = 35
      Height = 16
      Alignment = taRightJustify
      Caption = 'Do DU'
    end
    object Label9: TLabel
      Left = 35
      Top = 288
      Width = 71
      Height = 16
      Alignment = taRightJustify
      Caption = 'Oblika izpisa'
    end
    object Label15: TLabel
      Left = 32
      Top = 255
      Width = 74
      Height = 16
      Alignment = taRightJustify
      Caption = 'Izbira dr'#382'ave'
    end
    object Label16: TLabel
      Left = 424
      Top = 255
      Width = 39
      Height = 16
      Caption = 'Dr'#382'ava'
      Visible = False
    end
    object Label10: TLabel
      Left = 46
      Top = 72
      Width = 60
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Obrat'
    end
    object Label26: TLabel
      Left = 35
      Top = 39
      Width = 71
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Destinacija'
    end
    object Label11: TLabel
      Left = 76
      Top = 137
      Width = 30
      Height = 16
      Alignment = taRightJustify
      Caption = 'PZDU'
    end
    object Label8: TLabel
      Left = 14
      Top = 226
      Width = 92
      Height = 16
      Alignment = taRightJustify
      Caption = 'Izbira tipa gosta'
    end
    object Label12: TLabel
      Left = 410
      Top = 226
      Width = 53
      Height = 16
      Caption = 'Tip gosta'
      Visible = False
    end
    object rgOblika: TRadioGroup
      Left = 112
      Top = 274
      Width = 416
      Height = 33
      Columns = 3
      ItemIndex = 0
      Items.Strings = (
        'SINTETI'#268'NI'
        'ANALITI'#268'NI'
        'PO RA'#268'UNIH')
      TabOrder = 15
    end
    object rgDrzava: TRadioGroup
      Left = 112
      Top = 243
      Width = 280
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSE'
        'IZBRANA')
      TabOrder = 13
      OnClick = rgDrzavaClick
    end
    object rgTG: TRadioGroup
      Left = 112
      Top = 212
      Width = 280
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRAN')
      TabOrder = 11
      OnClick = rgTGClick
    end
    object EditDatumOd: TMaskEdit
      Left = 112
      Top = 99
      Width = 113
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
      TabOrder = 3
      Text = '  /  /    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 352
      Top = 99
      Width = 111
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
      TabOrder = 4
      Text = '  /  /    '
      OnExit = EditDatumDoExit
    end
    object edOdKred: TEdit
      Left = 112
      Top = 159
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 7
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 173
      Top = 159
      Width = 290
      Height = 24
      Enabled = False
      TabOrder = 8
    end
    object edDoKred: TEdit
      Left = 112
      Top = 189
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 9
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 174
      Top = 189
      Width = 289
      Height = 24
      Enabled = False
      TabOrder = 10
    end
    object cmbDrzava: TwwDBLookupCombo
      Left = 469
      Top = 251
      Width = 240
      Height = 24
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'40'#9'Drzava'#9'F'
        'OZNAKA'#9'5'#9'Oznaka'#9'F')
      LookupTable = sqlDrzava
      LookupField = 'NAZIV'
      Options = [loColLines, loRowLines]
      Style = csDropDownList
      TabOrder = 14
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbDrzavaChange
    end
    object cbVsiObrati: TCheckBox
      Left = 392
      Top = 73
      Width = 71
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 2
    end
    object cbDestinac: TComboBox
      Left = 112
      Top = 39
      Width = 274
      Height = 24
      Style = csDropDownList
      DropDownCount = 10
      TabOrder = 0
      OnChange = cbDestinacChange
    end
    object cbObrat: TComboBox
      Left = 112
      Top = 69
      Width = 274
      Height = 24
      Style = csDropDownList
      DropDownCount = 45
      TabOrder = 1
      OnChange = cbObratChange
    end
    object edPZDU: TEdit
      Left = 112
      Top = 129
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 5
      OnKeyDown = edPZDUKeyDown
    end
    object NazivPZDU: TEdit
      Left = 172
      Top = 129
      Width = 291
      Height = 24
      Enabled = False
      TabOrder = 6
    end
    object cmbTG: TwwDBLookupCombo
      Left = 469
      Top = 223
      Width = 240
      Height = 24
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'30'#9'NAZIV'#9'F')
      LookupTable = sqlTG
      LookupField = 'NAZIV'
      Options = [loColLines, loRowLines]
      Style = csDropDownList
      TabOrder = 12
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbTGChange
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 810
      Height = 32
      Align = alTop
      Caption = 'Promet PZDU - DU'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 16
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 484
    Width = 812
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object Label2: TLabel
      Left = 172
      Top = 16
      Width = 43
      Height = 16
      Caption = 'SKUPAJ'
    end
    object SkupPromet: TMaskEdit
      Left = 378
      Top = 12
      Width = 85
      Height = 24
      Alignment = taRightJustify
      Enabled = False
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
      TabOrder = 1
      Text = '0,00'
    end
    object SkupGostov: TEdit
      Left = 258
      Top = 12
      Width = 50
      Height = 24
      Enabled = False
      TabOrder = 2
    end
    object SkupNocitev: TEdit
      Left = 314
      Top = 12
      Width = 50
      Height = 24
      Enabled = False
      TabOrder = 3
    end
    object SkupProcPop: TMaskEdit
      Left = 562
      Top = 12
      Width = 60
      Height = 24
      Alignment = taRightJustify
      Enabled = False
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
      TabOrder = 5
      Text = '0,00'
    end
  end
  object sgrdProm_kred: TStringGrid
    Left = 0
    Top = 321
    Width = 812
    Height = 163
    Align = alClient
    ColCount = 7
    DefaultRowHeight = 18
    RowCount = 2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSizing, goRowSelect]
    ParentFont = False
    TabOrder = 1
    OnEnter = sgrdProm_kredEnter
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
  object sqlProm_kred: TFDQuery
    OnCalcFields = sqlProm_kredCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select R.RACUN_ID,'
      '       R.PZDU_ID, R.NAZIV_PZDU,'
      '       R.PARTNER_ID, R.NAZIV,'
      '       R.DRZAVA_ID,'
      '       R.TIP_GOST_ID, R.NAZIV_TG,'
      '       sum(G.GOSTI) as Gostov,'
      '       sum(R.BRUTO) as Bruto,'
      '       sum(R.NETO) as Neto,'
      #9'   sum(S.NOCITVE) as Nocitev,'
      #9'   sum(S.PROMET_H) as Prom_H,'
      #9'   sum(S.PROMET_D) as Prom_D,'
      #9'   sum(S.PROMET_TT) as Prom_TT,'
      #9'   sum(S.POPUST) as Popust,'
      #9'   sum(S.N_Prom_H) as N_Prom_H'
      'from'
      '  (select RACUNI.RACUN_ID, RACUNI.RACUN_ZAP,'
      '          PZDU.PARTNER_ID as PZDU_ID, PZDU.NAZIV as NAZIV_PZDU,'
      '          RACUNI.SKUPINA_ID as PARTNER_ID, PARTNER.NAZIV,'
      '          PARTNER.DRZAVA_ID,'
      '          TIP_GOST.TIP_GOST_ID, TIP_GOST.NAZIV as NAZIV_TG,'
      
        '          sum(RACUNI.ZNESEK_RACUNA-RACUNI.DOLG_RACUNA) as Bruto,' +
        ' '
      '          sum(RACUNI.ZNESEK_RACUNA-RACUNI.DOLG_RACUNA) as Neto'
      '   from RACUNI, PARTNER, PARTNER PZDU, PRIJAVA, TIP_GOST'
      
        '   where nvl(PRIJAVA.TIP_GOST_ID,10) = TIP_GOST.TIP_GOST_ID(+) a' +
        'nd'
      '         RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+) and'
      '         PARTNER.OCE_PARTNER_ID = PZDU.PARTNER_ID(+) and'
      '         RACUNI.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '         (PARTNER.OCE_PARTNER_ID = :PZDU or 0 = :PZDU) and'
      '         PARTNER.TIP_PARTNER = :DU and'
      '         RACUNI.SKUPINA_ID >= :OdKred and'
      '         RACUNI.SKUPINA_ID <= :DoKred and'
      '         RACUNI.DATUM_RACUNA >= :OdDatum and'
      '         RACUNI.DATUM_RACUNA <= :DoDatum and'
      '         RACUNI.OBRAT_ID >= :OdObr and'
      '         RACUNI.OBRAT_ID <= :DoObr and'
      '         RACUNI.STATUS <> 3'
      '   group by RACUNI.RACUN_ID, RACUNI.RACUN_ZAP,'
      '            PZDU.PARTNER_ID, PZDU.NAZIV,'
      '            RACUNI.SKUPINA_ID,'
      '            PARTNER.NAZIV,'
      '            PARTNER.DRZAVA_ID,'
      '            TIP_GOST.TIP_GOST_ID, TIP_GOST.NAZIV) R,'
      '  (select RACUNI.RACUN_ID, count(distinct RACUNI.PRIJAVA_ID) +'
      
        '                           count(distinct RACUN_PRIJAVE.PRIJAVA_' +
        'ID) as Gosti'
      '   from RACUNI,RACUN_PRIJAVE'
      '   where RACUNI.STATUS <> 3'
      '     and RACUNI.PRIJAVA_ID > 0'
      '     and RACUNI.HOTEL_PROST = 0'
      '     and RACUNI.RACUN_ID = RACUN_PRIJAVE.RACUN_ID(+)'
      '     and nvl(RACUN_PRIJAVE.STATUS,0) <> 3'
      '  group by RACUNI.RACUN_ID) G,'
      '  (select RACUN_STORITVE.RACUN_ID,'
      '          sum(decode(VRSTA_STORITVE,3,KOLICINA,0)) as Nocitve,'
      
        '          sum(decode(VRSTA_STORITVE,3,KOLICINA*CENA_SIT,0)) as P' +
        'romet_H,'
      
        '          sum(decode(sign(VRSTA_STORITVE-4),1,KOLICINA*CENA_SIT,' +
        '0)) as Promet_D,'
      
        '          sum(decode(VRSTA_STORITVE,4,KOLICINA*CENA_SIT,0)) as P' +
        'romet_TT,'
      '          sum(VREDNOST_POPUSTA) as Popust,'
      
        '          sum(decode(VRSTA_STORITVE,3,(((KOLICINA*CENA_SIT)-VRED' +
        'NOST_POPUSTA) * 100 / (100+DAVEK_PROC) ),0)) as N_Prom_H'
      '   from RACUN_STORITVE'
      '   where RACUN_STORITVE.STATUS <> 3'
      '   group by RACUN_STORITVE.RACUN_ID) S'
      'where R.RACUN_ID = G.RACUN_ID AND'
      '      R.RACUN_ID = S.RACUN_ID'
      'group by R.RACUN_ID,'
      
        '         R.PZDU_ID, R.NAZIV_PZDU, R.PARTNER_ID, R.NAZIV, R.DRZAV' +
        'A_ID, R.TIP_GOST_ID, R.NAZIV_TG'
      'order by PARTNER_ID'
      '')
    Left = 560
    Top = 64
    ParamData = <
      item
        Name = 'PZDU'
        DataType = ftInteger
      end
      item
        Name = 'PZDU'
        DataType = ftInteger
      end
      item
        Name = 'DU'
        DataType = ftInteger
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
        DataType = ftInteger
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
      end>
    object sqlProm_kredPZDU_ID: TFloatField
      DisplayLabel = 'PZDU'
      FieldName = 'PZDU_ID'
    end
    object sqlProm_kredNAZIV_PZDU: TStringField
      DisplayLabel = 'Naziv PZDU'
      FieldName = 'NAZIV_PZDU'
      Size = 80
    end
    object sqlProm_kredPARTNER_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Partner'
      FieldName = 'PARTNER_ID'
    end
    object sqlProm_kredNAZIV: TStringField
      DisplayLabel = 'Naziv partnerja'
      FieldName = 'NAZIV'
      Size = 80
    end
    object sqlProm_kredTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
      Visible = False
    end
    object sqlProm_kredNAZIV_TG: TStringField
      DisplayLabel = 'Tip gosta'
      FieldName = 'NAZIV_TG'
      Size = 30
    end
    object sqlProm_kredGOSTOV: TFloatField
      DisplayLabel = 'Gostov'
      FieldName = 'GOSTOV'
    end
    object sqlProm_kredNOCITEV: TFloatField
      DisplayLabel = 'No'#269'itev'
      FieldName = 'NOCITEV'
    end
    object sqlProm_kredBRUTO: TFloatField
      DisplayLabel = 'Promet'
      FieldName = 'BRUTO'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlProm_kredPOPUST: TFloatField
      DisplayLabel = 'Popust'
      FieldName = 'POPUST'
    end
    object sqlProm_kredProc_pop: TFloatField
      DisplayLabel = '% popusta'
      FieldKind = fkCalculated
      FieldName = 'Proc_pop'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlProm_kredPovp_prom: TFloatField
      DisplayLabel = 'Povp. promet'
      FieldKind = fkCalculated
      FieldName = 'Povp_prom'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlProm_kredPROM_H: TFloatField
      DisplayLabel = 'Hotelske stor.'
      FieldName = 'PROM_H'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlProm_kredPROM_D: TFloatField
      DisplayLabel = 'Dodatne stor.'
      FieldName = 'PROM_D'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlProm_kredPROM_TT: TFloatField
      DisplayLabel = 'Dajatve'
      FieldName = 'PROM_TT'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlProm_kredN_PROM_H: TFloatField
      DisplayLabel = 'Neto no'#269'itve'
      FieldName = 'N_PROM_H'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlProm_kredRACUN_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Ra'#269'un'
      FieldName = 'RACUN_ID'
    end
    object sqlProm_kredOpomba: TStringField
      DisplayWidth = 1255
      FieldKind = fkCalculated
      FieldName = 'Opomba'
      Size = 1255
      Calculated = True
    end
    object sqlProm_kredNETO: TFloatField
      FieldName = 'NETO'
      Visible = False
      DisplayFormat = '##,###,##0.00'
    end
    object sqlProm_kredDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
  end
  object sqlDrzava: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from DRZAVA'
      'order by NAZIV')
    Left = 638
    Top = 70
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
  object sqlTG: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from TIP_GOST'
      'where NEAKTIVNO is null'
      'order by NAZIV')
    Left = 708
    Top = 72
    object sqlTGNAZIV: TStringField
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlTGTIP_GOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_GOST_ID'
      Visible = False
    end
  end
end
