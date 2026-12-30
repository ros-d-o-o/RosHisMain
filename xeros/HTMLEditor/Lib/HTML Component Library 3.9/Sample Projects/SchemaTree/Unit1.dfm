object MainForm: TMainForm
  Left = 0
  Top = 0
  Caption = 'Schema Compare'
  ClientHeight = 1008
  ClientWidth = 1289
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 385
    Top = 0
    Height = 1008
    ExplicitLeft = 431
    ExplicitTop = 8
  end
  object Splitter2: TSplitter
    Left = 901
    Top = 0
    Height = 1008
    Align = alRight
    ExplicitLeft = 824
    ExplicitTop = 176
    ExplicitHeight = 100
  end
  object PageControl1: TPageControl
    Left = 388
    Top = 0
    Width = 513
    Height = 1008
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Script'
      object CreateScriptEditor: TJvWideHLEditor
        Left = 0
        Top = 0
        Width = 505
        Height = 980
        Cursor = crIBeam
        Completion.ItemHeight = 13
        Completion.CRLF = '/n'
        Completion.Separator = '='
        TabStops = '3 5'
        BracketHighlighting.StringEscape = #39#39
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Courier New'
        Font.Style = []
        Highlighter = hlSql
        Colors.Comment.Style = [fsItalic]
        Colors.Comment.ForeColor = clOlive
        Colors.Comment.BackColor = clWindow
        Colors.Number.ForeColor = clNavy
        Colors.Number.BackColor = clWindow
        Colors.Strings.ForeColor = clPurple
        Colors.Strings.BackColor = clWindow
        Colors.Symbol.ForeColor = clBlue
        Colors.Symbol.BackColor = clWindow
        Colors.Reserved.Style = [fsBold]
        Colors.Reserved.ForeColor = clWindowText
        Colors.Reserved.BackColor = clWindow
        Colors.Identifier.ForeColor = clWindowText
        Colors.Identifier.BackColor = clWindow
        Colors.Preproc.ForeColor = clGreen
        Colors.Preproc.BackColor = clWindow
        Colors.FunctionCall.ForeColor = clWindowText
        Colors.FunctionCall.BackColor = clWindow
        Colors.Declaration.ForeColor = clWindowText
        Colors.Declaration.BackColor = clWindow
        Colors.Statement.Style = [fsBold]
        Colors.Statement.ForeColor = clWindowText
        Colors.Statement.BackColor = clWindow
        Colors.PlainText.ForeColor = clWindowText
        Colors.PlainText.BackColor = clWindow
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 385
    Height = 1008
    Align = alLeft
    BevelOuter = bvNone
    TabOrder = 1
    object Tree: THtVirtualXMLTree
      Left = 0
      Top = 123
      Width = 385
      Height = 885
      Align = alClient
      ButtonStyle = bsTriangle
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      Header.AutoSizeIndex = 0
      Header.Font.Charset = DEFAULT_CHARSET
      Header.Font.Color = clWindowText
      Header.Font.Height = -11
      Header.Font.Name = 'Tahoma'
      Header.Font.Style = []
      Header.Height = 17
      Header.Options = [hoAutoResize, hoColumnResize, hoDrag, hoShowSortGlyphs, hoAutoSpring, hoHeaderClickAutoSort]
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 0
      TreeOptions.MiscOptions = [toAcceptOLEDrop, toFullRepaintOnResize, toGridExtensions, toInitOnSave, toToggleOnDblClick, toWheelPanning, toEditOnClick]
      TreeOptions.PaintOptions = [toShowButtons, toShowDropmark, toShowRoot, toThemeAware, toUseBlendedImages, toUseExplorerTheme, toHideTreeLinesIfThemed]
      TreeOptions.SelectionOptions = [toExtendedFocus]
      OnExpanding = TreeExpanding
      OnFocusChanged = TreeFocusChanged
      Styles.Strings = (
        
          '.virtualtreehint {padding: 5 5 5 5; font-family: "Segoe UI"; fon' +
          't-size: 10pt}'
        'i.fa-table:before {color: navy}'
        'i:before {color: orange; min-width: 16px; display: inline-block}')
      Active = False
      Scale = 1.000000000000000000
      ColorColDelta = 0
      Templates = <>
      AsyncLoading = False
      LoadingImageIndex = -1
      Columns = <
        item
          Position = 0
          Width = 381
          DataType = ftString
          FieldName = 'NAME'
        end>
    end
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 385
      Height = 123
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      object Label1: TLabel
        Left = 281
        Top = 3
        Width = 24
        Height = 13
        Caption = 'Type'
      end
      object DBPath: TLabeledEdit
        Left = 11
        Top = 19
        Width = 182
        Height = 21
        EditLabel.Width = 46
        EditLabel.Height = 13
        EditLabel.Caption = 'Database'
        TabOrder = 0
      end
      object UserEdit: TLabeledEdit
        Left = 11
        Top = 61
        Width = 150
        Height = 21
        EditLabel.Width = 22
        EditLabel.Height = 13
        EditLabel.Caption = 'User'
        TabOrder = 1
      end
      object PassEdit: TLabeledEdit
        Left = 175
        Top = 61
        Width = 150
        Height = 21
        EditLabel.Width = 46
        EditLabel.Height = 13
        EditLabel.Caption = 'Password'
        PasswordChar = '*'
        TabOrder = 2
      end
      object DBCombo: TComboBox
        Left = 283
        Top = 19
        Width = 80
        Height = 21
        Style = csDropDownList
        TabOrder = 3
        Items.Strings = (
          'Oracle'
          'MySQL'
          'Postgres'
          'MSSQL'
          'Firebird')
      end
      object ConnectBtn: TButton
        Left = 11
        Top = 92
        Width = 75
        Height = 25
        Caption = 'Connect'
        TabOrder = 4
        OnClick = ConnectBtnClick
      end
      object SchemaEdit: TLabeledEdit
        Left = 206
        Top = 19
        Width = 69
        Height = 21
        EditLabel.Width = 37
        EditLabel.Height = 13
        EditLabel.Caption = 'Schema'
        TabOrder = 5
      end
      object CompareTableBtn: TButton
        Left = 109
        Top = 92
        Width = 91
        Height = 25
        Caption = 'Compare Table'
        TabOrder = 6
        OnClick = CompareTableBtnClick
      end
    end
  end
  object Panel3: TPanel
    Left = 904
    Top = 0
    Width = 385
    Height = 1008
    Align = alRight
    BevelOuter = bvNone
    TabOrder = 2
    object RTree: THtVirtualXMLTree
      Left = 0
      Top = 123
      Width = 385
      Height = 885
      Align = alClient
      ButtonStyle = bsTriangle
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      Header.AutoSizeIndex = 0
      Header.Font.Charset = DEFAULT_CHARSET
      Header.Font.Color = clWindowText
      Header.Font.Height = -11
      Header.Font.Name = 'Tahoma'
      Header.Font.Style = []
      Header.Height = 17
      Header.Options = [hoAutoResize, hoColumnResize, hoDrag, hoShowSortGlyphs, hoAutoSpring, hoHeaderClickAutoSort]
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 0
      TreeOptions.MiscOptions = [toAcceptOLEDrop, toFullRepaintOnResize, toGridExtensions, toInitOnSave, toToggleOnDblClick, toWheelPanning, toEditOnClick]
      TreeOptions.PaintOptions = [toShowButtons, toShowDropmark, toShowRoot, toThemeAware, toUseBlendedImages, toUseExplorerTheme, toHideTreeLinesIfThemed]
      TreeOptions.SelectionOptions = [toExtendedFocus]
      OnExpanding = TreeExpanding
      OnFocusChanged = TreeFocusChanged
      Styles.Strings = (
        
          '.virtualtreehint {padding: 5 5 5 5; font-family: "Segoe UI"; fon' +
          't-size: 10pt}'
        'i.fa-table:before {color: navy}'
        'i:before {color: orange; min-width: 18px; display: inline-block}')
      Active = False
      Scale = 1.000000000000000000
      ColorColDelta = 0
      Templates = <>
      AsyncLoading = False
      LoadingImageIndex = -1
      Columns = <
        item
          Position = 0
          Width = 381
          DataType = ftString
          FieldName = 'NAME'
        end>
    end
    object Panel4: TPanel
      Left = 0
      Top = 0
      Width = 385
      Height = 123
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      object Label2: TLabel
        Left = 293
        Top = 3
        Width = 24
        Height = 13
        Caption = 'Type'
      end
      object RDBPath: TLabeledEdit
        Left = 11
        Top = 20
        Width = 190
        Height = 21
        EditLabel.Width = 46
        EditLabel.Height = 13
        EditLabel.Caption = 'Database'
        TabOrder = 0
      end
      object RUserEdit: TLabeledEdit
        Left = 11
        Top = 61
        Width = 150
        Height = 21
        EditLabel.Width = 22
        EditLabel.Height = 13
        EditLabel.Caption = 'User'
        TabOrder = 1
      end
      object RPassEdit: TLabeledEdit
        Left = 179
        Top = 61
        Width = 150
        Height = 21
        EditLabel.Width = 46
        EditLabel.Height = 13
        EditLabel.Caption = 'Password'
        PasswordChar = '*'
        TabOrder = 2
      end
      object RDBCombo: TComboBox
        Left = 295
        Top = 19
        Width = 80
        Height = 21
        Style = csDropDownList
        TabOrder = 3
        Items.Strings = (
          'Oracle'
          'MySQL'
          'Postgres'
          'MSSQL'
          'Firebird')
      end
      object RConnectBtn: TButton
        Left = 6
        Top = 92
        Width = 75
        Height = 25
        Caption = 'Connect'
        TabOrder = 4
        OnClick = RConnectBtnClick
      end
      object CompareBtn: TButton
        Left = 102
        Top = 92
        Width = 91
        Height = 25
        Caption = 'Compare Schema'
        TabOrder = 5
        OnClick = CompareBtnClick
      end
      object RSchemaEdit: TLabeledEdit
        Left = 218
        Top = 19
        Width = 69
        Height = 21
        EditLabel.Width = 37
        EditLabel.Height = 13
        EditLabel.Caption = 'Schema'
        TabOrder = 6
      end
    end
  end
end
