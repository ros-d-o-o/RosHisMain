object frmProm_kreditor: TfrmProm_kreditor
  Left = 470
  Top = 186
  Width = 741
  Height = 503
  Caption = 'frmProm_kreditor'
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
  object StatusBar1: TStatusBar
    Left = 0
    Top = 457
    Width = 733
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 414
    Width = 733
    Height = 43
    Align = alBottom
    TabOrder = 3
    object btnCancel: TBitBtn
      Left = 497
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkCancel
    end
    object btnTiskaj: TBitBtn
      Left = 298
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
    object BitBtn1: TBitBtn
      Left = 216
      Top = 8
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
    object BitBtn2: TBitBtn
      Left = 380
      Top = 8
      Width = 101
      Height = 25
      Caption = '&Tiskaj opombe'
      TabOrder = 3
      OnClick = BitBtn2Click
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
    Width = 733
    Height = 219
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 320
      Top = 8
      Width = 143
      Height = 13
      Caption = 'PROMET KREDITORJEV'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 23
      Top = 86
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Od datuma'
    end
    object Label5: TLabel
      Left = 223
      Top = 86
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Do datuma'
    end
    object Label3: TLabel
      Left = 15
      Top = 114
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Od kreditorja'
    end
    object Label7: TLabel
      Left = 15
      Top = 136
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Do kreditorja'
    end
    object Label8: TLabel
      Left = 369
      Top = 126
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
    end
    object Label9: TLabel
      Left = 16
      Top = 192
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Oblika izpisa'
    end
    object Label15: TLabel
      Left = 15
      Top = 167
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Izbira dr~ave'
    end
    object Label16: TLabel
      Left = 368
      Top = 167
      Width = 34
      Height = 13
      Caption = 'Dr~ava'
      Visible = False
    end
    object Label10: TLabel
      Left = 15
      Top = 58
      Width = 60
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Obrat'
    end
    object Label26: TLabel
      Left = 15
      Top = 36
      Width = 60
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Destinacija'
    end
    object rgOblika: TRadioGroup
      Left = 81
      Top = 180
      Width = 416
      Height = 33
      Columns = 3
      ItemIndex = 0
      Items.Strings = (
        'SINTETINI'
        'ANALITINI'
        'PO RAUNIH')
      TabOrder = 11
    end
    object EditDatumOd: TMaskEdit
      Left = 81
      Top = 82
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
      TabOrder = 3
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 279
      Top = 82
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
      TabOrder = 4
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object edOdKred: TEdit
      Left = 81
      Top = 110
      Width = 45
      Height = 21
      ReadOnly = True
      TabOrder = 5
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 141
      Top = 110
      Width = 219
      Height = 21
      Enabled = False
      TabOrder = 6
    end
    object edDoKred: TEdit
      Left = 81
      Top = 132
      Width = 45
      Height = 21
      ReadOnly = True
      TabOrder = 7
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 141
      Top = 132
      Width = 219
      Height = 21
      Enabled = False
      TabOrder = 8
    end
    object rgDrzava: TRadioGroup
      Left = 81
      Top = 153
      Width = 280
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSE DR}AVE'
        'IZBRANA DR}AVA')
      TabOrder = 9
      OnClick = rgDrzavaClick
    end
    object cmbDrzava: TwwDBLookupCombo
      Left = 409
      Top = 163
      Width = 240
      Height = 21
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'40'#9'Drzava'#9'F'
        'OZNAKA'#9'5'#9'Oznaka'#9'F')
      LookupTable = sqlDrzava
      LookupField = 'NAZIV'
      Options = [loColLines, loRowLines]
      Style = csDropDownList
      TabOrder = 10
      Visible = False
      AutoDropDown = False
      ShowButton = True
      AllowClearKey = False
      OnChange = cmbDrzavaChange
    end
    object cbVsiObrati: TCheckBox
      Left = 295
      Top = 58
      Width = 65
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 2
    end
    object cbDestinac: TComboBox
      Left = 81
      Top = 32
      Width = 200
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 0
      OnChange = cbDestinacChange
    end
    object cbObrat: TComboBox
      Left = 81
      Top = 54
      Width = 200
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 1
      OnChange = cbObratChange
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 373
    Width = 733
    Height = 41
    Align = alBottom
    TabOrder = 2
    object Label2: TLabel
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
    end
    object SkupNocitev: TEdit
      Left = 314
      Top = 12
      Width = 50
      Height = 21
      Enabled = False
      TabOrder = 3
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
  object sgrdProm_kred: TAlignedStringGrid
    Left = 0
    Top = 219
    Width = 733
    Height = 154
    Align = alClient
    ColCount = 7
    DefaultRowHeight = 18
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goColSizing, goRowSelect]
    TabOrder = 1
    OnEnter = sgrdProm_kredEnter
    OnGetAlignment = sgrdProm_kredGetAlignment
  end
  object sqlProm_kred: TFDQuery
    OnCalcFields = sqlProm_kredCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select R.RACUN_ID,'
      '       R.PARTNER_ID, R.NAZIV,'
      #9'   sum(G.GOSTI) as Gostov,'
      '       sum(R.BRUTO) as Bruto,'
      '       sum(R.NETO) as Neto,'
      #9'   sum(S.NOCITVE) as Nocitev,'
      #9'   sum(S.PROMET_H) as Prom_H,'
      #9'   sum(S.PROMET_D) as Prom_D,'
      #9'   sum(S.PROMET_TT) as Prom_TT,'
      #9'   sum(S.POPUST) as Popust,'
      #9'   sum(S.N_Prom_H) as N_Prom_H'
      'from'
      '  (select RACUNI_PLACILA.RACUN_ID,'
      '          RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV,'
      '          sum(RACUNI_PLACILA.ZNESEK) as Bruto,'
      '          sum(RACUNI_PLACILA.NETO_ZNESEK) as Neto'
      '   from RACUNI_PLACILA,PARTNER'
      '   where RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      '         PARTNER.TIP_PARTNER <> :KK and'
      '         RACUNI_PLACILA.PARTNER_ID >= :OdKred and'
      '         RACUNI_PLACILA.PARTNER_ID <= :DoKred and'
      '         RACUNI_PLACILA.DATUM_PLAC >= :OdDatum and'
      '         RACUNI_PLACILA.DATUM_PLAC <= :DoDatum and'
      '         RACUNI_PLACILA.OBRAT_ID >= :OdObr and'
      '         RACUNI_PLACILA.OBRAT_ID <= :DoObr and'
      '         RACUNI_PLACILA.STATUS <> 3'
      '   group by RACUNI_PLACILA.RACUN_ID,'
      '            RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV) R,'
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
      '         R.PARTNER_ID, R.NAZIV'
      'order by PARTNER_ID'
      '')
    Params.Data = {
      01000700024B4B00030400040000000001064F644B7265640003040001000000
      000106446F4B726564000304009F8601000001074F64446174756D000B080000
      00BC4059ABCC42000107446F446174756D000B08000000521905AFCC42000105
      4F644F62720003040000000000000005446F4F627200030400000000000000}
    Left = 560
    Top = 24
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
    object sqlProm_kredGOSTOV: TFloatField
      DisplayLabel = 'Gostov'
      FieldName = 'GOSTOV'
    end
    object sqlProm_kredNOCITEV: TFloatField
      DisplayLabel = 'Noitev'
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
      FieldName = 'Proc_pop'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlProm_kredPovp_prom: TFloatField
      DisplayLabel = 'Povp. promet'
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
      DisplayLabel = 'Neto noitve'
      FieldName = 'N_PROM_H'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlProm_kredRACUN_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Raun'
      FieldName = 'RACUN_ID'
    end
    object sqlProm_kredOpomba: TStringField
      DisplayWidth = 1255
      FieldName = 'Opomba'
      Size = 1255
      Calculated = True
    end
    object sqlProm_kredNETO: TFloatField
      FieldName = 'NETO'
      Visible = False
      DisplayFormat = '##,###,##0.00'
    end
  end
  object sqlDrzava: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from DRZAVA'
      'order by NAZIV')
    ValidateWithMask = True
    Left = 630
    Top = 22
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
end
