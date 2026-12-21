object frmPog_Pavsali: TfrmPog_Pavsali
  Left = 175
  Top = 129
  Width = 983
  Height = 326
  Caption = 'frmPog_Pavsali'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 975
    Height = 41
    Align = alTop
    Caption = 'PAV`ALI'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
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
      TabOrder = 0
      Kind = bkCancel
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 41
    Width = 975
    Height = 157
    Align = alClient
    DataSource = dsPavsali
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        FieldName = 'RACUN_ID'
        Title.Caption = 'Raun'
      end
      item
        FieldName = 'NAZIV_GOST'
        Title.Caption = 'Ime gosta'
        Width = 160
      end
      item
        FieldName = 'TIP_PLACILO'
        Title.Caption = 'Plailo'
      end
      item
        FieldName = 'PLACNIK'
        Title.Caption = 'Planik'
        Width = 160
      end
      item
        FieldName = 'ZNESEK'
        Title.Caption = 'Znesek'
        Width = 75
      end
      item
        FieldName = 'POPUST'
        Title.Caption = 'Popust'
        Width = 75
      end
      item
        FieldName = 'PLACANO'
        Title.Caption = 'Plaano'
        Width = 75
      end
      item
        FieldName = 'DATUM_PLAC'
        Title.Caption = 'Datum plaila'
      end
      item
        FieldName = 'DATUM_OD'
        Title.Caption = 'Datum od'
      end
      item
        FieldName = 'DATUM_DO'
        Title.Caption = 'Datum do'
      end>
  end
  object Panel3: TPanel
    Left = 0
    Top = 198
    Width = 975
    Height = 54
    Align = alBottom
    TabOrder = 3
    object Label7: TLabel
      Left = 459
      Top = 6
      Width = 76
      Height = 13
      Caption = 'Znesek pavaala'
    end
    object Label1: TLabel
      Left = 546
      Top = 6
      Width = 62
      Height = 13
      Caption = 'Znesek pla.'
    end
    object Label2: TLabel
      Left = 798
      Top = 6
      Width = 32
      Height = 13
      Caption = 'Odprto'
    end
    object Label3: TLabel
      Left = 647
      Top = 6
      Width = 33
      Height = 13
      Caption = 'Popust'
    end
    object Label4: TLabel
      Left = 716
      Top = 6
      Width = 39
      Height = 13
      Caption = 'Plaano'
    end
    object SkupniPavsal: TMaskEdit
      Left = 459
      Top = 24
      Width = 75
      Height = 21
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 0
      Text = '0,00'
    end
    object SkupniZnesek: TMaskEdit
      Left = 533
      Top = 24
      Width = 75
      Height = 21
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 1
      Text = '0,00'
    end
    object SkupniOdprto: TMaskEdit
      Left = 756
      Top = 24
      Width = 75
      Height = 21
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 2
      Text = '0,00'
    end
    object SkupniPopust: TMaskEdit
      Left = 608
      Top = 24
      Width = 75
      Height = 21
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 3
      Text = '0,00'
    end
    object SkupniPlacano: TMaskEdit
      Left = 682
      Top = 24
      Width = 75
      Height = 21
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
    SimplePanel = False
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
    Params.Data = {0100010003506F6700030400000000000000}
    ValidateWithMask = True
    Left = 460
    Top = 2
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
