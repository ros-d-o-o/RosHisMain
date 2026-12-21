object frmProm_kreditor: TfrmProm_kreditor
  Left = 470
  Top = 186
  Caption = 'Promet'
  ClientHeight = 575
  ClientWidth = 1001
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
    Top = 556
    Width = 1001
    Height = 19
    Panels = <>
    ExplicitTop = 555
    ExplicitWidth = 997
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 519
    Width = 1001
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    ExplicitTop = 518
    ExplicitWidth = 997
    DesignSize = (
      1001
      37)
    object btnCancel: TBitBtn
      Left = 917
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 913
    end
    object btnTiskaj: TBitBtn
      Left = 87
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
    object BitBtn1: TBitBtn
      Left = 6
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
      Left = 168
      Top = 6
      Width = 118
      Height = 25
      Caption = '&Tiskaj opombe'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 3
      OnClick = BitBtn2Click
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1001
    Height = 233
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 997
    object Label4: TLabel
      Left = 16
      Top = 96
      Width = 68
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 219
      Top = 96
      Width = 67
      Height = 16
      Alignment = taRightJustify
      Caption = 'Do datuma:'
    end
    object Label3: TLabel
      Left = 5
      Top = 123
      Width = 80
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od kreditorja:'
    end
    object Label7: TLabel
      Left = 6
      Top = 151
      Width = 79
      Height = 16
      Alignment = taRightJustify
      Caption = 'Do kreditorja:'
    end
    object Label8: TLabel
      Left = 413
      Top = 124
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
    end
    object Label9: TLabel
      Left = 9
      Top = 206
      Width = 76
      Height = 16
      Alignment = taRightJustify
      Caption = 'Oblika izpisa:'
    end
    object Label15: TLabel
      Left = 6
      Top = 178
      Width = 79
      Height = 16
      Alignment = taRightJustify
      Caption = 'Izbira dr'#382'ave:'
    end
    object Label16: TLabel
      Left = 439
      Top = 178
      Width = 44
      Height = 16
      Caption = 'Dr'#382'ava:'
      Visible = False
    end
    object Label10: TLabel
      Left = 25
      Top = 69
      Width = 60
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Obrat:'
    end
    object Label26: TLabel
      Left = 15
      Top = 39
      Width = 70
      Height = 21
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Destinacija:'
    end
    object rgOblika: TRadioGroup
      Left = 91
      Top = 202
      Width = 342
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
        'PO RA'#268'UNIH')
      TabOrder = 11
    end
    object rgDrzava: TRadioGroup
      Left = 91
      Top = 174
      Width = 342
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
        'VSE DR'#381'AVE'
        'IZBRANA DR'#381'AVA')
      TabOrder = 9
      OnClick = rgDrzavaClick
    end
    object EditDatumOd: TMaskEdit
      Left = 91
      Top = 93
      Width = 118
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
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 292
      Top = 93
      Width = 115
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
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object edOdKred: TEdit
      Left = 91
      Top = 120
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 5
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 142
      Top = 121
      Width = 265
      Height = 24
      Enabled = False
      TabOrder = 6
    end
    object edDoKred: TEdit
      Left = 91
      Top = 148
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 7
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 142
      Top = 148
      Width = 265
      Height = 24
      Enabled = False
      TabOrder = 8
    end
    object cmbDrzava: TwwDBLookupCombo
      Left = 489
      Top = 175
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
      TabOrder = 10
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbDrzavaChange
    end
    object cbVsiObrati: TCheckBox
      Left = 342
      Top = 70
      Width = 71
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 2
    end
    object cbDestinac: TComboBox
      Left = 91
      Top = 39
      Width = 238
      Height = 24
      Style = csDropDownList
      DropDownCount = 10
      TabOrder = 0
      OnChange = cbDestinacChange
    end
    object cbObrat: TComboBox
      Left = 91
      Top = 66
      Width = 238
      Height = 24
      Style = csDropDownList
      DropDownCount = 45
      TabOrder = 1
      OnChange = cbObratChange
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 999
      Height = 32
      Align = alTop
      Caption = 'Promet Kreditorjev'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 12
      ExplicitWidth = 995
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 478
    Width = 1001
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 477
    ExplicitWidth = 997
    object Label2: TLabel
      Left = 204
      Top = 16
      Width = 48
      Height = 16
      Caption = 'SKUPAJ:'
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
    Top = 233
    Width = 1001
    Height = 245
    Align = alClient
    ColCount = 7
    DefaultRowHeight = 18
    RowCount = 2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnEnter = sgrdProm_kredEnter
    ExplicitWidth = 997
    ExplicitHeight = 244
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
    Left = 568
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
        DataType = ftInteger
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
      end>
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
  end
  object sqlDrzava: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from DRZAVA'
      'order by NAZIV')
    Left = 662
    Top = 46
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
