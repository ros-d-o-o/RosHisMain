object frmRoomingRez: TfrmRoomingRez
  Left = 156
  Top = 216
  Caption = 'Razporeditev sob po rezervacijah'
  ClientHeight = 497
  ClientWidth = 905
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 615
    Top = 45
    Width = 5
    Height = 401
    Align = alRight
    ExplicitHeight = 408
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 905
    Height = 45
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 16
      Top = 14
      Width = 26
      Height = 13
      Caption = 'Obrat'
    end
    object Label3: TLabel
      Left = 254
      Top = 14
      Width = 52
      Height = 13
      Caption = 'Od datuma'
    end
    object Label4: TLabel
      Left = 412
      Top = 14
      Width = 52
      Height = 13
      Caption = 'Od datuma'
    end
    object btnRefresh: TSpeedButton
      Left = 578
      Top = 9
      Width = 21
      Height = 22
      Hint = 'Osve'#382'i pregled zasedenosti po tipih prostorov'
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
      ParentShowHint = False
      ShowHint = True
      OnClick = btnRefreshClick
    end
    object cbObrat: TComboBox
      Left = 47
      Top = 10
      Width = 200
      Height = 21
      Style = csDropDownList
      ItemHeight = 0
      TabOrder = 0
      TabStop = False
      OnChange = cbObratChange
    end
    object DatumOd: TwwDBDateTimePicker
      Left = 311
      Top = 10
      Width = 97
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 1
      DisplayFormat = 'DD.MM.YYYY'
      OnChange = DatumOdChange
    end
    object DatumDo: TwwDBDateTimePicker
      Left = 469
      Top = 10
      Width = 97
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 2
      DisplayFormat = 'DD.MM.YYYY'
      OnChange = DatumDoChange
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 478
    Width = 905
    Height = 19
    Panels = <>
    ExplicitTop = 485
  end
  object Panel2: TPanel
    Left = 0
    Top = 446
    Width = 905
    Height = 32
    Align = alBottom
    TabOrder = 2
    ExplicitTop = 453
    object BitBtn1: TBitBtn
      Left = 638
      Top = 3
      Width = 75
      Height = 25
      Caption = 'Close'
      TabOrder = 0
      Kind = bkClose
    end
  end
  object ScrollBox1: TScrollBox
    Left = 620
    Top = 45
    Width = 285
    Height = 401
    Align = alRight
    TabOrder = 3
    ExplicitHeight = 408
    object DBGrid1: TwwDBGrid
      Left = 0
      Top = 28
      Width = 281
      Height = 351
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      Align = alClient
      DataSource = dsProstori
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      TitleLines = 1
      TitleButtons = True
      OnCalcCellColors = DBGrid1CalcCellColors
      OnCalcTitleAttributes = DBGrid1CalcTitleAttributes
      OnTitleButtonClick = DBGrid1TitleButtonClick
      OnDblClick = DBGrid1DblClick
      OnKeyDown = DBGrid1KeyDown
    end
    object Panel3: TPanel
      Left = 0
      Top = 0
      Width = 281
      Height = 28
      Align = alTop
      TabOrder = 1
      object SpeedButton1: TSpeedButton
        Left = 146
        Top = 3
        Width = 21
        Height = 22
        Hint = 'Osve'#382'i pregled zasedenosti po tipih prostorov'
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
        ParentShowHint = False
        ShowHint = True
        OnClick = SpeedButton1Click
      end
      object CheckBox1: TCheckBox
        Left = 15
        Top = 6
        Width = 100
        Height = 17
        Caption = 'Prika'#382'i vse sobe'
        TabOrder = 0
        OnClick = CheckBox1Click
      end
    end
    object Panel4: TPanel
      Left = 0
      Top = 379
      Width = 281
      Height = 25
      Align = alBottom
      TabOrder = 2
      object edSearch: TEdit
        Left = 15
        Top = 2
        Width = 118
        Height = 21
        Enabled = False
        TabOrder = 0
        Text = 'edSearch'
        OnChange = edSearchChange
      end
    end
  end
  object ScrollBox2: TScrollBox
    Left = 0
    Top = 45
    Width = 615
    Height = 401
    Align = alClient
    TabOrder = 4
    ExplicitHeight = 408
    object Panel5: TPanel
      Left = 0
      Top = 379
      Width = 611
      Height = 25
      Align = alBottom
      TabOrder = 0
      object Label1: TLabel
        Left = 20
        Top = 6
        Width = 34
        Height = 13
        Caption = 'Iskanje'
      end
      object fldSearch: TEdit
        Left = 72
        Top = 2
        Width = 121
        Height = 21
        CharCase = ecUpperCase
        Enabled = False
        TabOrder = 0
        Text = 'FLDSEARCH'
        OnChange = fldSearchChange
      end
    end
    object DBGrid2: TwwDBGrid
      Left = 0
      Top = 28
      Width = 611
      Height = 351
      Selected.Strings = (
        'REZERVACIJA_ID'#9'6'#9'Rez'#9'F'
        'DOLOCILO_ID'#9'3'#9'Dol'#9'F'
        'Stat_rez'#9'8'#9'Status'#9'F'
        'NAZIV_OSEBA'#9'32'#9'Oseba'#9'F'
        'NazivPart'#9'26'#9'Partner'#9'F'
        'DATUM_ZAC'#9'10'#9'Prihod'#9'F'
        'DATUM_KON'#9'10'#9'Odhod'#9'F'
        'NAZIV'#9'16'#9'Tip prostora'#9'F'
        'KOLIKO_SOB'#9'5'#9#352't. sob'#9'F'
        'KOLIKO_OSEB'#9'5'#9#352't. oseb'#9'F'
        'PROSTOR_ID'#9'6'#9'Soba'#9'F'
        'OSEB'#9'10'#9'Oseb'#9'F'
        'KORISTI_OSEB'#9'5'#9'Kori'#353#269'eno'#9'F'
        'NAZIV_TG'#9'30'#9'Tip gosta'#9'F'
        'POGODBA_ID'#9'8'#9'Pogodba'#9'F'
        'PARTNER_ID'#9'8'#9'Partner'#9'F'
        'OBRAT_ID'#9'8'#9'Obrat'#9'F'
        'OPOMBA'#9'200'#9'Opomba'#9'F')
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      Align = alClient
      DataSource = dsRezerv
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      TitleLines = 1
      TitleButtons = True
      OnCalcCellColors = DBGrid2CalcCellColors
      OnCalcTitleAttributes = DBGrid2CalcTitleAttributes
      OnTitleButtonClick = DBGrid2TitleButtonClick
      OnDblClick = DBGrid2DblClick
      OnKeyDown = DBGrid2KeyDown
    end
    object Panel6: TPanel
      Left = 0
      Top = 0
      Width = 611
      Height = 28
      Align = alTop
      TabOrder = 2
      object CheckBox2: TCheckBox
        Left = 15
        Top = 6
        Width = 133
        Height = 17
        Caption = 'Prika'#382'i vse rezervacije'
        TabOrder = 0
        OnClick = CheckBox2Click
      end
    end
  end
  object sqlProstori: TFDQuery
    OnCalcFields = sqlProstoriCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select TIP_PROSTOR_ID,PROSTOR_ID,NAZIV,Z,R,Zasedeno,'
      '       Z_M,Z_Z, P_M,P_Z, R_M,R_Z,'
      
        '       Nadstropje,Opis_Lege,Oprema,Status_prostor,Dat_neuporab_o' +
        'd,Dat_neuporab_do,Status_N,'
      '       0.0 as Zakupljena,  0.0 as Blokirana'
      'from'
      
        '(SELECT INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID, TIP_PROSTOR.N' +
        'AZIV,'
      
        '        Sum(INVERTI.ZASEDENO) Z, Sum(INVERTI.REZERVIRANO+INVERTI' +
        '.POTRJENO) R,'
      
        '        Sum(INVERTI.ZASEDENO+INVERTI.REZERVIRANO+INVERTI.POTRJEN' +
        'O) as Zasedeno,'
      
        '        Max(INVERTI.ZASEDENO_M) Z_M, Max(INVERTI.ZASEDENO_Z) Z_Z' +
        ','
      
        '        Max(INVERTI.POTRJENO_M) P_M, Max(INVERTI.POTRJENO_Z) P_Z' +
        ','
      
        '        Max(INVERTI.REZERVIRANO_M) R_M, Max(INVERTI.REZERVIRANO_' +
        'Z) R_Z,'
      '        count(1) N_ZAPISOV,'
      '        PROSTOR.NADSTROPJE, PROSTOR.OPIS_LEGE, PROSTOR.OPREMA,'
      
        '        PROSTOR.STATUS_PROSTOR, PROSTOR.DAT_NEUPORAB_OD, PROSTOR' +
        '.DAT_NEUPORAB_DO, PROSTOR.STATUS_N'
      'FROM INVERTI,PROSTOR,TIP_PROSTOR'
      'WHERE INVERTI.OBRAT_ID=:Obrat AND'
      '      INVERTI.OBRAT_ID=PROSTOR.OBRAT_ID AND'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      0 = PROSTOR.VRSTA_PROSTORA AND'
      '      INVERTI.PROSTOR_ID = PROSTOR.PROSTOR_ID AND'
      '      INVERTI.PROSTOR_ID<>0 AND'
      '      INVERTI.DATUM>=:DatOd AND'
      '      INVERTI.DATUM<:DatDo'
      'group by INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID,'
      
        '         TIP_PROSTOR.NAZIV,PROSTOR.NADSTROPJE, PROSTOR.OPIS_LEGE' +
        ', PROSTOR.OPREMA,'
      
        '         PROSTOR.STATUS_PROSTOR, PROSTOR.DAT_NEUPORAB_OD, PROSTO' +
        'R.DAT_NEUPORAB_DO, PROSTOR.STATUS_N)'
      'where Zasedeno=0'
      'ORDER BY PROSTOR_ID'
      '')
    ValidateWithMask = True
    Left = 754
    Top = 4
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftDateTime
        Name = 'DatOd'
        ParamType = ptUnknown
        Value = 38626d
      end
      item
        DataType = ftDateTime
        Name = 'DatDo'
        ParamType = ptUnknown
        Value = 38655d
      end>
    object sqlProstoriPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      DisplayWidth = 6
      FieldName = 'PROSTOR_ID'
    end
    object sqlProstoriNAZIV: TStringField
      DisplayLabel = 'Tip'
      DisplayWidth = 13
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlProstoriProstaOd: TDateField
      DisplayLabel = 'Prosta od'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'ProstaOd'
      Calculated = True
    end
    object sqlProstoriProstaDo: TDateField
      DisplayLabel = 'Prosta do'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'ProstaDo'
      Calculated = True
    end
    object sqlProstoriStatus: TStringField
      DisplayWidth = 15
      FieldKind = fkCalculated
      FieldName = 'Status'
      Calculated = True
    end
    object sqlProstoriStatusR: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 15
      FieldKind = fkCalculated
      FieldName = 'StatusR'
      Calculated = True
    end
    object sqlProstoriNADSTROPJE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Nadstropje'
      DisplayWidth = 4
      FieldName = 'NADSTROPJE'
    end
    object sqlProstoriOPIS_LEGE: TStringField
      DisplayLabel = 'Opis lege'
      DisplayWidth = 20
      FieldName = 'OPIS_LEGE'
      Size = 30
    end
    object sqlProstoriOPREMA: TStringField
      DisplayLabel = 'Oprema'
      DisplayWidth = 20
      FieldName = 'OPREMA'
      Size = 30
    end
    object sqlProstoriZASEDENO: TFloatField
      DisplayWidth = 10
      FieldName = 'ZASEDENO'
      Visible = False
    end
    object sqlProstoriZ_M: TFloatField
      DisplayWidth = 10
      FieldName = 'Z_M'
      Visible = False
    end
    object sqlProstoriZ_Z: TFloatField
      DisplayWidth = 10
      FieldName = 'Z_Z'
      Visible = False
    end
    object sqlProstoriP_M: TFloatField
      DisplayWidth = 10
      FieldName = 'P_M'
      Visible = False
    end
    object sqlProstoriP_Z: TFloatField
      DisplayWidth = 10
      FieldName = 'P_Z'
      Visible = False
    end
    object sqlProstoriR_M: TFloatField
      DisplayWidth = 10
      FieldName = 'R_M'
      Visible = False
    end
    object sqlProstoriR_Z: TFloatField
      DisplayWidth = 10
      FieldName = 'R_Z'
      Visible = False
    end
    object sqlProstoriZAKUPLJENA: TFloatField
      DisplayWidth = 10
      FieldName = 'ZAKUPLJENA'
      Visible = False
    end
    object sqlProstoriBLOKIRANA: TFloatField
      DisplayWidth = 10
      FieldName = 'BLOKIRANA'
      Visible = False
    end
    object sqlProstoriTIP_PROSTOR_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object sqlProstoriZ: TFloatField
      DisplayWidth = 10
      FieldName = 'Z'
      Visible = False
    end
    object sqlProstoriR: TFloatField
      DisplayWidth = 10
      FieldName = 'R'
      Visible = False
    end
    object sqlProstoriSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'
    end
    object sqlProstoriDAT_NEUPORAB_DO: TDateTimeField
      FieldName = 'DAT_NEUPORAB_DO'
    end
    object sqlProstoriDAT_NEUPORAB_OD: TDateTimeField
      FieldName = 'DAT_NEUPORAB_OD'
    end
    object sqlProstoriSTATUS_N: TFloatField
      FieldName = 'STATUS_N'
    end
  end
  object dsProstori: TwwDataSource
    DataSet = sqlProstori
    Left = 808
    Top = 2
  end
  object sqlP_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        '(SELECT INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID, TIP_PROSTOR.N' +
        'AZIV,'
      
        '        Sum(Abs(INVERTI.ZASEDENO)) Z, Sum(Abs(INVERTI.REZERVIRAN' +
        'O)+Abs(INVERTI.POTRJENO)) R,'
      
        '        Sum(Abs(INVERTI.ZASEDENO)+Abs(INVERTI.REZERVIRANO)+Abs(I' +
        'NVERTI.POTRJENO)) as Zasedeno,'
      
        '        Max(INVERTI.ZASEDENO_M) Z_M, Max(INVERTI.ZASEDENO_Z) Z_Z' +
        ','
      
        '        Max(INVERTI.POTRJENO_M) P_M, Max(INVERTI.POTRJENO_Z) P_Z' +
        ','
      
        '        Max(INVERTI.REZERVIRANO_M) R_M, Max(INVERTI.REZERVIRANO_' +
        'Z) R_Z,'
      '        count(1) N_ZAPISOV,'
      '        PROSTOR.NADSTROPJE, PROSTOR.OPIS_LEGE, PROSTOR.OPREMA,'
      
        '        PROSTOR.STATUS_PROSTOR, PROSTOR.DAT_NEUPORAB_OD, PROSTOR' +
        '.DAT_NEUPORAB_DO, PROSTOR.STATUS_N'
      'FROM INVERTI,PROSTOR,TIP_PROSTOR'
      'WHERE INVERTI.OBRAT_ID=:Obrat AND'
      '      INVERTI.OBRAT_ID=PROSTOR.OBRAT_ID AND'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      0 = PROSTOR.VRSTA_PROSTORA AND'
      '      INVERTI.PROSTOR_ID = PROSTOR.PROSTOR_ID AND'
      '      INVERTI.PROSTOR_ID<>0 AND'
      '      INVERTI.DATUM>=:DatOd AND'
      '      INVERTI.DATUM<:DatDo'
      
        'group by INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID,TIP_PROSTOR.N' +
        'AZIV,'
      '         PROSTOR.NADSTROPJE, PROSTOR.OPIS_LEGE, PROSTOR.OPREMA,'
      
        '         PROSTOR.STATUS_PROSTOR, PROSTOR.DAT_NEUPORAB_OD, PROSTO' +
        'R.DAT_NEUPORAB_DO, PROSTOR.STATUS_N) Tabela')
    ValidateWithMask = True
    Left = 858
    Top = 2
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatDo'
        ParamType = ptUnknown
      end>
  end
  object sqlRezerv: TFDQuery
    OnCalcFields = sqlRezervCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT REZERV_DOLOCILA.REZERVACIJA_ID, REZERV_DOLOCILA.DOLOCILO_' +
        'ID,'
      '       REZERVACIJA.STATUS as STATUS_R, REZERV_DOLOCILA.STATUS,'
      
        '       REZERV_DOLOCILA.NAZIV_OSEBA, REZERV_DOLOCILA.DATUM_ZAC, R' +
        'EZERV_DOLOCILA.DATUM_KON,'
      '       REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.NAZIV,'
      
        '       REZERV_DOLOCILA.KOLIKO_SOB, REZERV_DOLOCILA.KOLIKO_OSEB, ' +
        'REZERV_DOLOCILA.KORISTI_OSEB,'
      
        '       REZERV_PROSTORI.PROSTOR_ID, REZERV_PROSTORI.KOLIKO_OSEB a' +
        's OSEB,'
      '       REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as Naziv_TG,'
      
        '       REZERVACIJA.POGODBA_ID, REZERVACIJA.PARTNER_ID, REZERV_DO' +
        'LOCILA.OBRAT_ID,'
      '       REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.SPOL,'
      '       REZERV_DOLOCILA.OPOMBA, S.CNT'
      
        'FROM REZERVACIJA, REZERV_DOLOCILA, REZERV_PROSTORI, TIP_PROSTOR,' +
        ' TIP_GOST,'
      
        '     (select REZERV_PROSTORI.REZERVACIJA_ID,REZERV_PROSTORI.DOLO' +
        'CILO_ID, count(1) CNT'
      '      from REZERV_DOLOCILA,REZERV_PROSTORI'
      
        '      where REZERV_PROSTORI.REZERVACIJA_ID = REZERV_DOLOCILA.REZ' +
        'ERVACIJA_ID'
      
        '        AND REZERV_PROSTORI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCI' +
        'LO_ID'
      '        AND REZERV_DOLOCILA.OBRAT_ID = :Obrat'
      '        AND REZERV_DOLOCILA.DATUM_ZAC >= :DatOd'
      '        AND REZERV_DOLOCILA.DATUM_ZAC <= :DatDo'
      
        '      group by REZERV_PROSTORI.REZERVACIJA_ID,REZERV_PROSTORI.DO' +
        'LOCILO_ID) S'
      
        'WHERE REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_I' +
        'D'
      
        '  AND REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_PROSTORI.REZERVACI' +
        'JA_ID(+)'
      
        '  AND REZERV_DOLOCILA.DOLOCILO_ID = REZERV_PROSTORI.DOLOCILO_ID(' +
        '+)'
      '  AND REZERV_DOLOCILA.REZERVACIJA_ID = S.REZERVACIJA_ID(+)'
      '  AND REZERV_DOLOCILA.DOLOCILO_ID = S.DOLOCILO_ID(+)'
      '  AND REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  AND TIP_PROSTOR.VRSTA_PROSTORA = 0'
      '  AND REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID'
      '  AND REZERV_DOLOCILA.OBRAT_ID = :Obrat'
      '  AND REZERV_DOLOCILA.DATUM_ZAC >= :DatOd'
      '  AND REZERV_DOLOCILA.DATUM_ZAC <= :DatDo'
      '  AND REZERV_DOLOCILA.KOLIKO_SOB > nvl(S.CNT,0)'
      'ORDER BY'
      ' REZERV_DOLOCILA.REZERVACIJA_ID, REZERV_DOLOCILA.DOLOCILO_ID'
      '')
    ValidateWithMask = True
    Left = 606
    Top = 2
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftDate
        Name = 'DatOd'
        ParamType = ptUnknown
        Value = 38626d
      end
      item
        DataType = ftDate
        Name = 'DatDo'
        ParamType = ptUnknown
        Value = 38655d
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftDate
        Name = 'DatOd'
        ParamType = ptUnknown
        Value = 38626d
      end
      item
        DataType = ftDate
        Name = 'DatDo'
        ParamType = ptUnknown
        Value = 38655d
      end>
    object sqlRezervREZERVACIJA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Rez'
      DisplayWidth = 6
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlRezervDOLOCILO_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Dol'
      DisplayWidth = 3
      FieldName = 'DOLOCILO_ID'
    end
    object sqlRezervStat_rez: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 8
      FieldKind = fkCalculated
      FieldName = 'Stat_rez'
      Calculated = True
    end
    object sqlRezervNAZIV_OSEBA: TStringField
      DisplayLabel = 'Oseba'
      DisplayWidth = 32
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlRezervNazivPart: TStringField
      DisplayLabel = 'Partner'
      DisplayWidth = 26
      FieldKind = fkCalculated
      FieldName = 'NazivPart'
      Calculated = True
    end
    object sqlRezervDATUM_ZAC: TDateTimeField
      DisplayLabel = 'Prihod'
      DisplayWidth = 10
      FieldName = 'DATUM_ZAC'
    end
    object sqlRezervDATUM_KON: TDateTimeField
      DisplayLabel = 'Odhod'
      DisplayWidth = 10
      FieldName = 'DATUM_KON'
    end
    object sqlRezervNAZIV: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 16
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlRezervKOLIKO_SOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352't. sob'
      DisplayWidth = 5
      FieldName = 'KOLIKO_SOB'
    end
    object sqlRezervKOLIKO_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352't. oseb'
      DisplayWidth = 5
      FieldName = 'KOLIKO_OSEB'
    end
    object sqlRezervPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      DisplayWidth = 6
      FieldName = 'PROSTOR_ID'
    end
    object sqlRezervOSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Oseb'
      DisplayWidth = 10
      FieldName = 'OSEB'
    end
    object sqlRezervKORISTI_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Kori'#353#269'eno'
      DisplayWidth = 5
      FieldName = 'KORISTI_OSEB'
    end
    object sqlRezervNAZIV_TG: TStringField
      DisplayLabel = 'Tip gosta'
      DisplayWidth = 30
      FieldName = 'NAZIV_TG'
      Size = 30
    end
    object sqlRezervPOGODBA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Pogodba'
      DisplayWidth = 8
      FieldName = 'POGODBA_ID'
    end
    object sqlRezervPARTNER_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Partner'
      DisplayWidth = 8
      FieldName = 'PARTNER_ID'
    end
    object sqlRezervOBRAT_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Obrat'
      DisplayWidth = 8
      FieldName = 'OBRAT_ID'
    end
    object sqlRezervOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 200
      FieldName = 'OPOMBA'
      Size = 255
    end
    object sqlRezervSTATUS: TStringField
      DisplayLabel = 'S'
      DisplayWidth = 2
      FieldName = 'STATUS'
      Visible = False
      Size = 1
    end
    object sqlRezervSTATUS_R: TStringField
      DisplayWidth = 1
      FieldName = 'STATUS_R'
      Visible = False
      Size = 1
    end
    object sqlRezervTIP_PROSTORA: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROSTORA'
      Visible = False
    end
    object sqlRezervTIP_GOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_GOST_ID'
      Visible = False
    end
    object sqlRezervALI_ZASEDA_LEZ: TStringField
      DisplayWidth = 1
      FieldName = 'ALI_ZASEDA_LEZ'
      Visible = False
      Size = 1
    end
    object sqlRezervSPOL: TStringField
      DisplayWidth = 1
      FieldName = 'SPOL'
      Visible = False
      Size = 1
    end
    object sqlRezervCNT: TFloatField
      FieldName = 'CNT'
      Visible = False
    end
  end
  object dsRezerv: TwwDataSource
    DataSet = sqlRezerv
    Left = 656
    Top = 2
  end
end
