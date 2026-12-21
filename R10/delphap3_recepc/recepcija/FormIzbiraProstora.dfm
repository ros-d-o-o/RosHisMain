object frmIzbiraProstora: TfrmIzbiraProstora
  Left = 501
  Top = 166
  Caption = 'Izbira prostora'
  ClientHeight = 463
  ClientWidth = 1101
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 444
    Width = 1101
    Height = 19
    Panels = <>
    ExplicitTop = 443
    ExplicitWidth = 1097
  end
  object Panel1: TPanel
    Left = 0
    Top = 409
    Width = 1101
    Height = 35
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitTop = 408
    ExplicitWidth = 1097
    DesignSize = (
      1101
      35)
    object BitBtn1: TBitBtn
      Left = 935
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Potrdi'
      Default = True
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000C0E0A1500000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000031362652909E6FF32D32234C000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000003136265292A272F997A776FF92A272F92B3022490000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000003136265292A272F997A776FF97A776FF97A776FF93A173F82B2F
        2148000000000000000000000000000000000000000000000000000000000000
        00003136265392A272F997A776FF909F70F54951397B93A173F897A776FF93A1
        73F82B2F21480000000000000000000000000000000000000000000000000506
        0409839165DD97A776FF909F70F5262A1E40000000002B2F214893A173F897A7
        76FF93A173F82B30224900000000000000000000000000000000000000000000
        000015171023808D64D8262A1E400000000000000000000000002B2F214893A1
        73F897A776FF93A173F82B302249000000000000000000000000000000000000
        0000000000000202010300000000000000000000000000000000000000002B2F
        214893A173F897A776FF93A173F82B3022490000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00002B2F214893A173F897A776FF93A173F82B30224900000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000002B2F214893A173F897A776FF76825BC701010001000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000002B2F214874825CC60B0C081200000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000010100010000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
      ModalResult = 1
      TabOrder = 0
      ExplicitLeft = 931
    end
    object btnCancel: TBitBtn
      Left = 1016
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Prekli'#269'i'
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        200000000000000400000000000000000000000000000000000000000000131C
        3C471E2B5F700000000000000000000000000000000000000000000000000000
        00000000000000000000000000001F2D6375131C3C4700000000131C3C474260
        CFF64463D8FF1F2D617300000000000000000000000000000000000000000000
        00000000000000000000202E65774463D8FF4260D0F7131C3C472130687B4463
        D8FF4463D8FF4463D8FF1F2D6173000000000000000000000000000000000000
        000000000000202E65774463D8FF4463D8FF4463D8FF212F677A000000002231
        6C7F4463D8FF4463D8FF4463D8FF1F2D61730000000000000000000000000000
        0000202E65774463D8FF4463D8FF4463D8FF22316B7E00000000000000000000
        000022316C7F4463D8FF4463D8FF4463D8FF1F2D61730000000000000000202E
        65774463D8FF4463D8FF4463D8FF22316B7E0000000000000000000000000000
        00000000000022316C7F4463D8FF4463D8FF4463D8FF1F2D6173202E65774463
        D8FF4463D8FF4463D8FF22316B7E000000000000000000000000000000000000
        0000000000000000000022316C7F4463D8FF4463D8FF4463D8FF4463D8FF4463
        D8FF4463D8FF22316B7E00000000000000000000000000000000000000000000
        000000000000000000000000000022316C7F4463D8FF4463D8FF4463D8FF4463
        D8FF22316B7E0000000000000000000000000000000000000000000000000000
        0000000000000000000000000000202E65774463D8FF4463D8FF4463D8FF4463
        D8FF1F2D62740000000000000000000000000000000000000000000000000000
        00000000000000000000202E65774463D8FF4463D8FF4463D8FF4463D8FF4463
        D8FF4463D8FF1F2D627400000000000000000000000000000000000000000000
        000000000000202E65774463D8FF4463D8FF4463D8FF22316B7E22316C7F4463
        D8FF4463D8FF4463D8FF1F2D6274000000000000000000000000000000000000
        0000202E65774463D8FF4463D8FF4463D8FF21316A7D00000000000000002231
        6C7F4463D8FF4463D8FF4463D8FF1F2D6274000000000000000000000000202E
        65774463D8FF4463D8FF4463D8FF21316A7D0000000000000000000000000000
        000022316C7F4463D8FF4463D8FF4463D8FF1F2D6274000000001F2D63754463
        D8FF4463D8FF4463D8FF21316A7D000000000000000000000000000000000000
        00000000000022316C7F4463D8FF4463D8FF4463D8FF1E2C6172151E414D4161
        D3F94463D8FF21316A7D00000000000000000000000000000000000000000000
        0000000000000000000022316C7F4463D8FF4161D3F9151E424E00000000151E
        414D212F677A0000000000000000000000000000000000000000000000000000
        00000000000000000000000000002130687B151E414D00000000}
      ModalResult = 2
      TabOrder = 1
      ExplicitLeft = 1012
    end
  end
  object DBGrid1: TwwDBGrid
    Left = 0
    Top = 41
    Width = 1101
    Height = 368
    Selected.Strings = (
      'PROSTOR_ID'#9'9'#9'Prostor'#9#9
      'Status'#9'14'#9'Status'#9#9
      'StatusR'#9'14'#9'Status'#9#9
      'ProstaOd'#9'12'#9'Prosta od'#9#9
      'ProstaDo'#9'12'#9'Prosta do'#9#9
      'TIP_PROSTORA'#9'20'#9'Tip prostora'#9'F'
      'NADSTROPJE'#9'6'#9'Nadstrop.'#9#9
      'OPIS_LEGE'#9'30'#9'Opis lege'#9#9
      'OPREMA'#9'30'#9'Oprema'#9#9)
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsProstori
    MultiSelectOptions = [msoAutoUnselect, msoShiftSelect]
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnCalcCellColors = DBGrid1CalcCellColors
    OnDblClick = DBGrid1DblClick
    ExplicitWidth = 1097
    ExplicitHeight = 367
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 1101
    Height = 41
    Align = alTop
    TabOrder = 3
    ExplicitWidth = 1097
    object edSearch: TEdit
      Left = 8
      Top = 9
      Width = 121
      Height = 24
      Enabled = False
      TabOrder = 0
      OnChange = edSearchChange
    end
    object CheckBox1: TCheckBox
      Left = 336
      Top = 13
      Width = 170
      Height = 17
      Caption = 'Prika'#382'i samo proste sobe'
      Checked = True
      State = cbChecked
      TabOrder = 2
      OnClick = CheckBox1Click
    end
    object CheckBox2: TCheckBox
      Left = 526
      Top = 13
      Width = 170
      Height = 17
      Caption = 'Prika'#382'i zakupljene sobe'
      Checked = True
      State = cbChecked
      TabOrder = 3
      OnClick = CheckBox1Click
    end
    object CheckBox3: TCheckBox
      Left = 148
      Top = 13
      Width = 170
      Height = 17
      Caption = 'Prika'#382'i vse tipe prostorov'
      TabOrder = 1
      OnClick = CheckBox1Click
    end
  end
  object sqlProstori: TFDQuery
    OnCalcFields = sqlProstoriCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select I.TIP_PROSTOR_ID,I.PROSTOR_ID,'
      '       TIP_PROSTOR.NAZIV as TIP_PROSTORA,'
      '       Z,R,Zasedeno,'
      '       Z_M,Z_Z, P_M,P_Z, R_M,R_Z,'
      
        '       Nadstropje,Opis_Lege,Oprema,Status_prostor,Dat_neuporab_o' +
        'd,Dat_neuporab_do,Status_N,'
      '       0.0 as Zakupljena,  0.0 as Blokirana'
      'from'
      '(SELECT INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID,'
      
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
      'FROM INVERTI,PROSTOR'
      'WHERE INVERTI.OBRAT_ID=:Obrat AND'
      '      INVERTI.OBRAT_ID=PROSTOR.OBRAT_ID AND'
      '      0 = PROSTOR.VRSTA_PROSTORA AND'
      '      INVERTI.PROSTOR_ID = PROSTOR.PROSTOR_ID AND'
      '      INVERTI.PROSTOR_ID<>0 AND'
      '      INVERTI.DATUM>=:DatOd AND'
      '      INVERTI.DATUM<:DatDo AND'
      '      INVERTI.TIP_PROSTOR_ID=:Tip'
      'group by INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID,'
      '         PROSTOR.NADSTROPJE, PROSTOR.OPIS_LEGE, PROSTOR.OPREMA,'
      
        '         PROSTOR.STATUS_PROSTOR, PROSTOR.DAT_NEUPORAB_OD, PROSTO' +
        'R.DAT_NEUPORAB_DO, PROSTOR.STATUS_N) I,'
      ' TIP_PROSTOR'
      'where I.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and TIP_PROSTOR.VRSTA_PROSTORA = 0'
      '  and I.Zasedeno=0'
      'ORDER BY PROSTOR_ID')
    Left = 334
    Top = 78
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Tip'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlProstoriPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prostor'
      DisplayWidth = 9
      FieldName = 'PROSTOR_ID'
    end
    object sqlProstoriStatus: TStringField
      DisplayWidth = 14
      FieldKind = fkCalculated
      FieldName = 'Status'
      Calculated = True
    end
    object sqlProstoriStatusR: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 14
      FieldKind = fkCalculated
      FieldName = 'StatusR'
      Calculated = True
    end
    object sqlProstoriProstaOd: TDateField
      DisplayLabel = 'Prosta od'
      DisplayWidth = 12
      FieldKind = fkCalculated
      FieldName = 'ProstaOd'
      Calculated = True
    end
    object sqlProstoriProstaDo: TDateField
      DisplayLabel = 'Prosta do'
      DisplayWidth = 12
      FieldKind = fkCalculated
      FieldName = 'ProstaDo'
      Calculated = True
    end
    object sqlProstoriTIP_PROSTORA: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 20
      FieldName = 'TIP_PROSTORA'
      Origin = 'TIP_PROSTORA'
      Required = True
      Size = 30
    end
    object sqlProstoriNADSTROPJE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Nadstrop.'
      DisplayWidth = 6
      FieldName = 'NADSTROPJE'
    end
    object sqlProstoriOPIS_LEGE: TStringField
      DisplayLabel = 'Opis lege'
      DisplayWidth = 30
      FieldName = 'OPIS_LEGE'
      Size = 30
    end
    object sqlProstoriOPREMA: TStringField
      DisplayLabel = 'Oprema'
      DisplayWidth = 30
      FieldName = 'OPREMA'
      Size = 30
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
    object sqlProstoriSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'
      Visible = False
    end
    object sqlProstoriDAT_NEUPORAB_DO: TDateTimeField
      FieldName = 'DAT_NEUPORAB_DO'
      Visible = False
    end
    object sqlProstoriDAT_NEUPORAB_OD: TDateTimeField
      FieldName = 'DAT_NEUPORAB_OD'
      Visible = False
    end
    object sqlProstoriSTATUS_N: TFloatField
      FieldName = 'STATUS_N'
      Visible = False
    end
  end
  object dsProstori: TwwDataSource
    DataSet = sqlProstori
    Left = 398
    Top = 78
  end
  object sqlP_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        '(SELECT INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID, INVERTI.KAPAC' +
        'ITETA,'
      
        '        Max(INVERTI.ZASEDENO) Z, Max(INVERTI.REZERVIRANO)+Max(IN' +
        'VERTI.POTRJENO) R,'
      
        '        Max(case when INVERTI.ZASEDENO_M+INVERTI.ZASEDENO_Z>INVE' +
        'RTI.ZASEDENO then INVERTI.ZASEDENO_M+INVERTI.ZASEDENO_Z else INV' +
        'ERTI.ZASEDENO end +'
      
        '            case when INVERTI.REZERVIRANO_M+REZERVIRANO_Z>INVERT' +
        'I.REZERVIRANO then INVERTI.REZERVIRANO_M+REZERVIRANO_Z else INVE' +
        'RTI.REZERVIRANO end +'
      
        '            case when INVERTI.POTRJENO_M+POTRJENO_Z>INVERTI.POTR' +
        'JENO then INVERTI.POTRJENO_M+POTRJENO_Z else INVERTI.POTRJENO en' +
        'd) as Zasedeno,'
      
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
      'FROM INVERTI,PROSTOR'
      'WHERE INVERTI.OBRAT_ID=:Obrat AND'
      '      INVERTI.OBRAT_ID=PROSTOR.OBRAT_ID AND'
      '      0 = PROSTOR.VRSTA_PROSTORA AND'
      '      INVERTI.PROSTOR_ID = PROSTOR.PROSTOR_ID AND'
      '      INVERTI.PROSTOR_ID<>0 AND'
      '      INVERTI.DATUM>=:DatOd AND'
      '      INVERTI.DATUM<:DatDo AND'
      '      (INVERTI.TIP_PROSTOR_ID=:Tip OR 0=:Tip)'
      
        'group by INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID,INVERTI.KAPAC' +
        'ITETA,'
      '         PROSTOR.NADSTROPJE, PROSTOR.OPIS_LEGE, PROSTOR.OPREMA,'
      
        '         PROSTOR.STATUS_PROSTOR, PROSTOR.DAT_NEUPORAB_OD, PROSTO' +
        'R.DAT_NEUPORAB_DO, PROSTOR.STATUS_N'
      ') I')
    Left = 482
    Top = 78
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Tip'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlP_osn_vsi: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select TIP_PROSTOR_ID,PROSTOR_ID,TIP_PROSTORA,'
      '       Z,R,Zasedeno,'
      '       Z_M,Z_Z, P_M,P_Z, R_M,R_Z,'
      
        '       Nadstropje,Opis_Lege,Oprema,Status_prostor,Dat_neuporab_o' +
        'd,Dat_neuporab_do,Status_N,'
      '       0.0 as Zakupljena, 0.0 as Blokirana'
      'from'
      
        '(SELECT INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID, TIP_PROSTOR.N' +
        'AZIV as TIP_PROSTORA,'
      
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
      '      0 = PROSTOR.VRSTA_PROSTORA AND'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND'
      '      INVERTI.PROSTOR_ID = PROSTOR.PROSTOR_ID AND'
      '      INVERTI.PROSTOR_ID<>0 AND'
      '      INVERTI.DATUM>=:DatOd AND'
      '      INVERTI.DATUM<:DatDo'
      
        'group by INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID,TIP_PROSTOR.N' +
        'AZIV,'
      '         PROSTOR.NADSTROPJE, PROSTOR.OPIS_LEGE, PROSTOR.OPREMA,'
      
        '         PROSTOR.STATUS_PROSTOR, PROSTOR.DAT_NEUPORAB_OD, PROSTO' +
        'R.DAT_NEUPORAB_DO, PROSTOR.STATUS_N'
      ') I')
    Left = 564
    Top = 78
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
  object sqlP_osn_zakup: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        '(SELECT INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID, TIP_PROSTOR.N' +
        'AZIV as TIP_PROSTORA,'
      '        INVERTI.KAPACITETA,'
      
        '        Max(INVERTI.ZASEDENO) Z, Max(INVERTI.REZERVIRANO)+Max(IN' +
        'VERTI.POTRJENO) R,'
      
        '        Max(INVERTI.ZASEDENO)+Max(INVERTI.REZERVIRANO)+Max(INVER' +
        'TI.POTRJENO) as Zasedeno,'
      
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
      'FROM INVERTI,PROSTOR, ZAKUP,TIP_PROSTOR'
      'WHERE ZAKUP.PROSTOR_ID = INVERTI.PROSTOR_ID and'
      '      ZAKUP.DATUM_DO > :DatDo and'
      '      ZAKUP.DATUM_OD <= :DatOd and'
      '      ZAKUP.OBRAT_ID = INVERTI.OBRAT_ID and'
      '      ZAKUP.POGODBA_ID = :Pog and'
      '      INVERTI.OBRAT_ID=:Obrat AND'
      '      INVERTI.OBRAT_ID=PROSTOR.OBRAT_ID AND'
      '      0 = PROSTOR.VRSTA_PROSTORA AND'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND'
      '      INVERTI.PROSTOR_ID = PROSTOR.PROSTOR_ID AND'
      '      INVERTI.PROSTOR_ID<>0 AND'
      '      INVERTI.DATUM>=:DatOd AND'
      '      INVERTI.DATUM<:DatDo AND'
      '      INVERTI.TIP_PROSTOR_ID=:Tip'
      
        'group by INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID,TIP_PROSTOR.N' +
        'AZIV,INVERTI.KAPACITETA,'
      '         PROSTOR.NADSTROPJE, PROSTOR.OPIS_LEGE, PROSTOR.OPREMA,'
      
        '         PROSTOR.STATUS_PROSTOR, PROSTOR.DAT_NEUPORAB_OD, PROSTO' +
        'R.DAT_NEUPORAB_DO, PROSTOR.STATUS_N'
      ') I')
    Left = 480
    Top = 138
    ParamData = <
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Pog'
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Tip'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlPosP_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select P.TIP_PROSTOR_ID, PROSTOR_ID, TIP_PROSTOR.NAZIV as TIP_PR' +
        'OSTORA,'
      '       0.0 as Z, 0.0 as R, 0.0 as Zasedeno,'
      
        '       0.0 as Z_M, 0.0 as Z_Z, 0.0 as P_M, 0.0 as P_Z, 0.0 as R_' +
        'M, 0.0 as R_Z,'
      
        '       NADSTROPJE,OPIS_LEGE,OPREMA,STATUS_PROSTOR,DAT_NEUPORAB_O' +
        'D,DAT_NEUPORAB_DO,STATUS_N,'
      '       0.0 as Zakupljena,  0.0 as Blokirana'
      'from PROSTOR P, TIP_PROSTOR'
      'where P.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and P.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      '  and P.VRSTA_PROSTORA=1'
      '  and P.OBRAT_ID=:Obrat'
      '  and P.TIP_PROSTOR_ID=:Tip'
      'order by PROSTOR_ID')
    Left = 484
    Top = 210
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Tip'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
end
