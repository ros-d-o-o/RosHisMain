object Form1: TForm1
  Left = 226
  Top = 284
  Width = 1200
  Height = 900
  Caption = 'HTML Report Library: Report Samples (v.3.51)'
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
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 1184
    Height = 862
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Reports'
      object Splitter2: TSplitter
        Left = 249
        Top = 0
        Height = 834
      end
      object MenuPanel: THtPanel
        Left = 0
        Top = 0
        Width = 249
        Height = 834
        Align = alLeft
        Caption = 'MenuPanel'
        Color = 5592405
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = 16
        Font.Name = 'Times'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        HTML.Strings = (
          '<html>'
          ' <style>'
          '  body {background: #555}'
          
            ' .menu {background: #555; padding: 5 5; color: #eee; font-family' +
            ': Segoe UI;}'
          ' .menu a {text-decoration: none;'
          '     display: block;'
          '     color: #eee;'
          '     border: solid #555 1px;'
          '     border-radius: 4px;'
          '     padding: 3px 3px;'
          '     atransition: border-color 0.2s;'
          '   }'
          
            '  .menu a:hover {border-color: #888; background: linear-gradient' +
            '(top, #666, #444)}'
          
            '  .menu a:checked {color: #444; background: linear-gradient(top,' +
            ' #ee6, #bb5)}'
          '  .menu ul {margin-top: 0px; margin-left: 0px;}'
          '  .menu li {font-size: 16px; margin-bottom: 5px;}'
          '  .menu h3 {border-bottom: solid #eee 1px}'
          ' </style>'
          ''
          ' <div class="menu">'
          ' <h3>Report Samples</h3>'
          ' <ul>'
          '  <li><a href="simple">Simple report</a></li>'
          '  <li><a href="totals">Totals, Barcodes</a></li>'
          '  <li><a href="multiline">Multiline header</a></li>'
          '  <li><a href="styling">Cell styling</a></li>'
          '  <li><a href="rstyling">Row styling</a></li>'
          '  <li><a href="templates">Cell templates</a></li>'
          '  <li><a href="conditions">Conditional styling</a></li>'
          '  <li><a href="groups">Groups</a></li>'
          '  <li><a href="transform">Transform</a></li>'
          '  <li><a href="cross">Crosstab</a></li>'
          '  <li><a href="pics">Pictures</a></li>'
          '  <li><a href="bars">Bars</a></li>'
          '  <li><a href="masterdetail">Master-Detail</a></li>'
          '  <li><a href="masterdetail3">Master-Detail 3 levels</a></li>'
          '  <li><a href="interactive">Interactive</a></li>'
          '  <li><a href="chart">Charts</a></li>'
          '  <li><a href="map">World Map</a></li>'
          '  <li><a href="files">Files</a></li>'
          '  <li><a href="script">Script</a></li>'
          '  <li><a href="linked">Linked lists</a></li>'
          '  <li><a href="incremental">Incremental search</a></li>'
          '  <li><a href="Infinite">Infinite page</a></li>'
          '  <li><a href="dirtree">Directory tree</a></li>'
          ' </ul>'
          ' </div>'
          '</html>')
        OnUrlClick = MenuPanelUrlClick
        VerticalScrollBar = hsbAuto
        HighlightTextColor = 0
      end
      object Panel3: TPanel
        Left = 252
        Top = 0
        Width = 924
        Height = 834
        Align = alClient
        TabOrder = 1
        object Splitter1: TSplitter
          Left = 1
          Top = 254
          Width = 922
          Height = 3
          Cursor = crVSplit
          Align = alTop
        end
        object Panel1: TPanel
          Left = 1
          Top = 257
          Width = 922
          Height = 576
          Align = alClient
          TabOrder = 0
          object HtPanel1: THtPanel
            Left = 1
            Top = 28
            Width = 920
            Height = 547
            Align = alClient
            Caption = 'HtPanel1'
            Color = clWhite
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = 16
            Font.Name = 'Times New Roman'
            Font.Style = []
            ParentBackground = False
            ParentFont = False
            TabOrder = 0
            HorizontalScrollBar = hsbAlways
            HTML.Strings = (
              '<body style="background:white"/>')
            OnGetURL = HtPanel1GetURL
            OnGetImage = HtPanel1GetImage
            VerticalScrollBar = hsbAlways
            HighlightTextColor = 0
          end
          object Panel5: TPanel
            Left = 1
            Top = 1
            Width = 920
            Height = 27
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 1
            object Panel6: TPanel
              Left = 704
              Top = 0
              Width = 216
              Height = 27
              Align = alRight
              BevelOuter = bvNone
              TabOrder = 0
              object Label2: TLabel
                Left = 18
                Top = 8
                Width = 20
                Height = 13
                Caption = 'Find'
              end
              object NextBtn: TSpeedButton
                Left = 163
                Top = 2
                Width = 50
                Height = 22
                Caption = 'Next>>'
                OnClick = SearchEditChange
              end
              object SearchEdit: TEdit
                Left = 44
                Top = 2
                Width = 115
                Height = 21
                TabOrder = 0
                OnChange = SearchEditChange
              end
            end
          end
        end
        object ToolBar1: TToolBar
          Left = 1
          Top = 1
          Width = 922
          Height = 23
          AutoSize = True
          ButtonHeight = 19
          ButtonWidth = 91
          Caption = 'ToolBar1'
          DragMode = dmAutomatic
          List = True
          ShowCaptions = True
          TabOrder = 1
          object RunBtn: TToolButton
            Left = 0
            Top = 2
            AutoSize = True
            Caption = 'Run'
            ImageIndex = 0
            OnClick = RunBtnClick
          end
          object PrintPreviewBtn: TToolButton
            Left = 35
            Top = 2
            AutoSize = True
            Caption = 'Print Preview'
            ImageIndex = 1
            OnClick = PrintPreviewBtnClick
          end
          object SaveBtn: TToolButton
            Left = 114
            Top = 2
            AutoSize = True
            Caption = 'Save'
            ImageIndex = 2
            OnClick = SaveBtnClick
          end
          object BrowserBtn: TToolButton
            Left = 154
            Top = 2
            Caption = 'Open in Browser'
            ImageIndex = 3
            OnClick = BrowserBtnClick
          end
          object Button1: TButton
            Left = 245
            Top = 2
            Width = 141
            Height = 19
            Caption = 'Open Web Interface'
            TabOrder = 0
            OnClick = Button1Click
          end
        end
        object Panel4: TPanel
          Left = 1
          Top = 24
          Width = 922
          Height = 230
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 2
          object Editor: TMemo
            Left = 0
            Top = 0
            Width = 922
            Height = 230
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Courier New'
            Font.Style = []
            Lines.Strings = (
              '<h2>Reports Demo Application</h2>')
            ParentFont = False
            ScrollBars = ssBoth
            TabOrder = 0
          end
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Print Preview'
      ImageIndex = 1
    end
  end
  object PrintDialog1: TPrintDialog
    MaxPage = 800
    Options = [poPageNums]
    Left = 440
    Top = 200
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '.odf'
    Filter = 'PDF|*.pdf|All Files|*.*'
    Left = 520
    Top = 200
  end
  object IBDatabase1: TIBDatabase
    DatabaseName = 'TEST.FB'
    Params.Strings = (
      'user_name=SYSDBA'
      'password=masterkey')
    LoginPrompt = False
    DefaultTransaction = IBTransaction1
    IdleTimer = 0
    SQLDialect = 3
    TraceFlags = []
    Left = 329
    Top = 131
  end
  object IBTransaction1: TIBTransaction
    Active = False
    DefaultDatabase = IBDatabase1
    Params.Strings = (
      'read_committed'
      'rec_version'
      'nowait')
    AutoStopAction = saNone
    Left = 377
    Top = 131
  end
end
