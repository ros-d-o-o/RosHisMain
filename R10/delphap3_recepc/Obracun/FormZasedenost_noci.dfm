object frmZasedenost_N: TfrmZasedenost_N
  Left = 332
  Top = 265
  Caption = 'Pregled zasedenosti hotela - no'#269'itve'
  ClientHeight = 397
  ClientWidth = 770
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
    Top = 378
    Width = 770
    Height = 19
    Panels = <>
    ExplicitTop = 377
    ExplicitWidth = 766
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 770
    Height = 125
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 766
    object Label2: TLabel
      Left = 37
      Top = 42
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label3: TLabel
      Left = 6
      Top = 72
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label4: TLabel
      Left = 176
      Top = 72
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object EditObrat: TEdit
      Left = 80
      Top = 39
      Width = 250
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
    object EditDatumDo: TMaskEdit
      Left = 250
      Top = 69
      Width = 80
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
      OnExit = EditDatumExit
    end
    object EditDatumOd: TMaskEdit
      Left = 80
      Top = 69
      Width = 80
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
      OnExit = EditDatumExit
    end
    object cbVsiObrati: TCheckBox
      Left = 340
      Top = 43
      Width = 79
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 1
      OnClick = cbVsiObratiClick
    end
    object cbTipi: TCheckBox
      Left = 11
      Top = 99
      Width = 168
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Prika'#382'i po: tipih prostorov'
      Checked = True
      State = cbChecked
      TabOrder = 4
    end
    object cbDnevi: TCheckBox
      Left = 188
      Top = 99
      Width = 117
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Prika'#382'i po dnevih'
      TabOrder = 5
      OnClick = cbDneviClick
    end
    object cbDneviTeden: TCheckBox
      Left = 479
      Top = 99
      Width = 162
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Prika'#382'i po dnevih v tednu'
      TabOrder = 7
      OnClick = cbDneviTedenClick
    end
    object cbMeseci: TCheckBox
      Left = 325
      Top = 99
      Width = 132
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Prika'#382'i po mesecih'
      TabOrder = 6
      OnClick = cbMeseciClick
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 768
      Height = 32
      Align = alTop
      Caption = 'Pregled zasedenosti hotela - no'#269'itve'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 8
      ExplicitWidth = 764
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 340
    Width = 770
    Height = 38
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 339
    ExplicitWidth = 766
    DesignSize = (
      770
      38)
    object btnCancel: TBitBtn
      Left = 688
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 684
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
  end
  object grdZasedenost: TwwDBGrid
    Left = 0
    Top = 125
    Width = 770
    Height = 174
    Selected.Strings = (
      'NAZIV_OBR'#9'30'#9'Obrat'#9'F'
      'NAZIV_KAT'#9'30'#9'Kategorija'#9'F'
      'DATUM'#9'10'#9'Datum'#9'F'
      'DANV_TEDNU'#9'12'#9'Dan v tednu'#9'F'
      'NAZIV_TP'#9'30'#9'Tip prostora'#9'F'
      'Kapaciteta'#9'10'#9'Le'#382'i'#353#269#9'F'
      'DOMACI'#9'10'#9'Doma'#269'i'#9'F'
      'Tuji'#9'10'#9'Tuji'#9'F'
      'STEV_NOCITEV'#9'10'#9'Skupaj'#9'F'
      'Procent'#9'10'#9'% zased.'#9'F'
      'PovprecjeDni'#9'10'#9'Povp. dni'#9'F')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsZasedenost_N
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    RowHeightPercent = 120
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnEnter = grdZasedenostEnter
    ExplicitWidth = 766
    ExplicitHeight = 173
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 299
    Width = 770
    Height = 41
    Align = alBottom
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 298
    ExplicitWidth = 766
    object Label7: TLabel
      Left = 118
      Top = 14
      Width = 90
      Height = 16
      Caption = 'SKUPAJ HOTEL:'
    end
    object Skup_lezi: TEdit
      Left = 214
      Top = 10
      Width = 60
      Height = 24
      TabOrder = 0
      Text = 'Skup_lezi'
    end
    object Skup_D: TEdit
      Left = 283
      Top = 10
      Width = 60
      Height = 24
      TabOrder = 1
      Text = 'Skup_D'
    end
    object Skup_T: TEdit
      Left = 352
      Top = 10
      Width = 60
      Height = 24
      TabOrder = 2
      Text = 'Skup_T'
    end
    object Skup_S: TEdit
      Left = 420
      Top = 10
      Width = 60
      Height = 24
      TabOrder = 3
      Text = 'Skup_S'
    end
    object Skup_Proc: TEdit
      Left = 489
      Top = 10
      Width = 60
      Height = 24
      TabOrder = 4
      Text = 'Skup_Proc'
    end
    object Skup_dni: TEdit
      Left = 558
      Top = 10
      Width = 60
      Height = 24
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
      '       SINT_GOSTI.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,'#39'D'#39'),1,1),1) Dan,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,'#39'Day'#39'),1,12),12) Dan' +
        'V_Tednu,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHAR(' +
        'SINT_GOSTI.DATUM,'#39'MON'#39'),1,6),6) as Mesec,'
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
      '         SINT_GOSTI.DATUM,'
      '         SINT_GOSTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      
        '         RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,'#39'D'#39'),1,1),1), RPAD' +
        '(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,'#39'Day'#39'),1,12),12),'
      
        '         RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(SINT_GOSTI.DATUM,'#39'MON'#39'),1,6),6)'
      
        'ORDER BY SINT_GOSTI.OBRAT_ID, SINT_GOSTI.KATEGORIJA_ID, SINT_GOS' +
        'TI.DATUM, SINT_GOSTI.TIP_PROSTOR_ID,'
      '         RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,'#39'D'#39'),1,1),1)')
    Left = 520
    Top = 32
    ParamData = <
      item
        Name = 'ObratOd'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'ObratDo'
        DataType = ftInteger
        Value = 999999999
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 36220d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 36229d
      end>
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
    object sqlZasedenost_NDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 10
      FieldName = 'DATUM'
    end
    object sqlZasedenost_NDANV_TEDNU: TStringField
      DisplayLabel = 'Dan v tednu'
      DisplayWidth = 12
      FieldName = 'DANV_TEDNU'
      Size = 12
    end
    object sqlZasedenost_NMESEC: TStringField
      DisplayLabel = 'Mesec'
      DisplayWidth = 10
      FieldName = 'MESEC'
      Size = 6
    end
    object sqlZasedenost_NNAZIV_TP: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 30
      FieldName = 'NAZIV_TP'
      Size = 30
    end
    object sqlZasedenost_NKapaciteta: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Le'#382'i'#353#269
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Kapaciteta'
      Calculated = True
    end
    object sqlZasedenost_NDOMACI: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Doma'#269'i'
      DisplayWidth = 10
      FieldName = 'DOMACI'
    end
    object sqlZasedenost_NTuji: TIntegerField
      Alignment = taLeftJustify
      DisplayWidth = 10
      FieldKind = fkCalculated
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
      FieldKind = fkCalculated
      FieldName = 'Procent'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlZasedenost_NPovprecjeDni: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Povp. dni'
      DisplayWidth = 10
      FieldKind = fkCalculated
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
    object sqlZasedenost_NDAN: TStringField
      DisplayWidth = 1
      FieldName = 'DAN'
      Visible = False
      Size = 1
    end
  end
  object dsZasedenost_N: TwwDataSource
    DataSet = sqlZasedenost_N
    Left = 584
    Top = 32
  end
end
