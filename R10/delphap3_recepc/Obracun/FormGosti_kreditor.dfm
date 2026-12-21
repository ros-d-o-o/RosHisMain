object frmGosti_kreditor: TfrmGosti_kreditor
  Left = 115
  Top = 166
  Caption = 'Seznam gostov po pogodbi, kreditorju'
  ClientHeight = 543
  ClientWidth = 1031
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
    Top = 524
    Width = 1031
    Height = 19
    Panels = <>
    ExplicitTop = 523
    ExplicitWidth = 1027
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 487
    Width = 1031
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 481
    DesignSize = (
      1031
      37)
    object btnCancel: TBitBtn
      Left = 948
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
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
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1031
    Height = 217
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1027
    object Label4: TLabel
      Left = 18
      Top = 72
      Width = 80
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 18
      Top = 102
      Width = 80
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Do datuma:'
    end
    object Label3: TLabel
      Left = 18
      Top = 162
      Width = 80
      Height = 21
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Od kreditorja:'
    end
    object Label7: TLabel
      Left = 406
      Top = 162
      Width = 79
      Height = 16
      Caption = 'Do kreditorja:'
      Visible = False
    end
    object Label8: TLabel
      Left = 241
      Top = 132
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
    end
    object Label9: TLabel
      Left = 18
      Top = 133
      Width = 80
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Pogodba:'
    end
    object Label15: TLabel
      Left = 18
      Top = 42
      Width = 80
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Obrat:'
    end
    object Label16: TLabel
      Left = 1
      Top = 192
      Width = 97
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Prikaz prometa:'
    end
    object rgPromet: TRadioGroup
      Left = 104
      Top = 189
      Width = 271
      Height = 26
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Za periodo'
        'Celoten')
      TabOrder = 9
    end
    object EditDatumOd: TMaskEdit
      Left = 104
      Top = 69
      Width = 131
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
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 104
      Top = 99
      Width = 131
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
      OnExit = EditDatumDoExit
    end
    object edOdKred: TEdit
      Left = 104
      Top = 159
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 5
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 155
      Top = 159
      Width = 220
      Height = 24
      Enabled = False
      TabOrder = 6
    end
    object edDoKred: TEdit
      Left = 491
      Top = 159
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 7
      Visible = False
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 542
      Top = 159
      Width = 214
      Height = 24
      Enabled = False
      TabOrder = 8
      Visible = False
    end
    object edPog: TEdit
      Left = 104
      Top = 129
      Width = 131
      Height = 24
      ReadOnly = True
      TabOrder = 4
      OnKeyDown = edPogKeyDown
    end
    object EditObrat: TEdit
      Left = 104
      Top = 39
      Width = 131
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
    object cbVsiObrati: TCheckBox
      Left = 241
      Top = 43
      Width = 72
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 1
      OnClick = cbVsiObratiClick
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 1029
      Height = 32
      Align = alTop
      Caption = 'Seznam gostov po pogodbi, kreditorju'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 10
      ExplicitWidth = 1025
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 446
    Width = 1031
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 439
    ExplicitWidth = 1027
    object Label2: TLabel
      Left = 6
      Top = 9
      Width = 52
      Height = 16
      Caption = 'SKUPAJ -'
    end
    object Label10: TLabel
      Left = 556
      Top = 9
      Width = 82
      Height = 16
      Caption = 'Dodatne stor.:'
    end
    object Label11: TLabel
      Left = 737
      Top = 9
      Width = 48
      Height = 16
      Caption = 'Dajatve:'
    end
    object Label12: TLabel
      Left = 886
      Top = 10
      Width = 46
      Height = 16
      Caption = 'Promet:'
    end
    object Label13: TLabel
      Left = 207
      Top = 10
      Width = 65
      Height = 16
      Caption = #352't. no'#269'itev:'
    end
    object Label14: TLabel
      Left = 369
      Top = 9
      Width = 83
      Height = 16
      Caption = 'Hotelske stor.:'
    end
    object Label17: TLabel
      Left = 64
      Top = 10
      Width = 45
      Height = 16
      Caption = #352't. sob:'
    end
    object SkupPromet: TEdit
      Left = 938
      Top = 6
      Width = 85
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 0
    end
    object SkupNocitev: TEdit
      Left = 275
      Top = 6
      Width = 85
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 1
    end
    object Skup_D: TEdit
      Left = 644
      Top = 6
      Width = 85
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 2
    end
    object Skup_T: TEdit
      Left = 791
      Top = 6
      Width = 85
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 3
    end
    object Skup_H: TEdit
      Left = 458
      Top = 6
      Width = 85
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 4
    end
    object SkupSob: TEdit
      Left = 115
      Top = 6
      Width = 85
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 5
    end
  end
  object grdRez_kred: TDBGrid
    Left = 0
    Top = 217
    Width = 1031
    Height = 229
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsRez_kred
    DrawingStyle = gdsClassic
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnEnter = grdRez_kredEnter
    Columns = <
      item
        Expanded = False
        FieldName = 'IME_GOSTA'
        Title.Caption = 'Ime gosta'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SOBA'
        Title.Caption = 'Soba'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRIHOD'
        Title.Caption = 'Prihod'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ODHOD'
        Title.Caption = 'Odhod'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DRZAVA'
        Title.Caption = 'Dr'#382'ava'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TIP_GOSTA'
        Title.Caption = 'Tip gosta'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TIP_PROGRAMA'
        Title.Caption = 'Tip programa'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'POGODBA_ID'
        Title.Caption = 'Pogodba'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PARTNER_ID'
        Title.Caption = #352't. skupine'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PARTNER'
        Title.Caption = 'Naziv skupine'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PLACNIK_ID'
        Title.Caption = #352't. pla'#269'nika'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PLACNIK'
        Title.Caption = 'Naziv pla'#269'nika'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NOCITEV'
        Title.Caption = 'No'#269'itev'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PROMET_H'
        Title.Caption = 'Hotelske stor.'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PROMET_D'
        Title.Caption = 'Dodatne stor.'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PROMET_T'
        Title.Caption = 'Dajatve'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Promet_skup'
        Title.Caption = 'Promet'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OBRAT_ID'
        Title.Caption = 'Obrat'
        Visible = True
      end>
  end
  object sqlRez_kred: TFDQuery
    OnCalcFields = sqlRez_kredCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PRIJAVA.PRIJAVA_ID,PRIJAVA.GOST_ID, GOST.NAZIV as IME_GOS' +
        'TA, PROMET.SOBA, '
      
        '       Trunc(PRIJAVA.DAT_PRI) as PRIHOD, PRIJAVA.DAT_ODH as ODHO' +
        'D, '
      '       DRZAVA.OZNAKA as DRZAVA,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV as TIP_GOSTA,'
      
        '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as TIP_PROGRAMA' +
        ','
      
        '       REZERVACIJA.POGODBA_ID, REZERVACIJA.PARTNER_ID, PARTNER.N' +
        'AZIV as PARTNER,'
      
        '       PLACNIK.PARTNER_ID as PLACNIK_ID, decode(nvl(PLACNIK.PART' +
        'NER_ID,0),0,'#39'Samopla'#269'nik'#39',PLACNIK.NAZIV) as PLACNIK,'
      '       PRIJAVA.DAT_ODH - Trunc(PRIJAVA.DAT_PRI) as NOCITEV,'
      '       PROMET.PROMET_H, PROMET.PROMET_T, PROMET.PROMET_D,'
      '       PRIJAVA.OBRAT_ID '
      
        'from PRIJAVA, REZERVACIJA, GOST, DRZAVA, TIP_GOST, TIP_PROGRAM, ' +
        'PARTNER,'
      '     (select distinct PRIJAVA_ID,PARTNER_ID,NAZIV from ( '
      '      select RACUNI.PRIJAVA_ID,RACUNI.PARTNER_ID,PARTNER.NAZIV '
      '      from RACUNI,PARTNER '
      '      where RACUNI.PARTNER_ID = PARTNER.PARTNER_ID '
      '        and RACUNI.HOTEL_PROST = 0 '
      '      union all '
      
        '      select RACUN_PRIJAVE.PRIJAVA_ID,RACUNI.PARTNER_ID,PARTNER.' +
        'NAZIV '
      '      from RACUN_PRIJAVE,RACUNI,PARTNER '
      '      where RACUNI.PARTNER_ID = PARTNER.PARTNER_ID '
      '        and RACUNI.HOTEL_PROST = 0 '
      '        and RACUN_PRIJAVE.RACUN_ID = RACUNI.RACUN_ID '
      '      )) PLACNIK, '
      #9' (select P.PRIJAVA_ID, max(P.SOBA) as SOBA, '
      '             sum(decode(P.VRSTA_STORITVE, 3, '
      
        '      '#9'              decode(CENA_SIT, 0, CENA_VLT*nvl(T.TECAJ,1)' +
        ', CENA_SIT)*P.KOL, 0)) as PROMET_H, '
      '             sum(decode(P.VRSTA_STORITVE, 4, '
      
        '      '#9'              decode(CENA_SIT, 0, CENA_VLT*nvl(T.TECAJ,1)' +
        ', CENA_SIT)*P.KOL, 0)) as PROMET_T, '
      '             sum(decode(P.VRSTA_STORITVE, 3,0, 4,0, '
      
        '      '#9'              decode(CENA_SIT, 0, CENA_VLT*nvl(T.TECAJ,1)' +
        ', CENA_SIT)*P.KOL)) as PROMET_D '
      '      from ( '
      '      select PREMESTITEV.PRIJAVA_ID, '
      
        '             decode(PREMESTITEV.VRSTA_STORITVE,3, decode(PREMEST' +
        'ITEV.STATUS,'#39'A'#39',PREMESTITEV.PROSTOR_ID,0), 0) as SOBA, '
      #9'         PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, '
      
        '             PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMEST' +
        'ITEV.VALUTA_ID, '
      '             SUM(decode(sign(PREMESTITEV.VRSTA_STORITVE-4), '
      '      '#9'          1,decode(PREMESTITEV.OBLIKA_STORITVE, '
      
        '      '#9#9#9#9'       1,trunc(PREMESTITEV.DAT_KON)-trunc(PREMESTITEV.' +
        'DAT_ZAC), '
      '      '#9#9#9#9#9'     PREMESTITEV.KOLICINA), '
      
        '      '#9'            trunc(PREMESTITEV.DAT_KON)-trunc(PREMESTITEV.' +
        'DAT_ZAC) )) KOL '
      '      from PREMESTITEV'
      '      where PREMESTITEV.PRIJAVLJEN <> '#39'S'#39' '
      '      group by PREMESTITEV.PRIJAVA_ID, '
      
        '               decode(PREMESTITEV.VRSTA_STORITVE,3, decode(PREME' +
        'STITEV.STATUS,'#39'A'#39',PREMESTITEV.PROSTOR_ID,0), 0), '
      
        #9'           PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,' +
        ' '
      
        '               PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREME' +
        'STITEV.VALUTA_ID '
      '      ) P, '
      '      ( '
      '      SELECT TECAJ.VALUTA_ID, '
      '             decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE, '
      '      '#9'           2,TECAJ.NAK_TEC_CEK, '
      '      '#9#9'       3,TECAJ.SRE_TEC, '
      '      '#9#9'       4,TECAJ.PRO_TEC_EFE, '
      '      '#9#9'       TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj '
      '      FROM TECAJ, TECAJNICA '
      '      WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND '
      
        '            TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FRO' +
        'M TECAJNICA '
      
        '                                    WHERE DAT_VELJ_OD <= :Danes)' +
        ' '
      '      ) T '
      '      where P.VALUTA_ID=T.VALUTA_ID '
      '      group by P.PRIJAVA_ID '
      #9' ) PROMET '
      'where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID '
      '  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID '
      '  and PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID '
      '  and REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID '
      '  and PRIJAVA.PRIJAVA_ID = PLACNIK.PRIJAVA_ID(+) '
      '  and PRIJAVA.PRIJAVA_ID = PROMET.PRIJAVA_ID(+) '
      '  and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID'
      '  and PRIJAVA.REZERVACIJA_ID <> 0'
      '  and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '  and REZERVACIJA.POGODBA_ID = :Pog'
      '  and REZERVACIJA.PARTNER_ID = :Part'
      '  and PRIJAVA.OBRAT_ID >= :OdObr'
      '  and PRIJAVA.OBRAT_ID <= :DoObr'
      '  and PRIJAVA.DAT_PRI <= :DatDo'
      '  and PRIJAVA.DAT_ODH >= :DatOd'
      '')
    Left = 558
    Top = 24
    ParamData = <
      item
        Name = 'Tec_prm'
        DataType = ftInteger
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
      end
      item
        Name = 'Pog'
        DataType = ftInteger
      end
      item
        Name = 'Part'
        DataType = ftInteger
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
      end
      item
        Name = 'DatOd'
        DataType = ftDateTime
      end>
    object sqlRez_kredPRIJAVA_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PRIJAVA_ID'
    end
    object sqlRez_kredGOST_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'GOST_ID'
    end
    object sqlRez_kredIME_GOSTA: TStringField
      FieldName = 'IME_GOSTA'
      Size = 50
    end
    object sqlRez_kredSOBA: TFloatField
      Alignment = taLeftJustify
      FieldName = 'SOBA'
    end
    object sqlRez_kredPRIHOD: TDateTimeField
      FieldName = 'PRIHOD'
    end
    object sqlRez_kredODHOD: TDateTimeField
      FieldName = 'ODHOD'
    end
    object sqlRez_kredDRZAVA: TStringField
      FieldName = 'DRZAVA'
      Size = 5
    end
    object sqlRez_kredTIP_GOST_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'TIP_GOST_ID'
    end
    object sqlRez_kredTIP_GOSTA: TStringField
      FieldName = 'TIP_GOSTA'
      Size = 30
    end
    object sqlRez_kredTIP_PROGRAM_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'TIP_PROGRAM_ID'
    end
    object sqlRez_kredTIP_PROGRAMA: TStringField
      FieldName = 'TIP_PROGRAMA'
      Size = 30
    end
    object sqlRez_kredPOGODBA_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'POGODBA_ID'
    end
    object sqlRez_kredPARTNER_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PARTNER_ID'
    end
    object sqlRez_kredPARTNER: TStringField
      FieldName = 'PARTNER'
      Size = 80
    end
    object sqlRez_kredPLACNIK_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PLACNIK_ID'
    end
    object sqlRez_kredPLACNIK: TStringField
      FieldName = 'PLACNIK'
      Size = 80
    end
    object sqlRez_kredNOCITEV: TFloatField
      FieldName = 'NOCITEV'
    end
    object sqlRez_kredPROMET_H: TFloatField
      FieldName = 'PROMET_H'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRez_kredPROMET_T: TFloatField
      FieldName = 'PROMET_T'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRez_kredPROMET_D: TFloatField
      FieldName = 'PROMET_D'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRez_kredPromet_skup: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Promet_skup'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlRez_kredOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
  end
  object dsRez_kred: TDataSource
    DataSet = sqlRez_kred
    Left = 624
    Top = 24
  end
  object sql_osn: TFDQuery
    OnCalcFields = sqlRez_kredCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PRIJAVA.PRIJAVA_ID,PRIJAVA.GOST_ID, GOST.NAZIV as IME_GOS' +
        'TA, PROMET.SOBA,'
      
        '       Trunc(PRIJAVA.DAT_PRI) as PRIHOD, PRIJAVA.DAT_ODH as ODHO' +
        'D,'
      '       DRZAVA.OZNAKA as DRZAVA,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV as TIP_GOSTA,'
      
        '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as TIP_PROGRAMA' +
        ','
      
        '       REZERVACIJA.POGODBA_ID, REZERVACIJA.PARTNER_ID, PARTNER.N' +
        'AZIV as PARTNER,'
      
        '       PLACNIK.PARTNER_ID as PLACNIK_ID, decode(nvl(PLACNIK.PART' +
        'NER_ID,0),0,'#39'Samopla'#269'nik'#39',PLACNIK.NAZIV) as PLACNIK,'
      '       PRIJAVA.DAT_ODH - Trunc(PRIJAVA.DAT_PRI) as NOCITEV,'
      '       PROMET.PROMET_H, PROMET.PROMET_T, PROMET.PROMET_D,'
      '       PRIJAVA.OBRAT_ID'
      
        'from PRIJAVA, REZERVACIJA, GOST, DRZAVA, TIP_GOST, TIP_PROGRAM, ' +
        'PARTNER,'
      '     (select distinct PRIJAVA_ID,PARTNER_ID,NAZIV from ('
      '      select RACUNI.PRIJAVA_ID,RACUNI.PARTNER_ID,PARTNER.NAZIV'
      '      from RACUNI,PARTNER '
      '      where RACUNI.PARTNER_ID = PARTNER.PARTNER_ID '
      '        and RACUNI.HOTEL_PROST = 0 '
      '      union all '
      
        '      select RACUN_PRIJAVE.PRIJAVA_ID,RACUNI.PARTNER_ID,PARTNER.' +
        'NAZIV '
      '      from RACUN_PRIJAVE,RACUNI,PARTNER '
      '      where RACUNI.PARTNER_ID = PARTNER.PARTNER_ID '
      '        and RACUNI.HOTEL_PROST = 0 '
      '        and RACUN_PRIJAVE.RACUN_ID = RACUNI.RACUN_ID '
      '      )) PLACNIK, '
      #9' (select P.PRIJAVA_ID, max(P.SOBA) as SOBA, '
      '             sum(decode(P.VRSTA_STORITVE, 3, '
      
        '      '#9'              decode(CENA_SIT, 0, CENA_VLT*nvl(T.TECAJ,1)' +
        ', CENA_SIT)*P.KOL, 0)) as PROMET_H, '
      '             sum(decode(P.VRSTA_STORITVE, 4, '
      
        '      '#9'              decode(CENA_SIT, 0, CENA_VLT*nvl(T.TECAJ,1)' +
        ', CENA_SIT)*P.KOL, 0)) as PROMET_T, '
      '             sum(decode(P.VRSTA_STORITVE, 3,0, 4,0, '
      
        '      '#9'              decode(CENA_SIT, 0, CENA_VLT*nvl(T.TECAJ,1)' +
        ', CENA_SIT)*P.KOL)) as PROMET_D '
      '      from ( '
      '      select PREMESTITEV.PRIJAVA_ID, '
      
        '             decode(PREMESTITEV.VRSTA_STORITVE,3, decode(PREMEST' +
        'ITEV.STATUS,'#39'A'#39',PREMESTITEV.PROSTOR_ID,0), 0) as SOBA, '
      #9'         PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, '
      
        '             PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMEST' +
        'ITEV.VALUTA_ID, '
      '             SUM(decode(sign(PREMESTITEV.VRSTA_STORITVE-4), '
      '      '#9'          1,decode(PREMESTITEV.OBLIKA_STORITVE, '
      
        '      '#9#9#9#9'       1,trunc(PREMESTITEV.DAT_KON)-trunc(PREMESTITEV.' +
        'DAT_ZAC), '
      '      '#9#9#9#9#9'     PREMESTITEV.KOLICINA), '
      
        '      '#9'            trunc(PREMESTITEV.DAT_KON)-trunc(PREMESTITEV.' +
        'DAT_ZAC) )) KOL '
      '      from PREMESTITEV'
      '      where PREMESTITEV.PRIJAVLJEN <> '#39'S'#39' '
      '      group by PREMESTITEV.PRIJAVA_ID, '
      
        '               decode(PREMESTITEV.VRSTA_STORITVE,3, decode(PREME' +
        'STITEV.STATUS,'#39'A'#39',PREMESTITEV.PROSTOR_ID,0), 0), '
      
        #9'           PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,' +
        ' '
      
        '               PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREME' +
        'STITEV.VALUTA_ID '
      '      ) P, '
      '      ( '
      '      SELECT TECAJ.VALUTA_ID, '
      '             decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE, '
      '      '#9'           2,TECAJ.NAK_TEC_CEK, '
      '      '#9#9'       3,TECAJ.SRE_TEC, '
      '      '#9#9'       4,TECAJ.PRO_TEC_EFE, '
      '      '#9#9'       TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj '
      '      FROM TECAJ, TECAJNICA '
      '      WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND '
      
        '            TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FRO' +
        'M TECAJNICA '
      
        '                                    WHERE DAT_VELJ_OD <= :Danes)' +
        ' '
      '      ) T '
      '      where P.VALUTA_ID=T.VALUTA_ID '
      '      group by P.PRIJAVA_ID '
      #9' ) PROMET '
      'where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID'
      '  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID '
      '  and PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID '
      '  and REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID(+)'
      '  and PRIJAVA.PRIJAVA_ID = PLACNIK.PRIJAVA_ID(+) '
      '  and PRIJAVA.PRIJAVA_ID = PROMET.PRIJAVA_ID(+) '
      '  and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID'
      '  and PRIJAVA.REZERVACIJA_ID <> 0'
      '  and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '  and PRIJAVA.OBRAT_ID >= :OdObr'
      '  and PRIJAVA.OBRAT_ID <= :DoObr'
      '')
    Left = 712
    Top = 26
    ParamData = <
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'OdObr'
        ParamType = ptInput
      end
      item
        Name = 'DoObr'
        ParamType = ptInput
      end>
  end
  object sql_osn_period: TFDQuery
    OnCalcFields = sqlRez_kredCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PRIJAVA.PRIJAVA_ID,PRIJAVA.GOST_ID, GOST.NAZIV as IME_GOS' +
        'TA, PROMET.SOBA,'
      
        '       Trunc(PRIJAVA.DAT_PRI) as PRIHOD, PRIJAVA.DAT_ODH as ODHO' +
        'D,'
      '       DRZAVA.OZNAKA as DRZAVA,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV as TIP_GOSTA,'
      
        '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as TIP_PROGRAMA' +
        ','
      
        '       REZERVACIJA.POGODBA_ID, REZERVACIJA.PARTNER_ID, PARTNER.N' +
        'AZIV as PARTNER,'
      
        '       PLACNIK.PARTNER_ID as PLACNIK_ID, decode(nvl(PLACNIK.PART' +
        'NER_ID,0),0,'#39'Samopla'#269'nik'#39',PLACNIK.NAZIV) as PLACNIK,'
      
        '      -- cast(least(:DatDo,trunc(PRIJAVA.DAT_ODH))-greatest(:Dat' +
        'Od,trunc(PRIJAVA.DAT_PRI)) as number) as NOCITEV,'
      '                     CASE'
      '                     WHEN :DatDo < trunc(PRIJAVA.DAT_ODH)'
      '                     THEN CAST(:DatDo AS DATE)'
      '                     ELSE trunc(PRIJAVA.DAT_ODH)'
      '                     END'
      '                      -'
      '                     CASE'
      '                     WHEN :DatOd > trunc(PRIJAVA.DAT_PRI)'
      '                     THEN CAST(:DatOd AS DATE)'
      '                     ELSE trunc(PRIJAVA.DAT_PRI)'
      '                     END as NOCITEV,'
      '       PROMET.PROMET_H, PROMET.PROMET_T, PROMET.PROMET_D,'
      '       PRIJAVA.OBRAT_ID'
      
        'from PRIJAVA, REZERVACIJA, GOST, DRZAVA, TIP_GOST, TIP_PROGRAM, ' +
        'PARTNER,'
      '     (select distinct PRIJAVA_ID,PARTNER_ID,NAZIV from ('
      '      select RACUNI.PRIJAVA_ID,RACUNI.PARTNER_ID,PARTNER.NAZIV'
      '      from RACUNI,PARTNER'
      '      where RACUNI.PARTNER_ID = PARTNER.PARTNER_ID'
      '        and RACUNI.HOTEL_PROST = 0'
      '      union all'
      
        '      select RACUN_PRIJAVE.PRIJAVA_ID,RACUNI.PARTNER_ID,PARTNER.' +
        'NAZIV'
      '      from RACUN_PRIJAVE,RACUNI,PARTNER'
      '      where RACUNI.PARTNER_ID = PARTNER.PARTNER_ID'
      '        and RACUNI.HOTEL_PROST = 0'
      '        and RACUN_PRIJAVE.RACUN_ID = RACUNI.RACUN_ID'
      '      )) PLACNIK,'
      #9' (select P.PRIJAVA_ID, max(P.SOBA) as SOBA,'
      '             sum(decode(P.VRSTA_STORITVE, 3,'
      
        '      '#9'              decode(CENA_SIT, 0, CENA_VLT*nvl(T.TECAJ,1)' +
        ', CENA_SIT)*P.KOL, 0)) as PROMET_H,'
      '             sum(decode(P.VRSTA_STORITVE, 4,'
      
        '      '#9'              decode(CENA_SIT, 0, CENA_VLT*nvl(T.TECAJ,1)' +
        ', CENA_SIT)*P.KOL, 0)) as PROMET_T,'
      '             sum(decode(P.VRSTA_STORITVE, 3,0, 4,0,'
      
        '      '#9'              decode(CENA_SIT, 0, CENA_VLT*nvl(T.TECAJ,1)' +
        ', CENA_SIT)*P.KOL)) as PROMET_D'
      '      from ('
      '      select PREMESTITEV.PRIJAVA_ID,'
      
        '             decode(PREMESTITEV.VRSTA_STORITVE,3, decode(PREMEST' +
        'ITEV.STATUS,'#39'A'#39',PREMESTITEV.PROSTOR_ID,0), 0) as SOBA,'
      
        '             PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID' +
        ','
      
        '             PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMEST' +
        'ITEV.VALUTA_ID,'
      '             CAST(sum('
      '                    CASE'
      
        '                    WHEN PREMESTITEV.VRSTA_STORITVE<=4 OR PREMES' +
        'TITEV.OBLIKA_STORITVE = 1 THEN'
      '                         CASE'
      
        '                         WHEN :DatDo < trunc(PREMESTITEV.DAT_KON' +
        ')'
      '                         THEN CAST(:DatDo AS DATE)'
      '                         ELSE trunc(PREMESTITEV.DAT_KON)'
      '                         END'
      '                          -'
      '                         CASE'
      
        '                         WHEN :DatOd > trunc(PREMESTITEV.DAT_ZAC' +
        ')'
      '                         THEN CAST(:DatOd AS DATE)'
      '                         ELSE trunc(PREMESTITEV.DAT_ZAC)'
      '                         END'
      '                    ELSE'
      '                      PREMESTITEV.KOLICINA'
      '                    END'
      '             ) as NUMBER)  as KOL'
      '      from PREMESTITEV'
      '      where PREMESTITEV.PRIJAVLJEN <> '#39'S'#39
      '        and trunc(PREMESTITEV.DAT_KON) >= :DatOd'
      '        and trunc(PREMESTITEV.DAT_ZAC) <= :DatDo'
      '      group by PREMESTITEV.PRIJAVA_ID,'
      
        '               decode(PREMESTITEV.VRSTA_STORITVE,3, decode(PREME' +
        'STITEV.STATUS,'#39'A'#39',PREMESTITEV.PROSTOR_ID,0), 0),'
      #9'       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,'
      
        '               PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREME' +
        'STITEV.VALUTA_ID'
      '      ) P,'
      '      ('
      '      SELECT TECAJ.VALUTA_ID,'
      '             decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      '      '#9'           2,TECAJ.NAK_TEC_CEK, '
      '      '#9#9'       3,TECAJ.SRE_TEC, '
      '      '#9#9'       4,TECAJ.PRO_TEC_EFE, '
      '      '#9#9'       TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj '
      '      FROM TECAJ, TECAJNICA '
      '      WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND '
      
        '            TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FRO' +
        'M TECAJNICA '
      
        '                                    WHERE DAT_VELJ_OD <= :Danes)' +
        ' '
      '      ) T '
      '      where P.VALUTA_ID=T.VALUTA_ID '
      '      group by P.PRIJAVA_ID '
      #9' ) PROMET '
      'where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID '
      '  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID '
      '  and PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID '
      '  and REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID(+) '
      '  and PRIJAVA.PRIJAVA_ID = PLACNIK.PRIJAVA_ID(+) '
      '  and PRIJAVA.PRIJAVA_ID = PROMET.PRIJAVA_ID(+) '
      '  and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID'
      '  and PRIJAVA.REZERVACIJA_ID <> 0'
      '  and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '  and PRIJAVA.OBRAT_ID >= :OdObr'
      '  and PRIJAVA.OBRAT_ID <= :DoObr'
      '')
    Left = 780
    Top = 26
    ParamData = <
      item
        Name = 'DatDo'
        ParamType = ptInput
      end
      item
        Name = 'DatOd'
        ParamType = ptInput
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'OdObr'
        ParamType = ptInput
      end
      item
        Name = 'DoObr'
        ParamType = ptInput
      end>
  end
  object sql_MS_period: TFDQuery
    OnCalcFields = sqlRez_kredCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PRIJAVA.PRIJAVA_ID,PRIJAVA.GOST_ID, GOST.NAZIV as IME_GOS' +
        'TA, PROMET.SOBA,'
      
        '       CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) AS DATETIM' +
        'E) as PRIHOD, PRIJAVA.DAT_ODH as ODHOD,'
      '       DRZAVA.OZNAKA as DRZAVA,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV as TIP_GOSTA,'
      
        '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as TIP_PROGRAMA' +
        ','
      
        '       REZERVACIJA.POGODBA_ID, REZERVACIJA.PARTNER_ID, PARTNER.N' +
        'AZIV as PARTNER,'
      '       PLACNIK.PARTNER_ID as PLACNIK_ID,'
      
        '       CASE ISNULL(PLACNIK.PARTNER_ID,0) WHEN 0  THEN '#39'Samopla'#269'n' +
        'ik'#39'  ELSE PLACNIK.NAZIV END as PLACNIK,'
      '       CAST(DATEDIFF(DAY,'
      '                     CASE'
      
        '                     WHEN :DatOd > CAST(ROUND(CAST(PRIJAVA.DAT_P' +
        'RI AS FLOAT),0,1)AS DATETIME)'
      '                     THEN CAST(:DatOd AS DATETIME)'
      
        '                     ELSE CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLO' +
        'AT),0,1)AS DATETIME)'
      '                     END'
      '                     ,'
      '                     CASE'
      
        '                     WHEN :DatDo < CAST(ROUND(CAST(PRIJAVA.DAT_O' +
        'DH AS FLOAT),0,1)AS DATETIME)'
      '                     THEN CAST(:DatDo AS DATETIME)'
      
        '                     ELSE ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0' +
        ',1)'
      '                     END)'
      #9#9#9'as FLOAT)  as NOCITEV,'
      #9'   PROMET.PROMET_H, PROMET.PROMET_T, PROMET.PROMET_D,'
      '       PRIJAVA.OBRAT_ID'
      'from REZERVACIJA, GOST, DRZAVA, TIP_GOST, TIP_PROGRAM, PARTNER,'
      '     PRIJAVA LEFT OUTER JOIN'
      '     (select distinct PRIJAVA_ID,PARTNER_ID,NAZIV from ('
      '      select RACUNI.PRIJAVA_ID,RACUNI.PARTNER_ID,PARTNER.NAZIV'
      '      from RACUNI,PARTNER'
      '      where RACUNI.PARTNER_ID = PARTNER.PARTNER_ID'
      '        and RACUNI.HOTEL_PROST = 0'
      '      union all'
      
        '      select RACUN_PRIJAVE.PRIJAVA_ID,RACUNI.PARTNER_ID,PARTNER.' +
        'NAZIV'
      '      from RACUN_PRIJAVE,RACUNI,PARTNER'
      '      where RACUNI.PARTNER_ID = PARTNER.PARTNER_ID'
      '        and RACUNI.HOTEL_PROST = 0'
      '        and RACUN_PRIJAVE.RACUN_ID = RACUNI.RACUN_ID'
      '      ) P ) PLACNIK ON PRIJAVA.PRIJAVA_ID=PLACNIK.PRIJAVA_ID'
      '       LEFT OUTER JOIN'
      #9' ('
      '      select P.PRIJAVA_ID, max(P.SOBA) as SOBA,'
      '       sum(CASE P.VRSTA_STORITVE WHEN  3  THEN'
      
        '      '#9'              CASE CENA_SIT WHEN  0 THEN  CENA_VLT*ISNULL' +
        '(T.TECAJ,1)  ELSE  CENA_SIT END *P.KOL  ELSE  0 END ) as PROMET_' +
        'H,'
      '       sum(CASE P.VRSTA_STORITVE WHEN  4  THEN'
      
        '      '#9'              CASE CENA_SIT WHEN  0  THEN  CENA_VLT*ISNUL' +
        'L(T.TECAJ,1)  ELSE  CENA_SIT END *P.KOL  ELSE  0 END ) as PROMET' +
        '_T,'
      
        '       sum(CASE P.VRSTA_STORITVE WHEN  3 THEN 0 WHEN  4  THEN 0 ' +
        ' ELSE'
      
        '      '#9'              CASE CENA_SIT WHEN  0  THEN  CENA_VLT*ISNUL' +
        'L(T.TECAJ,1)  ELSE  CENA_SIT END *P.KOL END ) as PROMET_D'
      '      from ('
      '      select PREMESTITEV.PRIJAVA_ID,'
      
        #9'         CASE PREMESTITEV.VRSTA_STORITVE WHEN 3 THEN CASE PREME' +
        'STITEV.STATUS WHEN '#39'A'#39' THEN PREMESTITEV.PROSTOR_ID ELSE 0 END EL' +
        'SE 0 END as SOBA,'
      #9'         PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,'
      
        '             PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMEST' +
        'ITEV.VALUTA_ID,'
      '             CAST(sum('
      '                    CASE'
      
        '                    WHEN PREMESTITEV.VRSTA_STORITVE<=4 OR PREMES' +
        'TITEV.OBLIKA_STORITVE = 1 THEN'
      '                      DATEDIFF(DAY,'
      '                          CASE'
      
        '                          WHEN :DatOd > CAST(ROUND(CAST(PREMESTI' +
        'TEV.DAT_ZAC AS FLOAT),0,1)AS DATETIME)'
      '                          THEN CAST(:DatOd AS DATETIME)'
      
        '                          ELSE CAST(ROUND(CAST(PREMESTITEV.DAT_Z' +
        'AC AS FLOAT),0,1)AS DATETIME)'
      '                          END'
      '                          ,'
      '                          CASE'
      
        '                          WHEN :DatDo < CAST(ROUND(CAST(PREMESTI' +
        'TEV.DAT_KON AS FLOAT),0,1)AS DATETIME)'
      '                          THEN CAST(:DatDo AS DATETIME)'
      
        '                          ELSE ROUND(CAST(PREMESTITEV.DAT_KON AS' +
        ' FLOAT),0,1)'
      '                          END)'
      #9#9'            ELSE'
      #9#9#9'          PREMESTITEV.KOLICINA'
      '                    END'
      #9#9'     ) as FLOAT)  as KOL'
      '      from PREMESTITEV'
      '      where PREMESTITEV.PRIJAVLJEN <> '#39'S'#39
      
        '        and CAST(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1) A' +
        'S DATETIME)  >= :DatOd'
      
        '        and CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) A' +
        'S DATETIME)  <= :DatDo'
      '      group by PREMESTITEV.PRIJAVA_ID,'
      
        '               CASE PREMESTITEV.VRSTA_STORITVE WHEN 3 THEN CASE ' +
        'PREMESTITEV.STATUS WHEN '#39'A'#39' THEN PREMESTITEV.PROSTOR_ID ELSE 0 E' +
        'ND ELSE 0 END,'
      #9'           PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,'
      
        '               PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREME' +
        'STITEV.VALUTA_ID'
      '      ) P,'
      '      ('
      '      SELECT TECAJ.VALUTA_ID,'
      '             CASE :Tec_prm WHEN 1 THEN TECAJ.NAK_TEC_EFE WHEN'
      '      '#9'           2 THEN TECAJ.NAK_TEC_CEK WHEN'
      '      '#9#9'       3 THEN TECAJ.SRE_TEC WHEN'
      '      '#9#9'       4  THEN TECAJ.PRO_TEC_EFE  ELSE'
      '      '#9#9'       TECAJ.PRO_TEC_CEK END  / TECAJ.EM as Tecaj'
      '      FROM TECAJ, TECAJNICA'
      '      WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '            TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FRO' +
        'M TECAJNICA'
      '                                    WHERE DAT_VELJ_OD <= :Danes)'
      '      ) T'
      '      where P.VALUTA_ID=T.VALUTA_ID'
      '      group by P.PRIJAVA_ID'
      #9' ) PROMET ON PRIJAVA.PRIJAVA_ID=PROMET.PRIJAVA_ID'
      'where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID'
      '  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID'
      '  and PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID'
      '  and REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID'
      '  and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID'
      '  and PRIJAVA.REZERVACIJA_ID <> 0'
      '  and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '  and PRIJAVA.OBRAT_ID >= :OdObr'
      '  and PRIJAVA.OBRAT_ID <= :DoObr'
      '')
    Left = 860
    Top = 26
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
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'OdObr'
        ParamType = ptInput
      end
      item
        Name = 'DoObr'
        ParamType = ptInput
      end>
  end
  object sql_MS: TFDQuery
    OnCalcFields = sqlRez_kredCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PRIJAVA.PRIJAVA_ID,PRIJAVA.GOST_ID, GOST.NAZIV as IME_GOS' +
        'TA, PROMET.SOBA,'
      
        '       CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) AS DATETIM' +
        'E) as PRIHOD, PRIJAVA.DAT_ODH as ODHOD,'
      '       DRZAVA.OZNAKA as DRZAVA,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV as TIP_GOSTA,'
      
        '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as TIP_PROGRAMA' +
        ','
      
        '       REZERVACIJA.POGODBA_ID, REZERVACIJA.PARTNER_ID, PARTNER.N' +
        'AZIV as PARTNER,'
      '       PLACNIK.PARTNER_ID as PLACNIK_ID,'
      
        '       CASE ISNULL(PLACNIK.PARTNER_ID,0) WHEN 0  THEN '#39'Samopla'#269'n' +
        'ik'#39'  ELSE PLACNIK.NAZIV END as PLACNIK,'
      
        '       CAST(DATEDIFF(DAY, CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLO' +
        'AT),0,1)AS DATETIME),'
      
        '                          CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS FLO' +
        'AT),0,1)AS DATETIME) )'
      #9#9#9'as FLOAT) as NOCITEV,'
      '       PROMET.PROMET_H, PROMET.PROMET_T, PROMET.PROMET_D,'
      '       PRIJAVA.OBRAT_ID'
      'from REZERVACIJA, GOST, DRZAVA, TIP_GOST, TIP_PROGRAM, PARTNER,'
      '     PRIJAVA LEFT OUTER JOIN'
      '     (select distinct PRIJAVA_ID,PARTNER_ID,NAZIV from ('
      '      select RACUNI.PRIJAVA_ID,RACUNI.PARTNER_ID,PARTNER.NAZIV'
      '      from RACUNI,PARTNER'
      '      where RACUNI.PARTNER_ID = PARTNER.PARTNER_ID'
      '        and RACUNI.HOTEL_PROST = 0'
      '      union all'
      
        '      select RACUN_PRIJAVE.PRIJAVA_ID,RACUNI.PARTNER_ID,PARTNER.' +
        'NAZIV'
      '      from RACUN_PRIJAVE,RACUNI,PARTNER'
      '      where RACUNI.PARTNER_ID = PARTNER.PARTNER_ID'
      '        and RACUNI.HOTEL_PROST = 0'
      '        and RACUN_PRIJAVE.RACUN_ID = RACUNI.RACUN_ID'
      '      ) P ) PLACNIK ON PRIJAVA.PRIJAVA_ID=PLACNIK.PRIJAVA_ID'
      '       LEFT OUTER JOIN'
      #9' ('
      '      select P.PRIJAVA_ID, max(P.SOBA) as SOBA,'
      '       sum(CASE P.VRSTA_STORITVE WHEN  3  THEN'
      
        '      '#9'              CASE CENA_SIT WHEN  0 THEN  CENA_VLT*ISNULL' +
        '(T.TECAJ,1)  ELSE  CENA_SIT END *P.KOL  ELSE  0 END ) as PROMET_' +
        'H,'
      '       sum(CASE P.VRSTA_STORITVE WHEN  4  THEN'
      
        '      '#9'              CASE CENA_SIT WHEN  0  THEN  CENA_VLT*ISNUL' +
        'L(T.TECAJ,1)  ELSE  CENA_SIT END *P.KOL  ELSE  0 END ) as PROMET' +
        '_T,'
      
        '       sum(CASE P.VRSTA_STORITVE WHEN  3 THEN 0 WHEN  4  THEN 0 ' +
        ' ELSE'
      
        '      '#9'              CASE CENA_SIT WHEN  0  THEN  CENA_VLT*ISNUL' +
        'L(T.TECAJ,1)  ELSE  CENA_SIT END *P.KOL END ) as PROMET_D'
      '      from ('
      '      select PREMESTITEV.PRIJAVA_ID,'
      
        #9'         CASE PREMESTITEV.VRSTA_STORITVE WHEN 3 THEN CASE PREME' +
        'STITEV.STATUS WHEN '#39'A'#39' THEN PREMESTITEV.PROSTOR_ID ELSE 0 END EL' +
        'SE 0 END as SOBA,'
      #9'         PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,'
      
        '             PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMEST' +
        'ITEV.VALUTA_ID,'
      '             CAST(sum('
      '                    CASE'
      
        '                    WHEN PREMESTITEV.VRSTA_STORITVE<=4 OR PREMES' +
        'TITEV.OBLIKA_STORITVE = 1 THEN'
      
        '                      DATEDIFF(DAY, CAST(ROUND(CAST(PREMESTITEV.' +
        'DAT_ZAC AS FLOAT),0,1)AS DATETIME),'
      
        '                                    CAST(ROUND(CAST(PREMESTITEV.' +
        'DAT_KON AS FLOAT),0,1)AS DATETIME) )'
      '                    ELSE'
      '                      PREMESTITEV.KOLICINA'
      '                    END'
      #9#9'     ) as FLOAT)  as KOL'
      '      from PREMESTITEV'
      '      where PREMESTITEV.PRIJAVLJEN <> '#39'S'#39
      
        '        and CAST(ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1) A' +
        'S DATETIME)  >= :DatOd'
      
        '        and CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) A' +
        'S DATETIME)  <= :DatDo'
      '      group by PREMESTITEV.PRIJAVA_ID,'
      
        '               CASE PREMESTITEV.VRSTA_STORITVE WHEN 3 THEN CASE ' +
        'PREMESTITEV.STATUS WHEN '#39'A'#39' THEN PREMESTITEV.PROSTOR_ID ELSE 0 E' +
        'ND ELSE 0 END,'
      #9'           PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,'
      
        '               PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREME' +
        'STITEV.VALUTA_ID'
      '      ) P,'
      '      ('
      '      SELECT TECAJ.VALUTA_ID,'
      '             CASE :Tec_prm WHEN 1 THEN TECAJ.NAK_TEC_EFE WHEN'
      '      '#9'           2 THEN TECAJ.NAK_TEC_CEK WHEN'
      '      '#9#9'       3 THEN TECAJ.SRE_TEC WHEN'
      '      '#9#9'       4  THEN TECAJ.PRO_TEC_EFE  ELSE'
      '      '#9#9'       TECAJ.PRO_TEC_CEK END  / TECAJ.EM as Tecaj'
      '      FROM TECAJ, TECAJNICA'
      '      WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '            TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FRO' +
        'M TECAJNICA'
      '                                    WHERE DAT_VELJ_OD <= :Danes)'
      '      ) T'
      '      where P.VALUTA_ID=T.VALUTA_ID'
      '      group by P.PRIJAVA_ID'
      #9' ) PROMET ON PRIJAVA.PRIJAVA_ID=PROMET.PRIJAVA_ID'
      'where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID'
      '  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID'
      '  and PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID'
      '  and REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID'
      '  and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID'
      '  and PRIJAVA.REZERVACIJA_ID <> 0'
      '  and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '  and PRIJAVA.OBRAT_ID >= :OdObr'
      '  and PRIJAVA.OBRAT_ID <= :DoObr'
      '')
    Left = 862
    Top = 80
    ParamData = <
      item
        Name = 'DatOd'
      end
      item
        Name = 'DatDo'
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
      end
      item
        Name = 'OdObr'
      end
      item
        Name = 'DoObr'
      end>
  end
end
