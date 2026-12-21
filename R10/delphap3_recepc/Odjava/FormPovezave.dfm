object frmPovezave: TfrmPovezave
  Left = 304
  Top = 150
  Caption = 'Povezave'
  ClientHeight = 153
  ClientWidth = 464
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  TextHeight = 16
  object grdPovezave: TDBGrid
    Left = 0
    Top = 0
    Width = 464
    Height = 115
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsRac_prij_L
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = FormKeyDown
    Columns = <
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'PRIJAVA_ID'
        Title.Caption = 'Prijava'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ImeGosta'
        Title.Caption = 'Ime gosta'
        Width = 280
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'SOBAGOSTA'
        Title.Caption = 'Soba'
        Visible = True
      end>
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 115
    Width = 464
    Height = 38
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 112
    DesignSize = (
      464
      38)
    object BtnCancel: TBitBtn
      Left = 380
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
    end
    object btnGost: TBitBtn
      Left = 196
      Top = 6
      Width = 80
      Height = 25
      Caption = '&Gost'
      ImageIndex = 264
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnGostClick
    end
    object btnSoba: TBitBtn
      Left = 282
      Top = 6
      Width = 80
      Height = 25
      Caption = '&Soba'
      ImageIndex = 402
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 2
      OnClick = btnSobaClick
    end
    object btnTiskaj: TBitBtn
      Left = 5
      Top = 6
      Width = 87
      Height = 25
      Caption = 'Tiskaj'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 3
      OnClick = btnTiskajClick
    end
    object BitBtn1: TBitBtn
      Left = 98
      Top = 6
      Width = 87
      Height = 25
      Caption = 'Gosti, stor.'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 4
      OnClick = BitBtn1Click
    end
  end
  object sqlRac_prij_L: TFDQuery
    OnCalcFields = sqlRac_prij_LCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select RACUN_PRIJAVE.PRIJAVA_ID, RACUN_PRIJAVE.PRISTOP_ZAP, RACU' +
        'N_PRIJAVE.STATUS, PREMESTITEV.PROSTOR_ID as SobaGosta'
      'from RACUN_PRIJAVE, PREMESTITEV'
      'where PREMESTITEV.STATUS = '#39'A'#39' and'
      '      PREMESTITEV.VRSTA_STORITVE = 3 and'
      #9'  RACUN_PRIJAVE.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID and'
      '      RACUN_PRIJAVE.RACUN_ID=:Rac and'
      '      RACUN_PRIJAVE.STATUS<>3'
      'order by PREMESTITEV.PROSTOR_ID'#9'  '
      '')
    Left = 48
    Top = 64
    ParamData = <
      item
        Name = 'Rac'
        DataType = ftInteger
        Value = 2800
      end>
    object sqlRac_prij_LPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlRac_prij_LPRISTOP_ZAP: TFloatField
      FieldName = 'PRISTOP_ZAP'
    end
    object sqlRac_prij_LSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object sqlRac_prij_LImeGosta: TStringField
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Calculated = True
    end
    object sqlRac_prij_LSOBAGOSTA: TFloatField
      FieldName = 'SOBAGOSTA'
    end
  end
  object dsRac_prij_L: TDataSource
    DataSet = sqlRac_prij_L
    Left = 136
    Top = 68
  end
end
