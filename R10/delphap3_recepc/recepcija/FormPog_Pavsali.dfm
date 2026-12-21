object frmPog_Pavsali: TfrmPog_Pavsali
  Left = 175
  Top = 129
  Caption = 'Pav'#353'ali'
  ClientHeight = 299
  ClientWidth = 975
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWhite
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 975
    Height = 36
    Align = alTop
    Caption = 'PAV'#352'ALI'
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
  end
  object Panel2: TPanel
    Left = 0
    Top = 252
    Width = 975
    Height = 28
    Align = alBottom
    TabOrder = 1
    object btnCancel: TBitBtn
      Left = 757
      Top = 2
      Width = 75
      Height = 25
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 36
    Width = 975
    Height = 162
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsPavsali
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWhite
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'RACUN_ID'
        Title.Caption = 'Ra'#269'un'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV_GOST'
        Title.Caption = 'Ime gosta'
        Width = 160
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TIP_PLACILO'
        Title.Caption = 'Pla'#269'ilo'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PLACNIK'
        Title.Caption = 'Pla'#269'nik'
        Width = 160
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZNESEK'
        Title.Caption = 'Znesek'
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'POPUST'
        Title.Caption = 'Popust'
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PLACANO'
        Title.Caption = 'Pla'#269'ano'
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_PLAC'
        Title.Caption = 'Datum pla'#269'ila'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_OD'
        Title.Caption = 'Datum od'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_DO'
        Title.Caption = 'Datum do'
        Visible = True
      end>
  end
  object Panel3: TPanel
    Left = 0
    Top = 198
    Width = 975
    Height = 54
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object Label7: TLabel
      Left = 459
      Top = 6
      Width = 87
      Height = 16
      Caption = 'Znesek pav'#353'ala'
    end
    object Label1: TLabel
      Left = 546
      Top = 6
      Width = 71
      Height = 16
      Caption = 'Znesek pla'#269'.'
    end
    object Label2: TLabel
      Left = 798
      Top = 6
      Width = 39
      Height = 16
      Caption = 'Odprto'
    end
    object Label3: TLabel
      Left = 647
      Top = 6
      Width = 38
      Height = 16
      Caption = 'Popust'
    end
    object Label4: TLabel
      Left = 716
      Top = 6
      Width = 44
      Height = 16
      Caption = 'Pla'#269'ano'
    end
    object SkupniPavsal: TMaskEdit
      Left = 459
      Top = 24
      Width = 80
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 0
      Text = '0,00'
    end
    object SkupniZnesek: TMaskEdit
      Left = 545
      Top = 24
      Width = 80
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 1
      Text = '0,00'
    end
    object SkupniOdprto: TMaskEdit
      Left = 788
      Top = 24
      Width = 80
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 2
      Text = '0,00'
    end
    object SkupniPopust: TMaskEdit
      Left = 626
      Top = 24
      Width = 80
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 3
      Text = '0,00'
    end
    object SkupniPlacano: TMaskEdit
      Left = 707
      Top = 24
      Width = 80
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 4
      Text = '0,00'
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 280
    Width = 975
    Height = 19
    Panels = <>
  end
  object sqlPavsali: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select POGODBA.POGODBA_ID,'
      #9'   POG_VR.VREDNOST, '
      
        #9'   POG_PL.RACUN_ID, POG_PL.NAZIV_GOST, POG_PL.TIP_PLACILO, POG_' +
        'PL.NAZIV as PLACNIK,'
      #9'   POG_PL.ZNESEK + POG_PL.POPUST as ZNESEK, '
      #9'   POG_PL.POPUST,'
      #9'   POG_PL.ZNESEK as PLACANO, '
      #9'   POG_PL.DATUM_PLAC, POG_PL.DATUM_OD, POG_PL.DATUM_DO'
      'from POGODBA, '
      '     (select CENIK.POGODBA_ID, sum(CENIK_VR.CENA) VREDNOST'
      '      from CENIK, CENIK_VR'
      '      where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI'
      '        and CENIK_VR.VALUTA_ID = 978'
      '        and CENIK.VRSTA_STORITVE >= 5'
      '      group by CENIK.POGODBA_ID) POG_VR,'#9'    '
      '     (select RACUNI_PLACILA.POGODBA_ID, RACUNI.RACUN_ID,'
      
        '             RACUNI.NAZIV_GOST, PLACILO.TIP_PLACILO, PARTNER.NAZ' +
        'IV, '
      '             RACUNI_PLACILA.ZNESEK, '
      
        '      '#9'     nvl(RACUNI.VR_PROC_POPUST_1,0) + nvl(RACUNI.ZNESEK_P' +
        'OPUST_1,0) +'
      
        '      '#9'     nvl(RACUNI.VR_PROC_POPUST_2,0) + nvl(RACUNI.ZNESEK_P' +
        'OPUST_2,0) +'
      
        '      '#9'     nvl(RACUNI.VR_PROC_POPUST_3,0) + nvl(RACUNI.ZNESEK_P' +
        'OPUST_3,0) +'
      
        '      '#9'     nvl(RACUNI.VR_PROC_POPUST_4,0) + nvl(RACUNI.ZNESEK_P' +
        'OPUST_4,0) as POPUST,'
      '             RACUNI_PLACILA.DATUM_PLAC,'
      '      '#9'     RACUNI.DATUM_OD, RACUNI.DATUM_DO'
      '      from RACUNI_PLACILA, RACUNI, PLACILO, PARTNER'
      
        '      where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_' +
        'ID(+)'
      '        and RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+)'
      '        and RACUNI_PLACILA.RACUN_ID = RACUNI.RACUN_ID'
      '        and RACUNI_PLACILA.RACUN_ZAP = RACUNI.RACUN_ZAP'
      '        and RACUNI_PLACILA.STATUS <> 3'
      '        and RACUNI_PLACILA.POGODBA_ID<>0) POG_PL  '
      'where POGODBA.POGODBA_ID = POG_PL.POGODBA_ID(+)  '
      '  and POGODBA.POGODBA_ID = POG_VR.POGODBA_ID(+)  '
      '  and POGODBA.POGODBA_ID = :Pog'
      'order by POG_PL.RACUN_ID  '
      '')
    Left = 396
    Top = 10
    ParamData = <
      item
        Name = 'Pog'
        DataType = ftInteger
      end>
    object sqlPavsaliPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object sqlPavsaliVREDNOST: TFloatField
      FieldName = 'VREDNOST'
    end
    object sqlPavsaliRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlPavsaliNAZIV_GOST: TStringField
      FieldName = 'NAZIV_GOST'
      Size = 30
    end
    object sqlPavsaliTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'
    end
    object sqlPavsaliPLACNIK: TStringField
      FieldName = 'PLACNIK'
      Size = 80
    end
    object sqlPavsaliZNESEK: TFloatField
      FieldName = 'ZNESEK'
    end
    object sqlPavsaliPOPUST: TFloatField
      FieldName = 'POPUST'
    end
    object sqlPavsaliPLACANO: TFloatField
      FieldName = 'PLACANO'
    end
    object sqlPavsaliDATUM_PLAC: TDateTimeField
      FieldName = 'DATUM_PLAC'
    end
    object sqlPavsaliDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
    end
    object sqlPavsaliDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
    end
  end
  object dsPavsali: TwwDataSource
    DataSet = sqlPavsali
    Left = 544
  end
end
