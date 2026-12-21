object frmPlacAnalizaSob: TfrmPlacAnalizaSob
  Left = 171
  Top = 191
  Caption = 'Analiza pla'#269'anih no'#269'itev po sobah'
  ClientHeight = 501
  ClientWidth = 879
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
    Top = 482
    Width = 879
    Height = 19
    Panels = <>
    ExplicitTop = 481
    ExplicitWidth = 875
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 879
    Height = 129
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 875
    object Label2: TLabel
      Left = 46
      Top = 43
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label3: TLabel
      Left = 16
      Top = 102
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label4: TLabel
      Left = 215
      Top = 102
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label5: TLabel
      Left = 231
      Top = 72
      Width = 51
      Height = 16
      Caption = 'Do sobe:'
    end
    object Label6: TLabel
      Left = 31
      Top = 72
      Width = 52
      Height = 16
      Caption = 'Od sobe:'
    end
    object EditObrat: TEdit
      Left = 88
      Top = 39
      Width = 307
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
      Left = 288
      Top = 99
      Width = 107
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
      Left = 88
      Top = 99
      Width = 105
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
      Left = 288
      Top = 69
      Width = 107
      Height = 24
      TabOrder = 2
      Text = 'edtDoSobe'
      OnExit = EditDatumExit
    end
    object edtOdSobe: TEdit
      Left = 88
      Top = 69
      Width = 105
      Height = 24
      TabOrder = 1
      Text = 'edtOdSobe'
      OnExit = EditDatumExit
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 877
      Height = 32
      Align = alTop
      Caption = 'Analiza pla'#269'anih no'#269'itev po sobah'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 5
      ExplicitWidth = 873
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 445
    Width = 879
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 444
    ExplicitWidth = 875
    DesignSize = (
      879
      37)
    object btnCancel: TBitBtn
      Left = 796
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
      ExplicitLeft = 792
    end
    object btnTiskaj_S: TBitBtn
      Left = 89
      Top = 6
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 0
      OnClick = btnTiskaj_SClick
    end
    object BitBtn1: TBitBtn
      Left = 8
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
  object pnlSkupaj: TPanel
    Left = 0
    Top = 409
    Width = 879
    Height = 36
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    ExplicitTop = 408
    ExplicitWidth = 875
  end
  object grdAnaliza: TwwDBGrid
    Left = 0
    Top = 129
    Width = 879
    Height = 280
    Selected.Strings = (
      'PROSTOR_ID'#9'6'#9'SOBA'#9'F'
      'IMEGOSTA'#9'30'#9'IMEGOSTA'#9'F'
      'NAZIV'#9'25'#9'NAZIV'#9'F'
      'DAT_ZAC'#9'10'#9'DAT_ZAC'#9'F'
      'DAT_KON'#9'10'#9'DAT_KON'#9'F'
      'CENA_NOCITVE'#9'10'#9'CENA'#9'F'
      'KOLICINA'#9'5'#9'KOLICINA'#9'F'
      'VRED_NOCITVE'#9'10'#9'ZNESEK'#9'F'
      'VALUTA'#9'3'#9'VALUTA'#9'F'
      'ZNESEK_RACUNA'#9'10'#9'ZNESEK_RACUNA'#9'F'
      'PROCENT_POPUSTOV'#9'5'#9'POPUST%'#9'F'
      'PLAC_BIVANJE'#9'10'#9'PLAC_NOCITVE'#9'F'
      'RACUN_ID_PLACILO'#9'8'#9'RACUN_ID'#9'F'
      'RACUN_ZAP_PLACILO'#9'5'#9'RAC_ZAP'#9'F'
      'PRIJAVA_ID'#9'6'#9'PRIJAVA_ID'#9'F')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsPlacAnaliza
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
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
    OnEnter = grdAnalizaEnter
    ExplicitWidth = 875
    ExplicitHeight = 279
  end
  object sqlPlacAnaliza: TFDQuery
    OnCalcFields = sqlPlacAnalizaCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT RS.PRIJAVA_ID, G.NAZIV ImeGosta,'
      '       coalesce(PR.PROSTOR_ID, R.PROSTOR_ID) as PROSTOR_ID,'
      '       Min(RS.DATUM) as DAT_ZAC, Max(RS.DATUM)+1 as DAT_KON,'
      '       RS.VRSTA_STORITVE, RS.STORITEV_ID, S.NAZIV,'
      '       RS.VALUTA_ID, V.OZNAKA,'
      
        '       Round(SUM(RS.CENA_SIT*RS.KOLICINA)/SUM(RS.KOLICINA),2) CE' +
        'NA_NOCITVE,'
      '       0.0 CENA_VLT, '#39'EUR'#39' VALUTA,'
      '       0.0 POPUST_ODS,'
      '       SUM(RS.KOLICINA) as KOLICINA,'
      
        '       SUM((RS.CENA_SIT - coalesce(VR_OBR.CENA,0)) * RS.KOLICINA' +
        ') as VRED_NOCITVE,'
      '       0.0 as VRED_VLT,'
      
        '       R.RACUN_ID RACUN_ID_PLACILO, R.RACUN_ZAP RACUN_ZAP_PLACIL' +
        'O,'
      '       R.ZNESEK_RACUNA,'
      '       SUM(RS.CENA_SIT * RS.KOLICINA) as ZNESEK_BIVANJA,'
      '       SUM(RS.VREDNOST_POPUSTA) as POPUST_BIVANJA,'
      
        '       Round(case when SUM(RS.CENA_SIT * RS.KOLICINA) = 0 then 0' +
        ' else SUM(RS.VREDNOST_POPUSTA) * 100 / SUM(RS.CENA_SIT * RS.KOLI' +
        'CINA) end, 2) as PROCENT_POPUSTOV,'
      
        '       SUM((RS.CENA_SIT - coalesce(VR_OBR.CENA,0)) * RS.KOLICINA' +
        ') - SUM(RS.VREDNOST_POPUSTA) as PLAC_BIVANJE,'
      '       0.0 OBLIKA_STORITVE'
      'FROM RACUNI R'
      
        '     join RACUN_STORITVE RS on RS.RACUN_ID = R.RACUN_ID AND RS.R' +
        'ACUN_ZAP = R.RACUN_ZAP'
      
        '     join STORITEV S on S.VRSTA_STORITVE = RS.VRSTA_STORITVE AND' +
        ' S.STORITEV_ID = RS.STORITEV_ID AND RS.VRSTA_STORITVE = 3'
      '     left outer join (select CS.CENIK_AI, sum(VR.CENA) CENA'
      '                        from CENIK_SEST CS'
      
        '                             join CENIK_SESTAV_VR VR on VR.SES_C' +
        'ENIK_AI = CS.SES_CENIK_AI and CS.VRSTA_STORITVE>=2'
      
        '                        group by CS.CENIK_AI) VR_OBR on VR_OBR.C' +
        'ENIK_AI = RS.CENIK_AI'
      '     left outer join PRIJAVA P on P.PRIJAVA_ID = RS.PRIJAVA_ID'
      
        '     left outer join PREMESTITEV PR on PR.PRIJAVA_ID = RS.PRIJAV' +
        'A_ID and PR.VRSTA_STORITVE=3 and PR.STATUS='#39'A'#39
      '     left outer join GOST G on G.GOST_ID = P.GOST_ID'
      '     left outer join VALUTA V on V.VALUTA_ID = RS.VALUTA_ID'
      'WHERE R.OBRAT_ID = :Obrat'
      '  and R.DATUM_RACUNA >= :DatOd'
      '  and R.DATUM_RACUNA <= :DatDo'
      '  and coalesce(PR.PROSTOR_ID, R.PROSTOR_ID) >= :SobaOd'
      '  and coalesce(PR.PROSTOR_ID, R.PROSTOR_ID) <= :SobaDo'
      '  and R.STATUS <> 3'
      'GROUP BY RS.PRIJAVA_ID, G.NAZIV,'
      '       coalesce(PR.PROSTOR_ID, R.PROSTOR_ID),'
      '       RS.VRSTA_STORITVE, RS.STORITEV_ID, S.NAZIV,'
      '       RS.VALUTA_ID, V.OZNAKA,'
      '       RS.CENA_VLT,'
      '       R.RACUN_ID, R.RACUN_ZAP,'
      '       R.ZNESEK_RACUNA'
      'order by PROSTOR_ID,PRIJAVA_ID,DAT_ZAC,STORITEV_ID'
      '')
    Left = 550
    Top = 66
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
        Name = 'SOBAOD'
        ParamType = ptInput
      end
      item
        Name = 'SOBADO'
        ParamType = ptInput
      end>
    object sqlPlacAnalizaPROSTOR_ID: TFloatField
      DisplayLabel = 'SOBA'
      DisplayWidth = 6
      FieldName = 'PROSTOR_ID'
    end
    object sqlPlacAnalizaIMEGOSTA: TStringField
      DisplayWidth = 30
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object sqlPlacAnalizaNAZIV: TStringField
      DisplayWidth = 25
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlPlacAnalizaDAT_ZAC: TDateTimeField
      DisplayWidth = 10
      FieldName = 'DAT_ZAC'
    end
    object sqlPlacAnalizaDAT_KON: TDateTimeField
      DisplayWidth = 10
      FieldName = 'DAT_KON'
    end
    object sqlPlacAnalizaCENA_NOCITVE: TFloatField
      DisplayLabel = 'CENA'
      DisplayWidth = 10
      FieldName = 'CENA_NOCITVE'
    end
    object sqlPlacAnalizaKOLICINA: TFloatField
      DisplayWidth = 5
      FieldName = 'KOLICINA'
    end
    object sqlPlacAnalizaVRED_NOCITVE: TFloatField
      DisplayLabel = 'ZNESEK'
      DisplayWidth = 10
      FieldName = 'VRED_NOCITVE'
    end
    object sqlPlacAnalizaVALUTA: TStringField
      DisplayWidth = 3
      FieldName = 'VALUTA'
      Size = 3
    end
    object sqlPlacAnalizaZNESEK_RACUNA: TFloatField
      DisplayWidth = 10
      FieldName = 'ZNESEK_RACUNA'
    end
    object sqlPlacAnalizaPROCENT_POPUSTOV: TFloatField
      DisplayLabel = 'POPUST%'
      DisplayWidth = 5
      FieldName = 'PROCENT_POPUSTOV'
    end
    object sqlPlacAnalizaPLAC_BIVANJE: TFloatField
      DisplayLabel = 'PLAC_NOCITVE'
      DisplayWidth = 10
      FieldName = 'PLAC_BIVANJE'
    end
    object sqlPlacAnalizaRACUN_ID_PLACILO: TFloatField
      DisplayLabel = 'RACUN_ID'
      DisplayWidth = 8
      FieldName = 'RACUN_ID_PLACILO'
    end
    object sqlPlacAnalizaRACUN_ZAP_PLACILO: TFloatField
      DisplayLabel = 'RAC_ZAP'
      DisplayWidth = 5
      FieldName = 'RACUN_ZAP_PLACILO'
    end
    object sqlPlacAnalizaPRIJAVA_ID: TFloatField
      DisplayWidth = 6
      FieldName = 'PRIJAVA_ID'
    end
    object sqlPlacAnalizaVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Visible = False
    end
    object sqlPlacAnalizaSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
      Visible = False
    end
    object sqlPlacAnalizaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Visible = False
    end
    object sqlPlacAnalizaOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Visible = False
      Size = 5
    end
    object sqlPlacAnalizaCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
      Visible = False
    end
    object sqlPlacAnalizaPOPUST_ODS: TFloatField
      FieldName = 'POPUST_ODS'
      Visible = False
    end
    object sqlPlacAnalizaVRED_VLT: TFloatField
      FieldName = 'VRED_VLT'
      Visible = False
    end
    object sqlPlacAnalizaZNESEK_BIVANJA: TFloatField
      FieldName = 'ZNESEK_BIVANJA'
      Visible = False
    end
    object sqlPlacAnalizaPOPUST_BIVANJA: TFloatField
      FieldName = 'POPUST_BIVANJA'
      Visible = False
    end
    object sqlPlacAnalizaOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
      Visible = False
    end
  end
  object dsPlacAnaliza: TwwDataSource
    DataSet = sqlPlacAnaliza
    Left = 628
    Top = 66
  end
  object sqlPA_MS: TFDQuery
    OnCalcFields = sqlPlacAnalizaCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PRIJAVA_ID,IMEGOSTA,PROSTOR_ID,Min(DAT_ZAC) as DAT_ZAC, M' +
        'ax(DAT_KON) as DAT_KON,'
      '       VRSTA_STORITVE, STORITEV_ID, NAZIV,'
      
        '       VALUTA_ID, OZNAKA, CENA_NOCITVE, CENA_VLT, '#39'EUR'#39' VALUTA, ' +
        'POPUST_ODS, SUM(KOLICINA) as KOLICINA,'
      
        '       CENA_NOCITVE*SUM(KOLICINA) as VRED_NOCITVE, CENA_VLT*SUM(' +
        'KOLICINA) as VRED_VLT,'
      '       RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, ZNESEK_RACUNA,'
      #9'   ZNESEK_BIVANJA,POPUST_BIVANJA,'
      '       CASE ZNESEK_BIVANJA WHEN 0  THEN 0  ELSE'
      
        '         (ROUND(POPUST_BIVANJA / ZNESEK_BIVANJA * 100,2,0) )  EN' +
        'D  PROCENT_POPUSTOV,'
      '       CASE ZNESEK_BIVANJA WHEN 0  THEN 0  ELSE'
      
        '         (CENA_NOCITVE*SUM(KOLICINA) * ((100 - ROUND(POPUST_BIVA' +
        'NJA / ZNESEK_BIVANJA * 100,2,0) ) / 100))  END  PLAC_BIVANJE,'
      '       OBLIKA_STORITVE'
      'from ('
      
        'select PREMESTITEV.PRIJAVA_ID,PREMESTITEV.PROSTOR_ID,GOST.NAZIV ' +
        'IMEGOSTA,'
      
        '       CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DAT' +
        'ETIME)  as DAT_ZAC,'
      
        #9'   PREMESTITEV.DAT_KON, PREMESTITEV.VRSTA_STORITVE, PREMESTITEV' +
        '.STORITEV_ID, STORITEV.NAZIV,'
      
        '       PREMESTITEV.VALUTA_ID, VALUTA.OZNAKA, PREMESTITEV.CENA_SI' +
        'T, CENIK_SESTAV_VR.CENA AS CENA_NOCITVE, PREMESTITEV.CENA_VLT, P' +
        'REMESTITEV.POPUST_ODS,'
      '       CAST( CASE sign(PREMESTITEV.VRSTA_STORITVE-4) WHEN'
      
        '              1  THEN  CASE PREMESTITEV.OBLIKA_STORITVE WHEN  1 ' +
        ' THEN  PREMESTITEV.DAT_KON-CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC A' +
        'S FLOAT),0,1) AS DATETIME) ELSE  PREMESTITEV.KOLICINA END   ELSE'
      
        '              PREMESTITEV.DAT_KON-CAST(ROUND(CAST(PREMESTITEV.DA' +
        'T_ZAC AS FLOAT),0,1) AS DATETIME) END AS FLOAT)  as KOLICINA,'
      
        '       PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACIL' +
        'O, PREMESTITEV.OBLIKA_STORITVE'
      
        'from PREMESTITEV,STORITEV,VALUTA,PRIJAVA,GOST,CENIK_SEST,CENIK_S' +
        'ESTAV_VR'
      'where PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and PREMESTITEV.PRIJAVA_ID in ( select RACUNI.PRIJAVA_ID'
      #9#9#9#9#9#9#9#9'  from RACUNI'
      #9#9#9#9#9#9#9#9'  where RACUNI.STATUS <> 3'
      #9#9#9#9#9#9#9#9'    and RACUNI.PRIJAVA_ID <> 0'
      #9#9#9#9#9#9#9#9'    and RACUNI.OBRAT_ID = :Obrat'
      
        '                                                                ' +
        '    and RACUNI.DATUM_RACUNA >= :DatOd'
      #9#9#9#9#9#9#9#9'    and RACUNI.DATUM_RACUNA <= :DatDo'
      #9#9#9#9#9#9#9#9'  union'
      #9#9#9#9#9#9#9#9'  select RACUN_PRIJAVE.PRIJAVA_ID'
      #9#9#9#9#9#9'     '#9'  from RACUN_PRIJAVE,RACUNI'
      #9#9#9#9#9#9'     '#9'  where RACUN_PRIJAVE.STATUS <> 3'
      #9#9#9#9#9#9#9#9'    and RACUNI.STATUS <> 3'
      #9#9#9#9#9#9#9#9'    and RACUN_PRIJAVE.RACUN_ID = RACUNI.RACUN_ID'
      #9#9#9#9#9#9#9#9'    and RACUNI.OBRAT_ID = :Obrat'
      
        '                                                                ' +
        '    and RACUNI.DATUM_RACUNA >= :DatOd'
      #9#9#9#9#9#9#9#9'    and RACUNI.DATUM_RACUNA <= :DatDo'
      #9#9#9#9#9#9#9#9' )'
      '  and PREMESTITEV.vrsta_storitve=3'
      '  and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID'
      '  and PREMESTITEV.CENIK_AI = CENIK_SEST.CENIK_AI'
      '  and CENIK_SEST.VRSTA_STORITVE = 1'
      '  and CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI'
      '  and CENIK_SESTAV_VR.VALUTA_ID = 978'
      ') PREM,'
      '('
      'SELECT RACUNI.RACUN_ID, RACUNI.RACUN_ZAP,'
      
        #9#9'MIN(RACUNI.DATUM_OD) DATUM_OD, MAX(RACUNI.DATUM_DO) DATUM_DO, ' +
        'MAX(RACUNI.ZNESEK_RACUNA) ZNESEK_RACUNA,'
      
        #9#9'SUM(RACUN_STORITVE.CENA_SIT*RACUN_STORITVE.KOLICINA) AS ZNESEK' +
        '_BIVANJA,'
      #9#9'SUM(RACUN_STORITVE.VREDNOST_POPUSTA) POPUST_BIVANJA,'
      #9#9'GOST.NAZIV as GOST_RACUN'
      'FROM RACUNI,RACUN_STORITVE,STORITEV,PRIJAVA,GOST'
      'WHERE RACUNI.OBRAT_ID = :Obrat'
      '  and RACUNI.DATUM_RACUNA >= :DatOd'
      '  and RACUNI.DATUM_RACUNA <= :DatDo'
      '  and RACUNI.STATUS <> 3'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and STORITEV.POPUST_VRSTA = 3'
      '  and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID'
      'GROUP BY RACUNI.RACUN_ID, RACUNI.RACUN_ZAP,GOST.NAZIV'
      ') RAC_STOR'
      'WHERE PREM.RACUN_ID_PLACILO = RAC_STOR.RACUN_ID'
      '  and PREM.RACUN_ZAP_PLACILO = RAC_STOR.RACUN_ZAP'
      '  and PREM.PROSTOR_ID >= :SobaOd'
      '  and PREM.PROSTOR_ID <= :SobaDo'
      
        'group by PRIJAVA_ID,IMEGOSTA,PROSTOR_ID,VRSTA_STORITVE, STORITEV' +
        '_ID, NAZIV,'
      
        '         VALUTA_ID, OZNAKA, CENA_NOCITVE, CENA_VLT, POPUST_ODS,Z' +
        'NESEK_RACUNA,'
      #9' RACUN_ID_PLACILO, RACUN_ZAP_PLACILO,'
      #9' POPUST_BIVANJA, ZNESEK_BIVANJA, OBLIKA_STORITVE'
      'having SUM(KOLICINA)  <> 0'
      
        'order by PROSTOR_ID,PRIJAVA_ID,VRSTA_STORITVE,DAT_ZAC,STORITEV_I' +
        'D'
      '')
    Left = 712
    Top = 64
    ParamData = <
      item
        Name = 'Obrat'
        ParamType = ptInput
      end
      item
        Name = 'DatOd'
        ParamType = ptInput
      end
      item
        Name = 'DatDo'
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
  object sqlPlacAnaliza_old: TFDQuery
    OnCalcFields = sqlPlacAnalizaCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PRIJAVA_ID,IMEGOSTA,PROSTOR_ID,Min(DAT_ZAC) as DAT_ZAC, M' +
        'ax(DAT_KON) as DAT_KON,'
      '       VRSTA_STORITVE, STORITEV_ID, NAZIV,'
      
        '       VALUTA_ID, OZNAKA, CENA_NOCITVE, CENA_VLT, '#39'EUR'#39' VALUTA, ' +
        'POPUST_ODS, SUM(KOLICINA) as KOLICINA,'
      
        '       CENA_NOCITVE*SUM(KOLICINA) as VRED_NOCITVE, CENA_VLT*SUM(' +
        'KOLICINA) as VRED_VLT,'
      '       RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, ZNESEK_RACUNA,'
      #9'   ZNESEK_BIVANJA,POPUST_BIVANJA,'
      '       DECODE(ZNESEK_BIVANJA,0,0,'
      
        '         (ROUND(POPUST_BIVANJA / ZNESEK_BIVANJA * 100,2)) ) PROC' +
        'ENT_POPUSTOV,'
      '       DECODE(ZNESEK_BIVANJA,0,0,'
      
        '         (CENA_NOCITVE*SUM(KOLICINA) * ((100 - ROUND(POPUST_BIVA' +
        'NJA / ZNESEK_BIVANJA * 100,2)) / 100)) ) PLAC_BIVANJE,'
      '       OBLIKA_STORITVE'
      'from ('
      
        'select PREMESTITEV.PRIJAVA_ID,PREMESTITEV.PROSTOR_ID,GOST.NAZIV ' +
        'IMEGOSTA,'
      
        '       Trunc(PREMESTITEV.DAT_ZAC) as DAT_ZAC, PREMESTITEV.DAT_KO' +
        'N, PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STORITEV' +
        '.NAZIV,'
      
        '       PREMESTITEV.VALUTA_ID, VALUTA.OZNAKA, PREMESTITEV.CENA_SI' +
        'T, CENIK_SESTAV_VR.CENA AS CENA_NOCITVE, PREMESTITEV.CENA_VLT, P' +
        'REMESTITEV.POPUST_ODS,'
      '       decode(sign(PREMESTITEV.VRSTA_STORITVE-4),'
      
        '              1, decode(PREMESTITEV.OBLIKA_STORITVE, 1, PREMESTI' +
        'TEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC), PREMESTITEV.KOLICINA),'
      
        '              PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)) as' +
        ' KOLICINA,'
      
        '       PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACIL' +
        'O, PREMESTITEV.OBLIKA_STORITVE'
      
        'from PREMESTITEV,STORITEV,VALUTA,PRIJAVA,GOST,CENIK_SEST,CENIK_S' +
        'ESTAV_VR'
      'where PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and PREMESTITEV.PRIJAVA_ID in ( select RACUNI.PRIJAVA_ID'
      #9#9#9#9#9#9#9#9'  from RACUNI'
      #9#9#9#9#9#9#9#9'  where RACUNI.STATUS <> 3'#9' '
      #9#9#9#9#9#9#9#9'    and RACUNI.PRIJAVA_ID <> 0  '
      #9#9#9#9#9#9#9#9'    and RACUNI.OBRAT_ID = :Obrat'
      #9#9#9#9#9#9#9#9#9'and RACUNI.DATUM_RACUNA >= :DatOd'
      #9#9#9#9#9#9#9#9'    and RACUNI.DATUM_RACUNA <= :DatDo'
      #9#9#9#9#9#9#9#9'  union'
      #9#9#9#9#9#9#9#9'  select RACUN_PRIJAVE.PRIJAVA_ID'
      #9#9#9#9#9#9'     '#9'  from RACUN_PRIJAVE,RACUNI'
      #9#9#9#9#9#9'     '#9'  where RACUN_PRIJAVE.STATUS <> 3'
      #9#9#9#9#9#9#9#9'    and RACUNI.STATUS <> 3'
      #9#9#9#9#9#9#9#9'    and RACUN_PRIJAVE.RACUN_ID = RACUNI.RACUN_ID'
      #9#9#9#9#9#9#9#9'    and RACUNI.OBRAT_ID = :Obrat'
      #9#9#9#9#9#9#9#9#9'and RACUNI.DATUM_RACUNA >= :DatOd'
      #9#9#9#9#9#9#9#9'    and RACUNI.DATUM_RACUNA <= :DatDo'
      #9#9#9#9#9#9#9#9' )'
      '  and PREMESTITEV.vrsta_storitve=3'
      '  and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID'
      '  and PREMESTITEV.CENIK_AI = CENIK_SEST.CENIK_AI'
      '  and CENIK_SEST.VRSTA_STORITVE = 1'
      '  and CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI'
      '  and CENIK_SESTAV_VR.VALUTA_ID = 978'
      ') PREM,'
      '('
      'SELECT RACUNI.RACUN_ID, RACUNI.RACUN_ZAP,'
      
        #9#9'MIN(RACUNI.DATUM_OD) DATUM_OD, MAX(RACUNI.DATUM_DO) DATUM_DO, ' +
        'MAX(RACUNI.ZNESEK_RACUNA) ZNESEK_RACUNA,'
      
        #9#9'SUM(RACUN_STORITVE.CENA_SIT*RACUN_STORITVE.KOLICINA) AS ZNESEK' +
        '_BIVANJA,'
      #9#9'SUM(RACUN_STORITVE.VREDNOST_POPUSTA) POPUST_BIVANJA,'
      #9#9'GOST.NAZIV as GOST_RACUN'
      'FROM RACUNI,RACUN_STORITVE,STORITEV,PRIJAVA,GOST'
      'WHERE RACUNI.OBRAT_ID = :Obrat'
      '  and RACUNI.DATUM_RACUNA >= :DatOd'
      '  and RACUNI.DATUM_RACUNA <= :DatDo'
      '  and RACUNI.STATUS <> 3'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+)'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+)'
      '  and STORITEV.POPUST_VRSTA = 3'
      '  and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+)'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID(+)'
      'GROUP BY RACUNI.RACUN_ID, RACUNI.RACUN_ZAP,GOST.NAZIV'
      ') RAC_STOR'
      'WHERE PREM.RACUN_ID_PLACILO = RAC_STOR.RACUN_ID'
      '  and PREM.RACUN_ZAP_PLACILO = RAC_STOR.RACUN_ZAP'
      '  and PREM.PROSTOR_ID >= :SobaOd'
      '  and PREM.PROSTOR_ID <= :SobaDo'
      
        'group by PRIJAVA_ID,IMEGOSTA,PROSTOR_ID,VRSTA_STORITVE, STORITEV' +
        '_ID, NAZIV,'
      
        '         VALUTA_ID, OZNAKA, CENA_NOCITVE, CENA_VLT, POPUST_ODS,Z' +
        'NESEK_RACUNA,'
      #9' RACUN_ID_PLACILO, RACUN_ZAP_PLACILO,'
      #9' POPUST_BIVANJA, ZNESEK_BIVANJA, OBLIKA_STORITVE'
      'having SUM(KOLICINA)  <> 0'
      
        'order by PROSTOR_ID,PRIJAVA_ID,VRSTA_STORITVE,DAT_ZAC,STORITEV_I' +
        'D')
    Left = 790
    Top = 74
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
        Name = 'SobaOd'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'SobaDo'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
end
