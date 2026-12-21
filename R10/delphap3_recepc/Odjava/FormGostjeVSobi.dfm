object frmGostjeVSobi: TfrmGostjeVSobi
  Left = 23
  Top = 151
  ActiveControl = grdGostjeVSobi
  Caption = 'Gostje v Sobi'
  ClientHeight = 203
  ClientWidth = 832
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 16
  object grdGostjeVSobi: TDBGrid
    Left = 0
    Top = 0
    Width = 832
    Height = 165
    Align = alClient
    DataSource = dssqlGibVSobi
    DrawingStyle = gdsClassic
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDrawColumnCell = grdGostjeVSobiDrawColumnCell
    OnDblClick = grdGostjeVSobiDblClick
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
    Top = 165
    Width = 832
    Height = 38
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 162
    DesignSize = (
      832
      38)
    object BtnOK: TBitBtn
      Left = 668
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Potrdi'
      ImageIndex = 3
      Images = frmStylesRcp.IkoneRcp
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 0
    end
    object BtnCancel: TBitBtn
      Left = 752
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Prekli'#269'i'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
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
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'Vrsta'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3
      end
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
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
