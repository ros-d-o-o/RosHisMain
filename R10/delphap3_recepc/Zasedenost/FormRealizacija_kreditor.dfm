object frmRealizacija_kreditor: TfrmRealizacija_kreditor
  Left = 378
  Top = 206
  Width = 831
  Height = 513
  Caption = 'frmRealizacija_kreditor'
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
  object Label6: TLabel
    Left = 24
    Top = 112
    Width = 60
    Height = 13
    Caption = 'Od kreditorja'
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 460
    Width = 823
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 417
    Width = 823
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
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 823
    Height = 193
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 304
      Top = 8
      Width = 237
      Height = 13
      Caption = 'PERIODNA REALIZACIJA KREDITORJEV'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 24
      Top = 40
      Width = 52
      Height = 13
      Caption = 'Od datuma'
    end
    object Label5: TLabel
      Left = 24
      Top = 60
      Width = 52
      Height = 13
      Caption = 'Do datuma'
    end
    object Label3: TLabel
      Left = 24
      Top = 88
      Width = 60
      Height = 13
      Caption = 'Od kreditorja'
    end
    object Label7: TLabel
      Left = 24
      Top = 110
      Width = 60
      Height = 13
      Caption = 'Do kreditorja'
    end
    object Label8: TLabel
      Left = 384
      Top = 100
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
    end
    object Label9: TLabel
      Left = 24
      Top = 166
      Width = 59
      Height = 13
      Caption = 'Oblika izpisa'
    end
    object Label15: TLabel
      Left = 24
      Top = 141
      Width = 60
      Height = 13
      Caption = 'Izbira dr~ave'
    end
    object Label16: TLabel
      Left = 383
      Top = 141
      Width = 34
      Height = 13
      Caption = 'Dr~ava'
      Visible = False
    end
    object EditDatumOd: TMaskEdit
      Left = 96
      Top = 36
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
      TabOrder = 0
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 96
      Top = 58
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
      OnExit = EditDatumDoExit
    end
    object edOdKred: TEdit
      Left = 96
      Top = 84
      Width = 45
      Height = 21
      ReadOnly = True
      TabOrder = 2
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 156
      Top = 84
      Width = 210
      Height = 21
      Enabled = False
      TabOrder = 3
    end
    object edDoKred: TEdit
      Left = 96
      Top = 106
      Width = 45
      Height = 21
      ReadOnly = True
      TabOrder = 4
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 156
      Top = 106
      Width = 210
      Height = 21
      Enabled = False
      TabOrder = 5
    end
    object rgOblika: TRadioGroup
      Left = 96
      Top = 154
      Width = 271
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'SINTETINI'
        'ANALITINI')
      TabOrder = 8
    end
    object rgDrzava: TRadioGroup
      Left = 96
      Top = 127
      Width = 271
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSE DR}AVE'
        'IZBRANA DR}AVA')
      TabOrder = 6
      OnClick = rgDrzavaClick
    end
    object cmbDrzava: TwwDBLookupCombo
      Left = 424
      Top = 137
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
      TabOrder = 7
      Visible = False
      AutoDropDown = False
      ShowButton = True
      AllowClearKey = False
      OnChange = cmbDrzavaChange
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 376
    Width = 823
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
  object grdReal_Kreditor: TwwDBGrid
    Left = 0
    Top = 193
    Width = 823
    Height = 183
    Selected.Strings = (
      'SKUPINA'#9'30'#9'Naziv kreditorja'
      'VRSTASTORITVE'#9'12'#9'Vrsta'
      'STORITEV_ID'#9'8'#9'`ifra'
      'STORITEV'#9'30'#9'Storitev'
      'DAVEK_PROC'#9'5'#9'Tarifa'#9'F'
      'Kolicina'#9'10'#9'Koliina'
      'Cena'#9'10'#9'Cena'
      'Znesek'#9'10'#9'Znesek'
      'Osnova'#9'10'#9'Osnova'
      'Davek'#9'10'#9'Davek')
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    DataSource = dsReal_Kreditor
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnEnter = grdReal_KreditorEnter
    IndicatorColor = icBlack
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
      'from PRIJAVA,PREMESTITEV,VRSTA_STORITVE,STORITEV,PARTNER,TARIFA'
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
    Params.Data = {
      0100080007446F446174756D000B08000000D6814FB4CC420001074F64446174
      756D000B08000000A8EE4CB4CC420001064F644B726564000304002400000000
      0106446F4B7265640003040024000000000107446F446174756D000B08000000
      D6814FB4CC420001074F64446174756D000B08000000A8EE4CB4CC420001054F
      6444727A0000000005446F44727A00000000}
    ValidateWithMask = True
    Left = 560
    Top = 24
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
      DisplayLabel = '`ifra'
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
      DisplayLabel = 'Koliina'
      DisplayWidth = 10
      FieldName = 'Kolicina'
      Calculated = True
    end
    object sqlReal_KreditorCena: TFloatField
      DisplayWidth = 10
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlReal_KreditorZnesek: TFloatField
      DisplayWidth = 10
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlReal_KreditorOsnova: TFloatField
      DisplayWidth = 10
      FieldName = 'Osnova'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlReal_KreditorDavek: TFloatField
      DisplayWidth = 10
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
      FieldName = 'SKUPINA_ID'
    end
  end
  object dsReal_Kreditor: TwwDataSource
    DataSet = sqlReal_Kreditor
    Left = 648
    Top = 24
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
      
        'from   PREMESTITEV  LEFT OUTER JOIN STORITEV ON PREMESTITEV.STOR' +
        'ITEV_ID=STORITEV.STORITEV_ID LEFT OUTER JOIN TARIFA ON STORITEV.' +
        'TARIFA_ID=TARIFA.TARIFA_ID ,PRIJAVA ,VRSTA_STORITVE ,PARTNER'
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
        'EV.STORITEV_ID'
      '')
    Params.Data = {
      01000A00074F64446174756D000B08000000A8EE4CB4CC420001074F64446174
      756D000B08000000A8EE4CB4CC42000107446F446174756D000B08000000D681
      4FB4CC42000107446F446174756D000B08000000D6814FB4CC420001064F644B
      7265640003040024000000000106446F4B726564000304002400000000010744
      6F446174756D000B08000000D6814FB4CC420001074F64446174756D000B0800
      0000A8EE4CB4CC420001054F6444727A0000000005446F44727A00000000}
    ValidateWithMask = True
    Left = 560
    Top = 80
  end
  object sqlDrzava: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from DRZAVA'
      'order by NAZIV')
    ValidateWithMask = True
    Left = 646
    Top = 84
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
