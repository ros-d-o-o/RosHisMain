object frmInternaReal: TfrmInternaReal
  Left = 196
  Top = 93
  Caption = 'Interna Realizacija'
  ClientHeight = 586
  ClientWidth = 862
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 862
    Height = 289
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 76
      Top = 42
      Width = 32
      Height = 16
      Alignment = taRightJustify
      Caption = 'Obrat'
    end
    object Label4: TLabel
      Left = 45
      Top = 72
      Width = 63
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od datuma'
    end
    object Label5: TLabel
      Left = 234
      Top = 72
      Width = 62
      Height = 16
      Caption = 'Do datuma'
    end
    object Label3: TLabel
      Left = 66
      Top = 99
      Width = 42
      Height = 16
      Alignment = taRightJustify
      Caption = 'Prika'#382'i:'
    end
    object Label6: TLabel
      Left = 46
      Top = 231
      Width = 62
      Height = 16
      Alignment = taRightJustify
      Caption = 'Faktor (%)'
    end
    object Label9: TLabel
      Left = 19
      Top = 265
      Width = 89
      Height = 16
      Alignment = taRightJustify
      Caption = 'Oblika pregleda'
    end
    object rgOblika: TRadioGroup
      Left = 114
      Top = 253
      Width = 251
      Height = 33
      Columns = 2
      ItemIndex = 1
      Items.Strings = (
        'ANALITI'#268'NO'
        'SINTETI'#268'NO')
      TabOrder = 20
    end
    object cbObrat: TComboBox
      Left = 114
      Top = 39
      Width = 190
      Height = 24
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnChange = cbObratChange
    end
    object edDatumOd: TwwDBDateTimePicker
      Left = 114
      Top = 69
      Width = 95
      Height = 24
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 2
      UnboundDataType = wwDTEdtDate
      OnExit = edDatumOdExit
    end
    object edDatumDo: TwwDBDateTimePicker
      Left = 302
      Top = 69
      Width = 105
      Height = 24
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 3
      OnExit = edDatumDoExit
    end
    object cbVsiObrati: TCheckBox
      Left = 310
      Top = 42
      Width = 77
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 1
      OnClick = cbVsiObratiClick
    end
    object cb_SM: TCheckBox
      Left = 114
      Top = 101
      Width = 137
      Height = 17
      Alignment = taLeftJustify
      Caption = '-  stro'#353'kovno mesto'
      Checked = True
      State = cbChecked
      TabOrder = 4
      OnClick = cb_SMClick
    end
    object edFaktor: TEdit
      Left = 114
      Top = 228
      Width = 38
      Height = 24
      TabOrder = 13
      Text = '0'
    end
    object cb_VS: TCheckBox
      Left = 114
      Top = 129
      Width = 137
      Height = 17
      Alignment = taLeftJustify
      Caption = '-  vrsta stro'#353'ka'
      Checked = True
      State = cbChecked
      TabOrder = 6
      OnClick = cb_VSClick
    end
    object cb_L: TCheckBox
      Left = 114
      Top = 158
      Width = 137
      Height = 17
      Alignment = taLeftJustify
      Caption = '-  likvidator'
      Checked = True
      State = cbChecked
      TabOrder = 8
      OnClick = cb_LClick
    end
    object cb_SN: TCheckBox
      Left = 114
      Top = 181
      Width = 137
      Height = 17
      Alignment = taLeftJustify
      Caption = '-  statisti'#269'ni nalog'
      Checked = True
      State = cbChecked
      TabOrder = 10
      OnClick = cb_SNClick
    end
    object cb_R: TCheckBox
      Left = 114
      Top = 207
      Width = 137
      Height = 17
      Alignment = taLeftJustify
      Caption = '-  ra'#269'un'
      TabOrder = 12
      OnClick = cb_RClick
    end
    object edSM: TEdit
      Left = 257
      Top = 99
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 5
      Text = 'edSM'
      OnKeyDown = edSMKeyDown
    end
    object NazivSM: TEdit
      Left = 302
      Top = 99
      Width = 210
      Height = 24
      Enabled = False
      TabOrder = 14
      Text = 'NazivSM'
    end
    object edVS: TEdit
      Left = 257
      Top = 125
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 7
      Text = 'edVS'
      OnKeyDown = edVSKeyDown
    end
    object NazivVS: TEdit
      Left = 302
      Top = 125
      Width = 210
      Height = 24
      Enabled = False
      TabOrder = 15
      Text = 'NazivVS'
    end
    object edL: TEdit
      Left = 257
      Top = 151
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 9
      Text = 'edL'
      OnKeyDown = edLKeyDown
    end
    object NazivL: TEdit
      Left = 302
      Top = 151
      Width = 210
      Height = 24
      Enabled = False
      TabOrder = 16
      Text = 'NazivL'
    end
    object edSN: TEdit
      Left = 257
      Top = 177
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 11
      Text = 'edSN'
      OnKeyDown = edSNKeyDown
    end
    object NazivSN: TEdit
      Left = 302
      Top = 177
      Width = 210
      Height = 24
      Enabled = False
      TabOrder = 17
      Text = 'NazivSN'
    end
    object edR: TEdit
      Left = 257
      Top = 203
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 18
      Text = 'edR'
      Visible = False
      OnKeyDown = edRKeyDown
    end
    object NazivR: TEdit
      Left = 302
      Top = 203
      Width = 210
      Height = 24
      Enabled = False
      TabOrder = 19
      Text = 'NazivR'
      Visible = False
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 860
      Height = 32
      Align = alTop
      Caption = 'Obra'#269'un Interne Realizacije'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 21
    end
  end
  object wwDBGrid1: TwwDBGrid
    Left = 0
    Top = 289
    Width = 862
    Height = 194
    Selected.Strings = (
      'DOKUMENT_ID'#9'10'#9'Ra'#269'un'
      'STR_MESTO_ID'#9'4'#9#352'ifra stm.'
      'STROSKOVNO_MESTO'#9'30'#9'Stro'#353'kovno mesto'
      'VS_ID'#9'4'#9#352'fra vs.'
      'VRSTA_STROSKA'#9'20'#9'Vrsta stro'#353'ka'
      'LIK_ID'#9'4'#9#352'ifra lik.'
      'LIKVIDATOR'#9'30'#9'Likvidator'
      'SN_ID'#9'4'#9#352'ifra sn.'
      'STATISTICNI_NALOG'#9'30'#9'Statisti'#269'ni nalog'
      'KRITERIJ_NAZIV'#9'30'#9'Naziv storitve'#9'F'
      'STR_MESTO'#9'10'#9'Str.mesto'
      'KONTO_ID'#9'10'#9'Konto'
      'STORITEV'#9'30'#9'Storitev'
      'OPIS'#9'6'#9'Opis'
      'ZNESEK'#9'10'#9'Znesek'
      'Znesek_faktor'#9'10'#9'Korek. faktor'
      'POPUST'#9'10'#9'Popust')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsIntR
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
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
    OnEnter = wwDBGrid1Enter
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 524
    Width = 862
    Height = 43
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object btnCancel: TBitBtn
      Left = 440
      Top = 8
      Width = 75
      Height = 25
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnTiskaj: TBitBtn
      Left = 312
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Tiskaj'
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
      TabOrder = 1
      OnClick = btnTiskajClick
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 567
    Width = 862
    Height = 19
    Panels = <>
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 483
    Width = 862
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    object Label7: TLabel
      Left = 254
      Top = 16
      Width = 43
      Height = 16
      Caption = 'SKUPAJ'
    end
    object SkupniZnesek: TMaskEdit
      Left = 302
      Top = 12
      Width = 105
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 0
      Text = '0,00'
    end
    object SkupniPopust: TMaskEdit
      Left = 527
      Top = 12
      Width = 105
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 1
      Text = '0,00'
    end
    object SkupniZnesek_F: TMaskEdit
      Left = 415
      Top = 12
      Width = 105
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 2
      Text = '0,00'
    end
  end
  object dsIntR: TwwDataSource
    DataSet = sqlIntR
    Left = 592
    Top = 40
  end
  object sqlIntR: TFDQuery
    OnCalcFields = sqlIntRCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select DOKUMENT_ID,'
      '       STR_MESTO_ID, STROSKOVNO_MESTO,'
      '       VS_ID, VRSTA_STROSKA,'
      '       LIK_ID, LIKVIDATOR,'
      '       SN_ID, STATISTICNI_NALOG,'
      '       KRITERIJ_NAZIV, KONTO_ID, STR_MESTO,'
      '       STORITEV, OPIS,'
      '       sum(ZNESEK) AS ZNESEK, sum(POPUST) as POPUST'
      'from ('
      
        'select RACUNI.DOKUMENT_ID, RACUNI.RACUN_ID, RACUNI.RACUN_ZAP, RA' +
        'CUNI.OBRAT_ID,'
      '       RACUNI.DATUM_RACUNA, RACUNI_PLACILA.TIP_PLACILO_ID,'
      
        '       PLACILO.TIP_PLACILO, RACUNI_PLACILA.STR_MESTO as STR_MEST' +
        'O_ID,'
      '       STR_MESTO.NAZIV as STROSKOVNO_MESTO,'
      '       RACUNI_PLACILA.VRSTA_REKLAME as VS_ID,'
      '       VRSTA_REKLAME.NAZIV as VRSTA_STROSKA,'
      
        '       RACUNI_PLACILA.LIKVIDATOR as LIK_ID, OSEBJE.NAZIV as LIKV' +
        'IDATOR,'
      '       RACUNI_PLACILA.STAT_NALOG as SN_ID,'
      '       STAT_NALOG.NAZIV as STATISTICNI_NALOG,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV as' +
        ' KRITERIJ_NAZIV, STORITEV_KRITERIJ.KONTO_ID,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,RACUN_STOR' +
        'ITVE.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.STORITEV_ID' +
        ', STORITEV.NAZIV as STORITEV,'
      
        '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,decode(nvl(VEZA_ID' +
        ',0),1,'#39'Visoka'#39','#39'Nizka'#39'),'#39#39') as OPIS,'
      '       RACUN_STORITVE.KOLICINA, RACUN_STORITVE.CENA_SIT,'
      
        '       RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT as ZNES' +
        'EK,'
      '       RACUN_STORITVE.VREDNOST_POPUSTA as POPUST'
      'from RACUNI_PLACILA, RACUNI, RACUN_STORITVE, PLACILO, STR_MESTO,'
      
        '     VRSTA_REKLAME, OSEBJE, STAT_NALOG, STORITEV, STORITEV_KRITE' +
        'RIJ'
      'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=RACUN_STORITVE.OBRAT_ID)'
      '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+)'
      '  and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+)'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+)'
      '  and RACUNI_PLACILA.STAT_NALOG = STAT_NALOG.VRSTA_ID'
      '  and RACUNI_PLACILA.LIKVIDATOR = OSEBJE.OSEBA_ID'
      '  and RACUNI_PLACILA.VRSTA_REKLAME = VRSTA_REKLAME.VRSTA_ID'
      '  and RACUNI_PLACILA.STR_MESTO = STR_MESTO.STR_MESTO_ID'
      '  and RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID'
      '  and RACUNI_PLACILA.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI_PLACILA.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI_PLACILA.TIP_PLACILO_ID = :TipPlac'
      '  and RACUNI.STATUS in (1,2)'
      '  and RACUNI.DATUM_RACUNA >= :DatOd'
      '  and RACUNI.DATUM_RACUNA <= :DatDo'
      '  and RACUNI.OBRAT_ID >= :ObratOd'
      '  and RACUNI.OBRAT_ID <= :ObratDo'
      ')'
      'group by DOKUMENT_ID,'
      '         STR_MESTO_ID, STROSKOVNO_MESTO,'
      '         VS_ID, VRSTA_STROSKA,'
      '         LIK_ID, LIKVIDATOR,'
      '         SN_ID, STATISTICNI_NALOG,'
      '         KRITERIJ_ID, KRITERIJ_NAZIV, KONTO_ID, STR_MESTO,'
      '         VRSTA_STORITVE, STORITEV_ID, STORITEV, OPIS'
      'order by DOKUMENT_ID,'
      '         STR_MESTO_ID,'
      '         VS_ID, VRSTA_STROSKA,'
      '         LIK_ID, SN_ID,'
      '         VRSTA_STORITVE, STORITEV_ID')
    Left = 552
    Top = 42
    ParamData = <
      item
        Name = 'TipPlac'
        DataType = ftString
      end
      item
        Name = 'DatOd'
        DataType = ftDate
      end
      item
        Name = 'DatDo'
        DataType = ftDate
      end
      item
        Name = 'ObratOd'
        DataType = ftInteger
      end
      item
        Name = 'ObratDo'
        DataType = ftInteger
      end>
    object sqlIntRDOKUMENT_ID: TStringField
      DisplayLabel = 'Ra'#269'un'
      DisplayWidth = 10
      FieldName = 'DOKUMENT_ID'
    end
    object sqlIntRSTR_MESTO_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352'ifra stm.'
      DisplayWidth = 4
      FieldName = 'STR_MESTO_ID'
    end
    object sqlIntRSTROSKOVNO_MESTO: TStringField
      DisplayLabel = 'Stro'#353'kovno mesto'
      DisplayWidth = 30
      FieldName = 'STROSKOVNO_MESTO'
      Size = 30
    end
    object sqlIntRVS_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352'fra vs.'
      DisplayWidth = 4
      FieldName = 'VS_ID'
    end
    object sqlIntRVRSTA_STROSKA: TStringField
      DisplayLabel = 'Vrsta stro'#353'ka'
      DisplayWidth = 20
      FieldName = 'VRSTA_STROSKA'
      Size = 30
    end
    object sqlIntRLIK_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352'ifra lik.'
      DisplayWidth = 4
      FieldName = 'LIK_ID'
    end
    object sqlIntRLIKVIDATOR: TStringField
      DisplayLabel = 'Likvidator'
      DisplayWidth = 30
      FieldName = 'LIKVIDATOR'
      Size = 50
    end
    object sqlIntRSN_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352'ifra sn.'
      DisplayWidth = 4
      FieldName = 'SN_ID'
    end
    object sqlIntRSTATISTICNI_NALOG: TStringField
      DisplayLabel = 'Statisti'#269'ni nalog'
      DisplayWidth = 30
      FieldName = 'STATISTICNI_NALOG'
      Size = 50
    end
    object sqlIntRKRITERIJ_NAZIV: TStringField
      DisplayLabel = 'Naziv storitve'
      DisplayWidth = 30
      FieldName = 'KRITERIJ_NAZIV'
      Size = 30
    end
    object sqlIntRSTR_MESTO: TFloatField
      DisplayLabel = 'Str.mesto'
      DisplayWidth = 10
      FieldName = 'STR_MESTO'
    end
    object sqlIntRKONTO_ID: TStringField
      DisplayLabel = 'Konto'
      DisplayWidth = 10
      FieldName = 'KONTO_ID'
    end
    object sqlIntRSTORITEV: TStringField
      DisplayLabel = 'Storitev'
      DisplayWidth = 30
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlIntRZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      DisplayWidth = 10
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlIntRZnesek_faktor: TFloatField
      DisplayLabel = 'Korek. faktor'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Znesek_faktor'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlIntRPOPUST: TFloatField
      DisplayLabel = 'Popust'
      DisplayWidth = 10
      FieldName = 'POPUST'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object sqlOsnova: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select RACUNI.DOKUMENT_ID, RACUNI.RACUN_ID, RACUNI.RACUN_ZAP, RA' +
        'CUNI.OBRAT_ID,'
      '       RACUNI.DATUM_RACUNA, RACUNI_PLACILA.TIP_PLACILO_ID,'
      
        '       PLACILO.TIP_PLACILO, RACUNI_PLACILA.STR_MESTO as STR_MEST' +
        'O_ID,'
      '       STR_MESTO.NAZIV as STROSKOVNO_MESTO,'
      '       RACUNI_PLACILA.VRSTA_REKLAME as VS_ID,'
      '       VRSTA_REKLAME.NAZIV as VRSTA_STROSKA,'
      
        '       RACUNI_PLACILA.LIKVIDATOR as LIK_ID, OSEBJE.NAZIV as LIKV' +
        'IDATOR,'
      '       RACUNI_PLACILA.STAT_NALOG as SN_ID,'
      '       STAT_NALOG.NAZIV as STATISTICNI_NALOG,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV as' +
        ' KRITERIJ_NAZIV, STORITEV_KRITERIJ.KONTO_ID,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,RACUN_STOR' +
        'ITVE.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.STORITEV_ID' +
        ', STORITEV.NAZIV as STORITEV,'
      
        '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,decode(nvl(VEZA_ID' +
        ',0),1,'#39'Visoka'#39','#39'Nizka'#39'),'#39#39') as OPIS,'
      '       RACUN_STORITVE.KOLICINA, RACUN_STORITVE.CENA_SIT,'
      
        '       RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT as ZNES' +
        'EK,'
      '       RACUN_STORITVE.VREDNOST_POPUSTA as POPUST'
      'from RACUNI_PLACILA, RACUNI, RACUN_STORITVE, PLACILO, STR_MESTO,'
      
        '     VRSTA_REKLAME, OSEBJE, STAT_NALOG, STORITEV, STORITEV_KRITE' +
        'RIJ'
      'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=RACUN_STORITVE.OBRAT_ID)'
      '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+)'
      '  and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+)'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+)'
      '  and RACUNI_PLACILA.STAT_NALOG = STAT_NALOG.VRSTA_ID(+)'
      '  and RACUNI_PLACILA.LIKVIDATOR = OSEBJE.OSEBA_ID(+)'
      '  and RACUNI_PLACILA.VRSTA_REKLAME = VRSTA_REKLAME.VRSTA_ID(+)'
      '  and RACUNI_PLACILA.STR_MESTO = STR_MESTO.STR_MESTO_ID(+)'
      '  and RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID'
      '  and RACUNI_PLACILA.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI_PLACILA.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.STATUS in (1,2)'
      '  and RACUNI.DATUM_RACUNA >= :DatOd'
      '  and RACUNI.DATUM_RACUNA <= :DatDo'
      '  and RACUNI.OBRAT_ID >= :ObratOd'
      '  and RACUNI.OBRAT_ID <= :ObratDo')
    Left = 648
    Top = 48
    ParamData = <
      item
        Name = 'DatOd'
        DataType = ftDate
      end
      item
        Name = 'DatDo'
        DataType = ftDate
      end
      item
        Name = 'ObratOd'
        DataType = ftInteger
      end
      item
        Name = 'ObratDo'
        DataType = ftInteger
      end>
  end
  object sqlOsn_PS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select RACUNI.DOKUMENT_ID, RACUNI.RACUN_ID, RACUNI.RACUN_ZAP, RA' +
        'CUNI.OBRAT_ID,'
      '       RACUNI.DATUM_RACUNA, RACUNI_PLACILA.TIP_PLACILO_ID,'
      
        '       PLACILO.TIP_PLACILO, RACUNI_PLACILA.STR_MESTO as STR_MEST' +
        'O_ID,'
      '       STR_MESTO.NAZIV as STROSKOVNO_MESTO,'
      '       RACUNI_PLACILA.VRSTA_REKLAME as VS_ID,'
      '       VRSTA_REKLAME.NAZIV as VRSTA_STROSKA,'
      
        '       RACUNI_PLACILA.LIKVIDATOR as LIK_ID, OSEBJE.NAZIV as LIKV' +
        'IDATOR,'
      '       RACUNI_PLACILA.STAT_NALOG as SN_ID,'
      '       STAT_NALOG.NAZIV as STATISTICNI_NALOG,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV as' +
        ' KRITERIJ_NAZIV, STORITEV_KRITERIJ.KONTO_ID,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO,'
      
        '       PLACANE_STOR.VRSTA_STORITVE, PLACANE_STOR.STORITEV_ID, ST' +
        'ORITEV.NAZIV as STORITEV,'
      
        '       decode(PLACANE_STOR.VRSTA_STORITVE,1,decode(nvl(PLACANE_S' +
        'TOR.VEZA_DAN,0),1,'#39'Visoka'#39','#39'Nizka'#39'),'#39#39') as OPIS,'
      '       PLACANE_STOR.KOLICINA, PLACANE_STOR.CENA as CENA_SIT,'
      '       PLACANE_STOR.ZNESEK,'
      '       PLACANE_STOR.POPUST'
      'from PLACANE_STOR, RACUNI_PLACILA, RACUNI, PLACILO, STR_MESTO,'
      
        '     VRSTA_REKLAME, OSEBJE, STAT_NALOG, STORITEV, STORITEV_KRITE' +
        'RIJ'
      'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID)'
      '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+)'
      '  and PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+)'
      '  and PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+)'
      '  and RACUNI_PLACILA.STAT_NALOG = STAT_NALOG.VRSTA_ID(+)'
      '  and RACUNI_PLACILA.LIKVIDATOR = OSEBJE.OSEBA_ID(+)'
      '  and RACUNI_PLACILA.VRSTA_REKLAME = VRSTA_REKLAME.VRSTA_ID(+)'
      '  and RACUNI_PLACILA.STR_MESTO = STR_MESTO.STR_MESTO_ID(+)'
      '  and RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID'
      '  and PLACANE_STOR.RACUN_ID = RACUNI_PLACILA.RACUN_ID'
      '  and PLACANE_STOR.RACUN_ZAP = RACUNI_PLACILA.RACUN_ZAP'
      '  and PLACANE_STOR.RACUN_ID = RACUNI.RACUN_ID'
      '  and PLACANE_STOR.RACUN_ZAP = RACUNI.RACUN_ZAP'
      '  and PLACANE_STOR.DATUM >= :DatOd'
      '  and PLACANE_STOR.DATUM <= :DatDo'
      '  and PLACANE_STOR.OBRAT_ID >= :ObratOd'
      '  and PLACANE_STOR.OBRAT_ID <= :ObratDo')
    Left = 728
    Top = 46
    ParamData = <
      item
        Name = 'DatOd'
        DataType = ftDate
      end
      item
        Name = 'DatDo'
        DataType = ftDate
      end
      item
        Name = 'ObratOd'
        DataType = ftInteger
      end
      item
        Name = 'ObratDo'
        DataType = ftInteger
      end>
  end
  object sqlOsnova_Bally: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select RACUNI.DOKUMENT_ID, RACUNI.RACUN_ID, RACUNI.RACUN_ZAP, RA' +
        'CUNI.OBRAT_ID,'
      
        '       RACUNI.DATUM_RACUNA, PLACANE_STOR.GOT_NEGOT as TIP_PLACIL' +
        'O_ID,'
      
        '       PLACILO.TIP_PLACILO, PLACANE_STOR.STR_MESTO as STR_MESTO_' +
        'ID,'
      '       STR_MESTO.NAZIV as STROSKOVNO_MESTO,'
      '       PLACANE_STOR.VRSTA_REKLAME as VS_ID,'
      '       VRSTA_REKLAME.NAZIV as VRSTA_STROSKA,'
      
        '       PLACANE_STOR.LIKVIDATOR as LIK_ID, OSEBJE.NAZIV as LIKVID' +
        'ATOR,'
      '       PLACANE_STOR.STAT_NALOG as SN_ID,'
      '       STAT_NALOG.NAZIV as STATISTICNI_NALOG,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV as' +
        ' KRITERIJ_NAZIV, STORITEV_KRITERIJ.KONTO_ID,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO,'
      
        '       PLACANE_STOR.VRSTA_STORITVE, PLACANE_STOR.STORITEV_ID, ST' +
        'ORITEV.NAZIV as STORITEV,'
      
        '       decode(PLACANE_STOR.VRSTA_STORITVE,1,decode(nvl(PLACANE_S' +
        'TOR.VEZA_DAN,0),1,'#39'Visoka'#39','#39'Nizka'#39'),'#39#39') as OPIS,'
      '       PLACANE_STOR.KOLICINA, PLACANE_STOR.CENA as CENA_SIT,'
      '       PLACANE_STOR.ZNESEK,'
      '       PLACANE_STOR.POPUST_INT as POPUST'
      'from PLACANE_STOR, RACUNI, PLACILO, STR_MESTO,'
      
        '     VRSTA_REKLAME, OSEBJE, STAT_NALOG, STORITEV, STORITEV_KRITE' +
        'RIJ'
      'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID)'
      '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+)'
      '  and PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+)'
      '  and PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+)'
      '  and PLACANE_STOR.STAT_NALOG = STAT_NALOG.VRSTA_ID(+)'
      '  and PLACANE_STOR.LIKVIDATOR = OSEBJE.OSEBA_ID(+)'
      '  and PLACANE_STOR.VRSTA_REKLAME = VRSTA_REKLAME.VRSTA_ID(+)'
      '  and PLACANE_STOR.STR_MESTO = STR_MESTO.STR_MESTO_ID(+)'
      '  and PLACANE_STOR.GOT_NEGOT = PLACILO.TIP_PLACILO_ID'
      '  and PLACANE_STOR.RACUN_ID = RACUNI.RACUN_ID'
      '  and PLACANE_STOR.RACUN_ZAP = RACUNI.RACUN_ZAP'
      '  and PLACANE_STOR.DATUM >= :DatOd'
      '  and PLACANE_STOR.DATUM <= :DatDo'
      '  and PLACANE_STOR.OBRAT_ID >= :ObratOd'
      '  and PLACANE_STOR.OBRAT_ID <= :ObratDo'
      '')
    Left = 660
    Top = 122
    ParamData = <
      item
        Name = 'DatOd'
        DataType = ftDate
      end
      item
        Name = 'DatDo'
        DataType = ftDate
      end
      item
        Name = 'ObratOd'
        DataType = ftInteger
      end
      item
        Name = 'ObratDo'
        DataType = ftInteger
      end>
  end
end
