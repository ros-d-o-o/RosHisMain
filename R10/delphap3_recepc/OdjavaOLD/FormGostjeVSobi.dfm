object frmGostjeVSobi: TfrmGostjeVSobi
  Left = 23
  Top = 151
  ActiveControl = grdGostjeVSobi
  Caption = 'frmGostjeVSobi'
  ClientHeight = 165
  ClientWidth = 717
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 16
  object grdGostjeVSobi: TDBGrid
    Left = 0
    Top = 0
    Width = 717
    Height = 124
    Align = alClient
    DataSource = dssqlGibVSobi
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDrawColumnCell = grdGostjeVSobiDrawColumnCell
    Columns = <
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'PRIJAVA_ID'
        Title.Caption = 'Prijava'
        Width = 51
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IMEGOSTA'
        Title.Caption = 'Ime gosta'
        Width = 250
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IMESKUPINE'
        Title.Caption = 'Skupina'
        Width = 230
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DatumOd'
        Title.Caption = 'Prihod'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DatumDo'
        Title.Caption = 'Odhod'
        Visible = True
      end>
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 124
    Width = 717
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BtnOK: TBitBtn
      Left = 368
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkOK
    end
    object BtnCancel: TBitBtn
      Left = 472
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object sqlGibVSobi: TFDQuery
    OnCalcFields = sqlGibVSobiCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select PREMESTITEV.PRIJAVA_ID,GOST.NAZIV as ImeGosta,PARTNER.NAZ' +
        'IV as ImeSkupine,'
      '       PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH,GOST.CRM'
      'from PREMESTITEV,PRIJAVA,GOST,PARTNER'
      'where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and'
      '      PRIJAVA.OBRAT_ID = :Obrat and'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) and'
      '      PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      PREMESTITEV.OBRAT_ID = :Obrat and'
      '      PREMESTITEV.VRSTA_STORITVE = :Vrsta and'
      '      PREMESTITEV.PRIJAVLJEN = '#39'D'#39' and'
      '      PREMESTITEV.STATUS = '#39'A'#39' and'
      '      PREMESTITEV.PROSTOR_ID = :Soba'
      'order by PRIJAVA.DAT_ODH,PREMESTITEV.PRIJAVA_ID')
    Left = 24
    Top = 35
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 1
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 1
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
        Value = 3
      end
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
        Value = 3015
      end>
    object sqlGibVSobiPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlGibVSobiIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object sqlGibVSobiIMESKUPINE: TStringField
      FieldName = 'IMESKUPINE'
      Size = 80
    end
    object sqlGibVSobiDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
    end
    object sqlGibVSobiDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
    end
    object sqlGibVSobiDatumOd: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'DatumOd'
      Calculated = True
    end
    object sqlGibVSobiDatumDo: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'DatumDo'
      Calculated = True
    end
    object sqlGibVSobiCRM: TFloatField
      FieldName = 'CRM'
    end
  end
  object dssqlGibVSobi: TDataSource
    DataSet = sqlGibVSobi
    Left = 112
    Top = 32
  end
end
