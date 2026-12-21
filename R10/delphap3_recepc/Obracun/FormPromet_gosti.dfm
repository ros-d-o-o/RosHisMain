object frmPrometGosti: TfrmPrometGosti
  Left = 0
  Top = 22
  Caption = 'Promet gosta'
  ClientHeight = 528
  ClientWidth = 904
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
    Top = 509
    Width = 904
    Height = 19
    Panels = <>
    ExplicitTop = 508
    ExplicitWidth = 900
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 472
    Width = 904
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
      904
      37)
    object btnCancel: TBitBtn
      Left = 820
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
      Left = 171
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
      Left = 90
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 9
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 3
      OnClick = BitBtn2Click
    end
  end
  object grdPromet: TDBGrid
    Left = 0
    Top = 253
    Width = 904
    Height = 189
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
        FieldName = 'NAZIV_GOSTA'
        Width = 230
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
        FieldName = 'NAZIV_PARTNER'
        Width = 192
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
        FieldName = 'PROMET_TT'
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'N_PROM_H'
        Width = 75
        Visible = True
      end>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 904
    Height = 253
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 17
      Top = 39
      Width = 65
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Obrat:'
    end
    object Label4: TLabel
      Left = 9
      Top = 65
      Width = 73
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 223
      Top = 66
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label3: TLabel
      Left = 9
      Top = 91
      Width = 73
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Izbira gosta:'
    end
    object Label8: TLabel
      Left = 408
      Top = 91
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
    end
    object Label9: TLabel
      Left = 5
      Top = 196
      Width = 77
      Height = 18
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Oblika izpisa:'
    end
    object Label10: TLabel
      Left = 17
      Top = 142
      Width = 65
      Height = 18
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Skupina:'
    end
    object Label11: TLabel
      Left = 408
      Top = 142
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
    end
    object Label6: TLabel
      Left = 17
      Top = 118
      Width = 65
      Height = 18
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Pogodba:'
    end
    object Label12: TLabel
      Left = 408
      Top = 118
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
    end
    object Label13: TLabel
      Left = 17
      Top = 169
      Width = 65
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Pla'#269'nik:'
    end
    object Label15: TLabel
      Left = 408
      Top = 169
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
    end
    object Label16: TLabel
      Left = 17
      Top = 225
      Width = 65
      Height = 22
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Promet:'
    end
    object rgPromRacuni: TRadioGroup
      Left = 88
      Top = 220
      Width = 401
      Height = 28
      Columns = 3
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 1
      Items.Strings = (
        'VSI RA'#268'UNI'
        'SAMO RA'#268'UNI'
        'DOBAVNICE')
      TabOrder = 13
    end
    object EditObrat: TEdit
      Left = 88
      Top = 36
      Width = 228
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
      Left = 88
      Top = 62
      Width = 105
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
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 296
      Top = 62
      Width = 106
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
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object edOdKred: TEdit
      Left = 88
      Top = 88
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 4
      Text = 'edOdKred'
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 139
      Top = 88
      Width = 263
      Height = 24
      Enabled = False
      TabOrder = 5
      Text = 'NazivOdKred'
    end
    object rgOblika: TRadioGroup
      Left = 88
      Top = 191
      Width = 401
      Height = 28
      Columns = 4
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
        'PO OBISKIH'
        'PO RA'#268'UNIH')
      TabOrder = 11
    end
    object cbVsiObrati: TCheckBox
      Left = 323
      Top = 39
      Width = 79
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 1
      OnClick = cbVsiObratiClick
    end
    object edDoKred: TEdit
      Left = 88
      Top = 140
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 7
      Text = 'edDoKred'
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 139
      Top = 140
      Width = 263
      Height = 24
      Enabled = False
      TabOrder = 8
      Text = 'NazivDoKred'
    end
    object edPog: TEdit
      Left = 88
      Top = 114
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 6
      Text = 'edPog'
      OnKeyDown = edPogKeyDown
    end
    object edPlac: TEdit
      Left = 88
      Top = 166
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 9
      Text = 'edDoKred'
      OnKeyDown = edPlacKeyDown
    end
    object NazivPlac: TEdit
      Left = 139
      Top = 166
      Width = 263
      Height = 24
      Enabled = False
      TabOrder = 10
      Text = 'NazivDoKred'
    end
    object cbPromRacuni: TCheckBox
      Left = 503
      Top = 200
      Width = 178
      Height = 17
      Caption = 'Promet samo iz ra'#269'unov'
      Checked = True
      State = cbChecked
      TabOrder = 12
      Visible = False
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 902
      Height = 32
      Align = alTop
      Caption = 'Kumulativni promet po gostih'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 14
      ExplicitWidth = 898
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 442
    Width = 904
    Height = 30
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 435
    ExplicitWidth = 900
    object Label7: TLabel
      Left = 518
      Top = 8
      Width = 48
      Height = 16
      Caption = 'SKUPAJ:'
    end
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 290
      Height = 30
      TabOrder = 1
      object Label14: TLabel
        Left = 9
        Top = 8
        Width = 133
        Height = 16
        Caption = 'Iskanje gosta po imenu'
      end
      object edtSearch: TEdit
        Left = 148
        Top = 3
        Width = 133
        Height = 24
        CharCase = ecUpperCase
        Enabled = False
        TabOrder = 0
        Text = 'EDTSEARCH'
      end
    end
    object SkupniNoci: TEdit
      Left = 572
      Top = 3
      Width = 57
      Height = 24
      Enabled = False
      TabOrder = 0
      Text = '0'
    end
    object SkupniZnesek: TMaskEdit
      Left = 632
      Top = 3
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
      'select PRIJAVA_ID,'
      '       0.0 RACUN_ID, SysDate as DATUM_RACUNA,'
      '       0.0 HOTEL_PROST, 0.0 OBRAT_ID, LPAD('#39' '#39',30) OBRAT,'
      '       0.0 REZ_ID, 0.0 DOL_ID, SysDate PRIHOD, SysDate ODHOD,'
      '       LPAD('#39' '#39',80) NAZIV_PLACNIK,'
      '       0.0 PROSTOR_ID, 0.0 GOSTOV, 0.0 SOB,'
      '       GOST_ID,'
      '       NAZIV_GOSTA, DRZAVA,'
      '       NAZIV_TIPA, NAZIV_PARTNER,'
      '       Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H,'
      '       Sum(PROMET_D) as Promet_D,Sum(PROMET_Z) as Promet_Z,'
      '       Sum(PROMET_TT) as Promet_TT,sum(N_Prom_H) as N_Prom_H'
      'from ('
      'select RACUNI.PRIJAVA_ID,RACUNI.GOST_ID,'
      
        '       Decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) as ' +
        'NAZIV_GOSTA,'
      '       DRZAVA.OZNAKA as DRZAVA,'
      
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
      'from RACUNI, GOST, DRZAVA, PRIJAVA, TIP_GOST, PARTNER,'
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
      'where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)'
      '  and RACUNI.GOST_ID = GOST.GOST_ID(+)'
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
      
        'group by GOST_ID,NAZIV_GOSTA,DRZAVA,NAZIV_TIPA,NAZIV_PARTNER,PRI' +
        'JAVA_ID'
      'order by NAZIV_GOSTA,NAZIV_TIPA,NAZIV_PARTNER')
    Left = 478
    Top = 42
    ParamData = <
      item
        Name = 'Skup'
        DataType = ftInteger
        ParamType = ptInput
      end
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
    object sqlPromGostNAZIV_GOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 35
      FieldName = 'NAZIV_GOSTA'
      Size = 50
    end
    object sqlPromGostDRZAVA: TStringField
      DisplayLabel = 'Dr'#382'.'
      FieldName = 'DRZAVA'
      Size = 5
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
      DisplayLabel = 'Pla'#269'nik'
      DisplayWidth = 25
      FieldName = 'NAZIV_PLACNIK'
      Size = 80
    end
    object sqlPromGostHotel: TStringField
      DisplayLabel = 'Obrat'
      FieldKind = fkCalculated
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
      FieldKind = fkCalculated
      FieldName = 'Soba'
      Calculated = True
    end
    object sqlPromGostDatumOd: TDateField
      DisplayLabel = 'Prihod'
      FieldKind = fkCalculated
      FieldName = 'DatumOd'
      Calculated = True
    end
    object sqlPromGostDatumDo: TDateField
      DisplayLabel = 'Odhod'
      FieldKind = fkCalculated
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
    object sqlPromGostPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Visible = False
    end
    object sqlPromGostN_PROM_H: TFloatField
      DisplayLabel = 'Neto no'#269'itve'
      FieldName = 'N_PROM_H'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPromGostRACUN_ID: TFloatField
      DisplayLabel = 'Ra'#269'un'
      FieldName = 'RACUN_ID'
    end
    object sqlPromGostDATUM_RACUNA: TDateTimeField
      DisplayLabel = 'Datum ra'#269'una'
      FieldName = 'DATUM_RACUNA'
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
      '       0.0 RACUN_ID, SysDate as DATUM_RACUNA,'
      '       0.0 HOTEL_PROST, 0.0 OBRAT_ID, LPAD('#39' '#39',30) OBRAT,'
      '       0.0 REZ_ID, 0.0 DOL_ID, SysDate PRIHOD, SysDate ODHOD,'
      '       LPAD('#39' '#39',80) NAZIV_PLACNIK,'
      '       0.0 PROSTOR_ID, 0.0 GOSTOV, 0.0 SOB,'
      '       GOST_ID,'
      '       NAZIV_GOSTA, DRZAVA,'
      '       NAZIV_TIPA, NAZIV_PARTNER,'
      '       Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H,'
      '       Sum(PROMET_D) as Promet_D,Sum(PROMET_Z) as Promet_Z,'
      '       Sum(PROMET_TT) as Promet_TT,sum(N_Prom_H) as N_Prom_H'
      'from ('
      'select RACUNI.PRIJAVA_ID,RACUNI.GOST_ID,'
      
        '       Decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) as ' +
        'NAZIV_GOSTA,'
      '       DRZAVA.OZNAKA as DRZAVA,'
      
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
      
        'from RACUNI, GOST, DRZAVA, PRIJAVA, REZERVACIJA, TIP_GOST, PARTN' +
        'ER,'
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
      'where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)'
      '  and RACUNI.GOST_ID = GOST.GOST_ID(+)'
      '  and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+)'
      '  and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+)'
      '  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      '  and RACUNI.SKUPINA_ID = PARTNER.PARTNER_ID(+)'
      '  and RACUNI.RACUN_ID = S.RACUN_ID(+)'
      '  and RACUNI.RACUN_ZAP = S.RACUN_ZAP(+)'
      '  and RACUNI.STATUS in (1,2)'
      '  --Pogoj_POG_SKUP'
      '  --Pogoj_SAMO_RACUNI'
      '  and RACUNI.OBRAT_ID >= :OdObrat'
      '  and RACUNI.OBRAT_ID <= :DoObrat'
      '  and RACUNI.DATUM_RACUNA >= :Dat_od'
      '  and RACUNI.DATUM_RACUNA <= :Dat_do'
      ') Rac')
    Left = 640
    Top = 38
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
  object sql_osnMS: TFDQuery
    OnCalcFields = sqlPromGostCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      '       0.0 RACUN_ID, GETDATE() as DATUM_RACUNA,'
      '       0.0 HOTEL_PROST, 0.0 OBRAT_ID, REPLICATE('#39' '#39', 30) OBRAT,'
      
        '       0.0 REZ_ID, 0.0 DOL_ID, GETDATE() PRIHOD, GETDATE() ODHOD' +
        ','
      '       REPLICATE('#39' '#39', 80) NAZIV_PLACNIK,'
      '       0.0 PROSTOR_ID, 0.0 GOSTOV, 0.0 SOB,'
      '       GOST_ID,'
      '       NAZIV_GOSTA, DRZAVA,'
      '       NAZIV_TIPA, NAZIV_PARTNER,'
      '       Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H,'
      '       Sum(PROMET_D) as Promet_D,Sum(PROMET_Z) as Promet_Z,'
      '       Sum(PROMET_TT) as Promet_TT,sum(N_Prom_H) as N_Prom_H'
      'from ('
      'select RACUNI.PRIJAVA_ID,RACUNI.GOST_ID,'
      
        '       CASE RACUNI.GOST_ID WHEN 0  THEN RACUNI.NAZIV_GOST  ELSE ' +
        'GOST.NAZIV END  as NAZIV_GOSTA,'
      '       DRZAVA.OZNAKA as DRZAVA,'
      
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
      
        '            LEFT OUTER JOIN DRZAVA ON GOST.DRZAVA_ID = DRZAVA.DR' +
        'ZAVA_ID'
      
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
      
        '                sum(case RACUN_STORITVE.VRSTA_STORITVE when 6 th' +
        'en RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT'
      
        '                                                       when 11 t' +
        'hen RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) ' +
        'as Promet_ZS,'
      
        '                sum(case RACUN_STORITVE.VRSTA_STORITVE when 7 th' +
        'en RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT'
      
        '                                                       when 12 t' +
        'hen RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) ' +
        'as Promet_Z,'
      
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
    Left = 698
    Top = 38
    ParamData = <
      item
        Name = 'Skup'
        ParamType = ptInput
      end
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
  object sql_HIT: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select RACUNI.PRIJAVA_ID, RACUNI.RACUN_ID, Max(trunc(DATUM_RACUN' +
        'A)) as DATUM_RACUNA,'
      
        '       RACUNI.HOTEL_PROST, RACUNI.OBRAT_ID, STR_MESTO.NAZIV OBRA' +
        'T,'
      
        '       PRIJAVA.REZERVACIJA_ID REZ_ID, PRIJAVA.POSTAVKA_ID DOL_ID' +
        ','
      '       trunc(PRIJAVA.DAT_PRI) PRIHOD, PRIJAVA.DAT_ODH ODHOD,'
      '       nvl(GOST.GOST_ID,0) as GOST_ID,'
      
        '       Decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) as ' +
        'NAZIV_GOSTA,'
      '       DRZAVA.OZNAKA as DRZAVA,'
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
      
        'from RACUNI, GOST, DRZAVA, PRIJAVA, REZERVACIJA, PREMESTITEV, TI' +
        'P_GOST, PARTNER SKUPINA, PARTNER PLACNIK, STR_MESTO,'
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
      '  and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID(+)'
      '  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      '  and PREMESTITEV.VRSTA_STORITVE(+)=3'
      '  and PREMESTITEV.STATUS(+)='#39'A'#39
      '  and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+)'
      '  and PRIJAVE.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID(+)'
      '  and PRIJAVE.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+)'
      '  and RACUNI.RACUN_ID = PRIJAVE.RACUN_ID(+)'
      '  and RACUNI.SKUPINA_ID = SKUPINA.PARTNER_ID(+)'
      '  and RACUNI.PARTNER_ID = PLACNIK.PARTNER_ID(+)'
      '  and RACUNI.RACUN_ID = G.RACUN_ID(+)'
      '  and RACUNI.RACUN_ID = S.RACUN_ID(+)'
      '  and RACUNI.RACUN_ZAP = S.RACUN_ZAP(+)'
      '  and RACUNI.STATUS in (1,2)'
      '  --Pogoj_POG_SKUP'
      '  --Pogoj_SAMO_RACUNI'
      '  and RACUNI.OBRAT_ID >= :OdObrat'
      '  and RACUNI.OBRAT_ID <= :DoObrat'
      '  and RACUNI.DATUM_RACUNA >= :Dat_od'
      '  and RACUNI.DATUM_RACUNA <= :Dat_do'
      
        'group by RACUNI.PRIJAVA_ID, RACUNI.RACUN_ID, --trunc(DATUM_RACUN' +
        'A),'
      '       RACUNI.HOTEL_PROST, RACUNI.OBRAT_ID, STR_MESTO.NAZIV,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       trunc(PRIJAVA.DAT_PRI), PRIJAVA.DAT_ODH,'
      '       PREMESTITEV.PROSTOR_ID,'
      '       nvl(GOST.GOST_ID,0),'
      '       Decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV),'
      '       DRZAVA.OZNAKA,'
      '       TIP_GOST.NAZIV,'
      '       SKUPINA.NAZIV,'
      '       PLACNIK.NAZIV,'
      
        '       decode(PRIJAVE.PRIJAVA_ID,RACUNI.PRIJAVA_ID, G.GOSTOV, 0)' +
        ','
      '       decode(PRIJAVE.PRIJAVA_ID,RACUNI.PRIJAVA_ID, G.SOB, 0)')
    Left = 640
    Top = 94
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
    Left = 702
    Top = 98
    ParamData = <
      item
        Name = 'Skup'
        ParamType = ptInput
      end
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
      '       R.NAZIV_PLACNIK,'
      '       GOST.DAT_ROJSTVA, PRIJAVA.PRIJAVA_ID,'
      '       STOR.NOCITVE,'
      '       STOR.PROMET_H,'
      '       R.POPUST'
      'from PRIJAVA,PREMESTITEV,GOST,DRZAVA,STATUS_GOSTA,'
      '     ('
      '      select PRIJAVA_ID,'
      '            RACUN_ID_PLACILO,'
      '            sum(decode(VRSTA_STORITVE,3,KOLICINA,0)) as Nocitve,'
      
        '            sum(case when VRSTA_STORITVE=3 OR (VRSTA_STORITVE=5 ' +
        'AND IZPIS_DANE=1) then KOLICINA*CENA_SIT else 0 end) as Promet_H' +
        ','
      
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
        ' 100 / (100+9.5) ),0)) as N_Prom_H'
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
        'LACILO, PREMESTITEV.IZPIS_DANE'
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
      '     ) STOR,'
      '     (select R.NAZIV_PLACNIK, RS.POP/P.GOSTOV POPUST'
      '      from'
      '        (select min(PARTNER.NAZIV) as NAZIV_PLACNIK,'
      
        '                sum(nvl(RACUNI.VR_PROC_POPUST_1,0)+nvl(RACUNI.ZN' +
        'ESEK_POPUST_1,0)+'
      
        '                    nvl(RACUNI.VR_PROC_POPUST_2,0)+nvl(RACUNI.ZN' +
        'ESEK_POPUST_2,0)+'
      
        '                    nvl(RACUNI.VR_PROC_POPUST_3,0)+nvl(RACUNI.ZN' +
        'ESEK_POPUST_3,0)+'
      
        '                    nvl(RACUNI.VR_PROC_POPUST_4,0)+nvl(RACUNI.ZN' +
        'ESEK_POPUST_4,0)) POP'
      '         from RACUNI, PARTNER'
      '         where RACUNI.PARTNER_ID = PARTNER.PARTNER_ID(+)'
      '           and RACUNI.STATUS <> 3'
      '           and RACUNI.RACUN_ID = :RACUN_ID'
      '        ) R,'
      
        '        (select sum(case when RACUN_STORITVE.VRSTA_STORITVE=3 OR' +
        ' (RACUN_STORITVE.VRSTA_STORITVE=5 AND RACUN_STORITVE.IZPIS_DANE=' +
        '1) then RACUN_STORITVE.VREDNOST_POPUSTA else 0 end) POP'
      '         from RACUN_STORITVE'
      '         where RACUN_STORITVE.STATUS <> 3'
      '           and RACUN_STORITVE.RACUN_ID = :RACUN_ID'
      '        ) RS,'
      '        (select count(PRIJAVA_ID) as GOSTOV'
      '         from (select distinct RACUNI.PRIJAVA_ID'
      '                 from RACUNI'
      '                where RACUNI.STATUS <> 3 AND'
      '                      RACUNI.PRIJAVA_ID <> 0 AND'
      '                      RACUNI.RACUN_ID = :RACUN_ID'
      '              union all'
      '               select RACUN_PRIJAVE.PRIJAVA_ID'
      '                 from RACUN_PRIJAVE'
      '                where RACUN_PRIJAVE.STATUS <> 3 AND'
      '                      RACUN_PRIJAVE.RACUN_ID = :RACUN_ID)'
      '        ) P'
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
    Left = 776
    Top = 100
    ParamData = <
      item
        Name = 'RACUN_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NacObr'
        DataType = ftInteger
        ParamType = ptInput
      end>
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
    Left = 850
    Top = 98
    ParamData = <
      item
        Name = 'RACUN_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NacObr'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlGosti_stor_osn: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RS.RACUN_ID as RACUN, '
      '       GOST.NAZIV as IMEGOSTA, DRZAVA.OZNAKA as DRZAVA,'
      
        '       decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'#39'Ot' +
        'rok'#39',null,STATUS_GOSTA.NAZIV)) as Status,'
      
        '       PREMESTITEV.PROSTOR_ID, trunc(PRIJAVA.DAT_PRI) as PRIHOD,' +
        ' PRIJAVA.DAT_ODH as ODHOD,'
      
        '       PRIJAVA.REZERVACIJA_ID as REZERVACIJA, PRIJAVA.POSTAVKA_I' +
        'D as DOLOCILO,'
      '       PARTNER.NAZIV as NAZIV_PLACNIK,'
      '       GOST.DAT_ROJSTVA, PRIJAVA.PRIJAVA_ID,'
      
        '       sum(decode(RS.VRSTA_STORITVE,3,RS.KOLICINA,0)) as Nocitve' +
        ','
      
        '       sum(case when RS.VRSTA_STORITVE=3 OR (RS.VRSTA_STORITVE=5' +
        ' AND RS.IZPIS_DANE=1) then RS.KOLICINA*RS.CENA_SIT else 0 end) a' +
        's Promet_H,'
      '       sum(RS.VREDNOST_POPUSTA) as POPUST '
      
        'from RACUNI, RACUN_STORITVE RS, PARTNER, PRIJAVA,PREMESTITEV,GOS' +
        'T,DRZAVA,STATUS_GOSTA'
      'where GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID'
      '  and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.STATUS = '#39'A'#39
      '  and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID'
      '  and RS.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '  and RACUNI.RACUN_ID = RS.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RS.RACUN_ZAP'
      '  and RACUNI.PARTNER_ID = PARTNER.PARTNER_ID(+)'
      '  and RACUNI.STATUS in (1,2)'
      '  --Pogoj_POG_SKUP'
      '  --Pogoj_SAMO_RACUNI'
      '  and RACUNI.OBRAT_ID >= :OdObrat'
      '  and RACUNI.OBRAT_ID <= :DoObrat'
      '  and RACUNI.DATUM_RACUNA >= :Dat_od'
      '  and RACUNI.DATUM_RACUNA <= :Dat_do'
      'group by RS.RACUN_ID, '
      '       GOST.NAZIV, DRZAVA.OZNAKA,'
      
        '       decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'#39'Ot' +
        'rok'#39',null,STATUS_GOSTA.NAZIV)),'
      
        '       PREMESTITEV.PROSTOR_ID, trunc(PRIJAVA.DAT_PRI), PRIJAVA.D' +
        'AT_ODH,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PARTNER.NAZIV,'
      '       GOST.DAT_ROJSTVA, PRIJAVA.PRIJAVA_ID'
      '')
    Left = 780
    Top = 156
    ParamData = <
      item
        Name = 'OdObrat'
      end
      item
        Name = 'DoObrat'
      end
      item
        Name = 'Dat_od'
      end
      item
        Name = 'Dat_do'
      end>
  end
end
