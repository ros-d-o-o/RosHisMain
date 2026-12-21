object frmPrometOsebje: TfrmPrometOsebje
  Left = 87
  Top = 76
  Width = 841
  Height = 562
  Caption = 'frmPrometOsebje'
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
    Top = 516
    Width = 833
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 473
    Width = 833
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
      Left = 218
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
  end
  object grdPromet: TDBGrid
    Left = 0
    Top = 119
    Width = 833
    Height = 324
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
        FieldName = 'NAZIV'
        Width = 230
      end
      item
        FieldName = 'OPIS'
        Width = 192
      end
      item
        FieldName = 'NAZIV_TIPA'
        Width = 145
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
        FieldName = 'PROMET_Z'
      end
      item
        FieldName = 'PROMET_TT'
        Width = 75
      end
      item
        FieldName = 'NetoNocitve'
        Width = 75
      end>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 833
    Height = 119
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 320
      Top = 8
      Width = 214
      Height = 13
      Caption = 'KUMULATIVNI PROMET PO OSEBJU'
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
      Left = 387
      Top = 84
      Width = 65
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Izbira gosta'
      Visible = False
    end
    object Label8: TLabel
      Left = 754
      Top = 84
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object Label9: TLabel
      Left = 13
      Top = 91
      Width = 65
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Oblika izpisa'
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
      Left = 462
      Top = 80
      Width = 45
      Height = 21
      ReadOnly = True
      TabOrder = 3
      Text = 'edOdKred'
      Visible = False
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 512
      Top = 80
      Width = 236
      Height = 21
      Enabled = False
      TabOrder = 4
      Text = 'NazivOdKred'
      Visible = False
    end
    object rgOblika: TRadioGroup
      Left = 88
      Top = 79
      Width = 286
      Height = 33
      Columns = 3
      ItemIndex = 0
      Items.Strings = (
        'SINTETINI'
        'ANALITINI'
        'PO OBISKIH')
      TabOrder = 5
    end
    object cbVsiObrati: TCheckBox
      Left = 241
      Top = 28
      Width = 65
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 6
      OnClick = cbVsiObratiClick
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 443
    Width = 833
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
      'select OSEBJE.NAZIV NAZIV, OSEBA, OPIS,'
      '       NAZIV_TIPA,'
      '       Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H,'
      
        '       Sum(PROMET_D) as Promet_D,Sum(PROMET_Z) as Promet_Z,Sum(P' +
        'ROMET_TT) as Promet_TT'
      'from ('
      'select decode(nvl(POGODBA.OSEBA_ID,0),0,'
      '              decode(nvl(REZERVACIJA.NOSILEC_ID,0),0,'
      #9#9'     decode(nvl(PRIJAVA.OSEBA_ID,0),0, RACUNI.OSEBA_ID,'
      
        '                                                       PRIJAVA.O' +
        'SEBA_ID),'
      '                     REZERVACIJA.NOSILEC_ID),'
      '              POGODBA.OSEBA_ID) OSEBA,'
      '       decode(nvl(POGODBA.OSEBA_ID,0),0,'
      #9'      decode(nvl(REZERVACIJA.NOSILEC_ID,0),0,'
      '                     decode(nvl(PRIJAVA.OSEBA_ID,0),0, '#39'Odjava'#39','
      
        '                                                       '#39'Prijava'#39 +
        '),'
      '                     '#39'Rezervacija'#39'),'
      '              '#39'Pogodba'#39') OPIS,'
      '       TIP_GOST.NAZIV as NAZIV_TIPA,'
      '       RACUNI.ZNESEK_RACUNA,RACUNI.DOLG_RACUNA,'
      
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
      '       nvl(S.PROMET_TT,0) as PROMET_TT'
      'from RACUNI, PRIJAVA, TIP_GOST, REZERVACIJA, POGODBA,'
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
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_TT'
      '   from RACUN_STORITVE'
      '   where RACUN_STORITVE.STATUS <> 3'
      '   group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP) S'
      'where REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      '  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      '  and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+)'
      '  and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+)'
      '  and RACUNI.RACUN_ID = S.RACUN_ID(+)'
      '  and RACUNI.RACUN_ZAP = S.RACUN_ZAP(+)'
      '  and RACUNI.STATUS in (1,2)'
      '  and RACUNI.OBRAT_ID >= :OdObrat'
      '  and RACUNI.OBRAT_ID <= :DoObrat'
      '  and RACUNI.DATUM_RACUNA >= :Dat_od'
      '  and RACUNI.DATUM_RACUNA <= :Dat_do'
      ') Rac,OSEBJE'
      'where  Rac.OSEBA = OSEBJE.OSEBA_ID'
      'group by OSEBA, OSEBJE.NAZIV, OPIS, NAZIV_TIPA'
      'order by OSEBA, OSEBJE.NAZIV, OPIS, NAZIV_TIPA'
      '')
    Params.Data = {
      01000400074F644F627261740003040000000000000007446F4F627261740003
      0400000000000000064461745F6F64000B080000002C845D40CB420000064461
      745F646F000B080000002C845D40CB420000}
    Left = 452
    Top = 34
    object sqlPromGostNAZIV: TStringField
      DisplayLabel = 'Naziv osebe'
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlPromGostOSEBA: TFloatField
      FieldName = 'OSEBA'
      Visible = False
    end
    object sqlPromGostOPIS: TStringField
      DisplayLabel = 'Podroje'
      FieldName = 'OPIS'
      Size = 11
    end
    object sqlPromGostNAZIV_TIPA: TStringField
      DisplayLabel = 'Tip gosta'
      DisplayWidth = 25
      FieldName = 'NAZIV_TIPA'
      Size = 30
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
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object sql_osn_pog: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select OSEBJE.NAZIV NAZIV, OSEBA,'
      '       OPIS,'
      '       NAZIV_TIPA,'
      '       Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H,'
      
        '       Sum(PROMET_D) as Promet_D,Sum(PROMET_Z) as Promet_Z,Sum(P' +
        'ROMET_TT) as Promet_TT'
      'from ('
      'select decode(nvl(POGODBA.OSEBA_ID,0),0,'
      '              decode(nvl(REZERVACIJA.NOSILEC_ID,0),0,'
      #9#9'     decode(nvl(PRIJAVA.NOSILEC_ID,0),0, RACUNI.NOSILEC_ID,'
      
        '                                                         PRIJAVA' +
        '.NOSILEC_ID),'
      '                     REZERVACIJA.NOSILEC_ID),'
      '              POGODBA.OSEBA_ID) OSEBA,'
      '       decode(nvl(POGODBA.OSEBA_ID,0),0,'
      #9'      decode(nvl(REZERVACIJA.NOSILEC_ID,0),0,'
      
        '                     decode(nvl(PRIJAVA.NOSILEC_ID,0),0, '#39'Odjava' +
        #39','
      
        '                                                         '#39'Prijav' +
        'a'#39'),'
      '                     '#39'Rezervacija'#39'),'
      '              '#39'Pogodba'#39') OPIS,'
      '       TIP_GOST.NAZIV as NAZIV_TIPA,'
      '       RACUNI.ZNESEK_RACUNA,RACUNI.DOLG_RACUNA,'
      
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
      '       nvl(S.PROMET_TT,0) as PROMET_TT'
      'from RACUNI, PRIJAVA, TIP_GOST, REZERVACIJA, POGODBA,'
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
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_TT'
      '   from RACUN_STORITVE'
      '   where RACUN_STORITVE.STATUS <> 3'
      '   group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP) S'
      'where REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      '  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      '  and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+)'
      '  and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+)'
      '  and RACUNI.RACUN_ID = S.RACUN_ID(+)'
      '  and RACUNI.RACUN_ZAP = S.RACUN_ZAP(+)'
      '  and RACUNI.STATUS in (1,2)'
      '  and RACUNI.OBRAT_ID >= :OdObrat'
      '  and RACUNI.OBRAT_ID <= :DoObrat'
      '  and RACUNI.DATUM_RACUNA >= :Dat_od'
      '  and RACUNI.DATUM_RACUNA <= :Dat_do'
      ') Rac,OSEBJE'
      'where  Rac.OSEBA = OSEBJE.OSEBA_ID(+)'
      'group by OSEBA, OSEBJE.NAZIV, OPIS, NAZIV_TIPA'
      ''
      '')
    Params.Data = {
      01000400074F644F627261740000000007446F4F627261740000000006446174
      5F6F64000B080000002C845D40CB420000064461745F646F000B080000002C84
      5D40CB420000}
    Left = 640
    Top = 36
  end
  object sql_osn_ms: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select OSEBJE.NAZIV NAZIV, OSEBA, OPIS,'
      '       NAZIV_TIPA,'
      '       Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H,'
      
        '       Sum(PROMET_D) as Promet_D,Sum(PROMET_Z) as Promet_Z,Sum(P' +
        'ROMET_TT) as Promet_TT'
      'from'
      '('
      '  select case isnull(REZERVACIJA.NOSILEC_ID,0)'
      '              when 0'
      '              then case isnull(PRIJAVA.NOSILEC_ID,0)'
      '                   when 0'
      '                   then RACUNI.NOSILEC_ID'
      '                   else PRIJAVA.NOSILEC_ID'
      '                   end'
      '              else REZERVACIJA.NOSILEC_ID'
      '         end as OSEBA_old,'
      '         RACUNI.NOSILEC_ID as OSEBA,'
      '         case isnull(REZERVACIJA.NOSILEC_ID,0)'
      '              when 0'
      '              then case isnull(PRIJAVA.NOSILEC_ID,0)'
      '                   when 0'
      '                   then '#39'Odjava'#39
      '                   else '#39'Prijava'#39
      '                   end'
      '              else '#39'Rezervacija'#39
      '         end as OPIS,'
      '       '#9' TIP_GOST.NAZIV as NAZIV_TIPA,'
      '       '#9' RACUNI.ZNESEK_RACUNA,RACUNI.DOLG_RACUNA,'
      
        '       '#9' (isnull(RACUNI.VR_PROC_POPUST_1,0)+isnull(RACUNI.VR_PRO' +
        'C_POPUST_2,0)+'
      
        '        '#9'isnull(RACUNI.VR_PROC_POPUST_3,0)+isnull(RACUNI.VR_PROC' +
        '_POPUST_4,0)+'
      
        '        '#9'isnull(RACUNI.ZNESEK_POPUST_1,0)+isnull(RACUNI.ZNESEK_P' +
        'OPUST_2,0)+'
      
        '        '#9'isnull(RACUNI.ZNESEK_POPUST_3,0)+isnull(RACUNI.ZNESEK_P' +
        'OPUST_4,0)'
      #9'   ) as Popust,'
      '       '#9' isnull(S.NOCITVE,0) as NOCITVE,'
      #9' isnull(S.PROMET_H,0) as PROMET_H,'
      
        '       '#9' isnull(S.PROMET_D,0) + isnull(S.PROMET_G,0) as PROMET_D' +
        ','
      
        '       '#9' isnull(S.PROMET_ZS,0) + isnull(S.PROMET_Z,0) as PROMET_' +
        'Z,'
      '       '#9' isnull(S.PROMET_TT,0) as PROMET_TT'
      '  from RACUNI'
      '         left outer join PRIJAVA'
      '              on RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '         left outer join ('
      #9'  '#9#9'  select RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP,'
      
        '          '#9#9' '#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 3 the' +
        'n RACUN_STORITVE.KOLICINA else 0 end) as Nocitve,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 3 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) as ' +
        'Promet_H,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 5 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) as ' +
        'Promet_D,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 6 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) as ' +
        'Promet_ZS,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 7 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) as ' +
        'Promet_Z,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 8 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) as ' +
        'Promet_G,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 4 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) as ' +
        'Promet_TT'
      '   '#9#9#9'  from RACUN_STORITVE'
      '   '#9#9#9'  where RACUN_STORITVE.STATUS <> 3'
      
        '   '#9#9#9'  group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZA' +
        'P'
      #9#9'         ) S'
      
        ' '#9'      on RACUNI.RACUN_ID = S.RACUN_ID and RACUNI.RACUN_ZAP = S' +
        '.RACUN_ZAP'
      '         left outer join TIP_GOST'
      #9'      on PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID'
      '         left outer join REZERVACIJA'
      
        '              on PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJ' +
        'A_ID'
      '  where RACUNI.STATUS in (1,2)'
      '     '#9'and RACUNI.OBRAT_ID >= :OdObrat'
      '      '#9'and RACUNI.OBRAT_ID <= :DoObrat'
      '  '#9'and RACUNI.DATUM_RACUNA >= :Dat_od'
      '  '#9'and RACUNI.DATUM_RACUNA <= :Dat_do'
      ') Rac,OSEBJE'
      'where  Rac.OSEBA = OSEBJE.OSEBA_ID'
      'group by OSEBA, OSEBJE.NAZIV, OPIS, NAZIV_TIPA'
      '')
    Params.Data = {
      01000400074F644F627261740000000007446F4F627261740000000006446174
      5F6F64000B080000002C845D40CB420000064461745F646F000B080000002C84
      5D40CB420000}
    Left = 718
    Top = 34
  end
  object sql_osn_rez: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select OSEBJE.NAZIV NAZIV, OSEBA,'
      '       OPIS,'
      '       NAZIV_TIPA,'
      '       Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H,'
      
        '       Sum(PROMET_D) as Promet_D,Sum(PROMET_Z) as Promet_Z,Sum(P' +
        'ROMET_TT) as Promet_TT'
      'from ('
      'select decode(nvl(REZERVACIJA.NOSILEC_ID,0),0,'
      
        '              decode(nvl(PRIJAVA.NOSILEC_ID,0),0, RACUNI.NOSILEC' +
        '_ID,'
      
        '                                                  PRIJAVA.NOSILE' +
        'C_ID),'
      '              REZERVACIJA.NOSILEC_ID) OSEBA,'
      '       decode(nvl(REZERVACIJA.NOSILEC_ID,0),0,'
      '              decode(nvl(PRIJAVA.NOSILEC_ID,0),0, '#39'Odjava     '#39','
      
        '                                                  '#39'Prijava    '#39')' +
        ','
      '              '#39'Rezervacija'#39') OPIS,'
      '       TIP_GOST.NAZIV as NAZIV_TIPA,'
      '       RACUNI.ZNESEK_RACUNA,RACUNI.DOLG_RACUNA,'
      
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
      '       nvl(S.PROMET_TT,0) as PROMET_TT'
      'from RACUNI, PRIJAVA, TIP_GOST, REZERVACIJA,'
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
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_TT'
      '   from RACUN_STORITVE'
      '   where RACUN_STORITVE.STATUS <> 3'
      '   group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP) S'
      'where PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      '  and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+)'
      '  and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+)'
      '  and RACUNI.RACUN_ID = S.RACUN_ID(+)'
      '  and RACUNI.RACUN_ZAP = S.RACUN_ZAP(+)'
      '  and RACUNI.STATUS in (1,2)'
      '  and RACUNI.OBRAT_ID >= :OdObrat'
      '  and RACUNI.OBRAT_ID <= :DoObrat'
      '  and RACUNI.DATUM_RACUNA >= :Dat_od'
      '  and RACUNI.DATUM_RACUNA <= :Dat_do'
      ') Rac,OSEBJE'
      'where  Rac.OSEBA = OSEBJE.OSEBA_ID(+)'
      'group by OSEBA, OSEBJE.NAZIV, OPIS, NAZIV_TIPA'
      ''
      '')
    Params.Data = {
      01000400074F644F627261740000000007446F4F627261740000000006446174
      5F6F64000B080000002C845D40CB420000064461745F646F000B080000002C84
      5D40CB420000}
    Left = 640
    Top = 86
  end
  object sql_osn_ms_pog: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select OSEBJE.NAZIV NAZIV, OSEBA, OPIS,'
      '       NAZIV_TIPA,'
      '       Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H,'
      
        '       Sum(PROMET_D) as Promet_D,Sum(PROMET_Z) as Promet_Z,Sum(P' +
        'ROMET_TT) as Promet_TT'
      'from '
      '('
      '  select case isnull(POGODBA.OSEBA_ID,0) '
      '           when 0 '
      '           then case isnull(REZERVACIJA.NOSILEC_ID,0) '
      #9'          when 0 '
      #9'          then case isnull(PRIJAVA.NOSILEC_ID,0)'
      #9#9'         when 0'
      #9#9'         then RACUNI.NOSILEC_ID'
      #9#9'         else PRIJAVA.NOSILEC_ID'
      '  '#9#9'       end'
      '                  else REZERVACIJA.NOSILEC_ID'
      #9'        end'
      '           else POGODBA.OSEBA_ID'
      #9' end as OSEBA,'
      '       '#9' case isnull(POGODBA.OSEBA_ID,0)'
      #9'   when 0'
      #9'   then case isnull(REZERVACIJA.NOSILEC_ID,0)'
      #9#9'  when 0'
      #9#9'  then case isnull(PRIJAVA.NOSILEC_ID,0)'
      #9#9#9' when 0'
      #9#9#9' then '#39'Odjava'#39
      #9#9#9' else '#39'Prijava'#39
      #9#9'       end'
      '                  else '#39'Rezervacija'#39
      #9'        end'
      '     '#9'   else '#39'Pogodba'#39
      #9' end as OPIS,'
      '       '#9' TIP_GOST.NAZIV as NAZIV_TIPA,'
      '       '#9' RACUNI.ZNESEK_RACUNA,RACUNI.DOLG_RACUNA,'
      
        '       '#9' (isnull(RACUNI.VR_PROC_POPUST_1,0)+isnull(RACUNI.VR_PRO' +
        'C_POPUST_2,0)+'
      
        '        '#9'isnull(RACUNI.VR_PROC_POPUST_3,0)+isnull(RACUNI.VR_PROC' +
        '_POPUST_4,0)+'
      
        '        '#9'isnull(RACUNI.ZNESEK_POPUST_1,0)+isnull(RACUNI.ZNESEK_P' +
        'OPUST_2,0)+'
      
        '        '#9'isnull(RACUNI.ZNESEK_POPUST_3,0)+isnull(RACUNI.ZNESEK_P' +
        'OPUST_4,0)'
      #9'   ) as Popust,'
      '       '#9' isnull(S.NOCITVE,0) as NOCITVE,'
      #9' isnull(S.PROMET_H,0) as PROMET_H,'
      
        '       '#9' isnull(S.PROMET_D,0) + isnull(S.PROMET_G,0) as PROMET_D' +
        ','
      
        '       '#9' isnull(S.PROMET_ZS,0) + isnull(S.PROMET_Z,0) as PROMET_' +
        'Z,'
      '       '#9' isnull(S.PROMET_TT,0) as PROMET_TT'
      '  from RACUNI '
      '         left outer join PRIJAVA'
      '              on RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '         left outer join ('
      #9'  '#9#9'  select RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP,'
      
        '          '#9#9' '#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 3 the' +
        'n RACUN_STORITVE.KOLICINA else 0 end) as Nocitve,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 3 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) as ' +
        'Promet_H,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 5 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) as ' +
        'Promet_D,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 6 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) as ' +
        'Promet_ZS,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 7 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) as ' +
        'Promet_Z,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 8 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) as ' +
        'Promet_G,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 4 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) as ' +
        'Promet_TT'
      '   '#9#9#9'  from RACUN_STORITVE'
      '   '#9#9#9'  where RACUN_STORITVE.STATUS <> 3'
      
        '   '#9#9#9'  group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZA' +
        'P'
      #9#9'         ) S'
      
        ' '#9'      on RACUNI.RACUN_ID = S.RACUN_ID and RACUNI.RACUN_ZAP = S' +
        '.RACUN_ZAP'
      '         left outer join TIP_GOST'
      #9'      on PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID'
      '         left outer join REZERVACIJA'
      
        '              on PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJ' +
        'A_ID'
      '         left outer join POGODBA'
      #9'      on REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID'
      '  where RACUNI.STATUS in (1,2)'
      '     '#9'and RACUNI.OBRAT_ID >= :OdObrat'
      '      '#9'and RACUNI.OBRAT_ID <= :DoObrat'
      '  '#9'and RACUNI.DATUM_RACUNA >= :Dat_od'
      '  '#9'and RACUNI.DATUM_RACUNA <= :Dat_do'
      ') Rac,OSEBJE'
      'where  Rac.OSEBA = OSEBJE.OSEBA_ID'
      'group by OSEBA, OSEBJE.NAZIV, OPIS, NAZIV_TIPA'
      '')
    Params.Data = {
      01000400074F644F627261740000000007446F4F627261740000000006446174
      5F6F64000B080000002C845D40CB420000064461745F646F000B080000002C84
      5D40CB420000}
    Left = 724
    Top = 90
  end
end
