object frmNeplacStor: TfrmNeplacStor
  Left = 69
  Top = 0
  Caption = 'Nepla'#269'ane dodatne storitve'
  ClientHeight = 472
  ClientWidth = 938
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 453
    Width = 938
    Height = 19
    Panels = <>
    ExplicitTop = 452
    ExplicitWidth = 934
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 416
    Width = 938
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 415
    ExplicitWidth = 934
    DesignSize = (
      938
      37)
    object btnCancel: TBitBtn
      Left = 856
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 852
    end
    object btnTiskaj: TBitBtn
      Left = 6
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
  end
  object grdNeplacStor: TDBGrid
    Left = 0
    Top = 107
    Width = 938
    Height = 268
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsPremestitve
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
    Columns = <
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'PRIJAVA_ID'
        Width = 66
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV'
        Width = 270
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'STORITEV'
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'KOLICINA'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CENA_SIT'
        Title.Caption = 'Cena'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Znesek'
        Visible = True
      end>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 938
    Height = 107
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 934
    object Label2: TLabel
      Left = 37
      Top = 42
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label4: TLabel
      Left = 6
      Top = 74
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 215
      Top = 74
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object EditObrat: TEdit
      Left = 80
      Top = 39
      Width = 321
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
    object EditDatumOd: TMaskEdit
      Left = 80
      Top = 71
      Width = 113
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
      TabOrder = 1
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 288
      Top = 71
      Width = 113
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
      OnExit = EditDatumDoExit
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 936
      Height = 32
      Align = alTop
      Caption = 'Pregled nepla'#269'anih dodatnih storitev'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 3
      ExplicitWidth = 932
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 375
    Width = 938
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 374
    ExplicitWidth = 934
    object Label7: TLabel
      Left = 772
      Top = 10
      Width = 48
      Height = 16
      Caption = 'SKUPAJ:'
    end
    object SkupniZnesek: TMaskEdit
      Left = 826
      Top = 6
      Width = 105
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 0
      Text = '0,00'
    end
  end
  object dsPremestitve: TDataSource
    DataSet = sqlNeplacStor
    Left = 512
    Top = 40
  end
  object sqlNeplacStor: TFDQuery
    OnCalcFields = sqlNeplacStorCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT P.PRIJAVA_ID,'
      '       GOST.NAZIV,'
      '       P.OBRAT_ID,'
      '       P.VRSTA_STORITVE,'
      '       P.STORITEV_ID,'
      '       STORITEV.NAZIV STORITEV,'
      '       P.DATUM,'
      '       sum(P.KOLICINA) KOLICINA,'
      '       P.CENA_SIT,'
      '       P.CENA_VLT,'
      '       P.VALUTA_ID'
      'FROM ('
      'SELECT PREMESTITEV.PRIJAVA_ID,'
      '       PRIJAVA.GOST_ID,'
      '       PREMESTITEV.OBRAT_ID,'
      '       PREMESTITEV.VRSTA_STORITVE,'
      '       PREMESTITEV.STORITEV_ID,'
      '       Trunc(PRIJAVA.DAT_PRI) DATUM,'
      
        '       case when PREMESTITEV.VRSTA_STORITVE in (3,4) or PREMESTI' +
        'TEV.OBLIKA_STORITVE=1'
      
        '            then TRUNC(PREMESTITEV.DAT_KON) - TRUNC(PREMESTITEV.' +
        'DAT_ZAC)'
      '            else PREMESTITEV.KOLICINA end KOLICINA,'
      '       PREMESTITEV.CENA_SIT,'
      '       PREMESTITEV.CENA_VLT,'
      '       PREMESTITEV.VALUTA_ID'
      'FROM PREMESTITEV, PRIJAVA'
      'WHERE PREMESTITEV.OBRAT_ID=PRIJAVA.OBRAT_ID AND'
      '      PREMESTITEV.PRIJAVA_ID=PRIJAVA.PRIJAVA_ID AND'
      '      PREMESTITEV.NAC_OBR_STORITEV = 1 AND'
      
        '      ( ((PREMESTITEV.VRSTA_STORITVE in (3,4) OR PREMESTITEV.OBL' +
        'IKA_STORITVE=1) AND (PREMESTITEV.CENA_SIT<>0 OR PREMESTITEV.CENA' +
        '_VLT<>0) AND TRUNC(PREMESTITEV.DAT_ZAC)<>TRUNC(PREMESTITEV.DAT_K' +
        'ON) ) OR'
      
        '        (PREMESTITEV.VRSTA_STORITVE>4 AND (PREMESTITEV.KOLICINA*' +
        'PREMESTITEV.CENA_SIT<>0 OR PREMESTITEV.KOLICINA*PREMESTITEV.CENA' +
        '_VLT<>0) ) ) AND'
      '  '#9'  PREMESTITEV.IZPIS_DANE = 0 AND'
      '      PREMESTITEV.PRIJAVLJEN in ('#39'D'#39','#39'N'#39') AND'
      '      PRIJAVA.PRIJAVLJEN='#39'N'#39' AND'
      '      PREMESTITEV.RACUN_ID_PLACILO IS NULL AND'
      '      PREMESTITEV.RACUN_ZAP_PLACILO IS NULL AND'
      '      PREMESTITEV.OBRAT_ID=:OBRAT AND'
      
        '      PREMESTITEV.DAT_ZAC>=to_date('#39'01.01.2026'#39', '#39'dd.mm.yyyy'#39') -' +
        '-AND'
      
        '      --not exists (select null from PRIJAVA_ODJAVA where PRIJAV' +
        'A_ODJAVA.PRIJAVA_ID_ODJ = PREMESTITEV.PRIJAVA_ID)'
      ') P inner join GOST on P.GOST_ID = GOST.GOST_ID'
      
        '    inner join STORITEV on P.VRSTA_STORITVE = STORITEV.VRSTA_STO' +
        'RITVE'
      '                       and P.STORITEV_ID = STORITEV.STORITEV_ID'
      'GROUP BY'
      '       P.PRIJAVA_ID,'
      '       GOST.NAZIV,'
      '       P.OBRAT_ID,'
      '       P.VRSTA_STORITVE,'
      '       P.STORITEV_ID,'
      '       STORITEV.NAZIV,'
      '       P.DATUM,'
      '       P.CENA_SIT,'
      '       P.CENA_VLT,'
      '       P.VALUTA_ID'
      'HAVING SUM(P.KOLICINA) <>0'
      'ORDER BY P.DATUM')
    Left = 560
    Top = 40
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlNeplacStorPRIJAVA_ID: TFloatField
      DisplayLabel = 'Prijava'
      FieldName = 'PRIJAVA_ID'
    end
    object sqlNeplacStorNAZIV: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlNeplacStorOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlNeplacStorDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DATUM'
      Origin = 'DATUM'
    end
    object sqlNeplacStorVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlNeplacStorSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlNeplacStorSTORITEV: TStringField
      DisplayLabel = 'Naziv storitve'
      FieldName = 'STORITEV'
      Origin = 'STORITEV'
      Required = True
      Size = 30
    end
    object sqlNeplacStorKOLICINA: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      FieldName = 'KOLICINA'
    end
    object sqlNeplacStorCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlNeplacStorCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
    end
    object sqlNeplacStorKoliko: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Koliko'
      Calculated = True
    end
    object sqlNeplacStorZnesek: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlNeplacStorVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlNeplacStorCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena'
      Calculated = True
    end
  end
  object FDQuery1: TFDQuery
    OnCalcFields = sqlNeplacStorCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select premestitev.prijava_id, gost.naziv,'
      
        '       premestitev.nac_obr_storitev, premestitev.prijavljen, pri' +
        'java.prijavljen,'
      
        '       premestitev.status, premestitev.obrat_id, premestitev.rac' +
        'un_id_placilo,'
      '       premestitev.vrsta_storitve, premestitev.storitev_id,'
      
        '       premestitev.dat_zac,premestitev.DAT_KON,premestitev.OBLIK' +
        'A_STORITVE,'
      
        '       premestitev.KOLICINA,premestitev.cena_sit,premestitev.cen' +
        'a_vlt,'
      '       premestitev.VALUTA_ID, storitev.naziv'
      'from premestitev, prijava, gost, storitev'
      
        'where premestitev.vrsta_storitve = storitev.vrsta_storitve(+) an' +
        'd'
      '      premestitev.storitev_id = storitev.storitev_id(+) and'
      '      prijava.gost_id = gost.gost_id and'
      '      premestitev.obrat_id=prijava.obrat_id and'
      '      premestitev.prijava_id=prijava.prijava_id and'
      '      premestitev.prijavljen<>prijava.prijavljen and'
      '      premestitev.nac_obr_storitev = 1 and'
      
        '      ( ((PREMESTITEV.VRSTA_STORITVE=4 OR PREMESTITEV.OBLIKA_STO' +
        'RITVE=1) AND (PREMESTITEV.CENA_SIT<>0 or PREMESTITEV.CENA_VLT<>0' +
        ') AND Trunc(PREMESTITEV.DAT_ZAC)<>Trunc(PREMESTITEV.DAT_KON) ) O' +
        'R'
      
        '        (PREMESTITEV.VRSTA_STORITVE>4 AND (PREMESTITEV.KOLICINA*' +
        'PREMESTITEV.CENA_SIT<>0 or PREMESTITEV.KOLICINA*PREMESTITEV.CENA' +
        '_VLT<>0) ) ) and'
      #9'  PREMESTITEV.IZPIS_DANE = 0 and'
      '      premestitev.prijavljen='#39'D'#39' and'
      '      premestitev.racun_id_placilo is null and'
      '      premestitev.racun_zap_placilo is null and'
      '      premestitev.obrat_id=:Obrat'
      'order by premestitev.dat_zac'
      '')
    Left = 560
    Top = 88
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end>
  end
  object sqlNeplacStor_mssql: TFDQuery
    OnCalcFields = sqlNeplacStorCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT P.PRIJAVA_ID,'
      '       GOST.NAZIV,'
      '       P.OBRAT_ID,'
      '       P.VRSTA_STORITVE,'
      '       P.STORITEV_ID,'
      '       STORITEV.NAZIV STORITEV,'
      '       P.DATUM,'
      '       sum(P.KOLICINA) KOLICINA,'
      '       P.CENA_SIT,'
      '       P.CENA_VLT,'
      '       P.VALUTA_ID'
      'FROM ('
      'SELECT PREMESTITEV.PRIJAVA_ID,'
      '       PRIJAVA.GOST_ID,'
      '       PREMESTITEV.OBRAT_ID,'
      '       PREMESTITEV.VRSTA_STORITVE,'
      '       PREMESTITEV.STORITEV_ID,'
      
        '       cast(round(cast (PRIJAVA.DAT_PRI AS FLOAT), 0, 1) AS DATE' +
        'TIME) DATUM,'
      
        '       case when PREMESTITEV.VRSTA_STORITVE=4 or PREMESTITEV.OBL' +
        'IKA_STORITVE=1'
      
        '            then ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1) -' +
        ' ROUND(CAST (PREMESTITEV.DAT_ZAC AS FLOAT),0,1)'
      '            else PREMESTITEV.KOLICINA end KOLICINA,'
      '       PREMESTITEV.CENA_SIT,'
      '       PREMESTITEV.CENA_VLT,'
      '       PREMESTITEV.VALUTA_ID'
      'FROM PREMESTITEV, PRIJAVA'
      'WHERE PREMESTITEV.OBRAT_ID=PRIJAVA.OBRAT_ID AND'
      '      PREMESTITEV.PRIJAVA_ID=PRIJAVA.PRIJAVA_ID AND'
      '      PREMESTITEV.PRIJAVLJEN<>PRIJAVA.PRIJAVLJEN AND'
      '      PREMESTITEV.NAC_OBR_STORITEV = 1 AND'
      
        '      ( ((PREMESTITEV.VRSTA_STORITVE=4 OR PREMESTITEV.OBLIKA_STO' +
        'RITVE=1) AND (PREMESTITEV.CENA_SIT<>0 OR PREMESTITEV.CENA_VLT<>0' +
        ') AND (CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DAT' +
        'ETIME) <> CAST(ROUND(CAST (PREMESTITEV.DAT_KON AS FLOAT),0,1) AS' +
        ' DATETIME)) ) OR'
      
        '        (PREMESTITEV.VRSTA_STORITVE>4 AND (PREMESTITEV.KOLICINA*' +
        'PREMESTITEV.CENA_SIT<>0 OR PREMESTITEV.KOLICINA*PREMESTITEV.CENA' +
        '_VLT<>0) ) ) AND'
      #9'  PREMESTITEV.IZPIS_DANE = 0 AND'
      '      PREMESTITEV.PRIJAVLJEN='#39'D'#39' AND'
      '      PREMESTITEV.RACUN_ID_PLACILO IS NULL AND'
      '      PREMESTITEV.RACUN_ZAP_PLACILO IS NULL AND'
      '      PREMESTITEV.OBRAT_ID=:OBRAT'
      ') P inner join GOST on P.GOST_ID = GOST.GOST_ID'
      
        '    inner join STORITEV on P.VRSTA_STORITVE = STORITEV.VRSTA_STO' +
        'RITVE'
      '                       and P.STORITEV_ID = STORITEV.STORITEV_ID'
      'GROUP BY'
      '       P.PRIJAVA_ID,'
      '       GOST.NAZIV,'
      '       P.OBRAT_ID,'
      '       P.VRSTA_STORITVE,'
      '       P.STORITEV_ID,'
      '       STORITEV.NAZIV,'
      '       P.DATUM,'
      '       P.CENA_SIT,'
      '       P.CENA_VLT,'
      '       P.VALUTA_ID'
      'HAVING SUM(P.KOLICINA) <> 0'
      'ORDER BY P.DATUM')
    Left = 664
    Top = 40
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
end
