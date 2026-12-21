object frmIzbiraStoritev: TfrmIzbiraStoritev
  Left = 88
  Top = 136
  Caption = 'frmIzbiraStoritev'
  ClientHeight = 416
  ClientWidth = 770
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 770
    Height = 53
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 16
      Width = 237
      Height = 16
      Caption = 'IZBIRA STORITEV ZA PRENOS V '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 264
      Top = 16
      Width = 74
      Height = 16
      Alignment = taCenter
      AutoSize = False
      Caption = 'HOTELSKI'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold, fsUnderline]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 346
      Top = 16
      Width = 54
      Height = 16
      Caption = 'RA'#268'UN'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 375
    Width = 770
    Height = 41
    Align = alBottom
    TabOrder = 1
    object btnOk: TBitBtn
      Left = 308
      Top = 8
      Width = 75
      Height = 25
      Caption = 'RA'#268'UN'
      TabOrder = 0
      Kind = bkOK
    end
    object btnCancel: TBitBtn
      Left = 396
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object grdPrenos: TDBGrid
    Left = 0
    Top = 53
    Width = 770
    Height = 322
    Align = alClient
    DataSource = dsIzbiraDS
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    ParentFont = False
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'Storitev'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DAT_ZAC'
        Title.Caption = 'Datum'
        Width = 67
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLICINA'
        Title.Caption = 'Koli'#269'ina'
        Width = 45
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Cena'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Znesek'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Oznaka'
        Title.Caption = 'Valuta'
        Width = 42
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ImeGosta'
        Title.Caption = 'Ime gosta'
        Visible = True
      end>
  end
  object sqlIzbiraDS: TFDQuery
    OnCalcFields = sqlIzbiraDSCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select *'
      'from PREMESTITEV'
      'where PREMESTITEV.VRSTA_STORITVE>4 and'
      '      (PREMESTITEV.OBLIKA_STORITVE is NULL or'
      '       PREMESTITEV.OBLIKA_STORITVE = 0) and'
      '      PREMESTITEV.NAC_OBR_STORITEV=:NacObr and'
      '      PREMESTITEV.RACUN_ZAP_PLACILO is NULL and'
      '      PREMESTITEV.PRIJAVLJEN='#39'D'#39' and'
      '      (PREMESTITEV.PRIJAVA_ID = :Prijava  OR'
      
        '       PREMESTITEV.PRIJAVA_ID in (select prijava_id from racun_p' +
        'rijave'
      '                                 where racun_id = :Racun))'
      'order by PREMESTITEV.PRIJAVA_ID,PREMESTITEV.DAT_ZAC')
    Left = 580
    Top = 8
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'NacObr'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Prijava'
        ParamType = ptUnknown
        Value = 1231
      end
      item
        DataType = ftInteger
        Name = 'Racun'
        ParamType = ptUnknown
        Value = 629
      end>
    object sqlIzbiraDSPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlIzbiraDSPREMESTITEV_ID: TFloatField
      FieldName = 'PREMESTITEV_ID'
    end
    object sqlIzbiraDSOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlIzbiraDSVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
    end
    object sqlIzbiraDSTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlIzbiraDSPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlIzbiraDSSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlIzbiraDSDAT_ZAC: TDateTimeField
      FieldName = 'DAT_ZAC'
    end
    object sqlIzbiraDSDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'
    end
    object sqlIzbiraDSVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlIzbiraDSSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlIzbiraDSCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object sqlIzbiraDSCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
    end
    object sqlIzbiraDSCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
    end
    object sqlIzbiraDSJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
    end
    object sqlIzbiraDSVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlIzbiraDSPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
    end
    object sqlIzbiraDSPOPUST_ODS: TFloatField
      FieldName = 'POPUST_ODS'
    end
    object sqlIzbiraDSAG_POPUST_ID: TFloatField
      FieldName = 'AG_POPUST_ID'
    end
    object sqlIzbiraDSAG_POPUST_ODS: TFloatField
      FieldName = 'AG_POPUST_ODS'
    end
    object sqlIzbiraDSDAT_PLACILO: TDateTimeField
      FieldName = 'DAT_PLACILO'
    end
    object sqlIzbiraDSPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object sqlIzbiraDSKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlIzbiraDSIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'
    end
    object sqlIzbiraDSNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'
    end
    object sqlIzbiraDSRACUN_ID_PLACILO: TFloatField
      FieldName = 'RACUN_ID_PLACILO'
    end
    object sqlIzbiraDSRACUN_ZAP_PLACILO: TFloatField
      FieldName = 'RACUN_ZAP_PLACILO'
    end
    object sqlIzbiraDSPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object sqlIzbiraDSOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object sqlIzbiraDSOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
    end
    object sqlIzbiraDSOBROKI: TStringField
      FieldName = 'OBROKI'
      Size = 3
    end
    object sqlIzbiraDSImeGosta: TStringField
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Size = 30
      Calculated = True
    end
    object sqlIzbiraDSStoritev: TStringField
      FieldKind = fkCalculated
      FieldName = 'Storitev'
      Size = 30
      Calculated = True
    end
    object sqlIzbiraDSCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlIzbiraDSZnesek: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlIzbiraDSOznaka: TStringField
      FieldKind = fkCalculated
      FieldName = 'Oznaka'
      Calculated = True
    end
  end
  object dsIzbiraDS: TDataSource
    DataSet = sqlIzbiraDS
    Left = 664
    Top = 8
  end
end
