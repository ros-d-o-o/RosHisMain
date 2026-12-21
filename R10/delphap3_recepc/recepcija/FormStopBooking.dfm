object frmStopBooking: TfrmStopBooking
  Left = 0
  Top = 0
  Caption = 'Stop booking'
  ClientHeight = 653
  ClientWidth = 1104
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1104
    Height = 41
    Align = alTop
    Caption = 'Stop booking'
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 1104
    Height = 36
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object dbNav: TwwDBNavigator
      AlignWithMargins = True
      Left = 4
      Top = 4
      Width = 450
      Height = 28
      DataSource = dsStopBooking
      RepeatInterval.InitialDelay = 500
      RepeatInterval.Interval = 100
      Align = alLeft
      object dbNavFirst: TwwNavButton
        Left = 0
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Move to first record'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavFirst'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 0
        Style = nbsFirst
      end
      object dbNavPriorPage: TwwNavButton
        Left = 25
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Move backward 10 records'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavPriorPage'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 1
        Style = nbsPriorPage
      end
      object dbNavPrior: TwwNavButton
        Left = 50
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Move to prior record'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavPrior'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 2
        Style = nbsPrior
      end
      object dbNavNext: TwwNavButton
        Left = 75
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Move to next record'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavNext'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 3
        Style = nbsNext
      end
      object dbNavNextPage: TwwNavButton
        Left = 100
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Move forward 10 records'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavNextPage'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 4
        Style = nbsNextPage
      end
      object dbNavLast: TwwNavButton
        Left = 125
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Move to last record'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavLast'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 5
        Style = nbsLast
      end
      object dbNavInsert: TwwNavButton
        Left = 150
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Insert new record'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavInsert'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 6
        Style = nbsInsert
      end
      object dbNavDelete: TwwNavButton
        Left = 175
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Delete current record'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavDelete'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 7
        Style = nbsDelete
      end
      object dbNavEdit: TwwNavButton
        Left = 200
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Edit current record'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavEdit'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 8
        Style = nbsEdit
      end
      object dbNavPost: TwwNavButton
        Left = 225
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Post changes of current record'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavPost'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 9
        Style = nbsPost
      end
      object dbNavCancel: TwwNavButton
        Left = 250
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Cancel changes made to current record'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavCancel'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 10
        Style = nbsCancel
      end
      object dbNavRefresh: TwwNavButton
        Left = 275
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Refresh the contents of the dataset'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavRefresh'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 11
        Style = nbsRefresh
      end
      object dbNavSaveBookmark: TwwNavButton
        Left = 300
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Bookmark current record'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavSaveBookmark'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 12
        Style = nbsSaveBookmark
      end
      object dbNavRestoreBookmark: TwwNavButton
        Left = 325
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Go back to saved bookmark'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavRestoreBookmark'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 13
        Style = nbsRestoreBookmark
      end
      object dbNavFilterDialog: TwwNavButton
        Left = 350
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Filter the dataset'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavFilterDialog'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 14
        Style = nbsFilterDialog
      end
      object dbNavRecordViewDialog: TwwNavButton
        Left = 375
        Top = 0
        Width = 25
        Height = 25
        Hint = 'View current record'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavRecordViewDialog'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 15
        Style = nbsRecordViewDialog
      end
      object dbNavLocateDialog: TwwNavButton
        Left = 400
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Locate a specific record'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavLocateDialog'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 16
        Style = nbsLocateDialog
      end
      object dbNavSearchDialog: TwwNavButton
        Left = 425
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Search the dataset'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Transparent = False
        Caption = 'dbNavSearchDialog'
        Enabled = False
        DisabledTextColors.ShadeColor = clGray
        DisabledTextColors.HighlightColor = clBtnHighlight
        Index = 17
        Style = nbsSearchDialog
      end
    end
    object cbSqlVuporabi: TCheckBox
      Left = 624
      Top = 6
      Width = 193
      Height = 17
      Caption = 'prikazujemo samo V uporabi'
      Checked = True
      State = cbChecked
      TabOrder = 1
      OnClick = cbSqlVuporabiClick
    end
  end
  object pnlGrid: TPanel
    Left = 0
    Top = 77
    Width = 1104
    Height = 547
    Align = alClient
    TabOrder = 2
    object grd: TwwDBGrid
      Left = 1
      Top = 1
      Width = 1102
      Height = 545
      ControlType.Strings = (
        'EMAIL_POSLAN;CustomEdit;cbPoslano;F'
        'TIP_PROSTOR_ID;CustomEdit;cbTipProstor;F'
        'TIP_GOST_ID;CustomEdit;cbTipGost;F'
        'VRSTA_KONTROLE;CustomEdit;cbVK;F'
        'V_UPORABI;CustomEdit;cbVuporabi;F')
      Selected.Strings = (
        'OBRAT_ID'#9'10'#9'Obrat'#9#9
        'TIP_PROSTOR_ID'#9'5'#9'TP'#9'F'
        'Naziv TP'#9'15'#9'Naziv TP'#9'F'
        'TIP_GOST_ID'#9'5'#9'TG'#9'F'
        'Naziv TG'#9'20'#9'Naziv TG'#9'F'
        'DATUM_OD'#9'12'#9'Datum Od'#9'F'
        'DATUM_DO'#9'12'#9'Datum Do'#9'F'
        'VRSTA_KONTROLE'#9'12'#9'VK'#9'T'
        'EMAIL_POSLAN'#9'8'#9'Poslano'#9'F'
        'V_UPORABI'#9'10'#9'V uporabi'#9'F'
        'OPOMBA'#9'500'#9'Opomba'#9#9
        'DATUM_SPREMEMBE'#9'15'#9'Datum S'#9'F')
      IniAttributes.Delimiter = ';;'
      IniAttributes.UnicodeIniFile = False
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      Align = alClient
      DataSource = dsStopBooking
      TabOrder = 0
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      TitleLines = 1
      TitleButtons = False
      UseTFields = False
      object cbTipGost: TwwDBLookupCombo
        Left = 73
        Top = 152
        Width = 188
        Height = 24
        DropDownAlignment = taLeftJustify
        Selected.Strings = (
          'TIP_GOST_ID'#9'10'#9'TIP_GOST_ID'#9'F'#9
          'NAZIV'#9'30'#9'NAZIV'#9#9)
        DataField = 'TIP_GOST_ID'
        DataSource = dsStopBooking
        LookupTable = sqlTipGost
        LookupField = 'TIP_GOST_ID'
        TabOrder = 0
        AutoDropDown = False
        ShowButton = True
        PreciseEditRegion = False
        AllowClearKey = False
      end
      object cbVK: TwwDBComboBox
        Left = 140
        Top = 304
        Width = 121
        Height = 24
        ShowButton = True
        Style = csDropDown
        MapList = True
        AllowClearKey = False
        DataField = 'VRSTA_KONTROLE'
        DataSource = dsStopBooking
        DropDownCount = 8
        ItemHeight = 0
        Items.Strings = (
          'Stop'#9'1'
          'Informativno'#9'2')
        Sorted = False
        TabOrder = 1
        UnboundDataType = wwDefault
      end
      object cbVuporabi: TwwDBComboBox
        Left = 126
        Top = 360
        Width = 121
        Height = 24
        ShowButton = True
        Style = csDropDown
        MapList = True
        AllowClearKey = False
        DataField = 'V_UPORABI'
        DataSource = dsStopBooking
        DropDownCount = 8
        ItemHeight = 0
        Items.Strings = (
          'V uporabi'#9'1'
          'Izven uporabe'#9'2')
        Sorted = False
        TabOrder = 2
        UnboundDataType = wwDefault
      end
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 624
    Width = 1104
    Height = 29
    Align = alBottom
    TabOrder = 3
  end
  object cbTipProstor: TwwDBLookupCombo
    Left = 76
    Top = 168
    Width = 188
    Height = 24
    DropDownAlignment = taLeftJustify
    Selected.Strings = (
      'TIP_PROSTOR_ID'#9'10'#9'TIP_PROSTOR_ID'#9#9
      'NAZIV'#9'30'#9'NAZIV'#9#9)
    DataField = 'TIP_PROSTOR_ID'
    DataSource = dsStopBooking
    LookupTable = sqlTipProstor
    LookupField = 'TIP_PROSTOR_ID'
    TabOrder = 4
    AutoDropDown = False
    ShowButton = True
    PreciseEditRegion = False
    AllowClearKey = False
  end
  object cbPoslano: TwwDBComboBox
    Left = 129
    Top = 312
    Width = 121
    Height = 24
    ShowButton = True
    Style = csDropDown
    MapList = True
    AllowClearKey = False
    DataField = 'EMAIL_POSLAN'
    DataSource = dsStopBooking
    DropDownCount = 8
    ItemHeight = 0
    Items.Strings = (
      'Poslano'#9'1'
      'Ni poslano'#9)
    Sorted = False
    TabOrder = 5
    UnboundDataType = wwDefault
  end
  object sqlStopBooking: TFDQuery
    BeforePost = sqlStopBookingBeforePost
    OnNewRecord = sqlStopBookingNewRecord
    ConnectionName = 'DBRECEPC'
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT * FROM STOP_BOOKING')
    Left = 720
    Top = 120
    object sqlStopBookingSTOPBOOKING_AI: TFloatField
      DisplayLabel = 'Ai'
      DisplayWidth = 10
      FieldName = 'STOPBOOKING_AI'
      Origin = 'STOPBOOKING_AI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlStopBookingOBRAT_ID: TFloatField
      DisplayLabel = 'Obrat'
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object sqlStopBookingVRSTA_PROSTORA: TFloatField
      DisplayLabel = 'Vr. prostora'
      DisplayWidth = 10
      FieldName = 'VRSTA_PROSTORA'
      Origin = 'VRSTA_PROSTORA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlStopBookingTIP_PROSTOR_ID: TFloatField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 10
      FieldName = 'TIP_PROSTOR_ID'
      Origin = 'TIP_PROSTOR_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlStopBookingNazivTP: TStringField
      FieldKind = fkLookup
      FieldName = 'Naziv TP'
      LookupDataSet = sqlTipProstor
      LookupKeyFields = 'TIP_PROSTOR_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TIP_PROSTOR_ID'
      Lookup = True
    end
    object sqlStopBookingTIP_GOST_ID: TFloatField
      DisplayLabel = 'Tip gosta'
      DisplayWidth = 10
      FieldName = 'TIP_GOST_ID'
      Origin = 'TIP_GOST_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlStopBookingNazivTG: TStringField
      FieldKind = fkLookup
      FieldName = 'Naziv TG'
      LookupDataSet = sqlTipGost
      LookupKeyFields = 'TIP_GOST_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TIP_GOST_ID'
      Lookup = True
    end
    object sqlStopBookingOSEBA_ID: TFloatField
      DisplayLabel = 'Oseba'
      DisplayWidth = 10
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlStopBookingDATUM_OD: TDateTimeField
      DisplayLabel = 'Datum Od'
      DisplayWidth = 18
      FieldName = 'DATUM_OD'
      Origin = 'DATUM_OD'
      ProviderFlags = [pfInUpdate]
    end
    object sqlStopBookingDATUM_DO: TDateTimeField
      DisplayLabel = 'Datum Do'
      DisplayWidth = 18
      FieldName = 'DATUM_DO'
      Origin = 'DATUM_DO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlStopBookingDATUM_SPREMEMBE: TDateTimeField
      DisplayLabel = 'Datum S'
      DisplayWidth = 18
      FieldName = 'DATUM_SPREMEMBE'
      Origin = 'DATUM_SPREMEMBE'
      ProviderFlags = [pfInUpdate]
    end
    object sqlStopBookingOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 500
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      ProviderFlags = [pfInUpdate]
      Size = 500
    end
    object sqlStopBookingVRSTA_KONTROLE: TFloatField
      DisplayLabel = 'VK'
      DisplayWidth = 10
      FieldName = 'VRSTA_KONTROLE'
      Origin = 'VRSTA_KONTROLE'
      ProviderFlags = [pfInUpdate]
    end
    object sqlStopBookingEMAIL_POSLAN: TFloatField
      DisplayLabel = 'Poslano'
      DisplayWidth = 10
      FieldName = 'EMAIL_POSLAN'
      Origin = 'EMAIL_POSLAN'
      ProviderFlags = [pfInUpdate]
    end
    object sqlStopBookingV_UPORABI: TFloatField
      DisplayLabel = 'V uporabi'
      DisplayWidth = 10
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
      ProviderFlags = [pfInUpdate]
    end
  end
  object dsStopBooking: TDataSource
    DataSet = sqlStopBooking
    Left = 728
    Top = 176
  end
  object sqlTipProstor: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select  TIP_PROSTOR_ID, NAZIV'
      'from TIP_PROSTOR WHERE VRSTA_PROSTORA=0 '
      'order by TIP_PROSTOR_ID')
    Left = 654
    Top = 278
    object sqlTipProstorTIP_PROSTOR_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlTipProstorNAZIV: TStringField
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
  end
  object sqlTipGost: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select  TIP_GOST_ID, NAZIV'
      'from TIP_GOST WHERE NEAKTIVNO IS NULL '
      'order by TIP_GOST_ID')
    Left = 654
    Top = 350
    object sqlTipGostTIP_GOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_GOST_ID'
      Origin = 'TIP_GOST_ID'
      Required = True
    end
    object sqlTipGostNAZIV: TStringField
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 30
    end
  end
end
