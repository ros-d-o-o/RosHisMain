object frmRealizacija_kreditor: TfrmRealizacija_kreditor
  Left = 31
  Top = 22
  Caption = 'Periodna realizacija kreditorjev'
  ClientHeight = 526
  ClientWidth = 745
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
    Top = 507
    Width = 745
    Height = 19
    Panels = <>
    ExplicitTop = 506
    ExplicitWidth = 741
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 470
    Width = 745
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 469
    ExplicitWidth = 741
    DesignSize = (
      745
      37)
    object btnCancel: TBitBtn
      Left = 664
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 660
    end
    object btnTiskaj: TBitBtn
      Left = 7
      Top = 6
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnTiskajClick
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 745
    Height = 193
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 741
    object Label4: TLabel
      Left = 18
      Top = 42
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 212
      Top = 42
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label3: TLabel
      Left = 7
      Top = 72
      Width = 80
      Height = 16
      Caption = 'Od kreditorja:'
    end
    object Label7: TLabel
      Left = 9
      Top = 103
      Width = 79
      Height = 16
      Caption = 'Do kreditorja:'
    end
    object Label8: TLabel
      Left = 393
      Top = 103
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
    end
    object Label9: TLabel
      Left = 12
      Top = 165
      Width = 76
      Height = 16
      Caption = 'Oblika izpisa:'
    end
    object Label15: TLabel
      Left = 9
      Top = 133
      Width = 79
      Height = 16
      Caption = 'Izbira dr'#382'ave:'
    end
    object Label16: TLabel
      Left = 393
      Top = 133
      Width = 39
      Height = 16
      Caption = 'Dr'#382'ava'
      Visible = False
    end
    object rgDrzava: TRadioGroup
      Left = 93
      Top = 129
      Width = 294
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
      TabOrder = 6
      OnClick = rgDrzavaClick
    end
    object EditDatumOd: TMaskEdit
      Left = 93
      Top = 39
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
      TabOrder = 0
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 286
      Top = 39
      Width = 101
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
      Left = 93
      Top = 69
      Width = 57
      Height = 24
      ReadOnly = True
      TabOrder = 2
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 156
      Top = 69
      Width = 231
      Height = 24
      Enabled = False
      TabOrder = 3
    end
    object edDoKred: TEdit
      Left = 93
      Top = 99
      Width = 57
      Height = 24
      ReadOnly = True
      TabOrder = 4
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 156
      Top = 99
      Width = 231
      Height = 24
      Enabled = False
      TabOrder = 5
    end
    object rgOblika: TRadioGroup
      Left = 93
      Top = 161
      Width = 294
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
      TabOrder = 8
    end
    object cmbDrzava: TwwDBLookupCombo
      Left = 438
      Top = 130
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
      TabOrder = 7
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbDrzavaChange
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 743
      Height = 32
      Align = alTop
      Caption = 'Periodna realizacija kreditorjev'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 9
      ExplicitWidth = 739
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 429
    Width = 745
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 428
    ExplicitWidth = 741
    object Label2: TLabel
      Left = 204
      Top = 15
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
  object grdReal_Kreditor: TwwDBGrid
    Left = 0
    Top = 193
    Width = 745
    Height = 236
    Selected.Strings = (
      'SKUPINA'#9'30'#9'Naziv kreditorja'#9#9
      'VRSTASTORITVE'#9'12'#9'Vrsta'#9#9
      'STORITEV_ID'#9'8'#9#352'ifra'#9#9
      'STORITEV'#9'30'#9'Storitev'#9#9
      'DAVEK_PROC'#9'5'#9'Tarifa'#9'F'#9
      'Kolicina'#9'10'#9'Koli'#269'ina'#9#9
      'Cena'#9'10'#9'Cena'#9#9
      'Znesek'#9'10'#9'Znesek'#9#9
      'Osnova'#9'10'#9'Osnova'#9#9
      'Davek'#9'10'#9'Davek'#9#9
      'SKUPINA_ID'#9'10'#9'SKUPINA_ID'#9'F'#9)
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsReal_Kreditor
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
    OnEnter = grdReal_KreditorEnter
    ExplicitWidth = 741
    ExplicitHeight = 235
  end
  object sqlReal_Kreditor: TFDQuery
    OnCalcFields = sqlReal_KreditorCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PRIJAVA.SKUPINA_ID,PARTNER.NAZIV as Skupina,PREMESTITEV.V' +
        'RSTA_STORITVE,'
      
        '       VRSTA_STORITVE.NAZIV as VrstaStoritve,PREMESTITEV.STORITE' +
        'V_ID,'
      '       STORITEV.NAZIV as Storitev,TARIFA.DAVEK_PROC,'
      
        '       PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VAL' +
        'UTA_ID,'
      '       sum(PREMESTITEV.KOLICINA) as Koliko,'
      '       sum(least(:DoDatum,trunc(PREMESTITEV.DAT_KON))-'
      
        '           greatest(:OdDatum,trunc(PREMESTITEV.DAT_ZAC))) as Noc' +
        'itev'
      'from PRIJAVA,'
      '     PREMESTITEV,'
      '     VRSTA_STORITVE,'
      '     STORITEV,'
      '     PARTNER,'
      '     TARIFA'
      'where PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID and'
      '      PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID and'
      
        '      PREMESTITEV.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE' +
        ' and'
      '      PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE and'
      '      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      STORITEV.TARIFA_ID = TARIFA.TARIFA_ID(+) and'
      '      PRIJAVA.SKUPINA_ID >= :OdKred and'
      '      PRIJAVA.SKUPINA_ID <= :DoKred and'
      '      PREMESTITEV.DAT_ZAC <= :DoDatum and'
      '      PREMESTITEV.DAT_KON >  :OdDatum and'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39' and'
      '      nvl(PARTNER.DRZAVA_ID,1) >=:OdDrz and'
      '      nvl(PARTNER.DRZAVA_ID,1) <=:DoDrz '
      
        'group by PRIJAVA.SKUPINA_ID,PARTNER.NAZIV,PREMESTITEV.VRSTA_STOR' +
        'ITVE,'
      '         VRSTA_STORITVE.NAZIV,PREMESTITEV.STORITEV_ID,'
      '         STORITEV.NAZIV,TARIFA.DAVEK_PROC,'
      
        #9' PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_I' +
        'D'
      
        'order by PRIJAVA.SKUPINA_ID,PREMESTITEV.VRSTA_STORITVE,PREMESTIT' +
        'EV.STORITEV_ID')
    Left = 560
    Top = 32
    ParamData = <
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36979d
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36978d
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
        ParamType = ptInput
        Value = 36
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        ParamType = ptInput
        Value = 36
      end
      item
        Name = 'OdDrz'
        ParamType = ptInput
      end
      item
        Name = 'DoDrz'
        ParamType = ptInput
      end>
    object sqlReal_KreditorSKUPINA: TStringField
      DisplayLabel = 'Naziv kreditorja'
      DisplayWidth = 30
      FieldName = 'SKUPINA'
      Size = 80
    end
    object sqlReal_KreditorVRSTASTORITVE: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 12
      FieldName = 'VRSTASTORITVE'
      Size = 30
    end
    object sqlReal_KreditorSTORITEV_ID: TFloatField
      DisplayLabel = #352'ifra'
      DisplayWidth = 8
      FieldName = 'STORITEV_ID'
    end
    object sqlReal_KreditorSTORITEV: TStringField
      DisplayLabel = 'Storitev'
      DisplayWidth = 30
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlReal_KreditorDAVEK_PROC: TFloatField
      DisplayLabel = 'Tarifa'
      DisplayWidth = 5
      FieldName = 'DAVEK_PROC'
    end
    object sqlReal_KreditorKolicina: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Kolicina'
      Calculated = True
    end
    object sqlReal_KreditorCena: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlReal_KreditorZnesek: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlReal_KreditorOsnova: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Osnova'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlReal_KreditorDavek: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Davek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlReal_KreditorCENA_SIT: TFloatField
      DisplayWidth = 10
      FieldName = 'CENA_SIT'
      Visible = False
    end
    object sqlReal_KreditorCENA_VLT: TFloatField
      DisplayWidth = 10
      FieldName = 'CENA_VLT'
      Visible = False
    end
    object sqlReal_KreditorNOCITEV: TFloatField
      DisplayWidth = 10
      FieldName = 'NOCITEV'
      Visible = False
    end
    object sqlReal_KreditorKOLIKO: TFloatField
      FieldName = 'KOLIKO'
      Visible = False
    end
    object sqlReal_KreditorVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Visible = False
    end
    object sqlReal_KreditorVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Visible = False
    end
    object sqlReal_KreditorSKUPINA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'SKUPINA_ID'
    end
  end
  object dsReal_Kreditor: TwwDataSource
    DataSet = sqlReal_Kreditor
    Left = 648
    Top = 40
  end
  object sqlReal_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PRIJAVA.SKUPINA_ID,PARTNER.NAZIV as Skupina,PREMESTITEV.V' +
        'RSTA_STORITVE,'
      
        '       VRSTA_STORITVE.NAZIV as VrstaStoritve,PREMESTITEV.STORITE' +
        'V_ID,'
      '       STORITEV.NAZIV as Storitev,TARIFA.DAVEK_PROC,'
      
        '       PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VAL' +
        'UTA_ID,'
      '       sum(PREMESTITEV.KOLICINA) as Koliko,'
      '       sum(CAST(DATEDIFF(DAY, CASE'
      '                         WHEN :OdDatum > PREMESTITEV.DAT_ZAC'
      '                         THEN :OdDatum'
      '                         ELSE PREMESTITEV.DAT_ZAC'
      '                         END'
      '                         ,'
      '                         CASE'
      '                         WHEN :DoDatum < PREMESTITEV.DAT_KON'
      '                         THEN :DoDatum'
      '                         ELSE PREMESTITEV.DAT_KON'
      '                         END) AS FLOAT)) as Nocitev'
      'from   PREMESTITEV'
      
        '       LEFT OUTER JOIN STORITEV ON PREMESTITEV.STORITEV_ID=STORI' +
        'TEV.STORITEV_ID'
      
        '       LEFT OUTER JOIN TARIFA ON STORITEV.TARIFA_ID=TARIFA.TARIF' +
        'A_ID'
      '       ,PRIJAVA ,VRSTA_STORITVE ,PARTNER'
      'where PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID and'
      '      PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID and'
      
        '      PREMESTITEV.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE' +
        ' and'
      '      PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE   and'
      '      PRIJAVA.SKUPINA_ID >= :OdKred and'
      '      PRIJAVA.SKUPINA_ID <= :DoKred and'
      '      PREMESTITEV.DAT_ZAC <= :DoDatum and'
      '      PREMESTITEV.DAT_KON >  :OdDatum and'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39' and'
      '      IsNull(PARTNER.DRZAVA_ID,1) >=:OdDrz and'
      '      IsNull(PARTNER.DRZAVA_ID,1) <=:DoDrz'
      
        'group by PRIJAVA.SKUPINA_ID,PARTNER.NAZIV,PREMESTITEV.VRSTA_STOR' +
        'ITVE,'
      '         VRSTA_STORITVE.NAZIV,PREMESTITEV.STORITEV_ID,'
      '         STORITEV.NAZIV,TARIFA.DAVEK_PROC,'
      
        #9' PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_I' +
        'D'
      
        'order by PRIJAVA.SKUPINA_ID,PREMESTITEV.VRSTA_STORITVE,PREMESTIT' +
        'EV.STORITEV_ID')
    Left = 536
    Top = 80
    ParamData = <
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36978d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36979d
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
        ParamType = ptInput
        Value = 36
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        ParamType = ptInput
        Value = 36
      end
      item
        Name = 'OdDrz'
        ParamType = ptInput
      end
      item
        Name = 'DoDrz'
        ParamType = ptInput
      end>
  end
  object sqlDrzava: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from DRZAVA'
      'order by NAZIV')
    Left = 686
    Top = 76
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
