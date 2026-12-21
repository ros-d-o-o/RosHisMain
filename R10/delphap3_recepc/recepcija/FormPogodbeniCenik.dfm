object frmPogodbeniCenik: TfrmPogodbeniCenik
  Left = 166
  Top = 38
  BorderIcons = [biSystemMenu, biMinimize, biMaximize, biHelp]
  Caption = 'Pogodbeni cenik'
  ClientHeight = 720
  ClientWidth = 1104
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 701
    Width = 1104
    Height = 19
    Panels = <>
    ExplicitTop = 700
    ExplicitWidth = 1100
  end
  object Panel3: TPanel
    Left = 0
    Top = 36
    Width = 1104
    Height = 68
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1100
    object Label15: TLabel
      Left = 5
      Top = 11
      Width = 97
      Height = 16
      Alignment = taRightJustify
      Caption = 'Seznam pogodb:'
    end
    object Label1: TLabel
      Left = 59
      Top = 42
      Width = 42
      Height = 16
      Alignment = taRightJustify
      Caption = 'Prika'#382'i:'
    end
    object Label2: TLabel
      Left = 582
      Top = 42
      Width = 15
      Height = 16
      Caption = '---'
    end
    object rgPrikaz: TRadioGroup
      Left = 107
      Top = 36
      Width = 220
      Height = 26
      Columns = 2
      DefaultHeaderFont = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Aktivne pogodbe'
        'Vse pogodbe')
      ParentFont = False
      TabOrder = 2
      OnClick = rgDrzavaClick
    end
    object rgDrzava: TRadioGroup
      Left = 107
      Top = 6
      Width = 220
      Height = 26
      Columns = 2
      DefaultHeaderFont = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Vse pogodbe'
        'Izbira dr'#382'ave')
      ParentFont = False
      TabOrder = 0
      OnClick = rgDrzavaClick
    end
    object cmbDrzava: TwwDBLookupCombo
      Left = 333
      Top = 6
      Width = 370
      Height = 24
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'40'#9'Drzava'#9'F'
        'OZNAKA'#9'5'#9'Oznaka'#9'F')
      LookupTable = sqlDrzava
      LookupField = 'NAZIV'
      Options = [loColLines, loRowLines]
      Style = csDropDownList
      TabOrder = 1
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbDrzavaChange
    end
    object CheckBox1: TCheckBox
      Left = 333
      Top = 42
      Width = 137
      Height = 16
      Alignment = taLeftJustify
      Caption = 'Obdobje veljavnosti'
      TabOrder = 3
      OnClick = CheckBox1Click
    end
    object edDatumOd: TwwDBDateTimePicker
      Left = 476
      Top = 36
      Width = 100
      Height = 24
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 4
      UnboundDataType = wwDTEdtDate
    end
    object edDatumDo: TwwDBDateTimePicker
      Left = 603
      Top = 36
      Width = 100
      Height = 24
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 5
    end
  end
  object pnlIzbira: TPanel
    Left = 0
    Top = 664
    Width = 1104
    Height = 37
    Align = alBottom
    TabOrder = 2
    ExplicitTop = 663
    ExplicitWidth = 1100
    DesignSize = (
      1104
      37)
    object btnOK: TBitBtn
      Left = 935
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
      ExplicitLeft = 931
    end
    object btnCancel: TBitBtn
      Left = 1016
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
      ExplicitLeft = 1012
    end
    object Panel4: TPanel
      Left = 0
      Top = 1
      Width = 209
      Height = 39
      TabOrder = 2
      object Label14: TLabel
        Left = 6
        Top = 8
        Width = 46
        Height = 16
        Caption = 'Iskanje:'
      end
      object edtSearch: TEdit
        Left = 59
        Top = 5
        Width = 142
        Height = 24
        CharCase = ecUpperCase
        Enabled = False
        TabOrder = 0
        Text = 'EDTSEARCH'
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1104
    Height = 36
    Align = alTop
    Caption = 'SEZNAM POGODB'
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 3
    ExplicitWidth = 1100
    object Button1: TButton
      AlignWithMargins = True
      Left = 1004
      Top = 4
      Width = 96
      Height = 28
      Align = alRight
      Caption = 'Zapri'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 7
      ParentFont = False
      TabOrder = 0
      OnClick = Button1Click
      ExplicitLeft = 1000
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 104
    Width = 1104
    Height = 44
    Align = alTop
    TabOrder = 4
    ExplicitWidth = 1100
    object gpPogodbe: TGridPanel
      Left = 1
      Top = 1
      Width = 1102
      Height = 41
      Align = alTop
      ColumnCollection = <
        item
          Value = 11.328158211253570000
        end
        item
          Value = 11.095246629079660000
        end
        item
          Value = 10.867052329876810000
        end
        item
          Value = 10.643482367881100000
        end
        item
          Value = 10.424491955363090000
        end
        item
          Value = 10.210025622721420000
        end
        item
          Value = 12.056837175094080000
        end
        item
          Value = 11.808768680732530000
        end
        item
          Value = 11.565937027997750000
        end>
      ControlCollection = <
        item
          Column = 0
          Control = btnNovi
          Row = 0
        end
        item
          Column = 1
          Control = btnSpreminjanje
          Row = 0
        end
        item
          Column = 2
          Control = btnBrisanje
          Row = 0
        end
        item
          Column = 3
          Control = btnKopiranje
          Row = 0
        end
        item
          Column = 4
          Control = btnZakupi
          Row = 0
        end
        item
          Column = 5
          Control = btnOcenaAlotma
          Row = 0
        end
        item
          Column = 6
          Control = BitBtn3
          Row = 0
        end
        item
          Column = 7
          Control = btnTiskajPog
          Row = 0
        end
        item
          Column = 8
          Control = btnTiskaj
          Row = 0
        end>
      RowCollection = <
        item
          Value = 100.000000000000000000
        end
        item
        end>
      TabOrder = 0
      ExplicitWidth = 1098
      object btnNovi: TSpeedButton
        AlignWithMargins = True
        Left = 4
        Top = 4
        Width = 119
        Height = 33
        Align = alClient
        Caption = 'Nova'
        ImageIndex = 2
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        OnClick = btnNoviClick
        ExplicitLeft = 66
        ExplicitTop = 9
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnSpreminjanje: TSpeedButton
        AlignWithMargins = True
        Left = 129
        Top = 4
        Width = 116
        Height = 33
        Align = alClient
        Caption = 'Vsebina'
        ImageIndex = 137
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        OnClick = btnSpreminjanjeClick
        ExplicitLeft = 217
        ExplicitTop = 9
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnBrisanje: TSpeedButton
        AlignWithMargins = True
        Left = 251
        Top = 4
        Width = 113
        Height = 33
        Align = alClient
        Caption = 'Brisanje'
        ImageIndex = 10
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        OnClick = btnBrisanjeClick
        ExplicitLeft = 366
        ExplicitTop = 9
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnKopiranje: TSpeedButton
        AlignWithMargins = True
        Left = 370
        Top = 4
        Width = 111
        Height = 33
        Align = alClient
        Caption = 'Kopiraj'
        ImageIndex = 133
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = False
        OnClick = btnKopiranjeClick
        ExplicitLeft = 511
        ExplicitTop = 9
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnZakupi: TSpeedButton
        AlignWithMargins = True
        Left = 487
        Top = 4
        Width = 109
        Height = 33
        Align = alClient
        Caption = 'Zakupi'
        OnClick = btnZakupiClick
        ExplicitLeft = 654
        ExplicitTop = 9
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object btnOcenaAlotma: TSpeedButton
        AlignWithMargins = True
        Left = 602
        Top = 4
        Width = 106
        Height = 33
        Align = alClient
        Caption = 'Ocena alotma'
        Visible = False
        OnClick = btnOcenaAlotmaClick
        ExplicitLeft = 793
        ExplicitTop = 9
        ExplicitWidth = 23
        ExplicitHeight = 22
      end
      object BitBtn3: TBitBtn
        AlignWithMargins = True
        Left = 714
        Top = 4
        Width = 127
        Height = 33
        Align = alClient
        Caption = 'Excel'
        ImageIndex = 153
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 0
        OnClick = BitBtn3Click
        ExplicitLeft = 712
        ExplicitWidth = 126
      end
      object btnTiskajPog: TBitBtn
        AlignWithMargins = True
        Left = 847
        Top = 4
        Width = 124
        Height = 33
        Align = alClient
        Caption = 'Tiskaj pogodbe'
        ImageIndex = 271
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        TabOrder = 1
        OnClick = btnTiskajPogClick
        ExplicitLeft = 844
        ExplicitWidth = 123
      end
      object btnTiskaj: TBitBtn
        AlignWithMargins = True
        Left = 977
        Top = 4
        Width = 121
        Height = 33
        Align = alClient
        Caption = 'Tiskaj rezerv.'
        ImageIndex = 271
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        TabOrder = 2
        OnClick = btnTiskajClick
        ExplicitLeft = 973
      end
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 148
    Width = 1104
    Height = 516
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    OnEnter = cxGrid1Enter
    ExplicitWidth = 1100
    ExplicitHeight = 515
    object cxGrid1DBTableView1: TcxGridDBTableView
      OnDblClick = cxGrid1DBTableView1DblClick
      OnKeyPress = cxGrid1DBTableView1KeyPress
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCustomDrawCell = cxGrid1DBTableView1CustomDrawCell
      DataController.DataSource = dmPogodbe.dsSqlPogodbe
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.Visible = True
      FilterRow.ApplyChanges = fracImmediately
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsSelection.InvertSelect = False
      OptionsSelection.UnselectFocusedRecordOnExit = False
      OptionsView.GroupByBox = False
      Styles.OnGetContentStyle = cxGrid1DBTableView1StylesGetContentStyle
      object cxGrid1DBTableView1POGODBA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'POGODBA_ID'
      end
      object cxGrid1DBTableView1DESTINACIJA: TcxGridDBColumn
        DataBinding.FieldName = 'DESTINACIJA'
        Width = 150
      end
      object cxGrid1DBTableView1POG_PARTNER_ID: TcxGridDBColumn
        DataBinding.FieldName = 'POG_PARTNER_ID'
      end
      object cxGrid1DBTableView1NAZIV: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV'
        Width = 289
      end
      object cxGrid1DBTableView1DRZAVA: TcxGridDBColumn
        DataBinding.FieldName = 'DRZAVA'
        Width = 49
      end
      object cxGrid1DBTableView1KON_OSEBA: TcxGridDBColumn
        DataBinding.FieldName = 'KON_OSEBA'
      end
      object cxGrid1DBTableView1DAT_POGODBA: TcxGridDBColumn
        DataBinding.FieldName = 'DAT_POGODBA'
        Width = 110
      end
      object cxGrid1DBTableView1DAT_VELJ_OD: TcxGridDBColumn
        DataBinding.FieldName = 'DAT_VELJ_OD'
        Width = 100
      end
      object cxGrid1DBTableView1DAT_VELJ_DO: TcxGridDBColumn
        DataBinding.FieldName = 'DAT_VELJ_DO'
        Width = 100
      end
      object cxGrid1DBTableView1CENIK: TcxGridDBColumn
        DataBinding.FieldName = 'CENIK'
        Width = 180
      end
      object cxGrid1DBTableView1Soba: TcxGridDBColumn
        DataBinding.FieldName = 'Soba'
      end
      object cxGrid1DBTableView1PRODAJNIK: TcxGridDBColumn
        DataBinding.FieldName = 'PRODAJNIK'
      end
      object cxGrid1DBTableView1OPOMBE: TcxGridDBColumn
        DataBinding.FieldName = 'OPOMBE'
      end
      object cxGrid1DBTableView1POZOR: TcxGridDBColumn
        DataBinding.FieldName = 'POZOR'
        Visible = False
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object sqlDrzava: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from DRZAVA'
      'order by NAZIV')
    Left = 820
    Top = 44
    object sqlDrzavaNAZIV: TStringField
      DisplayLabel = 'Drzava'
      DisplayWidth = 40
      FieldName = 'NAZIV'
      Size = 40
    end
    object sqlDrzavaOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlDrzavaDRZAVA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'DRZAVA_ID'
      Visible = False
    end
    object sqlDrzavaPRIVZET_JEZIK_SK: TFloatField
      DisplayWidth = 10
      FieldName = 'PRIVZET_JEZIK_SK'
      Visible = False
    end
    object sqlDrzavaVALUTA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'VALUTA_ID'
      Visible = False
    end
    object sqlDrzavaDRZAVA_ID_SURS: TFloatField
      DisplayWidth = 10
      FieldName = 'DRZAVA_ID_SURS'
      Visible = False
    end
    object sqlDrzavaNAZIV_SURS: TStringField
      DisplayWidth = 40
      FieldName = 'NAZIV_SURS'
      Visible = False
      Size = 40
    end
    object sqlDrzavaTITULA_M: TStringField
      DisplayWidth = 20
      FieldName = 'TITULA_M'
      Visible = False
    end
    object sqlDrzavaTITULA_Z: TStringField
      DisplayWidth = 20
      FieldName = 'TITULA_Z'
      Visible = False
    end
    object sqlDrzavaNAGOVOR_M: TStringField
      DisplayWidth = 30
      FieldName = 'NAGOVOR_M'
      Visible = False
      Size = 30
    end
    object sqlDrzavaNAGOVOR_Z: TStringField
      DisplayWidth = 30
      FieldName = 'NAGOVOR_Z'
      Visible = False
      Size = 30
    end
    object sqlDrzavaNARODNOST: TStringField
      DisplayWidth = 30
      FieldName = 'NARODNOST'
      Visible = False
      Size = 30
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 922
    Top = 484
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svFont, svTextColor]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      TextColor = clRed
    end
  end
end
