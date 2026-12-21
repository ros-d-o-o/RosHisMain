object frmZasedenost_N: TfrmZasedenost_N
  Left = 12
  Top = 95
  Width = 778
  Height = 431
  Caption = 'frmZasedenost_N'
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
    Top = 385
    Width = 770
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 770
    Height = 105
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 264
      Top = 8
      Width = 269
      Height = 13
      Caption = 'PREGLED ZASEDENOSTI HOTELA - NOITVE'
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
      Width = 169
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
      TabOrder = 3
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
      TabOrder = 2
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
      TabOrder = 1
      OnClick = cbVsiObratiClick
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 341
    Width = 770
    Height = 44
    Align = alBottom
    TabOrder = 2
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
    object BitBtn1: TBitBtn
      Left = 220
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
    Width = 770
    Height = 195
    Selected.Strings = (
      'NAZIV_OBR'#9'30'#9'Obrat'
      'NAZIV_KAT'#9'30'#9'Kategorija'
      'NAZIV_TP'#9'30'#9'Tip prostora'
      'Kapaciteta'#9'10'#9'Le~ia'
      'DOMACI'#9'10'#9'Domai'
      'Tuji'#9'10'#9'Tuji'
      'STEV_NOCITEV'#9'10'#9'Skupaj'
      'Procent'#9'10'#9'% zased.'
      'PovprecjeDni'#9'10'#9'Povp. dni')
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    DataSource = dsZasedenost_N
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
    Top = 300
    Width = 770
    Height = 41
    Align = alBottom
    Enabled = False
    TabOrder = 3
    object Label7: TLabel
      Left = 94
      Top = 14
      Width = 80
      Height = 13
      Caption = 'SKUPAJ HOTEL'
    end
    object Skup_lezi: TEdit
      Left = 214
      Top = 10
      Width = 60
      Height = 21
      TabOrder = 0
      Text = 'Skup_lezi'
    end
    object Skup_D: TEdit
      Left = 283
      Top = 10
      Width = 60
      Height = 21
      TabOrder = 1
      Text = 'Skup_D'
    end
    object Skup_T: TEdit
      Left = 352
      Top = 10
      Width = 60
      Height = 21
      TabOrder = 2
      Text = 'Skup_T'
    end
    object Skup_S: TEdit
      Left = 420
      Top = 10
      Width = 60
      Height = 21
      TabOrder = 3
      Text = 'Skup_S'
    end
    object Skup_Proc: TEdit
      Left = 489
      Top = 10
      Width = 60
      Height = 21
      TabOrder = 4
      Text = 'Skup_Proc'
    end
    object Skup_dni: TEdit
      Left = 558
      Top = 10
      Width = 60
      Height = 21
      TabOrder = 5
      Text = 'Skup_dni'
    end
  end
  object sqlZasedenost_N: TFDQuery
    OnCalcFields = sqlZasedenost_NCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR,'
      '       SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV as NAZIV_KAT,'
      '       SINT_GOSTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as NAZIV_TP,'
      '       SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav,'
      '       SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev,'
      
        '       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_NOCITEV' +
        ',0)) as Domaci'
      'FROM SINT_GOSTI, KATEGORIJA, TIP_PROSTOR, STR_MESTO'
      'WHERE SINT_GOSTI.OBRAT_ID>=:ObratOd AND'
      '      SINT_GOSTI.OBRAT_ID<=:ObratDo AND'
      '      SINT_GOSTI.DATUM>=:OdDatum AND'
      '      SINT_GOSTI.DATUM<=:DoDatum AND'
      '      SINT_GOSTI.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) AND'
      '      SINT_GOSTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0'
      'GROUP BY SINT_GOSTI.OBRAT_ID, STR_MESTO.NAZIV,'
      '         SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV,'
      '         SINT_GOSTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV'
      
        'ORDER BY SINT_GOSTI.OBRAT_ID, SINT_GOSTI.KATEGORIJA_ID, SINT_GOS' +
        'TI.TIP_PROSTOR_ID')
    Params.Data = {
      01000400074F627261744F6400030400010000000001074F62726174446F0003
      0400FFC99A3B0001074F64446174756D000B080000007424ADACCC4200010744
      6F446174756D000B080000001251C4ACCC420001}
    ValidateWithMask = True
    Left = 488
    Top = 32
    object sqlZasedenost_NNAZIV_OBR: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 30
      FieldName = 'NAZIV_OBR'
      Size = 30
    end
    object sqlZasedenost_NNAZIV_KAT: TStringField
      DisplayLabel = 'Kategorija'
      DisplayWidth = 30
      FieldName = 'NAZIV_KAT'
      Size = 30
    end
    object sqlZasedenost_NNAZIV_TP: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 30
      FieldName = 'NAZIV_TP'
      Size = 30
    end
    object sqlZasedenost_NKapaciteta: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Le~ia'
      DisplayWidth = 10
      FieldName = 'Kapaciteta'
      Calculated = True
    end
    object sqlZasedenost_NDOMACI: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Domai'
      DisplayWidth = 10
      FieldName = 'DOMACI'
    end
    object sqlZasedenost_NTuji: TIntegerField
      Alignment = taLeftJustify
      DisplayWidth = 10
      FieldName = 'Tuji'
      Calculated = True
    end
    object sqlZasedenost_NSTEV_NOCITEV: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Skupaj'
      DisplayWidth = 10
      FieldName = 'STEV_NOCITEV'
    end
    object sqlZasedenost_NProcent: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '% zased.'
      DisplayWidth = 10
      FieldName = 'Procent'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlZasedenost_NPovprecjeDni: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Povp. dni'
      DisplayWidth = 10
      FieldName = 'PovprecjeDni'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlZasedenost_NKATEGORIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'KATEGORIJA_ID'
      Visible = False
    end
    object sqlZasedenost_NTIP_PROSTOR_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object sqlZasedenost_NSTEV_PRIJAV: TFloatField
      DisplayWidth = 10
      FieldName = 'STEV_PRIJAV'
      Visible = False
    end
    object sqlZasedenost_NOBRAT_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
      Visible = False
    end
  end
  object dsZasedenost_N: TwwDataSource
    DataSet = sqlZasedenost_N
    Left = 576
    Top = 32
  end
end
