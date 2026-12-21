object frmIzbiraProstora: TfrmIzbiraProstora
  Left = 501
  Top = 166
  Caption = 'Izbira prostora'
  ClientHeight = 378
  ClientWidth = 832
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 359
    Width = 832
    Height = 19
    Panels = <>
    ExplicitWidth = 660
  end
  object Panel1: TPanel
    Left = 0
    Top = 318
    Width = 832
    Height = 41
    Align = alBottom
    TabOrder = 1
    ExplicitWidth = 660
    object BitBtn1: TBitBtn
      Left = 184
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkOK
    end
    object btnCancel: TBitBtn
      Left = 292
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object DBGrid1: TwwDBGrid
    Left = 0
    Top = 41
    Width = 832
    Height = 277
    IniAttributes.Delimiter = ';;'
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
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnCalcCellColors = DBGrid1CalcCellColors
    OnDblClick = DBGrid1DblClick
    ExplicitWidth = 660
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 832
    Height = 41
    Align = alTop
    TabOrder = 3
    ExplicitWidth = 660
    object edSearch: TEdit
      Left = 24
      Top = 12
      Width = 121
      Height = 21
      Enabled = False
      TabOrder = 0
      OnChange = edSearchChange
    end
    object CheckBox1: TCheckBox
      Left = 174
      Top = 12
      Width = 133
      Height = 17
      Caption = 'Prika'#382'i vse sobe tipa'
      TabOrder = 1
      OnClick = CheckBox1Click
    end
    object CheckBox2: TCheckBox
      Left = 310
      Top = 12
      Width = 133
      Height = 17
      Caption = 'Prika'#382'i zakupljene sobe'
      Checked = True
      State = cbChecked
      TabOrder = 2
      OnClick = CheckBox1Click
    end
  end
  object sqlProstori: TFDQuery
    OnCalcFields = sqlProstoriCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select TIP_PROSTOR_ID,PROSTOR_ID,Z,R,Zasedeno,'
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
        'R.DAT_NEUPORAB_DO, PROSTOR.STATUS_N)'
      'where Zasedeno=0'
      'ORDER BY PROSTOR_ID'
      '')
    ValidateWithMask = True
    Left = 334
    Top = 78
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
      end
      item
        DataType = ftInteger
        Name = 'Tip'
        ParamType = ptUnknown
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
      '      INVERTI.TIP_PROSTOR_ID=:Tip'
      
        'group by INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID,INVERTI.KAPAC' +
        'ITETA,'
      '         PROSTOR.NADSTROPJE, PROSTOR.OPIS_LEGE, PROSTOR.OPREMA,'
      
        '         PROSTOR.STATUS_PROSTOR, PROSTOR.DAT_NEUPORAB_OD, PROSTO' +
        'R.DAT_NEUPORAB_DO, PROSTOR.STATUS_N'
      ') Tabela')
    ValidateWithMask = True
    Left = 482
    Top = 78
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
      end
      item
        DataType = ftInteger
        Name = 'Tip'
        ParamType = ptUnknown
      end>
  end
  object sqlP_osn_vsi: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select TIP_PROSTOR_ID,PROSTOR_ID,Z,R,Zasedeno,'
      '       Z_M,Z_Z, P_M,P_Z, R_M,R_Z,'
      
        '       Nadstropje,Opis_Lege,Oprema,Status_prostor,Dat_neuporab_o' +
        'd,Dat_neuporab_do,Status_N,'
      '       0.0 as Zakupljena, 0.0 as Blokirana'
      'from'
      '(SELECT INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID,'
      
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
      'FROM INVERTI,PROSTOR'
      'WHERE INVERTI.OBRAT_ID=:Obrat AND'
      '      INVERTI.OBRAT_ID=PROSTOR.OBRAT_ID AND'
      '      0 = PROSTOR.VRSTA_PROSTORA AND'
      '      INVERTI.PROSTOR_ID = PROSTOR.PROSTOR_ID AND'
      '      INVERTI.PROSTOR_ID<>0 AND'
      '      INVERTI.DATUM>=:DatOd AND'
      '      INVERTI.DATUM<:DatDo'
      'group by INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID,'
      '         PROSTOR.NADSTROPJE, PROSTOR.OPIS_LEGE, PROSTOR.OPREMA,'
      
        '         PROSTOR.STATUS_PROSTOR, PROSTOR.DAT_NEUPORAB_OD, PROSTO' +
        'R.DAT_NEUPORAB_DO, PROSTOR.STATUS_N'
      ') Tabela')
    ValidateWithMask = True
    Left = 540
    Top = 78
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
  object sqlP_osn_zakup: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        '(SELECT INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID, INVERTI.KAPAC' +
        'ITETA,'
      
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
      'FROM INVERTI,PROSTOR, ZAKUP'
      'WHERE ZAKUP.PROSTOR_ID = INVERTI.PROSTOR_ID and'
      '      ZAKUP.DATUM_DO > :DatDo and'
      '      ZAKUP.DATUM_OD <= :DatOd and'
      '      ZAKUP.OBRAT_ID = INVERTI.OBRAT_ID and'
      '      ZAKUP.POGODBA_ID = :Pog and'
      '      INVERTI.OBRAT_ID=:Obrat AND'
      '      INVERTI.OBRAT_ID=PROSTOR.OBRAT_ID AND'
      '      0 = PROSTOR.VRSTA_PROSTORA AND'
      '      INVERTI.PROSTOR_ID = PROSTOR.PROSTOR_ID AND'
      '      INVERTI.PROSTOR_ID<>0 AND'
      '      INVERTI.DATUM>=:DatOd AND'
      '      INVERTI.DATUM<:DatDo AND'
      '      INVERTI.TIP_PROSTOR_ID=:Tip'
      
        'group by INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID,INVERTI.KAPAC' +
        'ITETA,'
      '         PROSTOR.NADSTROPJE, PROSTOR.OPIS_LEGE, PROSTOR.OPREMA,'
      
        '         PROSTOR.STATUS_PROSTOR, PROSTOR.DAT_NEUPORAB_OD, PROSTO' +
        'R.DAT_NEUPORAB_DO, PROSTOR.STATUS_N'
      ') Tabela')
    ValidateWithMask = True
    Left = 480
    Top = 138
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DatDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Pog'
        ParamType = ptUnknown
      end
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
      end
      item
        DataType = ftInteger
        Name = 'Tip'
        ParamType = ptUnknown
      end>
  end
  object sqlPosP_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select TIP_PROSTOR_ID, PROSTOR_ID,'
      '       0.0 as Z, 0.0 as R, 0.0 as Zasedeno,'
      
        '       0.0 as Z_M, 0.0 as Z_Z, 0.0 as P_M, 0.0 as P_Z, 0.0 as R_' +
        'M, 0.0 as R_Z,'
      
        '       NADSTROPJE,OPIS_LEGE,OPREMA,STATUS_PROSTOR,DAT_NEUPORAB_O' +
        'D,DAT_NEUPORAB_DO,STATUS_N,'
      '       0.0 as Zakupljena,  0.0 as Blokirana'
      'from PROSTOR'
      'where VRSTA_PROSTORA=1'
      '  and OBRAT_ID=:Obrat '
      '  and TIP_PROSTOR_ID=:Tip'
      'order by PROSTOR_ID'
      '')
    ValidateWithMask = True
    Left = 484
    Top = 210
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Tip'
        ParamType = ptUnknown
      end>
  end
end
