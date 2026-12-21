object frmAnalizaSob: TfrmAnalizaSob
  Left = 9
  Top = 44
  Caption = 'Analiza no'#269'itev po sobah'
  ClientHeight = 552
  ClientWidth = 926
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 533
    Width = 926
    Height = 19
    Panels = <>
    ExplicitTop = 532
    ExplicitWidth = 922
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 926
    Height = 163
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 922
    object Label2: TLabel
      Left = 64
      Top = 39
      Width = 37
      Height = 16
      Caption = 'Obrat:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 34
      Top = 99
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 240
      Top = 98
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 255
      Top = 69
      Width = 51
      Height = 16
      Caption = 'Do sobe:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 50
      Top = 69
      Width = 52
      Height = 16
      Caption = 'Od sobe:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 8
      Top = 132
      Width = 94
      Height = 16
      Caption = 'Oblika preglada:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object rgOblika: TRadioGroup
      Left = 108
      Top = 126
      Width = 319
      Height = 28
      Columns = 3
      DefaultHeaderFont = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Po dnevih'
        'Sumarno'
        'Sinteti'#269'no')
      ParentFont = False
      TabOrder = 5
    end
    object EditObrat: TEdit
      Left = 107
      Top = 36
      Width = 320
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
      Left = 312
      Top = 96
      Width = 115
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
      TabOrder = 4
      Text = '  .  .    '
      OnExit = EditDatumExit
    end
    object EditDatumOd: TMaskEdit
      Left = 108
      Top = 96
      Width = 109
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
    object edtDoSobe: TEdit
      Left = 312
      Top = 66
      Width = 115
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      Text = 'edtDoSobe'
      OnExit = EditDatumExit
    end
    object edtOdSobe: TEdit
      Left = 108
      Top = 66
      Width = 109
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Text = 'edtOdSobe'
      OnExit = EditDatumExit
    end
    object Panel1: TPanel
      Left = 1
      Top = 1
      Width = 924
      Height = 32
      Align = alTop
      Caption = 'Analiza no'#269'itev po sobah'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 6
      ExplicitWidth = 920
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 496
    Width = 926
    Height = 37
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 490
    DesignSize = (
      926
      37)
    object btnCancel: TBitBtn
      Left = 844
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      Kind = bkCancel
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 1
    end
    object btnTiskaj_S: TBitBtn
      Left = 85
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Tiskaj'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 0
      OnClick = btnTiskaj_SClick
    end
    object BitBtn1: TBitBtn
      Left = 4
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Excel'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 2
      OnClick = BitBtn1Click
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 464
    Width = 926
    Height = 32
    Align = alBottom
    TabOrder = 3
    ExplicitTop = 457
    ExplicitWidth = 922
    object Label11: TLabel
      AlignWithMargins = True
      Left = 163
      Top = 7
      Width = 84
      Height = 21
      Margins.Top = 6
      Align = alLeft
      Caption = #352'tevilo gostov:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ExplicitHeight = 16
    end
    object Label12: TLabel
      AlignWithMargins = True
      Left = 339
      Top = 7
      Width = 87
      Height = 21
      Margins.Top = 6
      Align = alLeft
      Caption = #352'tevilo no'#269'itev:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ExplicitHeight = 16
    end
    object Label8: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 7
      Width = 67
      Height = 21
      Margins.Top = 6
      Align = alLeft
      Caption = #352'tevilo sob:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ExplicitHeight = 16
    end
    object Label9: TLabel
      AlignWithMargins = True
      Left = 518
      Top = 7
      Width = 112
      Height = 21
      Margins.Top = 6
      Align = alLeft
      Caption = '% zasedenosti sob:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ExplicitHeight = 16
    end
    object Label10: TLabel
      AlignWithMargins = True
      Left = 722
      Top = 7
      Width = 123
      Height = 21
      Margins.Top = 6
      Align = alLeft
      Caption = '% zasedenosti le'#382'i'#353#269':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ExplicitHeight = 16
    end
    object S_Gostov: TEdit
      AlignWithMargins = True
      Left = 253
      Top = 4
      Width = 80
      Height = 24
      TabStop = False
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      Text = '0'
      ExplicitLeft = 243
    end
    object S_Nocitev: TEdit
      AlignWithMargins = True
      Left = 432
      Top = 4
      Width = 80
      Height = 24
      TabStop = False
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
      Text = '0'
      ExplicitLeft = 417
    end
    object S_sob: TEdit
      AlignWithMargins = True
      Left = 77
      Top = 4
      Width = 80
      Height = 24
      TabStop = False
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
      Text = '0'
      ExplicitLeft = 72
    end
    object ZasedS: TEdit
      AlignWithMargins = True
      Left = 636
      Top = 4
      Width = 80
      Height = 24
      TabStop = False
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
      Text = '0'
      ExplicitLeft = 616
    end
    object ZasedL: TEdit
      AlignWithMargins = True
      Left = 851
      Top = 4
      Width = 80
      Height = 24
      TabStop = False
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
      Text = '0'
      ExplicitLeft = 826
    end
  end
  object grdAnaliza: TwwDBGrid
    Left = 0
    Top = 163
    Width = 926
    Height = 301
    Selected.Strings = (
      'PROSTOR_ID'#9'10'#9'Soba'#9'F'
      'DATUM'#9'15'#9'Datum'#9'F'
      'GOSTOV'#9'10'#9'Gostov'#9'F'
      'NOCITEV'#9'10'#9'No'#269'itev'#9'F'
      'STORITEV_ID'#9'10'#9'Storitev'#9'F'
      'NazivStoritve'#9'45'#9'Naziv storitve'#9'F'
      'CENA'#9'12'#9'Cena'#9'F'
      'Znesek'#9'12'#9'Znesek'#9'F'
      'Zased_sobe'#9'10'#9'% Zasedenosti sobe'#9'F'
      'Zased_lezi'#9'10'#9'% Zasedenosti le'#382'i'#353#269#9'F')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsAnaliza
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnEnter = grdAnalizaEnter
    ExplicitWidth = 922
    ExplicitHeight = 294
  end
  object sqlAnaliza: TFDQuery
    OnCalcFields = sqlAnalizaCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PREMESTITEV.PROSTOR_ID,'
      '       INVERTI.DATUM,'
      '       INVERTI.KAPACITETA_L,'
      '       count(distinct INVERTI.DATUM) as Dni,'
      '       count(distinct PREMESTITEV.PRIJAVA_ID) as Gostov,'
      
        '       sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' as Nocitev,'
      '       PREMESTITEV.STORITEV_ID,'
      
        '       sum(decode(PREMESTITEV.CENA_SIT, 0, PREMESTITEV.CENA_VLT/' +
        'nvl(T.TECAJ,1), PREMESTITEV.CENA_SIT)) /'
      
        '       sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' as CenaB,'
      
        '       sum(CENIK_SESTAV_VR.CENA/nvl(T.TECAJ,1) * (100-PREMESTITE' +
        'V.POPUST_ODS) / 100) /'
      
        '       sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' as Cena'
      'from PREMESTITEV, INVERTI, CENIK_SEST, CENIK_SESTAV_VR,'
      '('
      'SELECT TECAJ.VALUTA_ID,'
      '       decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      #9'               2,TECAJ.NAK_TEC_CEK,'
      #9#9'       3,TECAJ.SRE_TEC,'
      #9#9'       4,TECAJ.PRO_TEC_EFE,'
      #9#9'       TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      'FROM TECAJ, TECAJNICA'
      'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '      TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECA' +
        'JNICA'
      '                              WHERE DAT_VELJ_OD <= :DatDo)'
      ') T'
      'where CENIK_SEST.VRSTA_STORITVE = 1'
      '  and CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI'
      '  and PREMESTITEV.VALUTA_ID = CENIK_SESTAV_VR.VALUTA_ID'
      '  and PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+)'
      '  and PREMESTITEV.CENIK_AI = CENIK_SEST.CENIK_AI'
      '  and INVERTI.PROSTOR_ID=0'
      
        '  and INVERTI.TIP_PROSTOR_ID=PREMESTITEV.TIP_PROSTOR_ID and INVE' +
        'RTI.OBRAT_ID = PREMESTITEV.OBRAT_ID'
      '  and INVERTI.DATUM >= :DatOd'
      '  and INVERTI.DATUM <= :DatDo'
      '  and PREMESTITEV.OBRAT_ID = :Obrat'
      '  and PREMESTITEV.PROSTOR_ID >= :SobaOd'
      '  and PREMESTITEV.PROSTOR_ID <= :SobaDo'
      '  and ((Trunc(PREMESTITEV.DAT_KON) > :DatOd  and'
      '        Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo and'
      #9'Trunc(PREMESTITEV.DAT_ZAC) < Trunc(PREMESTITEV.DAT_KON)) OR'
      '       (Trunc(PREMESTITEV.DAT_ZAC) > :DatOd  and'
      '        Trunc(PREMESTITEV.DAT_KON) <= :DatDo and'
      #9'Trunc(PREMESTITEV.DAT_ZAC) > Trunc(PREMESTITEV.DAT_KON)) )'
      '  and PREMESTITEV.PRIJAVLJEN<>'#39'S'#39
      '  and PREMESTITEV.VRSTA_STORITVE=3'
      
        '  and ((INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PRE' +
        'MESTITEV.DAT_KON-1) OR'
      
        '       (INVERTI.DATUM BETWEEN PREMESTITEV.DAT_KON AND Trunc(PREM' +
        'ESTITEV.DAT_ZAC-1)))'
      'group by PREMESTITEV.PROSTOR_ID,'
      '         INVERTI.DATUM,'
      #9' INVERTI.KAPACITETA_L,'
      '         PREMESTITEV.STORITEV_ID, PREMESTITEV.POPUST_ODS'
      
        'having sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' <> 0'
      
        'order by PREMESTITEV.PROSTOR_ID, INVERTI.DATUM, PREMESTITEV.STOR' +
        'ITEV_ID'
      '')
    Left = 598
    Top = 44
    ParamData = <
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 39979d
      end
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 39965d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1001011
      end
      item
        Name = 'SobaOd'
        DataType = ftInteger
        ParamType = ptInput
        Value = 101
      end
      item
        Name = 'SobaDo'
        DataType = ftInteger
        ParamType = ptInput
        Value = 104
      end>
    object sqlAnalizaPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      DisplayWidth = 10
      FieldName = 'PROSTOR_ID'
    end
    object sqlAnalizaDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 15
      FieldName = 'DATUM'
    end
    object sqlAnalizaGOSTOV: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Gostov'
      DisplayWidth = 10
      FieldName = 'GOSTOV'
    end
    object sqlAnalizaNOCITEV: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'No'#269'itev'
      DisplayWidth = 10
      FieldName = 'NOCITEV'
    end
    object sqlAnalizaSTORITEV_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Storitev'
      DisplayWidth = 10
      FieldName = 'STORITEV_ID'
    end
    object sqlAnalizaNazivStoritve: TStringField
      DisplayLabel = 'Naziv storitve'
      DisplayWidth = 45
      FieldKind = fkCalculated
      FieldName = 'NazivStoritve'
      Size = 30
      Calculated = True
    end
    object sqlAnalizaCENA: TFloatField
      DisplayLabel = 'Cena'
      DisplayWidth = 12
      FieldName = 'CENA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlAnalizaZnesek: TFloatField
      DisplayWidth = 12
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlAnalizaZased_sobe: TFloatField
      DisplayLabel = '% Zasedenosti sobe'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Zased_sobe'
      DisplayFormat = '##,###,##0'
      Calculated = True
    end
    object sqlAnalizaZased_lezi: TFloatField
      DisplayLabel = '% Zasedenosti le'#382'i'#353#269
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Zased_lezi'
      DisplayFormat = '##,###,##0'
      Calculated = True
    end
    object sqlAnalizaDNI: TFloatField
      FieldName = 'DNI'
      Visible = False
    end
    object sqlAnalizaKAPACITETA_L: TFloatField
      FieldName = 'KAPACITETA_L'
      Visible = False
    end
    object sqlAnalizaCENAB: TFloatField
      FieldName = 'CENAB'
      Visible = False
      DisplayFormat = '##,###,##0.00'
    end
  end
  object dsAnaliza: TwwDataSource
    DataSet = sqlAnaliza
    Left = 456
    Top = 54
  end
  object sqlA_dnevi: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PREMESTITEV.PROSTOR_ID,'
      '       INVERTI.DATUM,'
      '       INVERTI.KAPACITETA_L,'
      '       count(distinct INVERTI.DATUM) as Dni,'
      '       count(distinct PREMESTITEV.PRIJAVA_ID) as Gostov,'
      
        '       sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' as Nocitev,'
      '       PREMESTITEV.STORITEV_ID,'
      
        '       sum(decode(PREMESTITEV.CENA_SIT, 0, PREMESTITEV.CENA_VLT/' +
        'nvl(T.TECAJ,1), PREMESTITEV.CENA_SIT)) /'
      
        '       sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' as CenaB,'
      
        '       sum(CENIK_P.CENA/nvl(T.TECAJ,1) * (100-PREMESTITEV.POPUST' +
        '_ODS) / 100) /'
      
        '       sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' as Cena'
      'from PREMESTITEV, INVERTI,'
      '('
      
        'select CENIK_SEST.CENIK_AI, CENIK_SESTAV_VR.CENA, CENIK_SESTAV_V' +
        'R.VALUTA_ID'
      'from CENIK_SEST, CENIK_SESTAV_VR'
      'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI'
      '  and CENIK_SEST.VRSTA_STORITVE = 1'
      ') CENIK_P,'
      '('
      'SELECT TECAJ.VALUTA_ID,'
      '       decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      #9'               2,TECAJ.NAK_TEC_CEK,'
      #9#9'       3,TECAJ.SRE_TEC,'
      #9#9'       4,TECAJ.PRO_TEC_EFE,'
      #9#9'       TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      'FROM TECAJ, TECAJNICA'
      'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '      TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECA' +
        'JNICA'
      '                              WHERE DAT_VELJ_OD <= :DatDo)'
      ') T'
      'where PREMESTITEV.VALUTA_ID = CENIK_P.VALUTA_ID(+)'
      '  and PREMESTITEV.CENIK_AI = CENIK_P.CENIK_AI(+)'
      '  and PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+)'
      '  and INVERTI.PROSTOR_ID=0'
      
        '  and INVERTI.TIP_PROSTOR_ID=PREMESTITEV.TIP_PROSTOR_ID and INVE' +
        'RTI.OBRAT_ID = PREMESTITEV.OBRAT_ID'
      '  and INVERTI.DATUM >= :DatOd'
      '  and INVERTI.DATUM <= :DatDo'
      '  and PREMESTITEV.OBRAT_ID = :Obrat'
      '  and PREMESTITEV.PROSTOR_ID >= :SobaOd'
      '  and PREMESTITEV.PROSTOR_ID <= :SobaDo'
      '  and ((Trunc(PREMESTITEV.DAT_KON) > :DatOd  and'
      '        Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo and'
      #9'Trunc(PREMESTITEV.DAT_ZAC) < Trunc(PREMESTITEV.DAT_KON)) OR'
      '       (Trunc(PREMESTITEV.DAT_ZAC) > :DatOd  and'
      '        Trunc(PREMESTITEV.DAT_KON) <= :DatDo and'
      #9'Trunc(PREMESTITEV.DAT_ZAC) > Trunc(PREMESTITEV.DAT_KON)) )'
      '  and PREMESTITEV.PRIJAVLJEN<>'#39'S'#39
      '  and PREMESTITEV.VRSTA_STORITVE=3'
      
        '  and ((INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PRE' +
        'MESTITEV.DAT_KON-1) OR'
      
        '       (INVERTI.DATUM BETWEEN PREMESTITEV.DAT_KON AND Trunc(PREM' +
        'ESTITEV.DAT_ZAC-1)))'
      'group by PREMESTITEV.PROSTOR_ID,'
      '         INVERTI.DATUM,'
      #9' INVERTI.KAPACITETA_L,'
      '         PREMESTITEV.STORITEV_ID, PREMESTITEV.POPUST_ODS'
      
        'having sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' <> 0'
      
        'order by PREMESTITEV.PROSTOR_ID, INVERTI.DATUM, PREMESTITEV.STOR' +
        'ITEV_ID'
      '')
    Left = 528
    Top = 37
    ParamData = <
      item
        Name = 'Tec_prm'
        ParamType = ptInput
      end
      item
        Name = 'DatDo'
        ParamType = ptInput
      end
      item
        Name = 'DatOd'
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        ParamType = ptInput
      end
      item
        Name = 'SobaOd'
        ParamType = ptInput
      end
      item
        Name = 'SobaDo'
        ParamType = ptInput
      end>
  end
  object sqlA_sumar: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PREMESTITEV.PROSTOR_ID,'
      '       SysDate as DATUM,'
      '       INVERTI.KAPACITETA_L,'
      '       count(distinct INVERTI.DATUM) as Dni,'
      '       count(distinct PREMESTITEV.PRIJAVA_ID) as Gostov,'
      
        '       sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' as Nocitev,'
      '       PREMESTITEV.STORITEV_ID,'
      
        '       sum(decode(PREMESTITEV.CENA_SIT, 0, PREMESTITEV.CENA_VLT/' +
        'nvl(T.TECAJ,1), PREMESTITEV.CENA_SIT)) /'
      
        '       sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' as CenaB,'
      
        '       sum(CENIK_P.CENA/nvl(T.TECAJ,1) * (100-PREMESTITEV.POPUST' +
        '_ODS) / 100) /'
      
        '       sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' as Cena'
      'from PREMESTITEV, INVERTI,'
      '('
      
        'select CENIK_SEST.CENIK_AI, CENIK_SESTAV_VR.CENA, CENIK_SESTAV_V' +
        'R.VALUTA_ID'
      'from CENIK_SEST, CENIK_SESTAV_VR'
      'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI'
      '  and CENIK_SEST.VRSTA_STORITVE = 1'
      ') CENIK_P,'
      '('
      'SELECT TECAJ.VALUTA_ID,'
      '       decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      #9'               2,TECAJ.NAK_TEC_CEK,'
      #9#9'       3,TECAJ.SRE_TEC,'
      #9#9'       4,TECAJ.PRO_TEC_EFE,'
      #9#9'       TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      'FROM TECAJ, TECAJNICA'
      'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '      TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECA' +
        'JNICA'
      '                              WHERE DAT_VELJ_OD <= :DatDo)'
      ') T'
      'where PREMESTITEV.VALUTA_ID = CENIK_P.VALUTA_ID(+)'
      '  and PREMESTITEV.CENIK_AI = CENIK_P.CENIK_AI(+)'
      '  and PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+)'
      '  and INVERTI.PROSTOR_ID=0'
      
        '  and INVERTI.TIP_PROSTOR_ID=PREMESTITEV.TIP_PROSTOR_ID and INVE' +
        'RTI.OBRAT_ID = PREMESTITEV.OBRAT_ID'
      '  and INVERTI.DATUM >= :DatOd'
      '  and INVERTI.DATUM <= :DatDo'
      '  and PREMESTITEV.OBRAT_ID = :Obrat'
      '  and PREMESTITEV.PROSTOR_ID >= :SobaOd'
      '  and PREMESTITEV.PROSTOR_ID <= :SobaDo'
      '  and ((Trunc(PREMESTITEV.DAT_KON) > :DatOd  and'
      '        Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo and'
      #9'Trunc(PREMESTITEV.DAT_ZAC) < Trunc(PREMESTITEV.DAT_KON)) OR'
      '       (Trunc(PREMESTITEV.DAT_ZAC) > :DatOd  and'
      '        Trunc(PREMESTITEV.DAT_KON) <= :DatDo and'
      #9'Trunc(PREMESTITEV.DAT_ZAC) > Trunc(PREMESTITEV.DAT_KON)) )'
      '  and PREMESTITEV.PRIJAVLJEN<>'#39'S'#39
      '  and PREMESTITEV.VRSTA_STORITVE=3'
      
        '  and ((INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PRE' +
        'MESTITEV.DAT_KON-1) OR'
      
        '       (INVERTI.DATUM BETWEEN PREMESTITEV.DAT_KON AND Trunc(PREM' +
        'ESTITEV.DAT_ZAC-1)))'
      'group by PREMESTITEV.PROSTOR_ID,'
      #9' INVERTI.KAPACITETA_L,'
      '         PREMESTITEV.STORITEV_ID'
      
        'having sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' <> 0'
      'order by PREMESTITEV.PROSTOR_ID, PREMESTITEV.STORITEV_ID'
      '')
    Left = 596
    Top = 37
    ParamData = <
      item
        Name = 'Tec_prm'
        ParamType = ptInput
      end
      item
        Name = 'DatDo'
        ParamType = ptInput
      end
      item
        Name = 'DatOd'
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        ParamType = ptInput
      end
      item
        Name = 'SobaOd'
        ParamType = ptInput
      end
      item
        Name = 'SobaDo'
        ParamType = ptInput
      end>
  end
  object sqlA_sint: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PREMESTITEV.PROSTOR_ID,'
      '       SysDate as DATUM,'
      '       INVERTI.KAPACITETA_L,'
      '       count(distinct INVERTI.DATUM) as Dni,'
      '       count(distinct PREMESTITEV.PRIJAVA_ID) as Gostov,'
      
        '       sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' as Nocitev,'
      '       0.0 as STORITEV_ID,'
      
        '       sum(decode(PREMESTITEV.CENA_SIT, 0, PREMESTITEV.CENA_VLT/' +
        'nvl(T.TECAJ,1), PREMESTITEV.CENA_SIT)) /'
      
        '       sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' as CenaB,'
      
        '       sum(CENIK_P.CENA/nvl(T.TECAJ,1) * (100-PREMESTITEV.POPUST' +
        '_ODS) / 100) /'
      
        '       sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' as Cena'
      'from PREMESTITEV, INVERTI,'
      '('
      
        'select CENIK_SEST.CENIK_AI, CENIK_SESTAV_VR.CENA, CENIK_SESTAV_V' +
        'R.VALUTA_ID'
      'from CENIK_SEST, CENIK_SESTAV_VR'
      'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI'
      '  and CENIK_SEST.VRSTA_STORITVE = 1'
      ') CENIK_P,'
      '('
      'SELECT TECAJ.VALUTA_ID,'
      '       decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      #9'               2,TECAJ.NAK_TEC_CEK,'
      #9#9'       3,TECAJ.SRE_TEC,'
      #9#9'       4,TECAJ.PRO_TEC_EFE,'
      #9#9'       TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      'FROM TECAJ, TECAJNICA'
      'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '      TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECA' +
        'JNICA'
      '                              WHERE DAT_VELJ_OD <= :DatDo)'
      ') T'
      'where PREMESTITEV.VALUTA_ID = CENIK_P.VALUTA_ID(+)'
      '  and PREMESTITEV.CENIK_AI = CENIK_P.CENIK_AI(+)'
      '  and PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+)'
      '  and INVERTI.PROSTOR_ID=0'
      
        '  and INVERTI.TIP_PROSTOR_ID=PREMESTITEV.TIP_PROSTOR_ID and INVE' +
        'RTI.OBRAT_ID = PREMESTITEV.OBRAT_ID'
      '  and INVERTI.DATUM >= :DatOd'
      '  and INVERTI.DATUM <= :DatDo'
      '  and PREMESTITEV.OBRAT_ID = :Obrat'
      '  and PREMESTITEV.PROSTOR_ID >= :SobaOd'
      '  and PREMESTITEV.PROSTOR_ID <= :SobaDo'
      '  and ((Trunc(PREMESTITEV.DAT_KON) > :DatOd  and'
      '        Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo and'
      #9'Trunc(PREMESTITEV.DAT_ZAC) < Trunc(PREMESTITEV.DAT_KON)) OR'
      '       (Trunc(PREMESTITEV.DAT_ZAC) > :DatOd  and'
      '        Trunc(PREMESTITEV.DAT_KON) <= :DatDo and'
      #9'Trunc(PREMESTITEV.DAT_ZAC) > Trunc(PREMESTITEV.DAT_KON)) )'
      '  and PREMESTITEV.PRIJAVLJEN<>'#39'S'#39
      '  and PREMESTITEV.VRSTA_STORITVE=3'
      
        '  and ((INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PRE' +
        'MESTITEV.DAT_KON-1) OR'
      
        '       (INVERTI.DATUM BETWEEN PREMESTITEV.DAT_KON AND Trunc(PREM' +
        'ESTITEV.DAT_ZAC-1)))'
      'group by PREMESTITEV.PROSTOR_ID,'
      '         INVERTI.KAPACITETA_L'
      
        'having sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' <> 0'
      'order by PREMESTITEV.PROSTOR_ID'
      '')
    Left = 664
    Top = 35
    ParamData = <
      item
        Name = 'Tec_prm'
        ParamType = ptInput
      end
      item
        Name = 'DatDo'
        ParamType = ptInput
      end
      item
        Name = 'DatOd'
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        ParamType = ptInput
      end
      item
        Name = 'SobaOd'
        ParamType = ptInput
      end
      item
        Name = 'SobaDo'
        ParamType = ptInput
      end>
  end
  object sqlA_sumarMS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PREMESTITEV.PROSTOR_ID,'
      '       GETDATE() as DATUM,'
      '       INVERTI.KAPACITETA_L,'
      '       CAST(COUNT(distinct INVERTI.DATUM) AS FLOAT ) as Dni,'
      
        '       CAST(COUNT(distinct PREMESTITEV.PRIJAVA_ID) AS FLOAT ) as' +
        ' Gostov,'
      
        '       sum(sign(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1)-RO' +
        'UND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1))) as Nocitev,'
      '       PREMESTITEV.STORITEV_ID,'
      '       sum(PREMESTITEV.CENA_SIT) /'
      
        '       sum(sign(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1)-RO' +
        'UND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1))) as Cena,'
      #9'   0.0 as CenaB'
      'from PREMESTITEV, INVERTI'
      'where INVERTI.PROSTOR_ID=0'
      
        '  and INVERTI.TIP_PROSTOR_ID=PREMESTITEV.TIP_PROSTOR_ID and INVE' +
        'RTI.OBRAT_ID = PREMESTITEV.OBRAT_ID'
      '  and INVERTI.DATUM >= :DatOd'
      '  and INVERTI.DATUM <= :DatDo'
      '  and PREMESTITEV.OBRAT_ID = :Obrat'
      '  and PREMESTITEV.PROSTOR_ID >= :SobaOd'
      '  and PREMESTITEV.PROSTOR_ID <= :SobaDo'
      
        '  and (( CAST(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1) AS D' +
        'ATETIME)  > :DatOd  and'
      
        '         CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS D' +
        'ATETIME)  <= :DatDo and'
      
        #9' CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME' +
        ')  <  CAST(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1) AS DATE' +
        'TIME) ) OR'
      
        '       ( CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS D' +
        'ATETIME)  > :DatOd  and'
      
        '         CAST(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1) AS D' +
        'ATETIME)  <= :DatDo and'
      
        #9' CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME' +
        ')  >  CAST(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1) AS DATE' +
        'TIME) ) )'
      '  and PREMESTITEV.PRIJAVLJEN<>'#39'S'#39
      '  and PREMESTITEV.VRSTA_STORITVE=3'
      
        '  and ((INVERTI.DATUM BETWEEN  CAST(ROUND(CAST(PREMESTITEV.DAT_Z' +
        'AC AS FLOAT),0,1) AS DATETIME)  AND PREMESTITEV.DAT_KON-1) OR'
      
        '       (INVERTI.DATUM BETWEEN PREMESTITEV.DAT_KON AND  CAST(ROUN' +
        'D(CAST(PREMESTITEV.DAT_ZAC-1 AS FLOAT),0,1) AS DATETIME) ))'
      'group by PREMESTITEV.PROSTOR_ID,'
      #9' INVERTI.KAPACITETA_L,'
      '         PREMESTITEV.STORITEV_ID, PREMESTITEV.POPUST_ODS'
      
        'having sum(sign(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1)-RO' +
        'UND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1))) <> 0'
      'order by PREMESTITEV.PROSTOR_ID, PREMESTITEV.STORITEV_ID'
      '')
    Left = 598
    Top = 89
    ParamData = <
      item
        Name = 'DatOd'
        ParamType = ptInput
      end
      item
        Name = 'DatDo'
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        ParamType = ptInput
      end
      item
        Name = 'SobaOd'
        ParamType = ptInput
      end
      item
        Name = 'SobaDo'
        ParamType = ptInput
      end>
  end
  object sqlA_dneviMS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PREMESTITEV.PROSTOR_ID,'
      '       INVERTI.DATUM,'
      '       INVERTI.KAPACITETA_L,'
      '       CAST(COUNT(distinct INVERTI.DATUM) AS FLOAT ) as Dni,'
      
        '       CAST(COUNT(distinct PREMESTITEV.PRIJAVA_ID) AS FLOAT ) as' +
        ' Gostov,'
      
        '       sum(sign(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1)-RO' +
        'UND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1))) as Nocitev,'
      '       PREMESTITEV.STORITEV_ID,'
      '       sum(PREMESTITEV.CENA_SIT) /'
      
        '       sum(sign(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1)-RO' +
        'UND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1))) as Cena,'
      #9'   0.0 as CenaB'
      'from PREMESTITEV, INVERTI'
      'where INVERTI.PROSTOR_ID=0'
      
        '  and INVERTI.TIP_PROSTOR_ID=PREMESTITEV.TIP_PROSTOR_ID and INVE' +
        'RTI.OBRAT_ID = PREMESTITEV.OBRAT_ID'
      '  and INVERTI.DATUM >= :DatOd'
      '  and INVERTI.DATUM <= :DatDo'
      '  and PREMESTITEV.OBRAT_ID = :Obrat'
      '  and PREMESTITEV.PROSTOR_ID >= :SobaOd'
      '  and PREMESTITEV.PROSTOR_ID <= :SobaDo'
      
        '  and (( CAST(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1) AS D' +
        'ATETIME)  > :DatOd  and'
      
        '         CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS D' +
        'ATETIME)  <= :DatDo and'
      
        #9' CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME' +
        ')  <  CAST(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1) AS DATE' +
        'TIME) ) OR'
      
        '       ( CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS D' +
        'ATETIME)  > :DatOd  and'
      
        '         CAST(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1) AS D' +
        'ATETIME)  <= :DatDo and'
      
        #9' CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME' +
        ')  >  CAST(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1) AS DATE' +
        'TIME) ) )'
      '  and PREMESTITEV.PRIJAVLJEN<>'#39'S'#39
      '  and PREMESTITEV.VRSTA_STORITVE=3'
      
        '  and ((INVERTI.DATUM BETWEEN  CAST(ROUND(CAST(PREMESTITEV.DAT_Z' +
        'AC AS FLOAT),0,1) AS DATETIME)  AND PREMESTITEV.DAT_KON-1) OR'
      
        '       (INVERTI.DATUM BETWEEN PREMESTITEV.DAT_KON AND  CAST(ROUN' +
        'D(CAST(PREMESTITEV.DAT_ZAC-1 AS FLOAT),0,1) AS DATETIME) ))'
      'group by PREMESTITEV.PROSTOR_ID,'
      '         INVERTI.DATUM,'
      #9' INVERTI.KAPACITETA_L,'
      '         PREMESTITEV.STORITEV_ID, PREMESTITEV.POPUST_ODS'
      
        'having sum(sign(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1)-RO' +
        'UND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1))) <> 0'
      
        'order by PREMESTITEV.PROSTOR_ID, INVERTI.DATUM, PREMESTITEV.STOR' +
        'ITEV_ID'
      '')
    Left = 524
    Top = 91
    ParamData = <
      item
        Name = 'DatOd'
        ParamType = ptInput
      end
      item
        Name = 'DatDo'
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        ParamType = ptInput
      end
      item
        Name = 'SobaOd'
        ParamType = ptInput
      end
      item
        Name = 'SobaDo'
        ParamType = ptInput
      end>
  end
  object sqlA_sintMS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PREMESTITEV.PROSTOR_ID,'
      '       GETDATE() as DATUM,'
      '       INVERTI.KAPACITETA_L,'
      '       CAST(COUNT(distinct INVERTI.DATUM) AS FLOAT ) as Dni,'
      
        '       CAST(COUNT(distinct PREMESTITEV.PRIJAVA_ID) AS FLOAT ) as' +
        ' Gostov,'
      
        '       sum(sign(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1)-RO' +
        'UND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1))) as Nocitev,'
      '       0.0 as STORITEV_ID,'
      '       sum(PREMESTITEV.CENA_SIT) /'
      
        '       sum(sign(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1)-RO' +
        'UND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1))) as Cena,'
      #9'   0.0 as CenaB'
      'from PREMESTITEV, INVERTI'
      'where INVERTI.PROSTOR_ID=0'
      
        '  and INVERTI.TIP_PROSTOR_ID=PREMESTITEV.TIP_PROSTOR_ID and INVE' +
        'RTI.OBRAT_ID = PREMESTITEV.OBRAT_ID'
      '  and INVERTI.DATUM >= :DatOd'
      '  and INVERTI.DATUM <= :DatDo'
      '  and PREMESTITEV.OBRAT_ID = :Obrat'
      '  and PREMESTITEV.PROSTOR_ID >= :SobaOd'
      '  and PREMESTITEV.PROSTOR_ID <= :SobaDo'
      
        '  and (( CAST(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1) AS D' +
        'ATETIME)  > :DatOd  and'
      
        '         CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS D' +
        'ATETIME)  <= :DatDo and'
      
        #9' CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME' +
        ')  <  CAST(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1) AS DATE' +
        'TIME) ) OR'
      
        '       ( CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS D' +
        'ATETIME)  > :DatOd  and'
      
        '         CAST(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1) AS D' +
        'ATETIME)  <= :DatDo and'
      
        #9' CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME' +
        ')  >  CAST(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1) AS DATE' +
        'TIME) ) )'
      '  and PREMESTITEV.PRIJAVLJEN<>'#39'S'#39
      '  and PREMESTITEV.VRSTA_STORITVE=3'
      
        '  and ((INVERTI.DATUM BETWEEN  CAST(ROUND(CAST(PREMESTITEV.DAT_Z' +
        'AC AS FLOAT),0,1) AS DATETIME)  AND PREMESTITEV.DAT_KON-1) OR'
      
        '       (INVERTI.DATUM BETWEEN PREMESTITEV.DAT_KON AND  CAST(ROUN' +
        'D(CAST(PREMESTITEV.DAT_ZAC-1 AS FLOAT),0,1) AS DATETIME) ))'
      'group by PREMESTITEV.PROSTOR_ID,'
      #9' INVERTI.KAPACITETA_L'
      
        'having sum(sign(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1)-RO' +
        'UND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1))) <> 0'
      'order by PREMESTITEV.PROSTOR_ID'
      '')
    Left = 664
    Top = 89
    ParamData = <
      item
        Name = 'DatOd'
        ParamType = ptInput
      end
      item
        Name = 'DatDo'
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        ParamType = ptInput
      end
      item
        Name = 'SobaOd'
        ParamType = ptInput
      end
      item
        Name = 'SobaDo'
        ParamType = ptInput
      end>
  end
  object sqlSUM: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PREMESTITEV.PROSTOR_ID,'
      '       SysDate as DATUM,'
      '       INVERTI.KAPACITETA_L,'
      '       count(distinct INVERTI.DATUM) as Dni,'
      '       count(distinct PREMESTITEV.PRIJAVA_ID) as Gostov,'
      
        '       sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' as Nocitev,'
      '       0.0 as STORITEV_ID,'
      
        '       sum(decode(PREMESTITEV.CENA_SIT, 0, PREMESTITEV.CENA_VLT/' +
        'nvl(T.TECAJ,1), PREMESTITEV.CENA_SIT)) /'
      
        '       sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' as CenaB,'
      
        '       sum(CENIK_P.CENA/nvl(T.TECAJ,1) * (100-PREMESTITEV.POPUST' +
        '_ODS) / 100) /'
      
        '       sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' as Cena'
      'from PREMESTITEV, INVERTI,'
      '('
      
        'select CENIK_SEST.CENIK_AI, CENIK_SESTAV_VR.CENA, CENIK_SESTAV_V' +
        'R.VALUTA_ID'
      'from CENIK_SEST, CENIK_SESTAV_VR'
      'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI'
      '  and CENIK_SEST.VRSTA_STORITVE = 1'
      ') CENIK_P,'
      '('
      'SELECT TECAJ.VALUTA_ID,'
      '       decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      #9'               2,TECAJ.NAK_TEC_CEK,'
      #9#9'       3,TECAJ.SRE_TEC,'
      #9#9'       4,TECAJ.PRO_TEC_EFE,'
      #9#9'       TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      'FROM TECAJ, TECAJNICA'
      'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '      TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECA' +
        'JNICA'
      '                              WHERE DAT_VELJ_OD <= :DatDo)'
      ') T'
      'where PREMESTITEV.VALUTA_ID = CENIK_P.VALUTA_ID(+)'
      '  and PREMESTITEV.CENIK_AI = CENIK_P.CENIK_AI(+)'
      '  and PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+)'
      '  and INVERTI.PROSTOR_ID=0'
      
        '  and INVERTI.TIP_PROSTOR_ID=PREMESTITEV.TIP_PROSTOR_ID and INVE' +
        'RTI.OBRAT_ID = PREMESTITEV.OBRAT_ID'
      '  and INVERTI.DATUM >= :DatOd'
      '  and INVERTI.DATUM <= :DatDo'
      '  and PREMESTITEV.OBRAT_ID = :Obrat'
      '  and PREMESTITEV.PROSTOR_ID >= :SobaOd'
      '  and PREMESTITEV.PROSTOR_ID <= :SobaDo'
      '  and ((Trunc(PREMESTITEV.DAT_KON) > :DatOd  and'
      '        Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo and'
      #9'Trunc(PREMESTITEV.DAT_ZAC) < Trunc(PREMESTITEV.DAT_KON)) OR'
      '       (Trunc(PREMESTITEV.DAT_ZAC) > :DatOd  and'
      '        Trunc(PREMESTITEV.DAT_KON) <= :DatDo and'
      #9'Trunc(PREMESTITEV.DAT_ZAC) > Trunc(PREMESTITEV.DAT_KON)) )'
      '  and PREMESTITEV.PRIJAVLJEN<>'#39'S'#39
      '  and PREMESTITEV.VRSTA_STORITVE=3'
      
        '  and ((INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PRE' +
        'MESTITEV.DAT_KON-1) OR'
      
        '       (INVERTI.DATUM BETWEEN PREMESTITEV.DAT_KON AND Trunc(PREM' +
        'ESTITEV.DAT_ZAC-1)))'
      'group by PREMESTITEV.PROSTOR_ID,'
      '         INVERTI.KAPACITETA_L'
      
        'having sum(sign(PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)))' +
        ' <> 0'
      'order by PREMESTITEV.PROSTOR_ID'
      '')
    Left = 722
    Top = 37
    ParamData = <
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DatDo'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DatOd'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'SobaOd'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'SobaDo'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlSUMPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlSUMDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlSUMKAPACITETA_L: TFloatField
      FieldName = 'KAPACITETA_L'
    end
    object sqlSUMDNI: TFloatField
      FieldName = 'DNI'
    end
    object sqlSUMGOSTOV: TFloatField
      FieldName = 'GOSTOV'
    end
    object sqlSUMNOCITEV: TFloatField
      FieldName = 'NOCITEV'
    end
    object sqlSUMSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlSUMCENAB: TFloatField
      FieldName = 'CENAB'
    end
    object sqlSUMCENA: TFloatField
      FieldName = 'CENA'
    end
  end
end
