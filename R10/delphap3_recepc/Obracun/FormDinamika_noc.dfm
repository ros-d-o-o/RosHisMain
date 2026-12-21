object frmDinamika_noc: TfrmDinamika_noc
  Left = 226
  Top = 91
  Caption = 'Dinamika no'#269'itev po kreditorjih'
  ClientHeight = 698
  ClientWidth = 1094
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 13
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1094
    Height = 193
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1090
    object Label2: TLabel
      Left = 62
      Top = 47
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label4: TLabel
      Left = 31
      Top = 79
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 270
      Top = 79
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label3: TLabel
      Left = 49
      Top = 137
      Width = 50
      Height = 16
      Caption = 'Kreditor:'
    end
    object Label8: TLabel
      Left = 478
      Top = 106
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object Label6: TLabel
      Left = 2
      Top = 164
      Width = 97
      Height = 16
      Caption = 'Primerjava (leta)'
    end
    object EditObrat: TEdit
      Left = 105
      Top = 44
      Width = 283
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
      Left = 105
      Top = 74
      Width = 128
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
      Left = 343
      Top = 74
      Width = 129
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
    object btnPrikaz: TBitBtn
      Left = 565
      Top = 103
      Width = 75
      Height = 25
      Caption = 'Prika'#382'i'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
        3333333777333777FF33339993707399933333773337F3777FF3399933000339
        9933377333777F3377F3399333707333993337733337333337FF993333333333
        399377F33333F333377F993333303333399377F33337FF333373993333707333
        333377F333777F333333993333101333333377F333777F3FFFFF993333000399
        999377FF33777F77777F3993330003399993373FF3777F37777F399933000333
        99933773FF777F3F777F339993707399999333773F373F77777F333999999999
        3393333777333777337333333999993333333333377777333333}
      NumGlyphs = 2
      TabOrder = 10
      Visible = False
      OnClick = btnPrikazClick
    end
    object cbVsiObrati: TCheckBox
      Left = 394
      Top = 48
      Width = 79
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 1
      OnClick = cbVsiObratiClick
    end
    object cbDrzava: TCheckBox
      Left = 27
      Top = 107
      Width = 93
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Izbira dr'#382'ave'
      TabOrder = 4
      OnClick = cbDrzavaClick
    end
    object cmbDrzava: TwwDBLookupCombo
      Left = 126
      Top = 104
      Width = 346
      Height = 24
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'40'#9'Drzava'#9'F'
        'OZNAKA'#9'5'#9'Oznaka'#9'F')
      LookupTable = sqlDrzava
      LookupField = 'NAZIV'
      Options = [loColLines, loRowLines]
      Style = csDropDownList
      TabOrder = 5
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbDrzavaChange
    end
    object edOdKred: TEdit
      Left = 105
      Top = 134
      Width = 67
      Height = 24
      ReadOnly = True
      TabOrder = 6
      Text = 'edOdKred'
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 178
      Top = 134
      Width = 294
      Height = 24
      Enabled = False
      TabOrder = 7
      Text = 'NazivOdKred'
    end
    object edLet: TEdit
      Left = 105
      Top = 161
      Width = 40
      Height = 24
      MaxLength = 1
      TabOrder = 8
      Text = '1'
      OnEnter = edLetEnter
    end
    object udLet: TUpDown
      Left = 145
      Top = 161
      Width = 25
      Height = 24
      Associate = edLet
      Min = 1
      Max = 3
      Position = 1
      TabOrder = 9
      OnClick = udLetClick
    end
    object cbSkupaj: TCheckBox
      Left = 178
      Top = 164
      Width = 151
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Postavi skupaj navzgor'
      TabOrder = 11
      OnClick = cbVsiObratiClick
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 1092
      Height = 32
      Align = alTop
      Caption = 'Dinamika no'#269'itev po kreditorjih'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 12
      ExplicitWidth = 1088
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 679
    Width = 1094
    Height = 19
    Panels = <>
    ExplicitTop = 678
    ExplicitWidth = 1090
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 642
    Width = 1094
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 636
    DesignSize = (
      1094
      37)
    object btnCancel: TBitBtn
      Left = 1011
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
      Left = 11
      Top = 6
      Width = 121
      Height = 25
      Caption = '&Tiskaj - dnevi'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      Visible = False
    end
    object btnTiskaj_S: TBitBtn
      Left = 138
      Top = 6
      Width = 130
      Height = 25
      Caption = '&Tiskaj - skupine'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 2
      Visible = False
    end
  end
  object sqlStat_rezerv: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select SINT_STORITVE.SKUPINA_ID as PARTNER_ID, PARTNER.NAZIV,'
      
        '       SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39' YYYY'#39'),1,23) as TEDE' +
        'N,'
      
        '       SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'MM.MON'#39'),1,6) as MESE' +
        'C,'
      '       sum(SINT_STORITVE.KOLICINA) as NOCITEV'
      'from SINT_STORITVE, PARTNER'
      'where SINT_STORITVE.SKUPINA_ID = PARTNER.PARTNER_ID and'
      
        '      SINT_STORITVE.SKUPINA_ID in (select distinct REZERVACIJA.P' +
        'ARTNER_ID'
      
        '                                   from DATUM,REZERVACIJA,REZERV' +
        '_DOLOCILA'
      
        '                                   where REZERV_DOLOCILA.REZERVA' +
        'CIJA_ID = REZERVACIJA.REZERVACIJA_ID AND'
      
        '                                         REZERVACIJA.STATUS <> '#39 +
        'U'#39' and'
      
        '                                         nvl(REZERV_DOLOCILA.STA' +
        'TUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '                                         DATUM.DATUM BETWEEN REZ' +
        'ERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 AND'
      
        '                                   '#9' nvl(REZERVACIJA.PARTNER_ID,' +
        '0) <> 0 AND'
      
        '                                         REZERV_DOLOCILA.OBRAT_I' +
        'D >= :ObratOd AND'
      
        '                                         REZERV_DOLOCILA.OBRAT_I' +
        'D <= :ObratDo AND'
      
        '                                         DATUM.DATUM >= :DatOd A' +
        'ND'
      
        '                                         DATUM.DATUM <= :DatDo) ' +
        'and'
      '      SINT_STORITVE.VRSTA_STORITVE = 1 and'
      '      (0 = :Drz OR PARTNER.DRZAVA_ID = :Drz) and'
      '      (0 = :Part OR PARTNER.PARTNER_ID = :Part) and'
      '      SINT_STORITVE.OBRAT_ID >= :ObratOd and'
      '      SINT_STORITVE.OBRAT_ID <= :ObratDo and'
      '      SINT_STORITVE.DATUM >= :DatOd_1 and'
      '      SINT_STORITVE.DATUM <= :DatDo_1'
      'group by SINT_STORITVE.SKUPINA_ID, PARTNER.NAZIV,'
      '         TO_CHAR(SINT_STORITVE.DATUM,'#39' YYYY'#39'),'
      '         TO_CHAR(SINT_STORITVE.DATUM,'#39'MM.MON'#39')'
      'union all'
      'select REZERVACIJA.PARTNER_ID, PARTNER.NAZIV,'
      '       SUBSTR('
      
        '       TO_CHAR(REZERVACIJA.DAT_REZERVACIJA,'#39'YYYY WW'#39')||'#39'.ted. - ' +
        #39'||'
      
        '       TO_CHAR(TO_DATE(TO_CHAR(REZERVACIJA.DAT_REZERVACIJA,'#39'WW'#39')' +
        '*7-6||'#39'.'#39'||TO_CHAR(REZERVACIJA.DAT_REZERVACIJA,'#39'YYYY'#39'),'#39'ddd.yyyy' +
        #39') - 1  +'
      
        '               TO_CHAR(TO_DATE('#39'01.01.'#39'||TO_CHAR(REZERVACIJA.DAT' +
        '_REZERVACIJA,'#39'YYYY'#39'),'#39'dd.mm.yyyy'#39'),'#39'D'#39'),'#39'dd.mm.yy'#39'),1,23) as TED' +
        'EN,'
      '       SUBSTR(TO_CHAR(DATUM,'#39'MM.MON'#39'),1,6) as MESEC,'
      '       sum(REZERV_DOLOCILA.KOLIKO_OSEB) as NOCITEV'
      'from DATUM,REZERVACIJA,REZERV_DOLOCILA, PARTNER'
      'where REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D AND'
      '      REZERVACIJA.STATUS <> '#39'U'#39' and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_D' +
        'OLOCILA.DATUM_KON-1 AND'
      '      (0 = :Drz OR PARTNER.DRZAVA_ID = :Drz) and'
      '      (0 = :Part OR PARTNER.PARTNER_ID = :Part) and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :ObratOd AND'
      '      REZERV_DOLOCILA.OBRAT_ID <= :ObratDo AND'
      '      DATUM.DATUM >= :DatOd AND'
      '      DATUM.DATUM <= :DatDo'
      'group by REZERVACIJA.PARTNER_ID, PARTNER.NAZIV,'
      
        '       TO_CHAR(REZERVACIJA.DAT_REZERVACIJA,'#39'YYYY WW'#39')||'#39'.ted. - ' +
        #39'||'
      
        '       TO_CHAR(TO_DATE(TO_CHAR(REZERVACIJA.DAT_REZERVACIJA,'#39'WW'#39')' +
        '*7-6||'#39'.'#39'||TO_CHAR(REZERVACIJA.DAT_REZERVACIJA,'#39'YYYY'#39'),'#39'ddd.yyyy' +
        #39') - 1  +'
      
        '               TO_CHAR(TO_DATE('#39'01.01.'#39'||TO_CHAR(REZERVACIJA.DAT' +
        '_REZERVACIJA,'#39'YYYY'#39'),'#39'dd.mm.yyyy'#39'),'#39'D'#39'),'#39'dd.mm.yy'#39'),'
      '       TO_CHAR(DATUM,'#39'MM.MON'#39')'
      'union all'
      'select REZERVACIJA.PARTNER_ID, PARTNER.NAZIV,'
      
        '       SUBSTR(:sk || TO_CHAR(DATUM,'#39'YYYY'#39')||'#39' Skupaj'#39',1,23) as T' +
        'EDEN,'
      '       SUBSTR(TO_CHAR(DATUM,'#39'MM.MON'#39'),1,6) as MESEC,'
      '       sum(REZERV_DOLOCILA.KOLIKO_OSEB) as NOCITEV'
      'from DATUM,REZERVACIJA,REZERV_DOLOCILA, PARTNER'
      'where REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D AND'
      '      REZERVACIJA.STATUS <> '#39'U'#39' and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_D' +
        'OLOCILA.DATUM_KON-1 AND'
      '      (0 = :Drz OR PARTNER.DRZAVA_ID = :Drz) and'
      '      (0 = :Part OR PARTNER.PARTNER_ID = :Part) and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :ObratOd AND'
      '      REZERV_DOLOCILA.OBRAT_ID <= :ObratDo AND'
      '      DATUM.DATUM >= :DatOd AND'
      '      DATUM.DATUM <= :DatDo'
      'group by REZERVACIJA.PARTNER_ID, PARTNER.NAZIV,'
      '       TO_CHAR(DATUM,'#39'YYYY'#39'),'
      '       TO_CHAR(DATUM,'#39'MM.MON'#39')'
      '')
    Left = 666
    Top = 38
    ParamData = <
      item
        Name = 'ObratOd'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'ObratDo'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DatOd'
        DataType = ftDate
        Value = 39814d
      end
      item
        Name = 'DatDo'
        DataType = ftDate
        Value = 40178d
      end
      item
        Name = 'Drz'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'Drz'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'Part'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'Part'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'ObratOd'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'ObratDo'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DatOd_1'
        DataType = ftDate
        Value = 39448d
      end
      item
        Name = 'DatDo_1'
        DataType = ftDate
        Value = 39813d
      end
      item
        Name = 'Drz'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'Drz'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'Part'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'Part'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'ObratOd'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'ObratDo'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DatOd'
        DataType = ftDate
        Value = 39814d
      end
      item
        Name = 'DatDo'
        DataType = ftDate
        Value = 40178d
      end
      item
        Name = 'sk'
        DataType = ftString
      end
      item
        Name = 'Drz'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'Drz'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'Part'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'Part'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'ObratOd'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'ObratDo'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DatOd'
        DataType = ftDate
        Value = 39814d
      end
      item
        Name = 'DatDo'
        DataType = ftDate
        Value = 40178d
      end>
    object sqlStat_rezervPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlStat_rezervNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 80
    end
    object sqlStat_rezervTEDEN: TStringField
      DisplayWidth = 23
      FieldName = 'TEDEN'
      Size = 23
    end
    object sqlStat_rezervMESEC: TStringField
      DisplayWidth = 6
      FieldName = 'MESEC'
      Size = 6
    end
    object sqlStat_rezervNOCITEV: TFloatField
      FieldName = 'NOCITEV'
    end
  end
  object sqlStat_10: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select SINT_STORITVE.SKUPINA_ID as PARTNER_ID, PARTNER.NAZIV,'
      
        '       SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39' YYYY'#39'),1,23) as TEDE' +
        'N,'
      
        '       SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'MM.MON'#39'),1,6) as MESE' +
        'C,'
      '       sum(SINT_STORITVE.KOLICINA) as NOCITEV'
      'from SINT_STORITVE, PARTNER'
      'where SINT_STORITVE.SKUPINA_ID = PARTNER.PARTNER_ID and'
      
        '      SINT_STORITVE.SKUPINA_ID in (select distinct REZERVACIJA.P' +
        'ARTNER_ID'
      
        '                                   from DATUM,REZERVACIJA,REZERV' +
        '_DOLOCILA'
      
        '                                   where REZERV_DOLOCILA.REZERVA' +
        'CIJA_ID = REZERVACIJA.REZERVACIJA_ID AND'
      
        '                                         REZERVACIJA.STATUS <> '#39 +
        'U'#39' and'
      
        '                                         nvl(REZERV_DOLOCILA.STA' +
        'TUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '                                         DATUM.DATUM BETWEEN REZ' +
        'ERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 AND'
      
        '                                         nvl(REZERVACIJA.PARTNER' +
        '_ID,0) <> 0 AND'
      
        '                                         REZERV_DOLOCILA.OBRAT_I' +
        'D >= :ObratOd AND'
      
        '                                         REZERV_DOLOCILA.OBRAT_I' +
        'D <= :ObratDo AND'
      
        '                                         DATUM.DATUM >= :DatOd A' +
        'ND'
      
        '                                         DATUM.DATUM <= :DatDo) ' +
        'and'
      '      SINT_STORITVE.VRSTA_STORITVE = 1 and'
      '      (0 = :Drz OR PARTNER.DRZAVA_ID = :Drz) and'
      '      (0 = :Part OR PARTNER.PARTNER_ID = :Part) and'
      '      SINT_STORITVE.OBRAT_ID >= :ObratOd and'
      '      SINT_STORITVE.OBRAT_ID <= :ObratDo and'
      '      SINT_STORITVE.DATUM >= :DatOd_1 and'
      '      SINT_STORITVE.DATUM <= :DatDo_1'
      'group by SINT_STORITVE.SKUPINA_ID, PARTNER.NAZIV,'
      '         TO_CHAR(SINT_STORITVE.DATUM,'#39' YYYY'#39'),'
      '         TO_CHAR(SINT_STORITVE.DATUM,'#39'MM.MON'#39')'
      'union all'
      'select distinct'
      '       REZERVACIJA.PARTNER_ID, PARTNER.NAZIV,'
      '       SUBSTR('
      
        '       TO_CHAR(REZERVACIJA.DAT_REZERVACIJA,'#39'YYYY WW'#39')||'#39'.ted. - ' +
        #39'||'
      
        '       TO_CHAR(TO_DATE(TO_CHAR(REZERVACIJA.DAT_REZERVACIJA,'#39'WW'#39')' +
        '*7-6||'#39'.'#39'||TO_CHAR(REZERVACIJA.DAT_REZERVACIJA,'#39'YYYY'#39'),'#39'ddd.yyyy' +
        #39') - 1  +'
      
        '               TO_CHAR(TO_DATE('#39'01.01.'#39'||TO_CHAR(REZERVACIJA.DAT' +
        '_REZERVACIJA,'#39'YYYY'#39'),'#39'dd.mm.yyyy'#39'),'#39'D'#39'),'#39'dd.mm.yy'#39'),1,23) as TED' +
        'EN,'
      '       SUBSTR(TO_CHAR(DATUM,'#39'MM.MON'#39'),1,6) as MESEC,'
      
        '       sum(REZERV_DOLOCILA.KOLIKO_OSEB) over (partition by REZER' +
        'VACIJA.PARTNER_ID,TO_CHAR(DATUM,'#39'MON.YYYY'#39')'
      
        '                                              order by TO_CHAR(R' +
        'EZERVACIJA.DAT_REZERVACIJA,'#39'YYYY WW'#39')) as NOCITEV'
      'from DATUM,REZERVACIJA,REZERV_DOLOCILA, PARTNER'
      'where REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D AND'
      '      REZERVACIJA.STATUS <> '#39'U'#39' and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_D' +
        'OLOCILA.DATUM_KON-1 AND'
      '      (0 = :Drz OR PARTNER.DRZAVA_ID = :Drz) and'
      '      (0 = :Part OR PARTNER.PARTNER_ID = :Part) and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :ObratOd AND'
      '      REZERV_DOLOCILA.OBRAT_ID <= :ObratDo AND'
      '      DATUM.DATUM >= :DatOd AND'
      '      DATUM.DATUM <= :DatDo'
      'union all'
      'select REZERVACIJA.PARTNER_ID, PARTNER.NAZIV,'
      
        '       SUBSTR(:sk || TO_CHAR(DATUM,'#39'YYYY'#39')||'#39' Skupaj'#39',1,23) as T' +
        'EDEN,'
      '       SUBSTR(TO_CHAR(DATUM,'#39'MM.MON'#39'),1,6) as MESEC,'
      '       sum(REZERV_DOLOCILA.KOLIKO_OSEB) as NOCITEV'
      'from DATUM,REZERVACIJA,REZERV_DOLOCILA, PARTNER'
      'where REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D AND'
      '      REZERVACIJA.STATUS <> '#39'U'#39' and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_D' +
        'OLOCILA.DATUM_KON-1 AND'
      '      (0 = :Drz OR PARTNER.DRZAVA_ID = :Drz) and'
      '      (0 = :Part OR PARTNER.PARTNER_ID = :Part) and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :ObratOd AND'
      '      REZERV_DOLOCILA.OBRAT_ID <= :ObratDo AND'
      '      DATUM.DATUM >= :DatOd AND'
      '      DATUM.DATUM <= :DatDo'
      'group by REZERVACIJA.PARTNER_ID, PARTNER.NAZIV,'
      '       TO_CHAR(DATUM,'#39'YYYY'#39'),'
      '       TO_CHAR(DATUM,'#39'MM.MON'#39')'
      '')
    Left = 790
    Top = 42
    ParamData = <
      item
        Name = 'ObratOd'
      end
      item
        Name = 'ObratDo'
      end
      item
        Name = 'DatOd'
      end
      item
        Name = 'DatDo'
      end
      item
        Name = 'Drz'
      end
      item
        Name = 'Drz'
      end
      item
        Name = 'Part'
      end
      item
        Name = 'Part'
      end
      item
        Name = 'ObratOd'
      end
      item
        Name = 'ObratDo'
      end
      item
        Name = 'DatOd_1'
      end
      item
        Name = 'DatDo_1'
      end
      item
        Name = 'Drz'
      end
      item
        Name = 'Drz'
      end
      item
        Name = 'Part'
      end
      item
        Name = 'Part'
      end
      item
        Name = 'ObratOd'
      end
      item
        Name = 'ObratDo'
      end
      item
        Name = 'DatOd'
      end
      item
        Name = 'DatDo'
      end
      item
        Name = 'sk'
      end
      item
        Name = 'Drz'
      end
      item
        Name = 'Drz'
      end
      item
        Name = 'Part'
      end
      item
        Name = 'Part'
      end
      item
        Name = 'ObratOd'
      end
      item
        Name = 'ObratDo'
      end
      item
        Name = 'DatOd'
      end
      item
        Name = 'DatDo'
      end>
    object StringField1: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object StringField2: TStringField
      FieldName = 'NAZIV_TG'
      Size = 30
    end
    object StringField3: TStringField
      FieldName = 'NAZIV_TP'
      Size = 30
    end
    object StringField4: TStringField
      FieldName = 'STORITEV'
      Size = 30
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object FloatField1: TFloatField
      FieldName = 'KOLIKO_SOB'
    end
    object FloatField2: TFloatField
      FieldName = 'KOLIKO_OSEB'
    end
    object StringField5: TStringField
      FieldName = 'PARTNER'
      Size = 80
    end
    object StringField6: TStringField
      FieldName = 'TIP_OBROK_P'
      Size = 1
    end
  end
  object sqlDrzava: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from DRZAVA'
      'order by NAZIV')
    Left = 918
    Top = 38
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
