object frmPrometGosti: TfrmPrometGosti
  Left = 0
  Top = 22
  Width = 912
  Height = 562
  Caption = 'frmPrometGosti'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 516
    Width = 904
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 473
    Width = 904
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
      Left = 323
      Top = 8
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
      Left = 241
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
      Left = 159
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Excel'
      TabOrder = 3
      OnClick = BitBtn2Click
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
  object grdPromet: TDBGrid
    Left = 0
    Top = 162
    Width = 904
    Height = 281
    Align = alClient
    DataSource = dsPromGost
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnEnter = grdPrometEnter
    OnKeyPress = grdPrometKeyPress
    OnTitleClick = grdPrometTitleClick
    Columns = <
      item
        FieldName = 'NAZIV_GOSTA'
        Width = 230
      end
      item
        FieldName = 'NAZIV_TIPA'
        Width = 145
      end
      item
        FieldName = 'NAZIV_PARTNER'
        Width = 192
      end
      item
        FieldName = 'NOCITVE'
        Width = 46
      end
      item
        FieldName = 'ZNESEK'
        Width = 75
      end
      item
        FieldName = 'POPUST'
        Width = 75
      end
      item
        FieldName = 'ProcPop'
      end
      item
        FieldName = 'PovpProm'
      end
      item
        FieldName = 'PROMET_H'
        Width = 75
      end
      item
        FieldName = 'PROMET_D'
        Width = 75
      end
      item
        FieldName = 'PROMET_TT'
        Width = 75
      end
      item
        FieldName = 'N_PROM_H'
        Width = 75
      end>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 904
    Height = 162
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 320
      Top = 8
      Width = 213
      Height = 13
      Caption = 'KUMULATIVNI PROMET PO GOSTIH'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 13
      Top = 32
      Width = 65
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Obrat'
    end
    object Label4: TLabel
      Left = 13
      Top = 58
      Width = 65
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Od datuma'
    end
    object Label5: TLabel
      Left = 234
      Top = 58
      Width = 52
      Height = 13
      Caption = 'Do datuma'
    end
    object Label3: TLabel
      Left = 13
      Top = 84
      Width = 65
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Izbira gosta'
    end
    object Label8: TLabel
      Left = 380
      Top = 84
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
    end
    object Label9: TLabel
      Left = 13
      Top = 138
      Width = 65
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Oblika izpisa'
    end
    object Label10: TLabel
      Left = 13
      Top = 110
      Width = 65
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Skupina'
    end
    object Label11: TLabel
      Left = 380
      Top = 110
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
    end
    object EditObrat: TEdit
      Left = 88
      Top = 28
      Width = 131
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditObrat'
    end
    object EditDatumOd: TMaskEdit
      Left = 88
      Top = 54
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
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 293
      Top = 54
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
      TabOrder = 2
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object edOdKred: TEdit
      Left = 88
      Top = 80
      Width = 45
      Height = 21
      ReadOnly = True
      TabOrder = 3
      Text = 'edOdKred'
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 138
      Top = 80
      Width = 236
      Height = 21
      Enabled = False
      TabOrder = 4
      Text = 'NazivOdKred'
    end
    object rgOblika: TRadioGroup
      Left = 88
      Top = 126
      Width = 357
      Height = 33
      Columns = 4
      ItemIndex = 0
      Items.Strings = (
        'SINTETINI'
        'ANALITINI'
        'PO OBISKIH'
        'PO RAUNIH')
      TabOrder = 7
    end
    object cbVsiObrati: TCheckBox
      Left = 241
      Top = 28
      Width = 65
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 8
      OnClick = cbVsiObratiClick
    end
    object edDoKred: TEdit
      Left = 88
      Top = 106
      Width = 45
      Height = 21
      ReadOnly = True
      TabOrder = 5
      Text = 'edDoKred'
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 138
      Top = 106
      Width = 236
      Height = 21
      Enabled = False
      TabOrder = 6
      Text = 'NazivDoKred'
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 443
    Width = 904
    Height = 30
    Align = alBottom
    TabOrder = 2
    object Label7: TLabel
      Left = 518
      Top = 9
      Width = 41
      Height = 13
      Caption = 'SKUPAJ'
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
        Text = 'EDTSEARCH'
      end
    end
    object SkupniNoci: TEdit
      Left = 572
      Top = 5
      Width = 57
      Height = 21
      Enabled = False
      TabOrder = 0
      Text = '0'
    end
    object SkupniZnesek: TMaskEdit
      Left = 632
      Top = 5
      Width = 90
      Height = 21
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 2
      Text = '0,00'
    end
  end
  object dsPromGost: TDataSource
    DataSet = sqlPromGost
    Left = 548
    Top = 40
  end
  object sqlPromGost: TFDQuery
    OnCalcFields = sqlPromGostCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select PRIJAVA_ID,'
      
        '       0.0 RACUN_ID, 0.0 HOTEL_PROST, 0.0 OBRAT_ID, LPAD('#39' '#39',30)' +
        ' OBRAT,'
      '       0.0 REZ_ID, 0.0 DOL_ID, SysDate PRIHOD, SysDate ODHOD,'
      '       LPAD('#39' '#39',80) NAZIV_PLACNIK,'
      '       0.0 PROSTOR_ID, 0.0 GOSTOV, 0.0 SOB,'
      '       GOST_ID,'
      '       NAZIV_GOSTA, NAZIV_TIPA, NAZIV_PARTNER,'
      '       Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H,'
      '       Sum(PROMET_D) as Promet_D,Sum(PROMET_Z) as Promet_Z,'
      '       Sum(PROMET_TT) as Promet_TT,sum(N_Prom_H) as N_Prom_H'
      'from ('
      'select RACUNI.PRIJAVA_ID,RACUNI.GOST_ID,'
      
        '       Decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) as ' +
        'NAZIV_GOSTA,'
      
        '       TIP_GOST.NAZIV as NAZIV_TIPA,PARTNER.NAZIV as NAZIV_PARTN' +
        'ER,'
      '       RACUNI.ZNESEK_RACUNA-RACUNI.DOLG_RACUNA as ZNESEK_RACUNA,'
      
        '       (nvl(RACUNI.VR_PROC_POPUST_1,0)+nvl(RACUNI.VR_PROC_POPUST' +
        '_2,0)+'
      
        '        nvl(RACUNI.VR_PROC_POPUST_3,0)+nvl(RACUNI.VR_PROC_POPUST' +
        '_4,0)+'
      
        '        nvl(RACUNI.ZNESEK_POPUST_1,0)+nvl(RACUNI.ZNESEK_POPUST_2' +
        ',0)+'
      
        '        nvl(RACUNI.ZNESEK_POPUST_3,0)+nvl(RACUNI.ZNESEK_POPUST_4' +
        ',0)) as Popust,'
      
        '       nvl(S.NOCITVE,0) as NOCITVE,nvl(S.PROMET_H,0) as PROMET_H' +
        ','
      '       nvl(S.PROMET_D,0) + nvl(S.PROMET_G,0) as PROMET_D,'
      '       nvl(S.PROMET_ZS,0) + nvl(S.PROMET_Z,0) as PROMET_Z,'
      '       nvl(S.PROMET_TT,0) as PROMET_TT,'
      '       nvl(S.N_Prom_H,0) as N_Prom_H'
      'from RACUNI, GOST, PRIJAVA, TIP_GOST, PARTNER,'
      '  (select RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORI' +
        'TVE.KOLICINA,0)) as Nocitve,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_H,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,5,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_D,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,6,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_ZS,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,7,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_Z,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,8,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_G,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,4,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_TT,'
      
        '          sum(decode(VRSTA_STORITVE,3,(((KOLICINA*CENA_SIT)-VRED' +
        'NOST_POPUSTA) * 100 / (100+DAVEK_PROC) ),0)) as N_Prom_H'
      '   from RACUN_STORITVE'
      '   where RACUN_STORITVE.STATUS <> 3'
      '   group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP) S'
      'where RACUNI.GOST_ID = GOST.GOST_ID(+)'
      '  and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+)'
      '  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      '  and RACUNI.SKUPINA_ID = PARTNER.PARTNER_ID(+)'
      '  and RACUNI.RACUN_ID = S.RACUN_ID(+)'
      '  and RACUNI.RACUN_ZAP = S.RACUN_ZAP(+)'
      '  and RACUNI.STATUS in (1,2)'
      '  and (RACUNI.SKUPINA_ID = :Skup or 0 = :Skup)'
      '  and RACUNI.OBRAT_ID >= :OdObrat'
      '  and RACUNI.OBRAT_ID <= :DoObrat'
      '  and RACUNI.DATUM_RACUNA >= :Dat_od'
      '  and RACUNI.DATUM_RACUNA <= :Dat_do'
      ') Rac'
      'group by GOST_ID,NAZIV_GOSTA,NAZIV_TIPA,NAZIV_PARTNER,PRIJAVA_ID'
      'order by NAZIV_GOSTA,NAZIV_TIPA,NAZIV_PARTNER')
    Params.Data = {
      0100060004536B75700003040000000000000004536B75700003040000000000
      0000074F644F627261740003040000000000000007446F4F6272617400030400
      000000000000064461745F6F64000B080000002C845D40CB420000064461745F
      646F000B080000002C845D40CB420000}
    Left = 446
    Top = 34
    object sqlPromGostNAZIV_GOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 35
      FieldName = 'NAZIV_GOSTA'
      Size = 50
    end
    object sqlPromGostNAZIV_TIPA: TStringField
      DisplayLabel = 'Tip gosta'
      DisplayWidth = 25
      FieldName = 'NAZIV_TIPA'
      Size = 30
    end
    object sqlPromGostNAZIV_PARTNER: TStringField
      DisplayLabel = 'Skupina'
      DisplayWidth = 25
      FieldName = 'NAZIV_PARTNER'
      Size = 80
    end
    object sqlPromGostNAZIV_PLACNIK: TStringField
      DisplayLabel = 'Planik'
      DisplayWidth = 25
      FieldName = 'NAZIV_PLACNIK'
      Size = 80
    end
    object sqlPromGostHotel: TStringField
      DisplayLabel = 'Obrat'
      FieldName = 'Hotel'
      Calculated = True
    end
    object sqlPromGostOBRAT: TStringField
      DisplayLabel = 'Hotel'
      DisplayWidth = 25
      FieldName = 'OBRAT'
      Size = 30
    end
    object sqlPromGostREZ_ID: TFloatField
      DisplayLabel = 'Rezerv.'
      FieldName = 'REZ_ID'
    end
    object sqlPromGostDOL_ID: TFloatField
      DisplayLabel = 'Doloc.'
      FieldName = 'DOL_ID'
    end
    object sqlPromGostSoba: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'Soba'
      Calculated = True
    end
    object sqlPromGostDatumOd: TDateField
      DisplayLabel = 'Prihod'
      FieldName = 'DatumOd'
      Calculated = True
    end
    object sqlPromGostDatumDo: TDateField
      DisplayLabel = 'Odhod'
      FieldName = 'DatumDo'
      Calculated = True
    end
    object sqlPromGostPRIHOD: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'PRIHOD'
    end
    object sqlPromGostODHOD: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'ODHOD'
    end
    object sqlPromGostPROSTOR_ID: TFloatField
      DisplayLabel = 'Soba'
      FieldName = 'PROSTOR_ID'
    end
    object sqlPromGostGOSTOV: TFloatField
      DisplayLabel = 'Gostov'
      FieldName = 'GOSTOV'
    end
    object sqlPromGostSOB: TFloatField
      DisplayLabel = 'Sob'
      FieldName = 'SOB'
    end
    object sqlPromGostNOCITVE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Noitve'
      FieldName = 'NOCITVE'
    end
    object sqlPromGostZNESEK: TFloatField
      DisplayLabel = 'Promet'
      DisplayWidth = 12
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPromGostPOPUST: TFloatField
      DisplayLabel = 'Popust'
      DisplayWidth = 12
      FieldName = 'POPUST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPromGostProcPop: TFloatField
      DisplayLabel = '% popusta'
      FieldName = 'ProcPop'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPromGostPovpProm: TFloatField
      DisplayLabel = 'Povp. promet'
      DisplayWidth = 12
      FieldName = 'PovpProm'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPromGostPROMET_H: TFloatField
      DisplayLabel = 'Hotelske stor.'
      DisplayWidth = 12
      FieldName = 'PROMET_H'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPromGostPROMET_D: TFloatField
      DisplayLabel = 'Dodatne stor.'
      DisplayWidth = 12
      FieldName = 'PROMET_D'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPromGostPROMET_Z: TFloatField
      DisplayLabel = 'Termalne stor.'
      DisplayWidth = 12
      FieldName = 'PROMET_Z'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPromGostPROMET_TT: TFloatField
      DisplayLabel = 'Dajatve'
      DisplayWidth = 12
      FieldName = 'PROMET_TT'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPromGostNetoNocitve: TFloatField
      DisplayLabel = 'Neto noitve'
      DisplayWidth = 12
      FieldName = 'NetoNocitve'
      Visible = False
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPromGostPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Visible = False
    end
    object sqlPromGostN_PROM_H: TFloatField
      DisplayLabel = 'Neto noitve'
      FieldName = 'N_PROM_H'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPromGostRACUN_ID: TFloatField
      DisplayLabel = 'Raun'
      FieldName = 'RACUN_ID'
    end
    object sqlPromGostOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object sqlPromGostHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
      Visible = False
    end
  end
  object sql_osn: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        '       0.0 RACUN_ID, 0.0 HOTEL_PROST, 0.0 OBRAT_ID, LPAD('#39' '#39',30)' +
        ' OBRAT,'
      '       0.0 REZ_ID, 0.0 DOL_ID, SysDate PRIHOD, SysDate ODHOD,'
      '       LPAD('#39' '#39',80) NAZIV_PLACNIK,'
      '       0.0 PROSTOR_ID, 0.0 GOSTOV, 0.0 SOB,'
      '       GOST_ID,'
      '       NAZIV_GOSTA, NAZIV_TIPA, NAZIV_PARTNER,'
      '       Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H,'
      '       Sum(PROMET_D) as Promet_D,Sum(PROMET_Z) as Promet_Z,'
      '       Sum(PROMET_TT) as Promet_TT,sum(N_Prom_H) as N_Prom_H'
      'from ('
      'select RACUNI.PRIJAVA_ID,RACUNI.GOST_ID,'
      
        '       Decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) as ' +
        'NAZIV_GOSTA,'
      
        '       TIP_GOST.NAZIV as NAZIV_TIPA,PARTNER.NAZIV as NAZIV_PARTN' +
        'ER,'
      '       RACUNI.ZNESEK_RACUNA-RACUNI.DOLG_RACUNA as ZNESEK_RACUNA,'
      
        '       (nvl(RACUNI.VR_PROC_POPUST_1,0)+nvl(RACUNI.VR_PROC_POPUST' +
        '_2,0)+'
      
        '        nvl(RACUNI.VR_PROC_POPUST_3,0)+nvl(RACUNI.VR_PROC_POPUST' +
        '_4,0)+'
      
        '        nvl(RACUNI.ZNESEK_POPUST_1,0)+nvl(RACUNI.ZNESEK_POPUST_2' +
        ',0)+'
      
        '        nvl(RACUNI.ZNESEK_POPUST_3,0)+nvl(RACUNI.ZNESEK_POPUST_4' +
        ',0)) as Popust,'
      
        '       nvl(S.NOCITVE,0) as NOCITVE,nvl(S.PROMET_H,0) as PROMET_H' +
        ','
      '       nvl(S.PROMET_D,0) + nvl(S.PROMET_G,0) as PROMET_D,'
      '       nvl(S.PROMET_ZS,0) + nvl(S.PROMET_Z,0) as PROMET_Z,'
      '       nvl(S.PROMET_TT,0) as PROMET_TT,'
      '       nvl(S.N_Prom_H,0) as N_Prom_H'
      'from RACUNI, GOST, PRIJAVA, TIP_GOST, PARTNER,'
      '  (select RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORI' +
        'TVE.KOLICINA,0)) as Nocitve,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_H,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,5,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_D,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,6,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_ZS,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,7,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_Z,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,8,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_G,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,4,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_TT,'
      
        '          sum(decode(VRSTA_STORITVE,3,(((KOLICINA*CENA_SIT)-VRED' +
        'NOST_POPUSTA) * 100 / (100+DAVEK_PROC) ),0)) as N_Prom_H'
      '   from RACUN_STORITVE'
      '   where RACUN_STORITVE.STATUS <> 3'
      '   group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP) S'
      'where RACUNI.GOST_ID = GOST.GOST_ID(+)'
      '  and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+)'
      '  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      '  and RACUNI.SKUPINA_ID = PARTNER.PARTNER_ID(+)'
      '  and RACUNI.RACUN_ID = S.RACUN_ID(+)'
      '  and RACUNI.RACUN_ZAP = S.RACUN_ZAP(+)'
      '  and RACUNI.STATUS in (1,2)'
      '  and (RACUNI.SKUPINA_ID = :Skup or 0 = :Skup)'
      '  and RACUNI.OBRAT_ID >= :OdObrat'
      '  and RACUNI.OBRAT_ID <= :DoObrat'
      '  and RACUNI.DATUM_RACUNA >= :Dat_od'
      '  and RACUNI.DATUM_RACUNA <= :Dat_do'
      ') Rac')
    Params.Data = {
      0100060004536B75700000000004536B757000000000074F644F627261740000
      000007446F4F6272617400000000064461745F6F64000B080000002C845D40CB
      420000064461745F646F000B080000002C845D40CB420000}
    Left = 640
    Top = 38
  end
  object sql_osnMS: TFDQuery
    OnCalcFields = sqlPromGostCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        '       0.0 RACUN_ID, 0.0 HOTEL_PROST, 0.0 OBRAT_ID, REPLICATE('#39' ' +
        #39', 30) OBRAT,'
      
        '       0.0 REZ_ID, 0.0 DOL_ID, GETDATE() PRIHOD, GETDATE() ODHOD' +
        ','
      '       REPLICATE('#39' '#39', 80) NAZIV_PLACNIK,'
      '       0.0 PROSTOR_ID, 0.0 GOSTOV, 0.0 SOB,'
      '       GOST_ID,'
      '       NAZIV_GOSTA, NAZIV_TIPA, NAZIV_PARTNER,'
      '       Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H,'
      '       Sum(PROMET_D) as Promet_D,Sum(PROMET_Z) as Promet_Z,'
      '       Sum(PROMET_TT) as Promet_TT,sum(N_Prom_H) as N_Prom_H'
      'from ('
      'select RACUNI.PRIJAVA_ID,RACUNI.GOST_ID,'
      
        '       CASE RACUNI.GOST_ID WHEN 0  THEN RACUNI.NAZIV_GOST  ELSE ' +
        'GOST.NAZIV END  as NAZIV_GOSTA,'
      
        '       TIP_GOST.NAZIV as NAZIV_TIPA,PARTNER.NAZIV as NAZIV_PARTN' +
        'ER,'
      '       RACUNI.ZNESEK_RACUNA-RACUNI.DOLG_RACUNA as ZNESEK_RACUNA,'
      
        '       (ISNULL(RACUNI.VR_PROC_POPUST_1,0)+ISNULL(RACUNI.VR_PROC_' +
        'POPUST_2,0)+'
      
        '        ISNULL(RACUNI.VR_PROC_POPUST_3,0)+ISNULL(RACUNI.VR_PROC_' +
        'POPUST_4,0)+'
      
        '        ISNULL(RACUNI.ZNESEK_POPUST_1,0)+ISNULL(RACUNI.ZNESEK_PO' +
        'PUST_2,0)+'
      
        '        ISNULL(RACUNI.ZNESEK_POPUST_3,0)+ISNULL(RACUNI.ZNESEK_PO' +
        'PUST_4,0)) as Popust,'
      
        '       ISNULL(S.NOCITVE,0) as NOCITVE,ISNULL(S.PROMET_H,0) as PR' +
        'OMET_H,'
      '       ISNULL(S.PROMET_D,0) + ISNULL(S.PROMET_G,0) as PROMET_D,'
      '       ISNULL(S.PROMET_ZS,0) + ISNULL(S.PROMET_Z,0) as PROMET_Z,'
      '       ISNULL(S.PROMET_TT,0) as PROMET_TT,'
      '       ISNULL(S.N_Prom_H,0) as N_Prom_H'
      'from RACUNI LEFT OUTER JOIN GOST ON RACUNI.GOST_ID=GOST.GOST_ID'
      
        '            LEFT OUTER JOIN PRIJAVA ON RACUNI.PRIJAVA_ID=PRIJAVA' +
        '.PRIJAVA_ID'
      
        '            LEFT OUTER JOIN PARTNER ON RACUNI.SKUPINA_ID=PARTNER' +
        '.PARTNER_ID'
      
        '            LEFT OUTER JOIN TIP_GOST ON PRIJAVA.TIP_GOST_ID=TIP_' +
        'GOST.TIP_GOST_ID'
      '            LEFT OUTER JOIN'
      '(select RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP,'
      
        #9#9'sum(CASE RACUN_STORITVE.VRSTA_STORITVE WHEN 3  THEN RACUN_STOR' +
        'ITVE.KOLICINA  ELSE 0 END ) as Nocitve,'
      
        #9#9'sum(CASE RACUN_STORITVE.VRSTA_STORITVE WHEN 3  THEN RACUN_STOR' +
        'ITVE.KOLICINA*RACUN_STORITVE.CENA_SIT  ELSE 0 END ) as Promet_H,'
      
        #9#9'sum(CASE RACUN_STORITVE.VRSTA_STORITVE WHEN 5  THEN RACUN_STOR' +
        'ITVE.KOLICINA*RACUN_STORITVE.CENA_SIT  ELSE 0 END ) as Promet_D,'
      
        #9#9'sum(CASE RACUN_STORITVE.VRSTA_STORITVE WHEN 6  THEN RACUN_STOR' +
        'ITVE.KOLICINA*RACUN_STORITVE.CENA_SIT  ELSE 0 END ) as Promet_ZS' +
        ','
      
        #9#9'sum(CASE RACUN_STORITVE.VRSTA_STORITVE WHEN 7  THEN RACUN_STOR' +
        'ITVE.KOLICINA*RACUN_STORITVE.CENA_SIT  ELSE 0 END ) as Promet_Z,'
      
        #9#9'sum(CASE RACUN_STORITVE.VRSTA_STORITVE WHEN 8  THEN RACUN_STOR' +
        'ITVE.KOLICINA*RACUN_STORITVE.CENA_SIT  ELSE 0 END ) as Promet_G,'
      
        #9#9'sum(CASE RACUN_STORITVE.VRSTA_STORITVE WHEN 4  THEN RACUN_STOR' +
        'ITVE.KOLICINA*RACUN_STORITVE.CENA_SIT  ELSE 0 END ) as Promet_TT' +
        ','
      
        '                sum(CASE VRSTA_STORITVE WHEN 3 THEN (((KOLICINA*' +
        'CENA_SIT)-VREDNOST_POPUSTA) * 100 / (100+DAVEK_PROC) ) ELSE 0 EN' +
        'D ) as N_Prom_H'
      ' from RACUN_STORITVE where RACUN_STORITVE.STATUS <> 3'
      
        ' group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP) S ON' +
        ' (RACUNI.RACUN_ZAP=S.RACUN_ZAP AND RACUNI.RACUN_ID=S.RACUN_ID)'
      'where RACUNI.STATUS in (1,2)'
      '  and (RACUNI.SKUPINA_ID = :Skup or 0 = :Skup)'
      '  and RACUNI.OBRAT_ID >= :OdObrat'
      '  and RACUNI.OBRAT_ID <= :DoObrat'
      '  and RACUNI.DATUM_RACUNA >= :Dat_od'
      '  and RACUNI.DATUM_RACUNA <= :Dat_do) Rac'
      '')
    Params.Data = {
      0100060004536B75700000000004536B757000000000074F644F627261740000
      000007446F4F6272617400000000064461745F6F64000B080000002C845D40CB
      420000064461745F646F000B080000002C845D40CB420000}
    Left = 698
    Top = 38
  end
  object sql_HIT: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select RACUNI.PRIJAVA_ID, RACUNI.RACUN_ID, RACUNI.HOTEL_PROST, R' +
        'ACUNI.OBRAT_ID, STR_MESTO.NAZIV OBRAT,'
      
        '       PRIJAVA.REZERVACIJA_ID REZ_ID, PRIJAVA.POSTAVKA_ID DOL_ID' +
        ','
      '       trunc(PRIJAVA.DAT_PRI) PRIHOD, PRIJAVA.DAT_ODH ODHOD,'
      '       nvl(GOST.GOST_ID,0) as GOST_ID,'
      
        '       Decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) as ' +
        'NAZIV_GOSTA,'
      '       TIP_GOST.NAZIV as NAZIV_TIPA,'
      '       SKUPINA.NAZIV as NAZIV_PARTNER,'
      '       PLACNIK.NAZIV as NAZIV_PLACNIK,'
      '       PREMESTITEV.PROSTOR_ID,'
      
        '       decode(PRIJAVE.PRIJAVA_ID,RACUNI.PRIJAVA_ID, G.GOSTOV, 0)' +
        ' GOSTOV,'
      
        '       decode(PRIJAVE.PRIJAVA_ID,RACUNI.PRIJAVA_ID, G.SOB, 0) SO' +
        'B,'
      
        '       sum( decode(PRIJAVE.PRIJAVA_ID,RACUNI.PRIJAVA_ID, RACUNI.' +
        'ZNESEK_RACUNA-RACUNI.DOLG_RACUNA, 0)) as ZNESEK,'
      '       sum( decode(PRIJAVE.PRIJAVA_ID,RACUNI.PRIJAVA_ID,'
      
        '       (nvl(RACUNI.VR_PROC_POPUST_1,0)+nvl(RACUNI.VR_PROC_POPUST' +
        '_2,0)+'
      
        '        nvl(RACUNI.VR_PROC_POPUST_3,0)+nvl(RACUNI.VR_PROC_POPUST' +
        '_4,0)+'
      
        '        nvl(RACUNI.ZNESEK_POPUST_1,0)+nvl(RACUNI.ZNESEK_POPUST_2' +
        ',0)+'
      
        '        nvl(RACUNI.ZNESEK_POPUST_3,0)+nvl(RACUNI.ZNESEK_POPUST_4' +
        ',0)) , 0)) as Popust,'
      
        '       sum( decode(PRIJAVE.PRIJAVA_ID,RACUNI.PRIJAVA_ID, nvl(S.N' +
        'OCITVE,0) , 0)) as NOCITVE,'
      
        '       sum( decode(PRIJAVE.PRIJAVA_ID,RACUNI.PRIJAVA_ID, nvl(S.P' +
        'ROMET_H,0), 0)) as PROMET_H,'
      
        '       sum( decode(PRIJAVE.PRIJAVA_ID,RACUNI.PRIJAVA_ID, nvl(S.P' +
        'ROMET_D,0) + nvl(S.PROMET_G,0) , 0)) as PROMET_D,'
      
        '       sum( decode(PRIJAVE.PRIJAVA_ID,RACUNI.PRIJAVA_ID, nvl(S.P' +
        'ROMET_ZS,0) + nvl(S.PROMET_Z,0), 0)) as PROMET_Z,'
      
        '       sum( decode(PRIJAVE.PRIJAVA_ID,RACUNI.PRIJAVA_ID, nvl(S.P' +
        'ROMET_TT,0), 0)) as PROMET_TT,'
      
        '       sum( decode(PRIJAVE.PRIJAVA_ID,RACUNI.PRIJAVA_ID, nvl(S.N' +
        '_Prom_H,0) , 0)) as N_Prom_H'
      
        'from RACUNI, GOST, PRIJAVA, PREMESTITEV, TIP_GOST, PARTNER SKUPI' +
        'NA, PARTNER PLACNIK, STR_MESTO,'
      '  (select RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORI' +
        'TVE.KOLICINA,0)) as Nocitve,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_H,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,5,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_D,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,6,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_ZS,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,7,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_Z,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,8,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_G,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,4,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_TT,'
      
        '          sum(decode(VRSTA_STORITVE,3,(((KOLICINA*CENA_SIT)-VRED' +
        'NOST_POPUSTA) * 100 / (100+DAVEK_PROC) ),0)) as N_Prom_H'
      '   from RACUN_STORITVE'
      '   where RACUN_STORITVE.STATUS <> 3'
      '   group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP) S,'
      
        '  (select RP.RACUN_ID, count(distinct RP.PRIJAVA_ID) GOSTOV, cou' +
        'nt(distinct P.PROSTOR_ID) SOB'
      
        '   from (select distinct RACUN_ID, PRIJAVA_ID from RACUNI where ' +
        'STATUS<>3'
      '         union'
      
        '         select distinct RACUN_ID, PRIJAVA_ID from RACUN_PRIJAVE' +
        ' where STATUS<>3) RP,'
      '   '#9'  PREMESTITEV P'
      '   where RP.PRIJAVA_ID = P.PRIJAVA_ID'
      '     and P.VRSTA_STORITVE=3'
      '     and P.STATUS='#39'A'#39
      '   group by RP.RACUN_ID'
      '  ) G,'
      
        ' (select distinct RACUN_ID, PRIJAVA_ID from RACUNI where STATUS<' +
        '>3'
      '  union'
      
        '  select distinct RACUN_ID, PRIJAVA_ID from RACUN_PRIJAVE where ' +
        'STATUS<>3) PRIJAVE'
      'where RACUNI.OBRAT_ID = STR_MESTO.STR_MESTO_ID'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID(+)'
      '  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      '  and PREMESTITEV.VRSTA_STORITVE(+)=3'
      '  and PREMESTITEV.STATUS(+)='#39'A'#39
      '  and PRIJAVE.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID(+)'
      '  and PRIJAVE.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+)'
      '  and RACUNI.RACUN_ID = PRIJAVE.RACUN_ID(+)'
      '  and RACUNI.SKUPINA_ID = SKUPINA.PARTNER_ID(+)'
      '  and RACUNI.PARTNER_ID = PLACNIK.PARTNER_ID(+)'
      '  and RACUNI.RACUN_ID = G.RACUN_ID(+)'
      '  and RACUNI.RACUN_ID = S.RACUN_ID(+)'
      '  and RACUNI.RACUN_ZAP = S.RACUN_ZAP(+)'
      '  and RACUNI.STATUS in (1,2)'
      '  and (RACUNI.SKUPINA_ID = :Skup or 0 = :Skup)'
      '  and RACUNI.OBRAT_ID >= :OdObrat'
      '  and RACUNI.OBRAT_ID <= :DoObrat'
      '  and RACUNI.DATUM_RACUNA >= :Dat_od'
      '  and RACUNI.DATUM_RACUNA <= :Dat_do'
      
        'group by RACUNI.PRIJAVA_ID, RACUNI.RACUN_ID, RACUNI.HOTEL_PROST,' +
        ' RACUNI.OBRAT_ID, STR_MESTO.NAZIV,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       trunc(PRIJAVA.DAT_PRI), PRIJAVA.DAT_ODH,'
      '       PREMESTITEV.PROSTOR_ID,'
      '       nvl(GOST.GOST_ID,0),'
      '       Decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV),'
      '       TIP_GOST.NAZIV,'
      '       SKUPINA.NAZIV,'
      '       PLACNIK.NAZIV,'
      
        '       decode(PRIJAVE.PRIJAVA_ID,RACUNI.PRIJAVA_ID, G.GOSTOV, 0)' +
        ','
      '       decode(PRIJAVE.PRIJAVA_ID,RACUNI.PRIJAVA_ID, G.SOB, 0)')
    Params.Data = {
      0100060004536B75700000000004536B757000000000074F644F627261740000
      000007446F4F6272617400000000064461745F6F64000B080000002C845D40CB
      420000064461745F646F000B080000002C845D40CB420000}
    Left = 640
    Top = 94
  end
  object sql_HIT_old: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select PRIJAVA_ID, RACUN_ID, OBRAT_ID, OBRAT,'
      '       REZ_ID, DOL_ID, PRIHOD, ODHOD,'
      '       NAZIV_GOSTA, NAZIV_TIPA, NAZIV_PARTNER, NAZIV_PLACNIK,'
      '       PROSTOR_ID, sum(GOSTOV) GOSTOV, sum(SOB) SOB,'
      '       Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H,'
      '       Sum(PROMET_D) as Promet_D,Sum(PROMET_Z) as Promet_Z,'
      '       Sum(PROMET_TT) as Promet_TT,sum(N_Prom_H) as N_Prom_H'
      'from ('
      
        'select RACUNI.PRIJAVA_ID, RACUNI.RACUN_ID, RACUNI.OBRAT_ID, STR_' +
        'MESTO.NAZIV OBRAT, '
      
        '       PRIJAVA.REZERVACIJA_ID REZ_ID, PRIJAVA.POSTAVKA_ID DOL_ID' +
        ','
      '       trunc(PRIJAVA.DAT_PRI) PRIHOD, PRIJAVA.DAT_ODH ODHOD, '
      '       RACUNI.PROSTOR_ID, '
      
        '       Decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) as ' +
        'NAZIV_GOSTA,'
      '       TIP_GOST.NAZIV as NAZIV_TIPA,'
      #9'   SKUPINA.NAZIV as NAZIV_PARTNER,'
      #9'   PLACNIK.NAZIV as NAZIV_PLACNIK,'
      #9'   G.GOSTOV, G.SOB,'
      '       RACUNI.ZNESEK_RACUNA-RACUNI.DOLG_RACUNA as ZNESEK_RACUNA,'
      
        '       (nvl(RACUNI.VR_PROC_POPUST_1,0)+nvl(RACUNI.VR_PROC_POPUST' +
        '_2,0)+'
      
        '        nvl(RACUNI.VR_PROC_POPUST_3,0)+nvl(RACUNI.VR_PROC_POPUST' +
        '_4,0)+'
      
        '        nvl(RACUNI.ZNESEK_POPUST_1,0)+nvl(RACUNI.ZNESEK_POPUST_2' +
        ',0)+'
      
        '        nvl(RACUNI.ZNESEK_POPUST_3,0)+nvl(RACUNI.ZNESEK_POPUST_4' +
        ',0)) as Popust,'
      
        '       nvl(S.NOCITVE,0) as NOCITVE,nvl(S.PROMET_H,0) as PROMET_H' +
        ','
      '       nvl(S.PROMET_D,0) + nvl(S.PROMET_G,0) as PROMET_D,'
      '       nvl(S.PROMET_ZS,0) + nvl(S.PROMET_Z,0) as PROMET_Z,'
      '       nvl(S.PROMET_TT,0) as PROMET_TT,'
      '       nvl(S.N_Prom_H,0) as N_Prom_H'
      
        'from RACUNI, GOST, PRIJAVA, TIP_GOST, PARTNER SKUPINA, PARTNER P' +
        'LACNIK, STR_MESTO,'
      '  (select RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORI' +
        'TVE.KOLICINA,0)) as Nocitve,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_H,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,5,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_D,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,6,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_ZS,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,7,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_Z,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,8,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_G,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,4,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_TT,'
      
        '          sum(decode(VRSTA_STORITVE,3,(((KOLICINA*CENA_SIT)-VRED' +
        'NOST_POPUSTA) * 100 / (100+DAVEK_PROC) ),0)) as N_Prom_H'
      '   from RACUN_STORITVE'
      '   where RACUN_STORITVE.STATUS <> 3'
      '   group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP) S,'
      
        '  (select RP.RACUN_ID, count(distinct RP.PRIJAVA_ID) GOSTOV, cou' +
        'nt(distinct P.PROSTOR_ID) SOB '
      '   from (select RACUN_ID, PRIJAVA_ID from RACUNI'
      '         union'
      
        '         select distinct RACUN_ID, PRIJAVA_ID from RACUN_PRIJAVE' +
        ') RP,'
      '   '#9'  PREMESTITEV P'
      '   where RP.PRIJAVA_ID = P.PRIJAVA_ID'
      '     and P.VRSTA_STORITVE=3'
      '     and P.STATUS='#39'A'#39
      '   group by RP.RACUN_ID  '
      '  ) G '
      'where RACUNI.GOST_ID = GOST.GOST_ID(+)'
      '  and RACUNI.OBRAT_ID = STR_MESTO.STR_MESTO_ID'
      '  and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+)'
      '  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      '  and RACUNI.SKUPINA_ID = SKUPINA.PARTNER_ID(+)'
      '  and RACUNI.PARTNER_ID = PLACNIK.PARTNER_ID(+)'
      '  and RACUNI.RACUN_ID = G.RACUN_ID(+)'
      '  and RACUNI.RACUN_ID = S.RACUN_ID(+)'
      '  and RACUNI.RACUN_ZAP = S.RACUN_ZAP(+)'
      '  and RACUNI.STATUS in (1,2)'
      '  and (RACUNI.SKUPINA_ID = :Skup or 0 = :Skup)'
      '  and RACUNI.OBRAT_ID >= :OdObrat'
      '  and RACUNI.OBRAT_ID <= :DoObrat'
      '  and RACUNI.DATUM_RACUNA >= :Dat_od'
      '  and RACUNI.DATUM_RACUNA <= :Dat_do'
      ') Rac'
      
        'group by NAZIV_GOSTA,NAZIV_TIPA,NAZIV_PARTNER,NAZIV_PLACNIK,PRIJ' +
        'AVA_ID,RACUN_ID,OBRAT_ID,OBRAT,REZ_ID,DOL_ID,PRIHOD,ODHOD,PROSTO' +
        'R_ID')
    Params.Data = {
      0100060004536B75700000000004536B757000000000074F644F627261740000
      000007446F4F6272617400000000064461745F6F64000B080000002C845D40CB
      420000064461745F646F000B080000002C845D40CB420000}
    Left = 702
    Top = 98
  end
  object sqlGosti_stor: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select :RACUN_ID as RACUN, GOST.NAZIV as IMEGOSTA, DRZAVA.OZNAKA' +
        ' as DRZAVA,'
      
        '       decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'#39'Ot' +
        'rok'#39',null,STATUS_GOSTA.NAZIV)) as Status,'
      
        '       PREMESTITEV.PROSTOR_ID, trunc(PRIJAVA.DAT_PRI) as PRIHOD,' +
        ' PRIJAVA.DAT_ODH as ODHOD,'
      
        '       PRIJAVA.REZERVACIJA_ID as REZERVACIJA, PRIJAVA.POSTAVKA_I' +
        'D as DOLOCILO,'
      #9'   R.NAZIV_PLACNIK,'
      '       GOST.DAT_ROJSTVA, PRIJAVA.PRIJAVA_ID,'
      '       STOR.NOCITVE,'
      #9'   STOR.PROMET_H'
      'from PRIJAVA,PREMESTITEV,GOST,DRZAVA,STATUS_GOSTA,'
      '     ('
      '      select PRIJAVA_ID,'
      '            RACUN_ID_PLACILO,'
      '            sum(decode(VRSTA_STORITVE,3,KOLICINA,0)) as Nocitve,'
      
        '            sum(decode(VRSTA_STORITVE,3,KOLICINA*CENA_SIT,0)) as' +
        ' Promet_H,'
      
        '            sum(decode(VRSTA_STORITVE,5,KOLICINA*CENA_SIT,0)) as' +
        ' Promet_D,'
      
        '            sum(decode(VRSTA_STORITVE,6,KOLICINA*CENA_SIT,0)) as' +
        ' Promet_ZS,'
      
        '            sum(decode(VRSTA_STORITVE,7,KOLICINA*CENA_SIT,0)) as' +
        ' Promet_Z,'
      
        '            sum(decode(VRSTA_STORITVE,8,KOLICINA*CENA_SIT,0)) as' +
        ' Promet_G,'
      
        '            sum(decode(VRSTA_STORITVE,4,KOLICINA*CENA_SIT,0)) as' +
        ' Promet_TT,'
      
        '            sum(decode(VRSTA_STORITVE,3,(((KOLICINA*CENA_SIT)) *' +
        ' 100 / (100+8.5) ),0)) as N_Prom_H'
      '     from ('
      '     select PREMESTITEV.PRIJAVA_ID,'
      
        '            Trunc(PREMESTITEV.DAT_ZAC) as DAT_ZAC, trunc(PREMEST' +
        'ITEV.DAT_KON) as DAT_KON, PREMESTITEV.VRSTA_STORITVE, PREMESTITE' +
        'V.STORITEV_ID, STORITEV.NAZIV,'
      
        '            PREMESTITEV.VALUTA_ID, VALUTA.OZNAKA as VALUTA, PREM' +
        'ESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.POPUST_ODS,'
      '            decode(sign(PREMESTITEV.VRSTA_STORITVE-4),'
      
        '                   1, decode(PREMESTITEV.OBLIKA_STORITVE, 1, PRE' +
        'MESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC), PREMESTITEV.KOLICIN' +
        'A),'
      
        '                   PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC' +
        ')) as KOLICINA,'
      
        '            PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_P' +
        'LACILO'
      '     from PREMESTITEV,STORITEV,VALUTA'
      '     where PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'
      '       and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '       and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      #9'   and PREMESTITEV.NAC_OBR_STORITEV = :NacObr'
      
        '       and PREMESTITEV.PRIJAVA_ID in (select distinct RACUNI.PRI' +
        'JAVA_ID'
      '                                      from RACUNI'
      
        '                                      where RACUNI.STATUS <> 3 A' +
        'ND'
      
        '                                            RACUNI.PRIJAVA_ID <>' +
        ' 0 AND'
      
        '                                            RACUNI.RACUN_ID = :R' +
        'ACUN_ID'
      '                                      union all'
      
        '                                      select RACUN_PRIJAVE.PRIJA' +
        'VA_ID'
      '                                      from RACUN_PRIJAVE'
      
        '                                      where RACUN_PRIJAVE.STATUS' +
        ' <> 3 AND'
      
        '                                            RACUN_PRIJAVE.RACUN_' +
        'ID = :RACUN_ID)'
      '       )'
      '     group by PRIJAVA_ID,'
      '     '#9'      RACUN_ID_PLACILO'
      '     having SUM(KOLICINA) <> 0'
      '     order by PRIJAVA_ID'
      #9' ) STOR,'
      #9' (select distinct PARTNER.NAZIV as NAZIV_PLACNIK'
      #9'  from RACUNI, PARTNER'
      #9'  where RACUNI.PARTNER_ID = PARTNER.PARTNER_ID(+)'
      #9'    and RACUNI.STATUS <> 3'
      #9'    and RACUNI.RACUN_ID = :RACUN_ID'
      '     ) R'
      'where PRIJAVA.PRIJAVA_ID = STOR.PRIJAVA_ID(+) and'
      '      GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID and'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3 AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID AND'
      '      PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID AND'
      '      PRIJAVA.PRIJAVA_ID in ('
      'select distinct RACUNI.PRIJAVA_ID'
      'from RACUNI'
      'where RACUNI.STATUS <> 3 AND'
      '      RACUNI.PRIJAVA_ID <> 0 AND'
      '      RACUNI.RACUN_ID = :RACUN_ID'
      'union all'
      'select RACUN_PRIJAVE.PRIJAVA_ID'
      'from RACUN_PRIJAVE'
      'where RACUN_PRIJAVE.STATUS <> 3 AND'
      '      RACUN_PRIJAVE.RACUN_ID = :RACUN_ID)'
      'order by PREMESTITEV.PROSTOR_ID,PRIJAVA.PRIJAVA_ID'
      '')
    Params.Data = {
      0100070008524143554E5F494400030400000000000000064E61634F62720003
      040000000000000008524143554E5F4944000304000000000000000852414355
      4E5F49440003040000000000000008524143554E5F4944000304000000000000
      0008524143554E5F49440003040000000000000008524143554E5F4944000304
      00000000000000}
    Left = 776
    Top = 100
  end
  object sqlGosti_old: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select GOST.NAZIV as IMEGOSTA, DRZAVA.OZNAKA as DRZAVA,'
      
        '       decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'#39'Ot' +
        'rok'#39',null,STATUS_GOSTA.NAZIV)) as Status,'
      
        '       PREMESTITEV.PROSTOR_ID, trunc(PRIJAVA.DAT_PRI) as PRIHOD,' +
        ' PRIJAVA.DAT_ODH as ODHOD, GOST.DAT_ROJSTVA, PRIJAVA.PRIJAVA_ID,'
      
        #9'   STOR.VRSTA_STORITVE, STOR.STORITEV_ID, STOR.NAZIV, STOR.DAT_' +
        'ZAC, STOR.DAT_KON, '
      
        #9'   STOR.KOLICINA, STOR.CENA_SIT as CENA, STOR.VRED_SIT as VREDN' +
        'OST, STOR.VALUTA'
      'from PRIJAVA,PREMESTITEV,GOST,DRZAVA,STATUS_GOSTA,'
      
        '     (select PRIJAVA_ID,Min(DAT_ZAC) as DAT_ZAC, Max(DAT_KON) as' +
        ' DAT_KON,'
      '            VRSTA_STORITVE, STORITEV_ID, NAZIV,'
      
        '            VALUTA_ID, VALUTA, CENA_SIT, POPUST_ODS, SUM(KOLICIN' +
        'A) as KOLICINA,'
      '            CENA_SIT*SUM(KOLICINA) as VRED_SIT, '
      '            RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, OBLIKA_STORITVE'
      '     from ('
      '     select PREMESTITEV.PRIJAVA_ID,'
      
        '            Trunc(PREMESTITEV.DAT_ZAC) as DAT_ZAC, trunc(PREMEST' +
        'ITEV.DAT_KON) as DAT_KON, PREMESTITEV.VRSTA_STORITVE, PREMESTITE' +
        'V.STORITEV_ID, STORITEV.NAZIV,'
      
        '            PREMESTITEV.VALUTA_ID, VALUTA.OZNAKA as VALUTA, PREM' +
        'ESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.POPUST_ODS,'
      '            decode(sign(PREMESTITEV.VRSTA_STORITVE-4),'
      
        '                   1, decode(PREMESTITEV.OBLIKA_STORITVE, 1, PRE' +
        'MESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC), PREMESTITEV.KOLICIN' +
        'A),'
      
        '                   PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC' +
        ')) as KOLICINA,'
      
        '            PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_P' +
        'LACILO, PREMESTITEV.OBLIKA_STORITVE'
      '     from PREMESTITEV,STORITEV,VALUTA'
      '     where PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'
      '       and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '       and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      
        '       and PREMESTITEV.PRIJAVA_ID in (select distinct RACUNI.PRI' +
        'JAVA_ID'
      '                                      from RACUNI'
      
        '                                      where RACUNI.STATUS <> 3 A' +
        'ND'
      
        '                                            RACUNI.PRIJAVA_ID <>' +
        ' 0 AND'
      
        '                                            RACUNI.RACUN_ID = :R' +
        'ACUN_ID'
      '                                      union all'
      
        '                                      select RACUN_PRIJAVE.PRIJA' +
        'VA_ID'
      '                                      from RACUN_PRIJAVE'
      
        '                                      where RACUN_PRIJAVE.STATUS' +
        ' <> 3 AND'
      
        '                                            RACUN_PRIJAVE.RACUN_' +
        'ID = :RACUN_ID)'
      
        '                                             and PREMESTITEV.NAC' +
        '_OBR_STORITEV = :NacObr)'
      '     group by PRIJAVA_ID,VRSTA_STORITVE, STORITEV_ID, NAZIV,'
      '              VALUTA_ID, VALUTA, CENA_SIT, CENA_VLT, POPUST_ODS,'
      '     '#9' RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, OBLIKA_STORITVE'
      '     having SUM(KOLICINA)  <> 0'
      
        '     order by PRIJAVA_ID,VRSTA_STORITVE,DAT_ZAC,STORITEV_ID) STO' +
        'R'
      'where PRIJAVA.PRIJAVA_ID = STOR.PRIJAVA_ID(+) and '
      '      GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID and'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3 AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID AND'
      '      PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID AND'
      '      PRIJAVA.PRIJAVA_ID in ('
      'select distinct RACUNI.PRIJAVA_ID'
      'from RACUNI'
      'where RACUNI.STATUS <> 3 AND'
      '      RACUNI.PRIJAVA_ID <> 0 AND'
      '      RACUNI.RACUN_ID = :RACUN_ID'
      'union all'
      'select RACUN_PRIJAVE.PRIJAVA_ID'
      'from RACUN_PRIJAVE'
      'where RACUN_PRIJAVE.STATUS <> 3 AND'
      '      RACUN_PRIJAVE.RACUN_ID = :RACUN_ID)'
      
        'order by PREMESTITEV.PROSTOR_ID,PRIJAVA.PRIJAVA_ID,STOR.VRSTA_ST' +
        'ORITVE, STOR.DAT_ZAC, STOR.STORITEV_ID      '
      '')
    Params.Data = {
      0100050008524143554E5F49440003040000000000000008524143554E5F4944
      00030400000000000000064E61634F6272000304000000000000000852414355
      4E5F49440003040000000000000008524143554E5F4944000304000000000000
      00}
    Left = 850
    Top = 98
  end
end
