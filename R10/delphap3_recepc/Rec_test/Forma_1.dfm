object Form1: TForm1
  Left = 200
  Top = 108
  Width = 544
  Height = 375
  Caption = 'Form1'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object wwDBGrid1: TwwDBGrid
    Left = 16
    Top = 160
    Width = 505
    Height = 137
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    DataSource = wwDataSource1
    TabOrder = 0
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    IndicatorColor = icBlack
  end
  object Button1: TButton
    Left = 152
    Top = 312
    Width = 75
    Height = 25
    Caption = 'Button1'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 272
    Top = 312
    Width = 75
    Height = 25
    Caption = 'Button2'
    TabOrder = 2
    OnClick = Button2Click
  end
  object tblGosti: TwwTable
    Active = True
    ConnectionName = 'RECEPCIJA'
    IndexFieldNames = 'NAZIV'
    TableName = 'GOST'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 72
    Top = 24
  end
  object wwLookupDialog1: TwwLookupDialog
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    Options = [opShowOKCancel, opShowSearchBy, opGroupControls]
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = tblGosti
    Caption = 'Lookup'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecNormal
    UserButton1Caption = 'GUMB_1'
    UserButton2Caption = 'GUMB_2'
    OnUserButton1Click = wwLookupDialog1UserButton1Click
    Left = 168
    Top = 24
  end
  object tblPartner: TwwTable
    Active = True
    ConnectionName = 'RECEPCIJA'
    IndexFieldNames = 'NAZIV'
    TableName = 'PARTNER'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 72
    Top = 88
  end
  object wwLookupDialog2: TwwLookupDialog
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = tblPartner
    Caption = 'Lookup'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecNormal
    Left = 176
    Top = 88
  end
  object wwDataSource1: TwwDataSource
    DataSet = tblGosti
    Left = 264
    Top = 24
  end
end
