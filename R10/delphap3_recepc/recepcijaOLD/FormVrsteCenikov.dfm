object frmVrsteCenikov: TfrmVrsteCenikov
  Left = 235
  Top = 164
  Width = 1234
  Height = 435
  Caption = 'frmVrsteCenikov'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 389
    Width = 1226
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1226
    Height = 41
    Align = alTop
    Caption = 'VRSTE CENIKOV'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
  end
  object grdCeniki: TwwDBGrid
    Left = 0
    Top = 41
    Width = 1226
    Height = 313
    Selected.Strings = (
      'NAZIV'#9'30'#9'Naziv'#9'F'
      'CENIK_ID'#9'8'#9'`ifra'#9'F'
      'VRSTA'#9'6'#9'Vrsta'#9'F'
      'NazivTG'#9'20'#9'Tip gosta'#9'F'
      'NazivTP'#9'20'#9'Tip programa'#9'F'
      'NazivPK'#9'20'#9'Prodajni kanal'#9'F'
      'WEB'#9'6'#9'Splet'#9'F'
      'PONUDBA'#9'7'#9'Ponudba'#9'F'
      'VELJA_OD'#9'12'#9'Velja od'#9'F'
      'VELJA_DO'#9'12'#9'Velja do'#9'F'
      'PRIHODI_OB'#9'6'#9'Prihodi'#9'F'
      'NOCITEV_MIN'#9'7'#9'Min noi'#9'F'
      'NOCITEV_MAX'#9'7'#9'Max noi'#9'F')
    TitleColor = clBtnFace
    OnRowChanged = grdCenikiRowChanged
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    DataSource = dsCeniki
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
    ParentFont = False
    TabOrder = 2
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = True
    OnCalcTitleAttributes = grdCenikiCalcTitleAttributes
    OnTitleButtonClick = grdCenikiTitleButtonClick
    OnDblClick = grdCenikiDblClick
    OnKeyDown = grdCenikiKeyDown
    OnKeyPress = edtSearchKeyPress
    IndicatorColor = icBlack
  end
  object pnlIzbira: TPanel
    Left = 0
    Top = 354
    Width = 1226
    Height = 35
    Align = alBottom
    TabOrder = 3
    object BitBtn1: TBitBtn
      Left = 518
      Top = 6
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkClose
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 209
      Height = 33
      Caption = 'Panel4'
      TabOrder = 1
      object Label14: TLabel
        Left = 9
        Top = 10
        Width = 34
        Height = 13
        Caption = 'Iskanje'
      end
      object edtSearch: TEdit
        Left = 60
        Top = 6
        Width = 121
        Height = 21
        CharCase = ecUpperCase
        TabOrder = 0
        Text = 'EDTSEARCH'
        OnKeyPress = edtSearchKeyPress
      end
    end
    object Panel1: TPanel
      Left = 211
      Top = 1
      Width = 185
      Height = 33
      TabOrder = 2
      object cbNeaktiv: TCheckBox
        Left = 21
        Top = 8
        Width = 150
        Height = 17
        Caption = 'Prika~i neaktivne cenike'
        TabOrder = 0
        OnClick = cbNeaktivClick
      end
    end
  end
  object wwDBLookupCombo1: TwwDBLookupCombo
    Left = 500
    Top = 116
    Width = 121
    Height = 21
    DropDownAlignment = taLeftJustify
    Selected.Strings = (
      'NAZIV'#9'30'#9'NAZIV'#9'F')
    DataField = 'TIP_GOST_ID'
    DataSource = dsCeniki
    LookupTable = sqlTG
    LookupField = 'TIP_GOST_ID'
    TabOrder = 4
    AutoDropDown = False
    ShowButton = True
    AllowClearKey = False
  end
  object wwDBLookupCombo2: TwwDBLookupCombo
    Left = 500
    Top = 138
    Width = 121
    Height = 21
    DropDownAlignment = taLeftJustify
    Selected.Strings = (
      'NAZIV'#9'30'#9'NAZIV'#9'F')
    DataField = 'TIP_PROGRAM_ID'
    DataSource = dsCeniki
    LookupTable = sqlTP
    LookupField = 'TIP_PROGRAM_ID'
    TabOrder = 5
    AutoDropDown = False
    ShowButton = True
    AllowClearKey = False
  end
  object wwDBLookupCombo3: TwwDBLookupCombo
    Left = 500
    Top = 160
    Width = 121
    Height = 21
    DropDownAlignment = taLeftJustify
    Selected.Strings = (
      'NAZIV'#9'30'#9'NAZIV'#9'F')
    DataField = 'TIP_PK_ID'
    DataSource = dsCeniki
    LookupTable = sqlPK
    LookupField = 'TIP_PK_ID'
    TabOrder = 6
    AutoDropDown = False
    ShowButton = True
    AllowClearKey = False
  end
  object sqlCeniki: TFDQuery
    BeforeEdit = sqlCenikiBeforeEdit
    BeforePost = sqlCenikiBeforePost
    AfterPost = sqlCenikiAfterPost
    BeforeDelete = sqlCenikiBeforeDelete
    OnNewRecord = sqlCenikiNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select *'
      'from VRSTA_CENIKA'
      'where REC_ZDR=:R_Z'
      'order by CENIK_ID DESC')
    Params.Data = {0100010003525F5A00030400010000000001}
    ControlType.Strings = (
      'WEB;CheckBox;1;0'
      'PONUDBA;CheckBox;1;0'
      'NazivTG;CustomEdit;wwDBLookupCombo1'
      'NazivTP;CustomEdit;wwDBLookupCombo2'
      'NazivPK;CustomEdit;wwDBLookupCombo3')
    ValidateWithMask = True
    Left = 244
    Top = 5
    object sqlCenikiNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'

      Size = 30
    end
    object sqlCenikiCENIK_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '`ifra'
      DisplayWidth = 8
      FieldName = 'CENIK_ID'

    end
    object sqlCenikiVRSTA: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Vrsta'
      DisplayWidth = 6
      FieldName = 'VRSTA'

    end
    object sqlCenikiNazivTG: TStringField
      DisplayLabel = 'Tip gosta'
      DisplayWidth = 20
      FieldName = 'NazivTG'
      LookupDataSet = sqlTG
      LookupKeyFields = 'TIP_GOST_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TIP_GOST_ID'
      Size = 30
      Lookup = True
    end
    object sqlCenikiNazivTP: TStringField
      DisplayLabel = 'Tip programa'
      DisplayWidth = 20
      FieldName = 'NazivTP'
      LookupDataSet = sqlTP
      LookupKeyFields = 'TIP_PROGRAM_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TIP_PROGRAM_ID'
      Size = 30
      Lookup = True
    end
    object sqlCenikiNazivPK: TStringField
      DisplayLabel = 'Prodajni kanal'
      DisplayWidth = 20
      FieldName = 'NazivPK'
      LookupDataSet = sqlPK
      LookupKeyFields = 'TIP_PK_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TIP_PK_ID'
      Size = 30
      Lookup = True
    end
    object sqlCenikiWEB: TFloatField
      DisplayLabel = 'Splet'
      DisplayWidth = 6
      FieldName = 'WEB'

    end
    object sqlCenikiPONUDBA: TFloatField
      DisplayLabel = 'Ponudba'
      DisplayWidth = 7
      FieldName = 'PONUDBA'

    end
    object sqlCenikiVELJA_OD: TDateTimeField
      DisplayLabel = 'Velja od'
      DisplayWidth = 12
      FieldName = 'VELJA_OD'

    end
    object sqlCenikiVELJA_DO: TDateTimeField
      DisplayLabel = 'Velja do'
      DisplayWidth = 12
      FieldName = 'VELJA_DO'

    end
    object sqlCenikiPRIHODI_OB: TStringField
      DisplayLabel = 'Prihodi'
      DisplayWidth = 6
      FieldName = 'PRIHODI_OB'

      Size = 10
    end
    object sqlCenikiNOCITEV_MIN: TFloatField
      DisplayLabel = 'Min noi'
      DisplayWidth = 7
      FieldName = 'NOCITEV_MIN'

    end
    object sqlCenikiNOCITEV_MAX: TFloatField
      DisplayLabel = 'Max noi'
      DisplayWidth = 7
      FieldName = 'NOCITEV_MAX'

    end
    object sqlCenikiREC_ZDR: TFloatField
      FieldName = 'REC_ZDR'

      Visible = False
    end
    object sqlCenikiTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'

      Visible = False
    end
    object sqlCenikiTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'

      Visible = False
    end
    object sqlCenikiTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'

      Visible = False
    end
  end
  object dsCeniki: TwwDataSource
    DataSet = sqlCeniki
    Left = 294
    Top = 5
  end
  object sqlTG: TFDQuery
    ConnectionName = 'DBRECEPC'
    DataSource = dsCeniki
    SQL.Strings = (
      'select 0 as TIP_GOST_ID,'#39'   -----   '#39' as NAZIV from dual'
      'union'
      'select TIP_GOST_ID, NAZIV from TIP_GOST'
      'where NEAKTIVNO is null')
    ValidateWithMask = True
    Left = 260
    Top = 104
  end
  object sqlTP: TFDQuery
    ConnectionName = 'DBRECEPC'
    DataSource = dsCeniki
    SQL.Strings = (
      'select 0 as TIP_PROGRAM_ID,'#39'   -----   '#39' as NAZIV from dual'
      'union'
      'select TIP_PROGRAM_ID, NAZIV from TIP_PROGRAM'
      'where NEAKTIVNO is null')
    ValidateWithMask = True
    Left = 322
    Top = 104
  end
  object sqlPK: TFDQuery
    ConnectionName = 'DBRECEPC'
    DataSource = dsCeniki
    SQL.Strings = (
      'select 0 as TIP_PK_ID,'#39'   -----   '#39' as NAZIV from dual'
      'union'
      'select TIP_PK_ID, NAZIV from TIP_PRODKANAL'
      'where NEAKTIVNO is null')
    ValidateWithMask = True
    Left = 380
    Top = 106
  end
end
