object frmPrometOsebje: TfrmPrometOsebje
  Left = 269
  Top = 70
  Caption = 'Promet po osebju'
  ClientHeight = 528
  ClientWidth = 1122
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
    Top = 509
    Width = 1122
    Height = 19
    Panels = <>
    ExplicitTop = 508
    ExplicitWidth = 1118
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 472
    Width = 1122
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 466
    DesignSize = (
      1122
      37)
    object btnCancel: TBitBtn
      Left = 1040
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnTiskaj: TBitBtn
      Left = 90
      Top = 6
      Width = 75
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
      Width = 75
      Height = 25
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      OnClick = BitBtn1Click
    end
  end
  object grdPromet: TDBGrid
    Left = 0
    Top = 161
    Width = 1122
    Height = 279
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsPromGost
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnEnter = grdPrometEnter
    OnKeyPress = grdPrometKeyPress
    OnTitleClick = grdPrometTitleClick
    Columns = <
      item
        Expanded = False
        FieldName = 'NAZIV'
        Width = 230
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OPIS'
        Width = 192
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV_TIPA'
        Width = 145
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NOCITVE'
        Width = 46
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZNESEK'
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'POPUST'
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ProcPop'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PovpProm'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PROMET_H'
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PROMET_D'
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PROMET_Z'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PROMET_TT'
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NETO_PROMET_H'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CENA_NOCITEV'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CENA_SOBO'
        Visible = True
      end>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1122
    Height = 161
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 25
      Top = 42
      Width = 70
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Obrat:'
    end
    object Label4: TLabel
      Left = 25
      Top = 72
      Width = 70
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 225
      Top = 71
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label3: TLabel
      Left = 404
      Top = 100
      Width = 73
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Izbira gosta:'
      Visible = False
    end
    object Label8: TLabel
      Left = 776
      Top = 100
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object Label9: TLabel
      Left = 16
      Top = 100
      Width = 79
      Height = 18
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Oblika izpisa:'
    end
    object Label6: TLabel
      Left = 9
      Top = 133
      Width = 86
      Height = 18
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Za'#269'. podro'#269'je:'
    end
    object rgPodrocje: TRadioGroup
      Left = 101
      Top = 129
      Width = 293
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
        'REZERVACIJA'
        'POGODBA')
      TabOrder = 7
    end
    object rgOblika: TRadioGroup
      Left = 101
      Top = 97
      Width = 293
      Height = 26
      Columns = 3
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'SINTETI'#268'NI'
        'ANALITI'#268'NI'
        'PO OBISKIH')
      TabOrder = 5
    end
    object EditObrat: TEdit
      Left = 101
      Top = 39
      Width = 293
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditObrat'
    end
    object EditDatumOd: TMaskEdit
      Left = 101
      Top = 69
      Width = 100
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
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 296
      Top = 69
      Width = 98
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
      TabOrder = 2
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object edOdKred: TEdit
      Left = 483
      Top = 97
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 3
      Text = 'edOdKred'
      Visible = False
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 534
      Top = 97
      Width = 236
      Height = 24
      Enabled = False
      TabOrder = 4
      Text = 'NazivOdKred'
      Visible = False
    end
    object cbVsiObrati: TCheckBox
      Left = 400
      Top = 43
      Width = 73
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 6
      OnClick = cbVsiObratiClick
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 1120
      Height = 32
      Align = alTop
      Caption = 'Kumulativni promet po osebju'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 8
      ExplicitWidth = 1116
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 440
    Width = 1122
    Height = 32
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 433
    ExplicitWidth = 1118
    object Label7: TLabel
      Left = 518
      Top = 10
      Width = 48
      Height = 16
      Caption = 'SKUPAJ:'
    end
    object Panel1: TPanel
      Left = 0
      Top = 2
      Width = 290
      Height = 30
      TabOrder = 1
      object Label14: TLabel
        Left = 4
        Top = 8
        Width = 141
        Height = 16
        Caption = 'Iskanje osebe po imenu:'
      end
      object edtSearch: TEdit
        Left = 151
        Top = 3
        Width = 134
        Height = 24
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
      Height = 24
      Enabled = False
      TabOrder = 0
      Text = '0'
    end
    object SkupniZnesek: TMaskEdit
      Left = 632
      Top = 5
      Width = 90
      Height = 24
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
      'select OSEBJE.NAZIV NAZIV, OSEBA,'
      '       OPIS,'
      '       RACUN_ID,'
      '       GOST_ID,'
      '       IME_GOSTA,'
      '       REZERVACIJA_ID,'
      '       POGODBA_ID,'
      '       NAZIV_TIPA,'
      '       Sum(ZNESEK_RACUNA) as Znesek,'
      '       Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve,'
      '       Sum(PROMET_H) as Promet_H,'
      '       Sum(PROMET_D) as Promet_D,'
      '       Sum(PROMET_Z) as Promet_Z,'
      '       Sum(PROMET_TT) as Promet_TT,'
      '       Sum(NETO_PROMET_H) as Neto_Promet_H,'
      
        '       Round(case when Sum(NOCITVE)=0 then 0 else Sum(NETO_PROME' +
        'T_H) / Sum(NOCITVE) end, 2) as cena_nocitev,'
      
        '       Round(case when Sum(NOCITVE)=0 OR Sum(SOB)=0 then 0 else ' +
        'Sum(NETO_PROMET_H) / Sum(NOCITVE) * Sum(OSEB) / Sum(SOB) end, 2)' +
        ' as cena_sobo'
      'from ('
      '  select case coalesce(REZERVACIJA.NOSILEC_ID,0)'
      '              when 0'
      '              then case coalesce(PRIJAVA.NOSILEC_ID,0)'
      '                   when 0'
      '                   then RACUNI.NOSILEC_ID'
      '                   else PRIJAVA.NOSILEC_ID'
      '                   end'
      '              else REZERVACIJA.NOSILEC_ID'
      '         end as OSEBA,'
      '         case coalesce(REZERVACIJA.NOSILEC_ID,0)'
      '              when 0'
      '              then case coalesce(PRIJAVA.NOSILEC_ID,0)'
      '                   when 0'
      '                   then '#39'Odjava'#39
      '                   else '#39'Prijava'#39
      '                   end'
      '              else '#39'Rezervacija'#39
      '         end as OPIS,'
      '  '#9'     RACUNI.RACUN_ID,'
      '         RACUNI.GOST_ID,'
      '         coalesce(GOST.NAZIV, RACUNI.NAZIV_GOST) as IME_GOSTA,'
      '  '#9'     PRIJAVA.REZERVACIJA_ID,'
      #9'       REZERVACIJA.POGODBA_ID,'
      '         TIP_GOST.NAZIV as NAZIV_TIPA,'
      '         RACUNI.ZNESEK_RACUNA,RACUNI.DOLG_RACUNA,'
      
        '         (coalesce(RACUNI.VR_PROC_POPUST_1,0)+coalesce(RACUNI.VR' +
        '_PROC_POPUST_2,0)+'
      
        '          coalesce(RACUNI.VR_PROC_POPUST_3,0)+coalesce(RACUNI.VR' +
        '_PROC_POPUST_4,0)+'
      
        '          coalesce(RACUNI.ZNESEK_POPUST_1,0)+coalesce(RACUNI.ZNE' +
        'SEK_POPUST_2,0)+'
      
        '          coalesce(RACUNI.ZNESEK_POPUST_3,0)+coalesce(RACUNI.ZNE' +
        'SEK_POPUST_4,0)) as Popust,'
      '         coalesce(S.NOCITVE,0) as NOCITVE,'
      '         coalesce(S.PROMET_H,0) as PROMET_H,'
      
        '         coalesce(S.PROMET_D,0) + coalesce(S.PROMET_G,0) as PROM' +
        'ET_D,'
      
        '         coalesce(S.PROMET_ZS,0) + coalesce(S.PROMET_Z,0) as PRO' +
        'MET_Z,'
      '         coalesce(S.PROMET_TT,0) as PROMET_TT,'
      
        '         coalesce(S.PROMET_H,0) - coalesce(S.POPUST_H,0) as NETO' +
        '_PROMET_H,'
      '         coalesce(PS.OSEB,0) as OSEB,'
      '         coalesce(PS.SOB,0) as SOB'
      '  from RACUNI'
      
        '         left outer join PRIJAVA on RACUNI.PRIJAVA_ID = PRIJAVA.' +
        'PRIJAVA_ID'
      '         left outer join GOST on RACUNI.GOST_ID = GOST.GOST_ID'
      '         left outer join ('
      
        '                select RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RA' +
        'CUN_ZAP,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 3 then RACUN_STORITVE.KOLICINA else 0 end) as Nocitve,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 3 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0' +
        ' end) as Promet_H,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 3 then RACUN_STORITVE.VREDNOST_POPUSTA else 0 end) as Popust_' +
        'H,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 5 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0' +
        ' end) as Promet_D,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 6 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT'
      
        '                                                              wh' +
        'en 11 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else ' +
        '0 end) as Promet_ZS,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 7 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT'
      
        '                                                              wh' +
        'en 12 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else ' +
        '0 end) as Promet_Z,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 8 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0' +
        ' end) as Promet_G,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 4 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0' +
        ' end) as Promet_TT'
      '                 from RACUN_STORITVE'
      '                 where RACUN_STORITVE.STATUS <> 3'
      
        '                 group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE' +
        '.RACUN_ZAP'
      
        '                 ) S on RACUNI.RACUN_ID = S.RACUN_ID and RACUNI.' +
        'RACUN_ZAP = S.RACUN_ZAP'
      '         left outer join ('
      '                 select RS.RACUN_ID,RS.RACUN_ZAP,'
      '                        count(distinct RS.PRIJAVA_ID) oseb,'
      '                        count(distinct PR.PROSTOR_ID) sob'
      '                 from RACUN_STORITVE RS'
      
        '                      left outer join PREMESTITEV PR on PR.PRIJA' +
        'VA_ID = RS.PRIJAVA_ID'
      
        '                                                    and PR.STATU' +
        'S = '#39'A'#39
      
        '                                                    and PR.VRSTA' +
        '_STORITVE = 3'
      '                 where RS.STATUS <> 3'
      '                   and RS.VRSTA_STORITVE = 3'
      
        '                 group by RS.RACUN_ID,RS.RACUN_ZAP) PS on RACUNI' +
        '.RACUN_ID = PS.RACUN_ID and RACUNI.RACUN_ZAP = PS.RACUN_ZAP'
      
        '         left outer join TIP_GOST on PRIJAVA.TIP_GOST_ID = TIP_G' +
        'OST.TIP_GOST_ID'
      
        '         left outer join REZERVACIJA on PRIJAVA.REZERVACIJA_ID =' +
        ' REZERVACIJA.REZERVACIJA_ID'
      '  where RACUNI.STATUS in (1,2)'
      '    and RACUNI.OBRAT_ID >= :OdObrat'
      '    and RACUNI.OBRAT_ID <= :DoObrat'
      '    and RACUNI.DATUM_RACUNA >= :Dat_od'
      '    and RACUNI.DATUM_RACUNA <= :Dat_do'
      ') Rac left outer join OSEBJE on Rac.OSEBA = OSEBJE.OSEBA_ID'
      'group by OSEBA, OSEBJE.NAZIV, OPIS, NAZIV_TIPA,'
      #9'   RACUN_ID,'
      '       GOST_ID,'
      '       IME_GOSTA,'
      #9'   REZERVACIJA_ID,'
      #9'   POGODBA_ID'
      '')
    Left = 484
    Top = 42
    ParamData = <
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Dat_do'
        DataType = ftDateTime
        ParamType = ptInput
      end>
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
      DisplayLabel = 'Podro'#269'je'
      FieldName = 'OPIS'
      Size = 11
    end
    object sqlPromGostRACUN_ID: TFloatField
      DisplayLabel = 'Ra'#269'un'
      FieldName = 'RACUN_ID'
      Visible = False
    end
    object sqlPromGostGOST_ID: TFloatField
      DisplayLabel = 'Gost'
      FieldName = 'GOST_ID'
      Visible = False
    end
    object sqlPromGostIME_GOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'IME_GOSTA'
      Visible = False
      Size = 50
    end
    object sqlPromGostREZERVACIJA_ID: TFloatField
      DisplayLabel = 'Rezervacija'
      FieldName = 'REZERVACIJA_ID'
      Visible = False
    end
    object sqlPromGostPOGODBA_ID: TFloatField
      DisplayLabel = 'Pogodba'
      FieldName = 'POGODBA_ID'
      Visible = False
    end
    object sqlPromGostNAZIV_TIPA: TStringField
      DisplayLabel = 'Tip gosta'
      DisplayWidth = 25
      FieldName = 'NAZIV_TIPA'
      Size = 30
    end
    object sqlPromGostNOCITVE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'No'#269'itve'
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
      FieldKind = fkCalculated
      FieldName = 'ProcPop'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPromGostPovpProm: TFloatField
      DisplayLabel = 'Povp. promet'
      DisplayWidth = 12
      FieldKind = fkCalculated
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
      DisplayLabel = 'Neto no'#269'itve'
      DisplayWidth = 12
      FieldKind = fkCalculated
      FieldName = 'NetoNocitve'
      Visible = False
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPromGostNETO_PROMET_H: TFloatField
      DisplayLabel = 'Neto no'#269'itve'
      FieldName = 'NETO_PROMET_H'
      Origin = 'NETO_PROMET_H'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPromGostCENA_NOCITEV: TFloatField
      DisplayLabel = 'Cena no'#269'itve'
      FieldName = 'CENA_NOCITEV'
      Origin = 'CENA_NOCITEV'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPromGostCENA_SOBO: TFloatField
      DisplayLabel = 'Cena sobe'
      FieldName = 'CENA_SOBO'
      Origin = 'CENA_SOBO'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object sql_osn_pog: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select OSEBJE.NAZIV NAZIV, OSEBA, OPIS,'
      '       0.0 as RACUN_ID,'
      '       0.0 as GOST_ID,'
      
        '       '#39'                                                  '#39' as I' +
        'ME_GOSTA,'
      '       0.0 as REZERVACIJA_ID,'
      '       0.0 as POGODBA_ID,'
      '       NAZIV_TIPA,'
      '       Sum(ZNESEK_RACUNA) as Znesek,'
      '       Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve,'
      '       Sum(PROMET_H) as Promet_H,'
      '       Sum(PROMET_D) as Promet_D,'
      '       Sum(PROMET_Z) as Promet_Z,'
      '       Sum(PROMET_TT) as Promet_TT,'
      '       Sum(NETO_PROMET_H) as Neto_Promet_H,'
      
        '       Round(case when Sum(NOCITVE)=0 then 0 else Sum(NETO_PROME' +
        'T_H) / Sum(NOCITVE) end, 2) as cena_nocitev,'
      
        '       Round(case when Sum(NOCITVE)=0 OR Sum(SOB)=0 then 0 else ' +
        'Sum(NETO_PROMET_H) / Sum(NOCITVE) * Sum(OSEB) / Sum(SOB) end, 2)' +
        ' as cena_sobo'
      'from'
      '('
      '  select case coalesce(POGODBA.OSEBA_ID,0)'
      '              when 0'
      '              then case coalesce(REZERVACIJA.NOSILEC_ID,0)'
      '                   when 0'
      '                   then case coalesce(PRIJAVA.NOSILEC_ID,0)'
      '                        when 0'
      '                        then RACUNI.NOSILEC_ID'
      '                        else PRIJAVA.NOSILEC_ID'
      '                   end'
      '                   else REZERVACIJA.NOSILEC_ID'
      '              end'
      '              else POGODBA.OSEBA_ID'
      '              end as OSEBA,'
      '         case coalesce(POGODBA.OSEBA_ID,0)'
      '              when 0'
      '              then case coalesce(REZERVACIJA.NOSILEC_ID,0)'
      '                 when 0'
      '                 then case coalesce(PRIJAVA.NOSILEC_ID,0)'
      '                      when 0'
      '                      then '#39'Odjava'#39
      '                      else '#39'Prijava'#39
      '                 end'
      '                 else '#39'Rezervacija'#39
      '              end'
      '              else '#39'Pogodba'#39
      '              end as OPIS,'
      '         TIP_GOST.NAZIV as NAZIV_TIPA,'
      '         RACUNI.ZNESEK_RACUNA,RACUNI.DOLG_RACUNA,'
      
        '         (coalesce(RACUNI.VR_PROC_POPUST_1,0)+coalesce(RACUNI.VR' +
        '_PROC_POPUST_2,0)+'
      
        '          coalesce(RACUNI.VR_PROC_POPUST_3,0)+coalesce(RACUNI.VR' +
        '_PROC_POPUST_4,0)+'
      
        '          coalesce(RACUNI.ZNESEK_POPUST_1,0)+coalesce(RACUNI.ZNE' +
        'SEK_POPUST_2,0)+'
      
        '          coalesce(RACUNI.ZNESEK_POPUST_3,0)+coalesce(RACUNI.ZNE' +
        'SEK_POPUST_4,0)) as Popust,'
      '         coalesce(S.NOCITVE,0) as NOCITVE,'
      '         coalesce(S.PROMET_H,0) as PROMET_H,'
      
        '         coalesce(S.PROMET_D,0) + coalesce(S.PROMET_G,0) as PROM' +
        'ET_D,'
      
        '         coalesce(S.PROMET_ZS,0) + coalesce(S.PROMET_Z,0) as PRO' +
        'MET_Z,'
      '         coalesce(S.PROMET_TT,0) as PROMET_TT,'
      
        '         coalesce(S.PROMET_H,0) - coalesce(S.POPUST_H,0) as NETO' +
        '_PROMET_H,'
      '         coalesce(PS.OSEB,0) as OSEB,'
      '         coalesce(PS.SOB,0) as SOB'
      '  from RACUNI'
      
        '         left outer join PRIJAVA on RACUNI.PRIJAVA_ID = PRIJAVA.' +
        'PRIJAVA_ID'
      '         left outer join ('
      
        '                select RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RA' +
        'CUN_ZAP,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 3 then RACUN_STORITVE.KOLICINA else 0 end) as Nocitve,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 3 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0' +
        ' end) as Promet_H,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 3 then RACUN_STORITVE.VREDNOST_POPUSTA else 0 end) as Popust_' +
        'H,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 5 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0' +
        ' end) as Promet_D,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 6 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT'
      
        '                                                              wh' +
        'en 11 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else ' +
        '0 end) as Promet_ZS,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 7 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT'
      
        '                                                              wh' +
        'en 12 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else ' +
        '0 end) as Promet_Z,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 8 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0' +
        ' end) as Promet_G,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 4 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0' +
        ' end) as Promet_TT'
      '                 from RACUN_STORITVE'
      '                 where RACUN_STORITVE.STATUS <> 3'
      
        '                 group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE' +
        '.RACUN_ZAP'
      
        '                 ) S on RACUNI.RACUN_ID = S.RACUN_ID and RACUNI.' +
        'RACUN_ZAP = S.RACUN_ZAP'
      '         left outer join ('
      '                 select RS.RACUN_ID,RS.RACUN_ZAP,'
      '                        count(distinct RS.PRIJAVA_ID) oseb,'
      '                        count(distinct PR.PROSTOR_ID) sob'
      '                 from RACUN_STORITVE RS'
      
        '                      left outer join PREMESTITEV PR on PR.PRIJA' +
        'VA_ID = RS.PRIJAVA_ID'
      
        '                                                    and PR.STATU' +
        'S = '#39'A'#39
      
        '                                                    and PR.VRSTA' +
        '_STORITVE = 3'
      '                 where RS.STATUS <> 3'
      '                   and RS.VRSTA_STORITVE = 3'
      
        '                 group by RS.RACUN_ID,RS.RACUN_ZAP) PS on RACUNI' +
        '.RACUN_ID = PS.RACUN_ID and RACUNI.RACUN_ZAP = PS.RACUN_ZAP'
      
        '         left outer join TIP_GOST on PRIJAVA.TIP_GOST_ID = TIP_G' +
        'OST.TIP_GOST_ID'
      
        '         left outer join REZERVACIJA on PRIJAVA.REZERVACIJA_ID =' +
        ' REZERVACIJA.REZERVACIJA_ID'
      
        '         left outer join POGODBA on REZERVACIJA.POGODBA_ID = POG' +
        'ODBA.POGODBA_ID'
      '  where RACUNI.STATUS in (1,2)'
      '    and RACUNI.OBRAT_ID >= :OdObrat'
      '    and RACUNI.OBRAT_ID <= :DoObrat'
      '    and RACUNI.DATUM_RACUNA >= :Dat_od'
      '    and RACUNI.DATUM_RACUNA <= :Dat_do'
      ') Rac left outer join OSEBJE on Rac.OSEBA = OSEBJE.OSEBA_ID'
      'group by OSEBA, OSEBJE.NAZIV, OPIS, NAZIV_TIPA'
      '')
    Left = 640
    Top = 36
    ParamData = <
      item
        Name = 'OdObrat'
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        ParamType = ptInput
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Dat_do'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
  object sql_osn_ms: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select OSEBJE.NAZIV NAZIV, OSEBA, OPIS,'
      '       0.0 as RACUN_ID,'
      '       0.0 as GOST_ID,'
      
        '       '#39'                                                  '#39' as I' +
        'ME_GOSTA,'
      '       0.0 as REZERVACIJA_ID,'
      '       0.0 as POGODBA_ID,'
      '       NAZIV_TIPA,'
      '       Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H,'
      
        '       Sum(PROMET_D) as Promet_D,Sum(PROMET_Z) as Promet_Z,Sum(P' +
        'ROMET_TT) as Promet_TT,'
      '       Sum(NETO_PROMET_H) as Neto_Promet_H,'
      '       0.0  as cena_nocitev,'
      '       0.0  as cena_sobo'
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
      #9'       isnull(S.PROMET_H,0) as PROMET_H,'
      
        '       '#9' isnull(S.PROMET_D,0) + isnull(S.PROMET_G,0) as PROMET_D' +
        ','
      
        '       '#9' isnull(S.PROMET_ZS,0) + isnull(S.PROMET_Z,0) as PROMET_' +
        'Z,'
      '       '#9' isnull(S.PROMET_TT,0) as PROMET_TT,'
      
        '         isnull(S.PROMET_H,0) - isnull(S.POPUST_H,0) as NETO_PRO' +
        'MET_H'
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
      
        '                 sum(case RACUN_STORITVE.VRSTA_STORITVE when 3 t' +
        'hen RACUN_STORITVE.VREDNOST_POPUSTA else 0 end) as Popust_H,'
      
        '                 sum(case RACUN_STORITVE.VRSTA_STORITVE when 5 t' +
        'hen RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) ' +
        'as Promet_D,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 6 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT'
      
        '                                                                ' +
        '        when 11 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA' +
        '_SIT else 0 end) as Promet_ZS,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 7 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT'
      
        '                                                                ' +
        '        when 12 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA' +
        '_SIT else 0 end) as Promet_Z,'
      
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
    Left = 718
    Top = 34
    ParamData = <
      item
        Name = 'OdObrat'
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        ParamType = ptInput
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Dat_do'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
  object sql_osn_rez: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select OSEBJE.NAZIV NAZIV, OSEBA,'
      '       OPIS,'
      '       0.0 as RACUN_ID,'
      '       0.0 as GOST_ID,'
      
        '       '#39'                                                  '#39' as I' +
        'ME_GOSTA,'
      '       0.0 as REZERVACIJA_ID,'
      '       0.0 as POGODBA_ID,'
      '       NAZIV_TIPA,'
      '       Sum(ZNESEK_RACUNA) as Znesek,'
      '       Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve,'
      '       Sum(PROMET_H) as Promet_H,'
      '       Sum(PROMET_D) as Promet_D,'
      '       Sum(PROMET_Z) as Promet_Z,'
      '       Sum(PROMET_TT) as Promet_TT,'
      '       Sum(NETO_PROMET_H) as Neto_Promet_H,'
      
        '       Round(case when Sum(NOCITVE)=0 then 0 else Sum(NETO_PROME' +
        'T_H) / Sum(NOCITVE) end, 2) as cena_nocitev,'
      
        '       Round(case when Sum(NOCITVE)=0 OR Sum(SOB)=0 then 0 else ' +
        'Sum(NETO_PROMET_H) / Sum(NOCITVE) * Sum(OSEB) / Sum(SOB) end, 2)' +
        ' as cena_sobo'
      'from'
      '('
      '  select case coalesce(REZERVACIJA.NOSILEC_ID,0)'
      '              when 0'
      '              then case coalesce(PRIJAVA.NOSILEC_ID,0)'
      '                   when 0'
      '                   then RACUNI.NOSILEC_ID'
      '                   else PRIJAVA.NOSILEC_ID'
      '                   end'
      '              else REZERVACIJA.NOSILEC_ID'
      '         end as OSEBA,'
      '         case coalesce(REZERVACIJA.NOSILEC_ID,0)'
      '              when 0'
      '              then case coalesce(PRIJAVA.NOSILEC_ID,0)'
      '                   when 0'
      '                   then '#39'Odjava'#39
      '                   else '#39'Prijava'#39
      '                   end'
      '              else '#39'Rezervacija'#39
      '         end as OPIS,'
      '         TIP_GOST.NAZIV as NAZIV_TIPA,'
      '         RACUNI.ZNESEK_RACUNA,RACUNI.DOLG_RACUNA,'
      
        '         (coalesce(RACUNI.VR_PROC_POPUST_1,0)+coalesce(RACUNI.VR' +
        '_PROC_POPUST_2,0)+'
      
        '          coalesce(RACUNI.VR_PROC_POPUST_3,0)+coalesce(RACUNI.VR' +
        '_PROC_POPUST_4,0)+'
      
        '          coalesce(RACUNI.ZNESEK_POPUST_1,0)+coalesce(RACUNI.ZNE' +
        'SEK_POPUST_2,0)+'
      
        '          coalesce(RACUNI.ZNESEK_POPUST_3,0)+coalesce(RACUNI.ZNE' +
        'SEK_POPUST_4,0)) as Popust,'
      '         coalesce(S.NOCITVE,0) as NOCITVE,'
      '         coalesce(S.PROMET_H,0) as PROMET_H,'
      
        '         coalesce(S.PROMET_D,0) + coalesce(S.PROMET_G,0) as PROM' +
        'ET_D,'
      
        '         coalesce(S.PROMET_ZS,0) + coalesce(S.PROMET_Z,0) as PRO' +
        'MET_Z,'
      '         coalesce(S.PROMET_TT,0) as PROMET_TT,'
      
        '         coalesce(S.PROMET_H,0) - coalesce(S.POPUST_H,0) as NETO' +
        '_PROMET_H,'
      '         coalesce(PS.OSEB,0) as OSEB,'
      '         coalesce(PS.SOB,0) as SOB'
      '  from RACUNI'
      
        '         left outer join PRIJAVA on RACUNI.PRIJAVA_ID = PRIJAVA.' +
        'PRIJAVA_ID'
      '         left outer join ('
      
        '                select RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RA' +
        'CUN_ZAP,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 3 then RACUN_STORITVE.KOLICINA else 0 end) as Nocitve,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 3 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0' +
        ' end) as Promet_H,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 3 then RACUN_STORITVE.VREDNOST_POPUSTA else 0 end) as Popust_' +
        'H,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 5 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0' +
        ' end) as Promet_D,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 6 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT'
      
        '                                                              wh' +
        'en 11 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else ' +
        '0 end) as Promet_ZS,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 7 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT'
      
        '                                                              wh' +
        'en 12 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else ' +
        '0 end) as Promet_Z,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 8 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0' +
        ' end) as Promet_G,'
      
        '                       sum(case RACUN_STORITVE.VRSTA_STORITVE wh' +
        'en 4 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0' +
        ' end) as Promet_TT'
      '                 from RACUN_STORITVE'
      '                 where RACUN_STORITVE.STATUS <> 3'
      
        '                 group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE' +
        '.RACUN_ZAP'
      
        '                 ) S on RACUNI.RACUN_ID = S.RACUN_ID and RACUNI.' +
        'RACUN_ZAP = S.RACUN_ZAP'
      '         left outer join ('
      '                 select RS.RACUN_ID,RS.RACUN_ZAP,'
      '                        count(distinct RS.PRIJAVA_ID) oseb,'
      '                        count(distinct PR.PROSTOR_ID) sob'
      '                 from RACUN_STORITVE RS'
      
        '                      left outer join PREMESTITEV PR on PR.PRIJA' +
        'VA_ID = RS.PRIJAVA_ID'
      
        '                                                    and PR.STATU' +
        'S = '#39'A'#39
      
        '                                                    and PR.VRSTA' +
        '_STORITVE = 3'
      '                 where RS.STATUS <> 3'
      '                   and RS.VRSTA_STORITVE = 3'
      
        '                 group by RS.RACUN_ID,RS.RACUN_ZAP) PS on RACUNI' +
        '.RACUN_ID = PS.RACUN_ID and RACUNI.RACUN_ZAP = PS.RACUN_ZAP'
      
        '         left outer join TIP_GOST on PRIJAVA.TIP_GOST_ID = TIP_G' +
        'OST.TIP_GOST_ID'
      
        '         left outer join REZERVACIJA on PRIJAVA.REZERVACIJA_ID =' +
        ' REZERVACIJA.REZERVACIJA_ID'
      '  where RACUNI.STATUS in (1,2)'
      '    and RACUNI.OBRAT_ID >= :OdObrat'
      '    and RACUNI.OBRAT_ID <= :DoObrat'
      '    and RACUNI.DATUM_RACUNA >= :Dat_od'
      '    and RACUNI.DATUM_RACUNA <= :Dat_do'
      ') Rac left outer join OSEBJE on Rac.OSEBA = OSEBJE.OSEBA_ID'
      'group by OSEBA, OSEBJE.NAZIV, OPIS, NAZIV_TIPA'
      '')
    Left = 880
    Top = 38
    ParamData = <
      item
        Name = 'OdObrat'
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        ParamType = ptInput
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Dat_do'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
  object sql_osn_ms_pog: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select OSEBJE.NAZIV NAZIV, OSEBA, OPIS,'
      '       0.0 as RACUN_ID,'
      '       0.0 as GOST_ID,'
      
        '       '#39'                                                  '#39' as I' +
        'ME_GOSTA,'
      '       0.0 as REZERVACIJA_ID,'
      '       0.0 as POGODBA_ID,'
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
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT'
      
        '                                                                ' +
        '        when 11 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA' +
        '_SIT else 0 end) as Promet_ZS,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 7 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT'
      
        '                                                                ' +
        '        when 12 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA' +
        '_SIT else 0 end) as Promet_Z,'
      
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
    Left = 940
    Top = 34
    ParamData = <
      item
        Name = 'OdObrat'
      end
      item
        Name = 'DoObrat'
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
      end
      item
        Name = 'Dat_do'
        DataType = ftDateTime
      end>
  end
  object sql_osn_ms_analit: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select OSEBJE.NAZIV NAZIV, OSEBA, OPIS,'
      #9'   RACUN_ID,'
      '       GOST_ID,'
      '       IME_GOSTA,'
      #9'   REZERVACIJA_ID,'
      #9'   POGODBA_ID,'#9
      '       NAZIV_TIPA,'
      '       Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H,'
      
        '       Sum(PROMET_D) as Promet_D,Sum(PROMET_Z) as Promet_Z,Sum(P' +
        'ROMET_TT) as Promet_TT,'
      '       Sum(NETO_PROMET_H) as Neto_Promet_H,'
      '       0.0  as cena_nocitev,'
      '       0.0  as cena_sobo'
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
      #9'     RACUNI.RACUN_ID,'
      '         RACUNI.GOST_ID,'
      '         IsNull(GOST.NAZIV, RACUNI.NAZIV_GOST) as IME_GOSTA,'
      #9'     PRIJAVA.REZERVACIJA_ID,'
      #9'     REZERVACIJA.POGODBA_ID,'#9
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
      '       '#9' isnull(S.PROMET_TT,0) as PROMET_TT,'
      
        '         isnull(S.PROMET_H,0) - isnull(S.POPUST_H,0) as NETO_PRO' +
        'MET_H'
      '  from RACUNI'
      '         left outer join PRIJAVA'
      '              on RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '         left outer join GOST'
      '              on RACUNI.GOST_ID = GOST.GOST_ID'
      '         left outer join ('
      #9'  '#9#9'  select RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP,'
      
        '          '#9#9' '#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 3 the' +
        'n RACUN_STORITVE.KOLICINA else 0 end) as Nocitve,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 3 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) as ' +
        'Promet_H,'
      
        '                 sum(case RACUN_STORITVE.VRSTA_STORITVE when 3 t' +
        'hen RACUN_STORITVE.VREDNOST_POPUSTA else 0 end) as Popust_H,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 5 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) as ' +
        'Promet_D,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 6 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT'
      
        '                                                                ' +
        '        when 11 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA' +
        '_SIT else 0 end) as Promet_ZS,'
      
        '          '#9#9#9' sum(case RACUN_STORITVE.VRSTA_STORITVE when 7 then' +
        ' RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT'
      
        '                                                                ' +
        '        when 12 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA' +
        '_SIT else 0 end) as Promet_Z,'
      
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
      '        and RACUNI.DATUM_RACUNA >= :Dat_od'
      '        and RACUNI.DATUM_RACUNA <= :Dat_do'
      ') Rac,OSEBJE'
      'where  Rac.OSEBA = OSEBJE.OSEBA_ID'
      'group by OSEBA, OSEBJE.NAZIV, OPIS,'
      
        '         RACUN_ID,GOST_ID,IME_GOSTA,REZERVACIJA_ID,POGODBA_ID,NA' +
        'ZIV_TIPA'
      '')
    Left = 796
    Top = 34
    ParamData = <
      item
        Name = 'OdObrat'
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        ParamType = ptInput
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Dat_do'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
  object sql_osn_rez_analit: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select OSEBJE.NAZIV NAZIV, OSEBA,'
      '       OPIS,'
      '       RACUN_ID,'
      '       GOST_ID,'
      '       IME_GOSTA,'
      '       REZERVACIJA_ID,'
      '       POGODBA_ID,'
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
      #9'   RACUNI.RACUN_ID,'
      '       RACUNI.GOST_ID,'
      '       nvl(GOST.NAZIV, RACUNI.NAZIV_GOST) as IME_GOSTA,'
      #9'   PRIJAVA.REZERVACIJA_ID,'
      #9'   REZERVACIJA.POGODBA_ID,'#9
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
      'from RACUNI, PRIJAVA, TIP_GOST, REZERVACIJA, GOST,'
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
      '  and RACUNI.GOST_ID = GOST.GOST_ID(+) '
      '  and RACUNI.RACUN_ID = S.RACUN_ID(+)'
      '  and RACUNI.RACUN_ZAP = S.RACUN_ZAP(+)'
      '  and RACUNI.STATUS in (1,2)'
      '  and RACUNI.OBRAT_ID >= :OdObrat'
      '  and RACUNI.OBRAT_ID <= :DoObrat'
      '  and RACUNI.DATUM_RACUNA >= :Dat_od'
      '  and RACUNI.DATUM_RACUNA <= :Dat_do'
      ') Rac,OSEBJE'
      'where  Rac.OSEBA = OSEBJE.OSEBA_ID(+)'
      'group by OSEBA, OSEBJE.NAZIV, OPIS, NAZIV_TIPA,'
      #9'   RACUN_ID,'
      '       GOST_ID,'
      '       IME_GOSTA,'
      #9'   REZERVACIJA_ID,'
      #9'   POGODBA_ID'
      '')
    Left = 1010
    Top = 40
    ParamData = <
      item
        Name = 'OdObrat'
      end
      item
        Name = 'DoObrat'
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
      end
      item
        Name = 'Dat_do'
        DataType = ftDateTime
      end>
  end
end
