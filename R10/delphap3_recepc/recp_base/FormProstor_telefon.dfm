object frmProstor_telefon: TfrmProstor_telefon
  Left = 180
  Top = 87
  Caption = 'Povezave - Prostor - Telefon'
  ClientHeight = 401
  ClientWidth = 565
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 382
    Width = 565
    Height = 19
    Panels = <>
    ExplicitTop = 374
    ExplicitWidth = 561
  end
  object grdKrit: TDBGrid
    Left = 0
    Top = 153
    Width = 565
    Height = 190
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsSoba_tel
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnEnter = grdKritEnter
    OnKeyDown = grdKritKeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'PROSTOR_ID'
        Title.Caption = #352't. prostora'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TipProstora'
        Title.Caption = 'Tip prostora'
        Width = 180
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OpisLege'
        Title.Caption = 'Opis lege'
        Width = 180
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TEL'
        Title.Caption = 'Telefonska '#353't.'
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 565
    Height = 41
    Align = alTop
    BevelOuter = bvNone
    Caption = 'Povezava  prostor - telefonska '#353'tevilka'
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 561
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 41
    Width = 565
    Height = 76
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitWidth = 561
    object Label1: TLabel
      Left = 35
      Top = 14
      Width = 68
      Height = 16
      Alignment = taRightJustify
      Caption = 'Izbira sobe:'
    end
    object Label10: TLabel
      Left = 9
      Top = 46
      Width = 94
      Height = 16
      Alignment = taRightJustify
      Caption = 'Oblika pregleda:'
    end
    object Label2: TLabel
      Left = 380
      Top = 14
      Width = 52
      Height = 16
      Caption = #352't. sobe:'
    end
    object rgOblika: TRadioGroup
      Left = 109
      Top = 40
      Width = 250
      Height = 30
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Po '#353't. sobe'
        'Po telefonski '#353't.')
      TabOrder = 2
    end
    object rgSoba: TRadioGroup
      Left = 109
      Top = 6
      Width = 250
      Height = 30
      Columns = 2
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
        'Vse sobe'
        'Izbrana soba')
      ParentFont = False
      TabOrder = 0
      OnClick = rgSobaClick
    end
    object edSoba: TEdit
      Left = 438
      Top = 11
      Width = 71
      Height = 24
      TabOrder = 1
      Text = '0'
      OnExit = edSobaExit
      OnKeyDown = edSobaKeyDown
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 117
    Width = 565
    Height = 36
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 3
    object btnNovi: TSpeedButton
      Left = 9
      Top = 5
      Width = 80
      Height = 25
      Caption = 'Nova'
      ImageIndex = 0
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      OnClick = btnNoviClick
    end
    object btnSprememba: TSpeedButton
      Left = 95
      Top = 5
      Width = 80
      Height = 25
      Caption = 'Vsebina'
      ImageIndex = 137
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      OnClick = btnSpremembaClick
    end
    object btnBrisanje: TSpeedButton
      Left = 181
      Top = 6
      Width = 80
      Height = 25
      Caption = 'Brisanje'
      ImageIndex = 10
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      OnClick = btnBrisanjeClick
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 343
    Width = 565
    Height = 39
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 4
    ExplicitTop = 342
    DesignSize = (
      565
      39)
    object BitBtn1: TBitBtn
      Left = 484
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      Kind = bkClose
      NumGlyphs = 2
      TabOrder = 0
    end
  end
  object sqlSoba_tel: TFDQuery
    OnCalcFields = sqlSoba_telCalcFields
    OnNewRecord = sqlSoba_telNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.KeyFields = 'OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID'
    SQL.Strings = (
      'select * from PROSTOR_TEL'
      'where PROSTOR_ID =:Soba'
      'order by PROSTOR_ID'
      '')
    Left = 484
    Top = 242
    ParamData = <
      item
        Name = 'Soba'
        DataType = ftInteger
        Value = 13
      end>
    object sqlSoba_telOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlSoba_telVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
    end
    object sqlSoba_telPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlSoba_telTEL: TFloatField
      FieldName = 'TEL'
    end
    object sqlSoba_telTipProstora: TStringField
      FieldKind = fkCalculated
      FieldName = 'TipProstora'
      Calculated = True
    end
    object sqlSoba_telOpisLege: TStringField
      FieldKind = fkCalculated
      FieldName = 'OpisLege'
      Calculated = True
    end
  end
  object dsSoba_tel: TDataSource
    DataSet = sqlSoba_tel
    Left = 484
    Top = 290
  end
end
