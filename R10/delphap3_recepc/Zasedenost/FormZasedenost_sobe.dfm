object frmZasedenost_S: TfrmZasedenost_S
  Left = 36
  Top = 90
  Width = 681
  Height = 477
  Caption = 'frmZasedenost_S'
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
    Top = 431
    Width = 673
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 673
    Height = 105
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 264
      Top = 8
      Width = 248
      Height = 13
      Caption = 'PREGLED ZASEDENOSTI HOTELA - SOBE'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 29
      Top = 40
      Width = 26
      Height = 13
      Caption = 'Obrat'
    end
    object Label3: TLabel
      Left = 8
      Top = 66
      Width = 52
      Height = 13
      Caption = 'Od datuma'
    end
    object Label4: TLabel
      Left = 176
      Top = 66
      Width = 52
      Height = 13
      Caption = 'Do datuma'
    end
    object EditObrat: TEdit
      Left = 64
      Top = 36
      Width = 171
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
    object EditDatumDo: TMaskEdit
      Left = 232
      Top = 62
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
      OnExit = EditDatumExit
    end
    object EditDatumOd: TMaskEdit
      Left = 64
      Top = 62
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
      OnExit = EditDatumExit
    end
    object cbVsiObrati: TCheckBox
      Left = 248
      Top = 38
      Width = 65
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 3
      OnClick = cbVsiObratiClick
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 387
    Width = 673
    Height = 44
    Align = alBottom
    TabOrder = 3
    object btnCancel: TBitBtn
      Left = 428
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkCancel
    end
    object btnTiskaj: TBitBtn
      Left = 300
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
  object grdZasedenost: TwwDBGrid
    Left = 0
    Top = 105
    Width = 673
    Height = 241
    Selected.Strings = (
      'NAZIV_OBR'#9'30'#9'Obrat'
      'NAZIV_KAT'#9'30'#9'Kategorija'
      'NAZIV_TP'#9'30'#9'Tip prostora'
      'Kapaciteta'#9'10'#9'`t. sob'
      'STEVZASEDENIH'#9'10'#9'Prodane'
      'Proste'#9'10'#9'Proste'
      'Procent'#9'10'#9'% zasedenosti')
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    DataSource = dsZasedenost_S
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    RowHeightPercent = 120
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnEnter = grdZasedenostEnter
    IndicatorColor = icBlack
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 346
    Width = 673
    Height = 41
    Align = alBottom
    Enabled = False
    TabOrder = 2
    object Label7: TLabel
      Left = 110
      Top = 14
      Width = 80
      Height = 13
      Caption = 'SKUPAJ HOTEL'
    end
    object Skup_sobe: TEdit
      Left = 242
      Top = 10
      Width = 60
      Height = 21
      TabOrder = 0
      Text = 'Skup_sobe'
    end
    object Skup_P: TEdit
      Left = 309
      Top = 10
      Width = 60
      Height = 21
      TabOrder = 1
      Text = 'Skup_P'
    end
    object Skup_N: TEdit
      Left = 376
      Top = 10
      Width = 60
      Height = 21
      TabOrder = 2
      Text = 'Skup_N'
    end
    object Skup_Proc: TEdit
      Left = 443
      Top = 10
      Width = 60
      Height = 21
      TabOrder = 3
      Text = 'Skup_Proc'
    end
  end
  object sqlZasedenost_S: TFDQuery
    OnCalcFields = sqlZasedenost_SCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT SINT_SOBE.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR,'
      '       SINT_SOBE.KATEGORIJA_ID, KATEGORIJA.NAZIV as NAZIV_KAT,'
      '       SINT_SOBE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as NAZIV_TP,'
      '       SUM(SINT_SOBE.ZASEDENE_SOBE) as StevZasedenih'
      'FROM SINT_SOBE, KATEGORIJA, TIP_PROSTOR, STR_MESTO'
      'WHERE SINT_SOBE.OBRAT_ID>=:ObratOd AND'
      '      SINT_SOBE.OBRAT_ID<=:ObratDo AND'
      '      SINT_SOBE.DATUM>=:OdDatum AND'
      '      SINT_SOBE.DATUM<=:DoDatum AND'
      '      SINT_SOBE.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) AND'
      '      SINT_SOBE.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      SINT_SOBE.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0'
      'GROUP BY SINT_SOBE.OBRAT_ID, STR_MESTO.NAZIV,'
      '         SINT_SOBE.KATEGORIJA_ID, KATEGORIJA.NAZIV,'
      '         SINT_SOBE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV'
      
        'ORDER BY SINT_SOBE.OBRAT_ID,SINT_SOBE.KATEGORIJA_ID,SINT_SOBE.TI' +
        'P_PROSTOR_ID'
      '')
    Params.Data = {
      01000400074F627261744F6400030400010000000001074F62726174446F0003
      0400FFC99A3B0001074F64446174756D000B080000007424ADACCC4200010744
      6F446174756D000B080000001251C4ACCC420001}
    ValidateWithMask = True
    Left = 488
    Top = 32
    object sqlZasedenost_SNAZIV_OBR: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 30
      FieldName = 'NAZIV_OBR'
      Size = 30
    end
    object sqlZasedenost_SNAZIV_KAT: TStringField
      DisplayLabel = 'Kategorija'
      DisplayWidth = 30
      FieldName = 'NAZIV_KAT'
      Size = 30
    end
    object sqlZasedenost_SNAZIV_TP: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 30
      FieldName = 'NAZIV_TP'
      Size = 30
    end
    object sqlZasedenost_SKapaciteta: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = '`t. sob'
      DisplayWidth = 10
      FieldName = 'Kapaciteta'
      Calculated = True
    end
    object sqlZasedenost_SSTEVZASEDENIH: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prodane'
      DisplayWidth = 10
      FieldName = 'STEVZASEDENIH'
    end
    object sqlZasedenost_SProste: TIntegerField
      Alignment = taLeftJustify
      DisplayWidth = 10
      FieldName = 'Proste'
      Calculated = True
    end
    object sqlZasedenost_SProcent: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '% zasedenosti'
      DisplayWidth = 10
      FieldName = 'Procent'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlZasedenost_SKATEGORIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'KATEGORIJA_ID'
      Visible = False
    end
    object sqlZasedenost_STIP_PROSTOR_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object sqlZasedenost_SOBRAT_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
      Visible = False
    end
  end
  object dsZasedenost_S: TwwDataSource
    DataSet = sqlZasedenost_S
    Left = 576
    Top = 32
  end
end
