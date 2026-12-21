object frmDelovniNalogi: TfrmDelovniNalogi
  Left = 362
  Top = 88
  Caption = 'Obra'#269'un Delovnih Nalogov'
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
    Height = 209
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 57
      Top = 39
      Width = 32
      Height = 16
      Caption = 'Obrat'
    end
    object Label4: TLabel
      Left = 26
      Top = 68
      Width = 63
      Height = 16
      Caption = 'Od datuma'
    end
    object Label5: TLabel
      Left = 225
      Top = 68
      Width = 62
      Height = 16
      Caption = 'Do datuma'
    end
    object Label3: TLabel
      Left = 36
      Top = 101
      Width = 37
      Height = 16
      Caption = 'Prika'#382'i'
    end
    object cbObrat: TComboBox
      Left = 95
      Top = 38
      Width = 312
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
      Left = 95
      Top = 68
      Width = 106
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
      Top = 68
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
      Left = 413
      Top = 39
      Width = 76
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 1
      OnClick = cbVsiObratiClick
    end
    object cb_L: TCheckBox
      Left = 85
      Top = 102
      Width = 134
      Height = 17
      Alignment = taLeftJustify
      Caption = '-  partner'
      Checked = True
      State = cbChecked
      TabOrder = 4
      OnClick = cb_LClick
    end
    object cb_SN: TCheckBox
      Left = 85
      Top = 132
      Width = 134
      Height = 17
      Alignment = taLeftJustify
      Caption = '-  delovni nalog'
      Checked = True
      State = cbChecked
      TabOrder = 6
      OnClick = cb_SNClick
    end
    object cb_R: TCheckBox
      Left = 85
      Top = 162
      Width = 134
      Height = 17
      Alignment = taLeftJustify
      Caption = '-  ra'#269'un'
      TabOrder = 8
      OnClick = cb_RClick
    end
    object edL: TEdit
      Left = 225
      Top = 98
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 5
      Text = 'edL'
      OnKeyDown = edLKeyDown
    end
    object NazivL: TEdit
      Left = 276
      Top = 98
      Width = 210
      Height = 24
      Enabled = False
      TabOrder = 9
      Text = 'NazivL'
    end
    object edSN: TEdit
      Left = 225
      Top = 128
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 7
      Text = 'edSN'
      OnKeyDown = edSNKeyDown
    end
    object NazivSN: TEdit
      Left = 276
      Top = 128
      Width = 210
      Height = 24
      Enabled = False
      TabOrder = 10
      Text = 'NazivSN'
    end
    object edR: TEdit
      Left = 225
      Top = 158
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 11
      Text = 'edR'
      Visible = False
      OnKeyDown = edRKeyDown
    end
    object NazivR: TEdit
      Left = 276
      Top = 158
      Width = 210
      Height = 24
      Enabled = False
      TabOrder = 12
      Text = 'NazivR'
      Visible = False
    end
    object cb_R_D: TCheckBox
      Left = 85
      Top = 185
      Width = 134
      Height = 17
      Alignment = taLeftJustify
      Caption = '-  ra'#269'un / dobavnice'
      TabOrder = 13
      OnClick = cb_RClick
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 860
      Height = 32
      Align = alTop
      Caption = 'Obra'#269'un Delovnih Nalogov'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 14
    end
  end
  object wwDBGrid1: TwwDBGrid
    Left = 0
    Top = 209
    Width = 862
    Height = 274
    Selected.Strings = (
      'DOKUMENT_ID'#9'10'#9'Ra'#269'un'
      'Rac_dob'#9'12'#9'Ra'#269'un/Dobav.'
      'PART_ID'#9'9'#9#352'ifra'
      'PARTNER'#9'35'#9'Partner'
      'DN_ID'#9'10'#9#352't. DN'
      'DELOVNI_NALOG'#9'30'#9'Delovni nalog'
      'STORITEV'#9'30'#9'Storitev'
      'KOLICINA'#9'8'#9'Koli'#269'ina'
      'Cena'#9'8'#9'Cena'
      'ZNESEK'#9'10'#9'Znesek'
      'POPUST'#9'10'#9'Popust'
      'ZNESEK_N'#9'10'#9'Promet'
      'POPUST_N'#9'10'#9'Neto popust'
      'ZNESEK_NN'#9'10'#9'Neto promet')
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
    ExplicitTop = 201
    ExplicitHeight = 282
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
    object BitBtn1: TBitBtn
      Left = 218
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Excel'
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        77777777777777700000000000000006666008888888806EEF0770E6666606EE
        F077770E66606EEF06077770E606EEF000077777006EEF077777777706EEF007
        777777706EEF068077777706EEF0E6680777706EEF070E6680770FFFF07770EE
        EE07000007777700000777777777777777777777777777777777}
      TabOrder = 2
      OnClick = BitBtn1Click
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
    object SkupniZnesekN: TMaskEdit
      Left = 527
      Top = 12
      Width = 105
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 1
      Text = '0,00'
    end
    object SkupniPopust: TMaskEdit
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
    Left = 720
    Top = 88
  end
  object sqlIntR: TFDQuery
    OnCalcFields = sqlIntRCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select DOKUMENT_ID, TIP_PLACILO_ID,'
      '       PART_ID, PARTNER,'
      '       DN_ID, DELOVNI_NALOG,'
      '       STORITEV,'
      '       sum(KOLICINA) AS KOLICINA,'
      '       sum(ZNESEK) AS ZNESEK,'
      '       sum(POPUST) as POPUST,'
      '       sum(ZNESEK) - sum(POPUST) AS ZNESEK_N,'
      '       sum(POPUST_N) as POPUST_N,'
      '       sum(ZNESEK_N) - sum(POPUST_N) AS ZNESEK_NN'
      'from ('
      
        'select RACUNI.DOKUMENT_ID, RACUNI.RACUN_ID, RACUNI.RACUN_ZAP, RA' +
        'CUNI.OBRAT_ID,'
      '       RACUNI.DATUM_RACUNA, RACUNI.TIP_PLACILO_ID,'
      '       PLACILO.TIP_PLACILO,'
      
        '       RACUNI_PLACILA.PARTNER_ID as PART_ID, PARTNER.NAZIV as PA' +
        'RTNER,'
      '       DN_GL.DN_ID, SUBSTR(DN_GL.NAZIV,1,50) as DELOVNI_NALOG,'
      '       RACUN_STORITVE.VRSTA_STORITVE,'
      '       RACUN_STORITVE.STORITEV_ID, STORITEV.NAZIV as STORITEV,'
      '       RACUN_STORITVE.KOLICINA, RACUN_STORITVE.CENA_SIT,'
      
        '       RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT as ZNES' +
        'EK,'
      '       RACUN_STORITVE.VREDNOST_POPUSTA as POPUST,'
      
        '       round(RACUN_STORITVE.VREDNOST_POPUSTA / ((100 + RACUN_STO' +
        'RITVE.DAVEK_PROC)/100),2) as POPUST_N,'
      
        '       round((RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT)' +
        ' / ((100 + RACUN_STORITVE.DAVEK_PROC)/100),2) as ZNESEK_N'
      
        'from RACUNI_PLACILA, RACUNI, RACUN_STORITVE, PLACILO, PARTNER, D' +
        'N_GL, STORITEV'
      'where RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+)'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+)'
      '  and RACUNI_PLACILA.STAT_NALOG = DN_GL.DN_AI(+)'
      '  and RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+)'
      '  and RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID'
      '  and RACUNI_PLACILA.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI_PLACILA.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.STATUS in (1,2)'
      
        '  and (PLACILO.METODA = 7 OR (1=:VsaPlac AND RACUNI_PLACILA.STAT' +
        '_NALOG is not null))'
      '  and RACUNI.DATUM_RACUNA >= :DatOd'
      '  and RACUNI.DATUM_RACUNA <= :DatDo'
      '  and RACUNI.OBRAT_ID >= :ObratOd'
      '  and RACUNI.OBRAT_ID <= :ObratDo'
      ')'
      'group by DOKUMENT_ID, TIP_PLACILO_ID,'
      '         PART_ID, PARTNER,'
      '         DN_ID, DELOVNI_NALOG,'
      '         VRSTA_STORITVE, STORITEV_ID, STORITEV'
      'order by DOKUMENT_ID, TIP_PLACILO_ID,'
      '         PART_ID, PARTNER,'
      '         DN_ID, DELOVNI_NALOG,'
      '         VRSTA_STORITVE, STORITEV_ID')
    Left = 664
    Top = 92
    ParamData = <
      item
        Name = 'VsaPlac'
        DataType = ftInteger
        Value = 1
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
    object sqlIntRRac_dob: TStringField
      DisplayLabel = 'Ra'#269'un/Dobav.'
      DisplayWidth = 12
      FieldKind = fkCalculated
      FieldName = 'Rac_dob'
      Calculated = True
    end
    object sqlIntRPART_ID: TFloatField
      DisplayLabel = #352'ifra'
      DisplayWidth = 9
      FieldName = 'PART_ID'
    end
    object sqlIntRPARTNER: TStringField
      DisplayLabel = 'Partner'
      DisplayWidth = 35
      FieldName = 'PARTNER'
      Size = 80
    end
    object sqlIntRDN_ID: TStringField
      DisplayLabel = #352't. DN'
      DisplayWidth = 10
      FieldName = 'DN_ID'
      Size = 15
    end
    object sqlIntRDELOVNI_NALOG: TStringField
      DisplayLabel = 'Delovni nalog'
      DisplayWidth = 30
      FieldName = 'DELOVNI_NALOG'
      Size = 50
    end
    object sqlIntRSTORITEV: TStringField
      DisplayLabel = 'Storitev'
      DisplayWidth = 30
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlIntRKOLICINA: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      DisplayWidth = 8
      FieldName = 'KOLICINA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlIntRCena: TFloatField
      DisplayWidth = 8
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlIntRZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      DisplayWidth = 10
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlIntRPOPUST: TFloatField
      DisplayLabel = 'Popust'
      DisplayWidth = 10
      FieldName = 'POPUST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlIntRZNESEK_N: TFloatField
      DisplayLabel = 'Promet'
      DisplayWidth = 10
      FieldName = 'ZNESEK_N'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlIntRPOPUST_N: TFloatField
      DisplayLabel = 'Neto popust'
      DisplayWidth = 10
      FieldName = 'POPUST_N'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlIntRZNESEK_NN: TFloatField
      DisplayLabel = 'Neto promet'
      DisplayWidth = 10
      FieldName = 'ZNESEK_NN'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlIntRTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
      Visible = False
    end
  end
  object sqlOsnova: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select RACUNI.DOKUMENT_ID, RACUNI.RACUN_ID, RACUNI.RACUN_ZAP, RA' +
        'CUNI.OBRAT_ID,'
      '       RACUNI.DATUM_RACUNA, RACUNI.TIP_PLACILO_ID,'
      '       PLACILO.TIP_PLACILO, '
      
        '       RACUNI_PLACILA.PARTNER_ID as PART_ID, PARTNER.NAZIV as PA' +
        'RTNER,'
      '       DN_GL.DN_ID, SUBSTR(DN_GL.NAZIV,1,50) as DELOVNI_NALOG,'
      '       RACUN_STORITVE.VRSTA_STORITVE,'
      '       RACUN_STORITVE.STORITEV_ID, STORITEV.NAZIV as STORITEV,'
      '       RACUN_STORITVE.KOLICINA, RACUN_STORITVE.CENA_SIT,'
      
        '       RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT as ZNES' +
        'EK,'
      '       RACUN_STORITVE.VREDNOST_POPUSTA as POPUST,'
      
        '       round(RACUN_STORITVE.VREDNOST_POPUSTA / ((100 + RACUN_STO' +
        'RITVE.DAVEK_PROC)/100),2) as POPUST_N,'
      
        '       round((RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT)' +
        ' / ((100 + RACUN_STORITVE.DAVEK_PROC)/100),2) as ZNESEK_N'
      
        'from RACUNI_PLACILA, RACUNI, RACUN_STORITVE, PLACILO, PARTNER, D' +
        'N_GL, STORITEV'
      'where RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+)'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+)'
      '  and RACUNI_PLACILA.STAT_NALOG = DN_GL.DN_AI(+)'
      '  and RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+)'
      '  and RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID'
      '  and RACUNI_PLACILA.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI_PLACILA.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.STATUS in (1,2)'
      
        '  and (PLACILO.METODA = 7 OR (1=:VsaPlac AND RACUNI_PLACILA.STAT' +
        '_NALOG is not null))'
      '  and RACUNI.DATUM_RACUNA >= :DatOd'
      '  and RACUNI.DATUM_RACUNA <= :DatDo'
      '  and RACUNI.OBRAT_ID >= :ObratOd'
      '  and RACUNI.OBRAT_ID <= :ObratDo')
    Left = 814
    Top = 88
    ParamData = <
      item
        Name = 'VsaPlac'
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
  end
end
