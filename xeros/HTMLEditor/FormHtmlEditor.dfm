object frmHtmlEditor: TfrmHtmlEditor
  Left = 0
  Top = 0
  Caption = 'HTML Editor'
  ClientHeight = 741
  ClientWidth = 1083
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnCreate = FormCreate
  OnHide = FormHide
  OnShow = FormShow
  TextHeight = 13
  object pnlViewAndEdit: TPanel
    Left = 0
    Top = 0
    Width = 1083
    Height = 741
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 0
    DesignSize = (
      1083
      741)
    object pcEditor: TPageControl
      Left = 0
      Top = 0
      Width = 1083
      Height = 741
      ActivePage = tabHTMLEdit
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnChange = pcEditorChange
      object tabHTMLEdit: TTabSheet
        Caption = 'Urejanje'
        object editorHTML: THtmlEditor
          Left = 0
          Top = 86
          Width = 1075
          Height = 508
          Cursor = crIBeam
          Align = alClient
          Caption = 'editorHTML'
          Color = clWindow
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = 16
          Font.Name = 'Calibri'
          Font.Style = []
          ParentBackground = False
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          TabStop = True
          Touch.InteractiveGestures = [igZoom, igPan, igPressAndTap]
          Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
          Touch.ParentTabletOptions = False
          Touch.TabletOptions = [toPressAndHold, toSmoothScrolling]
          OnClick = editorHTMLClick
          OnExit = editorHTMLExit
          OnMouseUp = editorHTMLMouseUp
          HTML.Strings = (
            '<p>&nbsp;</p>')
          OnKeyDown = editorHTMLKeyDown
          Styles.Strings = (
            'body {margin: 8 8; font-size: 13pt; } '
            'td, th {resize: horizontal}'
            'img {draggable: true; resize: both}'
            ''
            'atd {border: solid red 1px !important}'
            'atable {border: solid green 1px !important}'
            'xtemplate {background: #aa80ef70; }'
            ''
            '')
          TouchScroll = False
          HighlightTextColor = 0
          ScaleMin = 10.000000000000000000
          ScaleMax = 1000.000000000000000000
          OnCaretMoved = editorHTMLCaretMoved
          OnChange = editorHTMLChange
          PreserveStyleOnNewBlock = True
          BlockHighlightColor = -6250258
          TemplateMode = htmValue
          Encoding = heUTF8
          Options = [eoCaretVisible, eoEmbedDroppedImages, eoEmbedPastedImages]
          DefaultParaTag = 'p'
          IsControl = True
        end
        object pnlNavigator: TPanel
          Left = 0
          Top = 688
          Width = 1075
          Height = 22
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 1
          object lblScale: TLabel
            Left = 1038
            Top = 0
            Width = 37
            Height = 22
            Align = alRight
            Alignment = taCenter
            Caption = '100 %'
            Layout = tlCenter
            ExplicitHeight = 16
          end
          object TrackBar1: TTrackBar
            Left = 862
            Top = 0
            Width = 176
            Height = 22
            Align = alRight
            Max = 200
            Min = 50
            PageSize = 1
            Position = 100
            ShowSelRange = False
            TabOrder = 0
            TabStop = False
            OnChange = TrackBar1Change
          end
          object HtTagNavigator1: THtTagNavigator
            AlignWithMargins = True
            Left = 3
            Top = 3
            Width = 856
            Height = 16
            Align = alClient
            Caption = 'HtTagNavigator1'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clSilver
            Font.Height = 16
            Font.Name = 'Courier New'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 1
            Touch.InteractiveGestures = [igZoom, igPan, igPressAndTap]
            Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
            Touch.ParentTabletOptions = False
            Touch.TabletOptions = [toPressAndHold, toSmoothScrolling]
            Visible = False
            Active = False
            HTML.Strings = (
              '<a id=0><b>p</b></a>')
            Styles.Strings = (
              
                'a {text-decoration: none; color: #903050} a:hover {border: solid' +
                ' red 1px}')
            TouchScroll = False
            HighlightTextColor = 0
            ScaleMin = 10.000000000000000000
            ScaleMax = 1000.000000000000000000
            Editor = editorHTML
            SelectionColor = '#FF207020'
          end
        end
        object pnlAttributes: TPanel
          Left = 0
          Top = 594
          Width = 1075
          Height = 94
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 2
          Visible = False
          object DBGrid1: TDBGrid
            Left = 0
            Top = 0
            Width = 1075
            Height = 94
            Align = alClient
            DataSource = dsMemAttr
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -13
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
          end
        end
        object pnlToolbar: TPanel
          Left = 0
          Top = 0
          Width = 1075
          Height = 86
          Align = alTop
          AutoSize = True
          BevelOuter = bvNone
          TabOrder = 3
          object ToolBar1: TToolBar
            AlignWithMargins = True
            Left = 1
            Top = 1
            Width = 1073
            Height = 26
            Margins.Left = 1
            Margins.Top = 1
            Margins.Right = 1
            Margins.Bottom = 1
            AutoSize = True
            BorderWidth = 1
            ButtonWidth = 24
            Caption = 'ToolBar1'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Images = ImageList1
            List = True
            ParentFont = False
            AllowTextButtons = True
            TabOrder = 0
            ExplicitWidth = 614
            object btNew: TToolButton
              Left = 0
              Top = 0
              Hint = 'Novo'
              Action = HtActionNew1
            end
            object btOpen: TToolButton
              Left = 24
              Top = 0
              Hint = 'Odpri'
              Action = HtFileOpen1
            end
            object btSave: TToolButton
              Left = 48
              Top = 0
              Hint = '&Shrani'
              Action = HtFileSave1
            end
            object btSaveAs: TToolButton
              Left = 72
              Top = 0
              Action = HtFileSaveAs1
            end
            object btSaveAsPDF: TToolButton
              Left = 96
              Top = 0
              Hint = 'Shrani kot PDF'
              Caption = 'btSaveAsPDF'
              ImageIndex = 55
              ParentShowHint = False
              ShowHint = True
              OnClick = btSaveAsPDFClick
            end
            object btSaveAsPDFstream: TToolButton
              Left = 120
              Top = 0
              Hint = 'PDF predogled'
              ImageIndex = 61
              ParentShowHint = False
              ShowHint = True
              OnClick = btSaveAsPDFstreamClick
            end
            object ToolButton7: TToolButton
              Left = 144
              Top = 0
              Width = 8
              Caption = 'ToolButton7'
              ImageIndex = 16
              Style = tbsSeparator
            end
            object brPrintPreview: TToolButton
              Left = 152
              Top = 0
              Caption = 'brPrintPreview'
              ImageIndex = 48
              OnClick = brPrintPreviewClick
            end
            object btPDFprint: TToolButton
              Left = 176
              Top = 0
              Caption = 'btPDFprint'
              ImageIndex = 48
              Visible = False
            end
            object btPrintPDF: TToolButton
              Left = 200
              Top = 0
              Caption = 'btPrintPDF'
              ImageIndex = 48
              OnClick = btPrintPDFClick
            end
            object ToolButton3: TToolButton
              Left = 224
              Top = 0
              Width = 8
              Caption = 'ToolButton3'
              ImageIndex = 5
              Style = tbsSeparator
            end
            object btCopy: TToolButton
              Left = 232
              Top = 0
              Hint = 'Kopiraj'
              Action = HtActionCopy1
            end
            object btCut: TToolButton
              Left = 256
              Top = 0
              Hint = 'Izre'#382'i'
              Action = HtActionCut1
            end
            object btPaste: TToolButton
              Left = 280
              Top = 0
              Hint = 'Prilepi'
              Action = HtActionPaste1
            end
            object ToolButton12: TToolButton
              Left = 304
              Top = 0
              Action = htActionPrilepiNeoblikovano
              Caption = 'Prilepi kot neoblikovan HTML'
              ParentShowHint = False
              ShowHint = True
            end
            object btPasteImage: TToolButton
              Left = 328
              Top = 0
              Action = HtActionPasteImage1
              ImageIndex = 58
              Visible = False
            end
            object ToolButton4: TToolButton
              Left = 352
              Top = 0
              Width = 8
              Caption = 'ToolButton4'
              ImageIndex = 46
              Style = tbsSeparator
            end
            object btUndo: TToolButton
              Left = 360
              Top = 0
              Hint = 'Razveljavi'
              Action = HtActionUndo1
            end
            object btRedo: TToolButton
              Left = 384
              Top = 0
              Action = HtActionRedo1
            end
            object ToolButton5: TToolButton
              Left = 408
              Top = 0
              Width = 8
              Caption = 'ToolButton5'
              ImageIndex = 9
              Style = tbsSeparator
            end
            object btLink: TToolButton
              Left = 416
              Top = 0
              Action = HtActionAddUrl1
              Caption = 'Vstavi povezavo'
            end
            object btAddChar: TToolButton
              Left = 440
              Top = 0
              Hint = 'Dodaj znak'
              Action = HtActionAddChar1
            end
            object btAddImage: TToolButton
              Left = 464
              Top = 0
              Hint = 'Paste Image'
              Caption = 'Paste Image'
              ImageIndex = 25
              OnClick = btAddImageClick
            end
            object ToolButton6: TToolButton
              Left = 488
              Top = 0
              Width = 8
              Caption = 'ToolButton6'
              ImageIndex = 0
              Style = tbsSeparator
            end
            object edSearch: TButtonedEdit
              Left = 496
              Top = 0
              Width = 121
              Height = 22
              Images = ImageList1
              LeftButton.ImageIndex = 42
              LeftButton.Visible = True
              TabOrder = 2
              OnChange = edSearchChange
            end
            object ToolButton11: TToolButton
              Left = 617
              Top = 0
              Width = 8
              Caption = 'ToolButton11'
              ImageIndex = 27
              Style = tbsSeparator
            end
            object btAddTableCombo: THtAddTableCombo
              Left = 625
              Top = 0
              Width = 112
              Height = 22
              Hint = 'Dodaj tabelo'
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 0
              Align = alCustom
              Style = csOwnerDrawVariable
              DropDownCount = 30
              DropDownWidth = 200
              ItemHeight = 109
              ItemIndex = 0
              TabOrder = 0
              Text = 'Z'
              Items.Strings = (
                'Z'
                'z')
              HTML.Strings = (
                '<style> td {width: 18px; height: 16px; border: solid gray 1px;}'
                ' td:hover {background: #6699ff}'
                ' td:checked {background: #6699ff}'
                
                  '.title {background: #dde7ee; color: navy; font-size: 13px; font-' +
                  'family: '#39'Arial'#39'; padding: 2px 3px; margin: 1px 0}</style>'
                
                  '<div class="title"><xtemplate>TABLE</xtemplate>      <label><br>' +
                  '<input type="check" id="fullwidth" checked>100% width</label> <l' +
                  'abel><input type="check" id="fixed">Fixed columns</label></div>'
                
                  '<table cellspacing="2"><tr><td id="1"/><td id="2"/><td id="3"/><' +
                  'td id="4"/><td id="5"/><td id="6"/><td id="7"/><td id="8"/><td i' +
                  'd="9"/><td id="10"/></tr>'
                
                  '<tr><td id="1"/><td id="2"/><td id="3"/><td id="4"/><td id="5"/>' +
                  '<td id="6"/><td id="7"/><td id="8"/><td id="9"/><td id="10"/></t' +
                  'r>'
                
                  '<tr><td id="1"/><td id="2"/><td id="3"/><td id="4"/><td id="5"/>' +
                  '<td id="6"/><td id="7"/><td id="8"/><td id="9"/><td id="10"/></t' +
                  'r>'
                
                  '<tr><td id="1"/><td id="2"/><td id="3"/><td id="4"/><td id="5"/>' +
                  '<td id="6"/><td id="7"/><td id="8"/><td id="9"/><td id="10"/></t' +
                  'r>'
                
                  '<tr><td id="1"/><td id="2"/><td id="3"/><td id="4"/><td id="5"/>' +
                  '<td id="6"/><td id="7"/><td id="8"/><td id="9"/><td id="10"/></t' +
                  'r>'
                
                  '<tr><td id="1"/><td id="2"/><td id="3"/><td id="4"/><td id="5"/>' +
                  '<td id="6"/><td id="7"/><td id="8"/><td id="9"/><td id="10"/></t' +
                  'r>'
                
                  '<tr><td id="1"/><td id="2"/><td id="3"/><td id="4"/><td id="5"/>' +
                  '<td id="6"/><td id="7"/><td id="8"/><td id="9"/><td id="10"/></t' +
                  'r>'
                
                  '<tr><td id="1"/><td id="2"/><td id="3"/><td id="4"/><td id="5"/>' +
                  '<td id="6"/><td id="7"/><td id="8"/><td id="9"/><td id="10"/></t' +
                  'r>')
              ComboHTML.Strings = (
                '<style>body {font-family: Arial; font-size: 13px}</style>'
                '<img src="31"/> Add Table')
              Images = ImageList1
              Editor = editorHTML
            end
            object btTableAddRow: TToolButton
              Left = 737
              Top = 0
              Hint = 'Vstavi vrstico'
              Action = HtTableAddRow1
            end
            object btTableDeleteRow: TToolButton
              Left = 761
              Top = 0
              Hint = 'Izbri'#353'i vrstico'
              Action = HtTableDeleteRow1
            end
            object btTableInsertCol: TToolButton
              Left = 785
              Top = 0
              Hint = 'Vstavi stolpec'
              Action = HtTableInsertCol1
            end
            object btTableDeleteCol: TToolButton
              Left = 809
              Top = 0
              Hint = 'Izbri'#353'i stolpec'
              Action = HtTableDeleteCol1
            end
            object btTableIncColspan: TToolButton
              Left = 833
              Top = 0
              Hint = 'Zdru'#382'i celico'
              Action = HtTableIncColspan1
            end
            object btTableDecColspan: TToolButton
              Left = 857
              Top = 0
              Hint = 'Razdru'#382'i celico'
              Action = HtTableDecColspan1
            end
            object ToolButton20: TToolButton
              Left = 881
              Top = 0
              Width = 8
              Caption = 'ToolButton20'
              ImageIndex = 39
              Style = tbsSeparator
            end
            object btTableBorderCombo: THtTableBorderCombo
              Left = 889
              Top = 0
              Width = 43
              Height = 22
              Hint = 'Oblikuj tabelo'
              Style = csOwnerDrawVariable
              DropDownCount = 30
              DropDownWidth = 400
              Enabled = False
              ItemHeight = 192
              ItemIndex = 0
              TabOrder = 1
              TabStop = False
              Text = 'Z'
              Items.Strings = (
                'Z')
              HTML.Strings = (
                
                  '<style>body {min-height: 192px; font-size: 13px } .x {border: do' +
                  'tted silver 1px; width:20px; color: gray; height: 20px; position' +
                  ': absolute;}.x:hover, .lt:hover, .ma:hover, table:hover td, .mx:' +
                  'hover {background: #ffea70; border-color: darkorange; color: dar' +
                  'korange!important}.x:active, .lt:active, .ma:active table:active' +
                  ' {background: #ffef90; }.ma {position: absolute; border: solid s' +
                  'ilver 1px; color: gray}.mx {position: absolute; color: gray; bac' +
                  'kground: #eee} .mx div {padding: 1px}.b {border: solid silver 1p' +
                  'x; background: white;}.lt {width: 60px; height: 10px; position: ' +
                  'absolute; border-left: none; border-top: none; border-right: non' +
                  'e; border-color: silver; border-width: 1px;}.s  {box-shadow: 0 0' +
                  ' 1 #ccc}.w {height: 14px; font-size: 10px; border: solid silver ' +
                  '1px; text-align: center; padding: 2px 0px 0px 0px}.x, .ma {backg' +
                  'round: linear-gradient(to bottom, #fff, #f5f5fe 50%, e0e0ef 100%' +
                  '); }#all td {border: solid silver 1px; width: 12px; height: 10px' +
                  ';}#none td {border: dotted silver 1px;width: 12px; height: 10px;' +
                  '}table {boder-collapse: collapse; position: absolute; }#left {bo' +
                  'rder-left: solid silver 2px;}#top {border-top: solid silver 2px;' +
                  '}#right {border-right: solid silver 2px;}#bottom {border-bottom:' +
                  ' solid silver 2px;}#all:checked {border: solid darkorange 2px}#n' +
                  'one:checked {border: dotted darkorange 1px}#left:checked {border' +
                  '-left: solid darkorange 2px;}#top:checked {border-top: solid dar' +
                  'korange 2px;}#right:checked {border-right: solid darkorange 2px;' +
                  '}#bottom:checked {border-bottom: solid darkorange 2px;}.lt:check' +
                  'ed {border-color: darkorange}.ma:checked, .mx:checked, .mx:check' +
                  'ed div, .w:checked {border-color: darkorange; color: darkorange}' +
                  '.colors div {float: left; border: solid silver 1px; width: 12px;' +
                  ' height: 12px; margin: 0px 2px;}'
                
                  ' .colors div:hover {z-index: 2; border-color: orange; aborder-wi' +
                  'dth: 2px; box-shadow: 0px 0px 2px orange; }'
                ' .colors2 div {margin-top: -1px; margin-bottom: -1px}'
                ' .colors2 {clear: both}'
                
                  ' .title {clear: both; background: #dde7ee; color: navy; font-siz' +
                  'e: 13px; font-family: '#39'Arial'#39'; padding: 2px 3px; margin: 2px 0px' +
                  '}'
                
                  ' .auto {color: navy; font-size: 13px; font-family: '#39'Arial'#39'; padd' +
                  'ing: 3px 3px}'
                
                  ' .auto:hover {background: linear-gradient(to bottom, #fff6d4, #f' +
                  'fe08c)}'
                
                  ' </style><div id="s0" ls="2" w="0" class="lt" style="border-bott' +
                  'om-style: dotted; left: 122px; top: 5px;" ></div><div id="s1" ls' +
                  '="2" w="1" class="lt" style="border-bottom-style: solid; left: 1' +
                  '22px; top: 20px;" ></div><div id="s2" ls="2" w="2" class="lt" st' +
                  'yle="border-bottom-style: solid; border-width: 2px; left: 122px;' +
                  ' top: 35px;" ></div><div id="s3" ls="2" w="3" class="lt" style="' +
                  'border-bottom-style: solid; border-width: 3px; left: 122px; top:' +
                  ' 50px;" ></div><div id="s4" ls="2" w="4" class="lt" style="borde' +
                  'r-bottom-style: solid; border-width: 4px; left: 122px; top: 65px' +
                  ';" ></div><div id="s5" ls="2" w="5" class="lt" style="border-bot' +
                  'tom-style: solid; border-width: 5px; left: 122px; top: 80px;" ><' +
                  '/div><div id=w50 ww="50" class="x s w" style="width: 50px; left:' +
                  ' 10px; top: 10px;">50%</div><div id=w75 ww="75" class="x s w" st' +
                  'yle="width: 75px; left: 10px; top: 35px;">75%</div><div id=w100 ' +
                  'ww="100" class="x s w" style="width: 100px; left: 10px; top: 60p' +
                  'x;">100%</div><div id=wauto ww="0" class="x s w" style="width: 7' +
                  '0px; left: 10px; top: 85px;">Auto</div><div id="m1" p=0 class="m' +
                  'a" style="padding: -2px 2px; left: 11px; top: 126px;" >A</div><d' +
                  'iv id="m2" p=2 class="ma" style="padding: -1px 3px; left: 34px; ' +
                  'top: 124px;" >A</div><div id="m3" p=5 class="ma" style="padding:' +
                  ' 1px 5px; left: 60px; top: 120px;" >A</div><div id="m4" p=8 clas' +
                  's="ma" style="padding: 3px 6px; left: 90px; top: 116px;" >A</div' +
                  '><div id="m5" p=12 class="ma" style="padding: 6px 8px; left: 122' +
                  'px; top: 110px;" >A</div><div id="pp" class="ma s" style="color:' +
                  ' gray; padding: 0px 5px; left: 159px; top: 112px;border: none; b' +
                  'order-radius: 9px;font-size: 18px" >+</div><div id="r1" m=0 clas' +
                  's="mx" style="left: 11px; top: 155px;" ><div class="b" style="ma' +
                  'rgin: 0px;">M</div></div><div id="r2" m=2 class="mx" style="left' +
                  ': 34px; top: 153px; " ><div class="b" style="margin: 2px">M</div' +
                  '></div><div id="r2" m=4 class="mx" style="left: 60px; top: 151px' +
                  '; " ><div class="b" style="margin: 4px">M</div></div><div id="r2' +
                  '" m=6 class="mx" style="left: 89px; top: 149px; " ><div class="b' +
                  '" style="margin: 6px">M</div></div><div id="r2" m=8 class="mx" s' +
                  'tyle="left: 121px; top: 147px; " ><div class="b" style="margin: ' +
                  '8px">M</div></div><div id="mp" class="ma s" style="color: gray; ' +
                  'padding: 0px 5px; left: 159px; top: 153px;border: none; border-r' +
                  'adius: 9px;font-size: 18px" >+</div><div style="border-left: sol' +
                  'id silver 1px; padding-left: 10px; position: absolute; left: 190' +
                  'px; top:0; width: 200px; height: 190px;"><div class="colors auto' +
                  '" id="auto"><div style="width: 14px; height: 14px; background-co' +
                  'lor: #000"/>Auto</div>'
                '<div class="title">Theme colors</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #FFFFFF" id="c"></div>'
                ' <div style="background-color: #000000" id="c"></div>'
                ' <div style="background-color: #EEECE1" id="c"></div>'
                ' <div style="background-color: #1F497D" id="c"></div>'
                ' <div style="background-color: #4F81BD" id="c"></div>'
                ' <div style="background-color: #C0504D" id="c"></div>'
                ' <div style="background-color: #9BBB59" id="c"></div>'
                ' <div style="background-color: #8064A2" id="c"></div>'
                ' <div style="background-color: #4BACC6" id="c"></div>'
                ' <div style="background-color: #F79646" id="c"></div>'
                ' </div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #F2F2F2" id="c"/>'
                ' <div style="background-color: #7F7F7F" id="c"/>'
                ' <div style="background-color: #DDD9C3" id="c"/>'
                ' <div style="background-color: #C6D9F0" id="c"/>'
                ' <div style="background-color: #DBE5F1" id="c"/>'
                ' <div style="background-color: #F2DCDB" id="c"/>'
                ' <div style="background-color: #EBF1DD" id="c"/>'
                ' <div style="background-color: #E5E0EC" id="c"/>'
                ' <div style="background-color: #DBEEF3" id="c"/>'
                ' <div style="background-color: #FDEADA" id="c"/>'
                '</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #D8D8D8" id="c"/>'
                ' <div style="background-color: #595959" id="c"/>'
                ' <div style="background-color: #C4BD97" id="c"/>'
                ' <div style="background-color: #8DB3E2" id="c"/>'
                ' <div style="background-color: #B8CCE4" id="c"/>'
                ' <div style="background-color: #E5B9B7" id="c"/>'
                ' <div style="background-color: #D7E3BC" id="c"/>'
                ' <div style="background-color: #CCC1D9" id="c"/>'
                ' <div style="background-color: #B7DDE8" id="c"/>'
                ' <div style="background-color: #FBD5B5" id="c"/>'
                '</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #BFBFBF" id="c"/>'
                ' <div style="background-color: #3F3F3F" id="c"/>'
                ' <div style="background-color: #938953" id="c"/>'
                ' <div style="background-color: #548DD4" id="c"/>'
                ' <div style="background-color: #95B3D7" id="c"/>'
                ' <div style="background-color: #D99694" id="c"/>'
                ' <div style="background-color: #C3D69B" id="c"/>'
                ' <div style="background-color: #B2A2C7" id="c"/>'
                ' <div style="background-color: #92CDDC" id="c"/>'
                ' <div style="background-color: #FAC08F" id="c"/>'
                '</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #A5A5A5" id="c"/>'
                ' <div style="background-color: #262626" id="c"/>'
                ' <div style="background-color: #494429" id="c"/>'
                ' <div style="background-color: #17365D" id="c"/>'
                ' <div style="background-color: #366092" id="c"/>'
                ' <div style="background-color: #953734" id="c"/>'
                ' <div style="background-color: #76923C" id="c"/>'
                ' <div style="background-color: #5F497A" id="c"/>'
                ' <div style="background-color: #31859B" id="c"/>'
                ' <div style="background-color: #E36C09" id="c"/>'
                '</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #7F7F7F" id="c"/>'
                ' <div style="background-color: #0C0C0C" id="c"/>'
                ' <div style="background-color: #1D1B10" id="c"/>'
                ' <div style="background-color: #0F243E" id="c"/>'
                ' <div style="background-color: #244061" id="c"/>'
                ' <div style="background-color: #632423" id="c"/>'
                ' <div style="background-color: #4F6128" id="c"/>'
                ' <div style="background-color: #3F3151" id="c"/>'
                ' <div style="background-color: #205867" id="c"/>'
                ' <div style="background-color: #974806" id="c"/>'
                '</div>'
                '<div class="title">Standard colors</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #C00000" id="c"/>'
                ' <div style="background-color: #FF0000" id="c"/>'
                ' <div style="background-color: #FFC000" id="c"/>'
                ' <div style="background-color: #FFFF00" id="c"/>'
                ' <div style="background-color: #92D050" id="c"/>'
                ' <div style="background-color: #00B050" id="c"/>'
                ' <div style="background-color: #00B0F0" id="c"/>'
                ' <div style="background-color: #0070C0" id="c"/>'
                ' <div style="background-color: #002060" id="c"/>'
                ' <div style="background-color: #7030C0" id="c"/>'
                ' <br/></div>'
                
                  '<div class="auto colors2" id="other" style="border: solid #eee 1' +
                  'px; border-radius: 3px">Other colors...</div></div>')
              ComboHTML.Strings = (
                
                  '<style>table {border-collapse: collapse; margin: 3px 3px;} td {b' +
                  'order-color: gray}</style><table border="1" cellpadding="2"><tr>' +
                  '<td></td><td></td><td></td></tr><tr><td></td><td></td><td></td><' +
                  '/tr></table>')
              Images = ImageList1
              Editor = editorHTML
              LivePreview = True
            end
          end
          object ToolBar2: TToolBar
            AlignWithMargins = True
            Left = 1
            Top = 29
            Width = 1073
            Height = 56
            Margins.Left = 1
            Margins.Top = 1
            Margins.Right = 1
            Margins.Bottom = 1
            AutoSize = True
            BorderWidth = 1
            ButtonWidth = 127
            Caption = 'ToolBar2'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Images = ImageList1
            List = True
            ParentFont = False
            AllowTextButtons = True
            TabOrder = 1
            ExplicitWidth = 614
            object btHeader: TToolButton
              Left = 0
              Top = 0
              Caption = 'Normal'
              DropdownMenu = mnuHeader
              ImageIndex = 53
              Style = tbsTextButton
            end
            object FontCombo: THtFontCombo
              Left = 64
              Top = 0
              Width = 222
              Height = 22
              Style = csOwnerDrawFixed
              DropDownCount = 16
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              Sorted = True
              TabOrder = 0
              Items.Strings = (
                '!Arial'
                '!Calibri'
                '!Courier New'
                '!Segoe UI'
                '!Tahoma'
                '!Times New Roman'
                '!Verdana'
                '!Z'
                'Arial'
                'Bahnschrift'
                'Calibri'
                'Cambria'
                'Cambria Math'
                'Candara'
                'Cascadia Code'
                'Cascadia Code PL'
                'Cascadia Mono'
                'Cascadia Mono PL'
                'Comic Sans MS'
                'Consolas'
                'Constantia'
                'Corbel'
                'Courier New'
                'Ebrima'
                'Fira Code'
                'Fira Code Retina'
                'Franklin Gothic'
                'Gabriola'
                'Gadugi'
                'Georgia'
                'Hack'
                'Impact'
                'Ink Free'
                'IntelOne Mono'
                'Javanese Text'
                'JetBrains Mono'
                'JetBrains Mono NL'
                'Leelawadee UI'
                'Lucida Console'
                'Lucida Sans Unicode'
                'Malgun Gothic'
                'Marlett'
                'Microsoft Himalaya'
                'Microsoft JhengHei'
                'Microsoft JhengHei UI'
                'Microsoft New Tai Lue'
                'Microsoft PhagsPa'
                'Microsoft Sans Serif'
                'Microsoft Tai Le'
                'Microsoft YaHei'
                'Microsoft YaHei UI'
                'Microsoft Yi Baiti'
                'MingLiU_HKSCS-ExtB'
                'MingLiU_MSCS-ExtB'
                'MingLiU-ExtB'
                'Mongolian Baiti'
                'Monoid'
                'Monoid Retina'
                'MS Gothic'
                'MS PGothic'
                'MS UI Gothic'
                'MV Boli'
                'Myanmar Text'
                'Nirmala Text'
                'Nirmala UI'
                'NSimSun'
                'Palatino Linotype'
                'PMingLiU-ExtB'
                'Roboto'
                'Sans Serif Collection'
                'Segoe Fluent Icons'
                'Segoe MDL2 Assets'
                'Segoe Print'
                'Segoe Script'
                'Segoe UI'
                'Segoe UI Emoji'
                'Segoe UI Historic'
                'Segoe UI Symbol'
                'Segoe UI Variable Display'
                'Segoe UI Variable Small'
                'Segoe UI Variable Text'
                'SimSun'
                'SimSun-ExtB'
                'SimSun-ExtG'
                'Sitka Banner'
                'Sitka Display'
                'Sitka Heading'
                'Sitka Small'
                'Sitka Subheading'
                'Sitka Text'
                'Source Code Pro'
                'Sylfaen'
                'Symbol'
                'Tahoma'
                'Times New Roman'
                'Trebuchet MS'
                'Verdana'
                'Webdings'
                'Wingdings'
                'Yu Gothic'
                'Yu Gothic UI')
              Editor = editorHTML
              LivePreview = False
              FavoriteFonts.Strings = (
                'Arial'
                'Calibri'
                'Courier New'
                'Segoe UI'
                'Tahoma'
                'Times New Roman'
                'Verdana')
              ShowFontHint = False
            end
            object HtFontSizeCombo1: THtFontSizeCombo
              Left = 286
              Top = 0
              Width = 43
              Height = 22
              Style = csOwnerDrawVariable
              DropDownCount = 16
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemIndex = 0
              ParentFont = False
              TabOrder = 1
              Text = '8'
              Items.Strings = (
                '8'
                '9'
                '10'
                '11'
                '12'
                '13'
                '14'
                '16'
                '17'
                '18'
                '19'
                '20'
                '22'
                '24'
                '26'
                '28'
                '36'
                '48'
                '72')
              Editor = editorHTML
              LivePreview = False
            end
            object btBold: TToolButton
              Left = 329
              Top = 0
              Hint = 'Krepko'
              Action = HtActionFontBold1
              AutoSize = True
              Style = tbsCheck
            end
            object btItalic: TToolButton
              Left = 353
              Top = 0
              Hint = 'Le'#382'e'#269'e'
              Action = HtActionFontItalic1
              Style = tbsCheck
            end
            object btUnderline: TToolButton
              Left = 377
              Top = 0
              Hint = 'Pod'#269'rtano'
              Action = HtActionFontUnderline1
              Style = tbsCheck
            end
            object btStrike: TToolButton
              Left = 401
              Top = 0
              Hint = 'Pre'#382'rtano'
              Action = HtActionFontStrikeout1
              Style = tbsCheck
            end
            object btSubScript: TToolButton
              Left = 425
              Top = 0
              Hint = 'Podpisano'
              Action = HtActionSubscript1
              Style = tbsCheck
            end
            object btSuperScript: TToolButton
              Left = 449
              Top = 0
              Hint = 'Nadpisano'
              Action = HtActionSuperscript1
              Style = tbsCheck
            end
            object ToolButton2: TToolButton
              Left = 0
              Top = 0
              Width = 8
              Caption = 'ToolButton2'
              ImageIndex = 5
              Wrap = True
              Style = tbsSeparator
            end
            object btAlignLeft: TToolButton
              Tag = 3
              Left = 0
              Top = 30
              Hint = 'Poravnava v levo'
              Action = HtActionAlignLeft1
              Grouped = True
              Style = tbsCheck
            end
            object btAlignCenter: TToolButton
              Tag = 1
              Left = 24
              Top = 30
              Hint = 'Poravnava na sredino'
              Action = HtActionAlignCenter1
              Grouped = True
              Style = tbsCheck
            end
            object btAlignRight: TToolButton
              Tag = 2
              Left = 48
              Top = 30
              Hint = 'Poravnava v desno'
              Action = HtActionAlignRight1
              Grouped = True
              Style = tbsCheck
            end
            object btActionVerticalAlignTop: TToolButton
              Left = 72
              Top = 30
              Action = HtActionVerticalAlignTop
            end
            object btActionVerticalAlignMiddle: TToolButton
              Left = 96
              Top = 30
              Action = HtActionVerticalAlignMiddle
            end
            object btActionVerticalAlignBottom: TToolButton
              Left = 120
              Top = 30
              Action = HtActionVerticalAlignBottom
            end
            object ToolButton8: TToolButton
              Left = 144
              Top = 30
              Width = 8
              Caption = 'ToolButton8'
              ImageIndex = 11
              Style = tbsSeparator
            end
            object btListOL: TToolButton
              Left = 152
              Top = 30
              Hint = 'Oznaka'
              Action = HtActionUnorderedList1
              AllowAllUp = True
              Grouped = True
              ImageIndex = 15
              Style = tbsCheck
            end
            object btListUL: TToolButton
              Left = 176
              Top = 30
              Hint = 'O'#353'tevil'#269'enje'
              Action = HtActionOrderedList1
              AllowAllUp = True
              Grouped = True
              ImageIndex = 16
              Style = tbsCheck
            end
            object btDecreaseIdent: TToolButton
              Left = 200
              Top = 30
              Hint = 'Zmanj'#353'aj zamik'
              Action = HtActionDecreaseIndent1
            end
            object btIncreaseIdent: TToolButton
              Left = 224
              Top = 30
              Hint = 'Pove'#269'aj zamik'
              Action = HtActionIncreaseIndent1
            end
            object ToolButton9: TToolButton
              Left = 248
              Top = 30
              Width = 8
              Caption = 'ToolButton9'
              ImageIndex = 0
              Style = tbsSeparator
            end
            object HtTextColorCombo1: THtTextColorCombo
              Left = 256
              Top = 30
              Width = 66
              Height = 22
              Style = csOwnerDrawVariable
              DropDownCount = 30
              DropDownWidth = 190
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clHighlight
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 191
              ItemIndex = 0
              ParentFont = False
              TabOrder = 2
              TabStop = False
              Text = 'Z'
              Items.Strings = (
                'Z')
              HTML.Strings = (
                '<style>'
                ' html {background: white}'
                
                  ' .colors div {float: left; border: solid silver 1px; width: 12px' +
                  '; height: 12px; margin: 0px 2px;}'
                
                  ' .colors div:hover {z-index: 2; border-color: orange; aborder-wi' +
                  'dth: 2px; box-shadow: 0px 0px 2px orange; }'
                ' .colors2 div {margin-top: -1px; margin-bottom: -1px}'
                ' .colors2 {clear: both}'
                
                  ' .title {clear: both; background: #dde7ee; color: navy; font-siz' +
                  'e: 13px; font-family: '#39'Arial'#39'; padding: 2px 3px; margin: 3px 0px' +
                  '}'
                
                  ' .auto {color: navy; font-size: 13px; font-family: '#39'Arial'#39'; padd' +
                  'ing: 3px 3px}'
                
                  ' .auto:hover {background: linear-gradient(top, #fff6d4, #ffe08c)' +
                  '}'
                '</style>'
                
                  '<div class="colors auto" id="auto"><div style="width: 14px; heig' +
                  'ht: 14px; background-color: #000"/>Auto</div>'
                '<div class="title">Theme colors</div>'
                '<div class="colors">'
                ' <div style="background-color: #FFFFFF" id="c"/>'
                ' <div style="background-color: #000000" id="c"/>'
                ' <div style="background-color: #EEECE1" id="c"/>'
                ' <div style="background-color: #1F497D" id="c"/>'
                ' <div style="background-color: #4F81BD" id="c"/>'
                ' <div style="background-color: #C0504D" id="c"/>'
                ' <div style="background-color: #9BBB59" id="c"/>'
                ' <div style="background-color: #8064A2" id="c"/>'
                ' <div style="background-color: #4BACC6" id="c"/>'
                ' <div style="background-color: #F79646" id="c"/>'
                ' <br/></div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #F2F2F2" id="c"/>'
                ' <div style="background-color: #7F7F7F" id="c"/>'
                ' <div style="background-color: #DDD9C3" id="c"/>'
                ' <div style="background-color: #C6D9F0" id="c"/>'
                ' <div style="background-color: #DBE5F1" id="c"/>'
                ' <div style="background-color: #F2DCDB" id="c"/>'
                ' <div style="background-color: #EBF1DD" id="c"/>'
                ' <div style="background-color: #E5E0EC" id="c"/>'
                ' <div style="background-color: #DBEEF3" id="c"/>'
                ' <div style="background-color: #FDEADA" id="c"/>'
                '</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #D8D8D8" id="c"/>'
                ' <div style="background-color: #595959" id="c"/>'
                ' <div style="background-color: #C4BD97" id="c"/>'
                ' <div style="background-color: #8DB3E2" id="c"/>'
                ' <div style="background-color: #B8CCE4" id="c"/>'
                ' <div style="background-color: #E5B9B7" id="c"/>'
                ' <div style="background-color: #D7E3BC" id="c"/>'
                ' <div style="background-color: #CCC1D9" id="c"/>'
                ' <div style="background-color: #B7DDE8" id="c"/>'
                ' <div style="background-color: #FBD5B5" id="c"/>'
                '</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #BFBFBF" id="c"/>'
                ' <div style="background-color: #3F3F3F" id="c"/>'
                ' <div style="background-color: #938953" id="c"/>'
                ' <div style="background-color: #548DD4" id="c"/>'
                ' <div style="background-color: #95B3D7" id="c"/>'
                ' <div style="background-color: #D99694" id="c"/>'
                ' <div style="background-color: #C3D69B" id="c"/>'
                ' <div style="background-color: #B2A2C7" id="c"/>'
                ' <div style="background-color: #92CDDC" id="c"/>'
                ' <div style="background-color: #FAC08F" id="c"/>'
                '</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #A5A5A5" id="c"/>'
                ' <div style="background-color: #262626" id="c"/>'
                ' <div style="background-color: #494429" id="c"/>'
                ' <div style="background-color: #17365D" id="c"/>'
                ' <div style="background-color: #366092" id="c"/>'
                ' <div style="background-color: #953734" id="c"/>'
                ' <div style="background-color: #76923C" id="c"/>'
                ' <div style="background-color: #5F497A" id="c"/>'
                ' <div style="background-color: #31859B" id="c"/>'
                ' <div style="background-color: #E36C09" id="c"/>'
                '</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #7F7F7F" id="c"/>'
                ' <div style="background-color: #0C0C0C" id="c"/>'
                ' <div style="background-color: #1D1B10" id="c"/>'
                ' <div style="background-color: #0F243E" id="c"/>'
                ' <div style="background-color: #244061" id="c"/>'
                ' <div style="background-color: #632423" id="c"/>'
                ' <div style="background-color: #4F6128" id="c"/>'
                ' <div style="background-color: #3F3151" id="c"/>'
                ' <div style="background-color: #205867" id="c"/>'
                ' <div style="background-color: #974806" id="c"/>'
                '</div>'
                '<div class="title">Standard colors</div>'
                '<div class="colors">'
                ' <div style="background-color: #C00000" id="c"/>'
                ' <div style="background-color: #FF0000" id="c"/>'
                ' <div style="background-color: #FFC000" id="c"/>'
                ' <div style="background-color: #FFFF00" id="c"/>'
                ' <div style="background-color: #92D050" id="c"/>'
                ' <div style="background-color: #00B050" id="c"/>'
                ' <div style="background-color: #00B0F0" id="c"/>'
                ' <div style="background-color: #0070C0" id="c"/>'
                ' <div style="background-color: #002060" id="c"/>'
                ' <div style="background-color: #7030C0" id="c"/>'
                ' <br/></div>'
                
                  '<div class="auto" id="other" style="border: solid #eee 1px; bord' +
                  'er-radius: 3px">Other colors...</div>')
              ComboHTML.Strings = (
                ' <style>'
                'body {background: white}'
                
                  '.colors div {float: left; border: solid silver 1px; width: 12px;' +
                  ' height: 12px; margin: -2px 2px 0px 2px;}'
                
                  '.auto {color: navy; font-size: 13px; font-family: '#39'Arial'#39'; paddi' +
                  'ng: 3px 3px}'
                '</style>'
                
                  '<div class="colors auto"><div style="width: 14px; height: 14px; ' +
                  'background-color:#000000;"></div><img src="30"/></div>')
              Images = ImageList1
              SelectedColor = -16777216
              Editor = editorHTML
              LivePreview = False
            end
            object btBgColorCombo: THtBgColorCombo
              Left = 322
              Top = 30
              Width = 63
              Height = 22
              Style = csOwnerDrawVariable
              DropDownCount = 30
              DropDownWidth = 190
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clRed
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 191
              ItemIndex = 0
              ParentFont = False
              TabOrder = 3
              TabStop = False
              Text = 'Z'
              Items.Strings = (
                'Z')
              HTML.Strings = (
                '<style>'
                
                  ' .colors div {float: left; border: solid silver 1px; width: 12px' +
                  '; height: 12px; margin: 0px 2px;}'
                
                  ' .colors div:hover {z-index: 2; border-color: orange; aborder-wi' +
                  'dth: 2px; box-shadow: 0px 0px 2px orange; }'
                ' .colors2 div {margin-top: -1px; margin-bottom: -1px}'
                ' .colors2 {clear: both}'
                
                  ' .title {clear: both; background: #dde7ee; color: navy; font-siz' +
                  'e: 13px; font-family: '#39'Arial'#39'; padding: 2px 3px; margin: 3px 0px' +
                  '}'
                
                  ' .auto {color: navy; font-size: 13px; font-family: '#39'Arial'#39'; padd' +
                  'ing: 3px 3px}'
                
                  ' .auto:hover {background: linear-gradient(top, #fff6d4, #ffe08c)' +
                  '}'
                '</style>'
                
                  '<div class="colors auto" id="auto"><div style="width: 14px; heig' +
                  'ht: 14px; background-color: #000"/>Auto</div>'
                '<div class="title">Theme colors</div>'
                '<div class="colors">'
                ' <div style="background-color: #FFFFFF" id="c"/>'
                ' <div style="background-color: #000000" id="c"/>'
                ' <div style="background-color: #EEECE1" id="c"/>'
                ' <div style="background-color: #1F497D" id="c"/>'
                ' <div style="background-color: #4F81BD" id="c"/>'
                ' <div style="background-color: #C0504D" id="c"/>'
                ' <div style="background-color: #9BBB59" id="c"/>'
                ' <div style="background-color: #8064A2" id="c"/>'
                ' <div style="background-color: #4BACC6" id="c"/>'
                ' <div style="background-color: #F79646" id="c"/>'
                ' <br/></div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #F2F2F2" id="c"/>'
                ' <div style="background-color: #7F7F7F" id="c"/>'
                ' <div style="background-color: #DDD9C3" id="c"/>'
                ' <div style="background-color: #C6D9F0" id="c"/>'
                ' <div style="background-color: #DBE5F1" id="c"/>'
                ' <div style="background-color: #F2DCDB" id="c"/>'
                ' <div style="background-color: #EBF1DD" id="c"/>'
                ' <div style="background-color: #E5E0EC" id="c"/>'
                ' <div style="background-color: #DBEEF3" id="c"/>'
                ' <div style="background-color: #FDEADA" id="c"/>'
                '</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #D8D8D8" id="c"/>'
                ' <div style="background-color: #595959" id="c"/>'
                ' <div style="background-color: #C4BD97" id="c"/>'
                ' <div style="background-color: #8DB3E2" id="c"/>'
                ' <div style="background-color: #B8CCE4" id="c"/>'
                ' <div style="background-color: #E5B9B7" id="c"/>'
                ' <div style="background-color: #D7E3BC" id="c"/>'
                ' <div style="background-color: #CCC1D9" id="c"/>'
                ' <div style="background-color: #B7DDE8" id="c"/>'
                ' <div style="background-color: #FBD5B5" id="c"/>'
                '</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #BFBFBF" id="c"/>'
                ' <div style="background-color: #3F3F3F" id="c"/>'
                ' <div style="background-color: #938953" id="c"/>'
                ' <div style="background-color: #548DD4" id="c"/>'
                ' <div style="background-color: #95B3D7" id="c"/>'
                ' <div style="background-color: #D99694" id="c"/>'
                ' <div style="background-color: #C3D69B" id="c"/>'
                ' <div style="background-color: #B2A2C7" id="c"/>'
                ' <div style="background-color: #92CDDC" id="c"/>'
                ' <div style="background-color: #FAC08F" id="c"/>'
                '</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #A5A5A5" id="c"/>'
                ' <div style="background-color: #262626" id="c"/>'
                ' <div style="background-color: #494429" id="c"/>'
                ' <div style="background-color: #17365D" id="c"/>'
                ' <div style="background-color: #366092" id="c"/>'
                ' <div style="background-color: #953734" id="c"/>'
                ' <div style="background-color: #76923C" id="c"/>'
                ' <div style="background-color: #5F497A" id="c"/>'
                ' <div style="background-color: #31859B" id="c"/>'
                ' <div style="background-color: #E36C09" id="c"/>'
                '</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #7F7F7F" id="c"/>'
                ' <div style="background-color: #0C0C0C" id="c"/>'
                ' <div style="background-color: #1D1B10" id="c"/>'
                ' <div style="background-color: #0F243E" id="c"/>'
                ' <div style="background-color: #244061" id="c"/>'
                ' <div style="background-color: #632423" id="c"/>'
                ' <div style="background-color: #4F6128" id="c"/>'
                ' <div style="background-color: #3F3151" id="c"/>'
                ' <div style="background-color: #205867" id="c"/>'
                ' <div style="background-color: #974806" id="c"/>'
                '</div>'
                '<div class="title">Standard colors</div>'
                '<div class="colors">'
                ' <div style="background-color: #C00000" id="c"/>'
                ' <div style="background-color: #FF0000" id="c"/>'
                ' <div style="background-color: #FFC000" id="c"/>'
                ' <div style="background-color: #FFFF00" id="c"/>'
                ' <div style="background-color: #92D050" id="c"/>'
                ' <div style="background-color: #00B050" id="c"/>'
                ' <div style="background-color: #00B0F0" id="c"/>'
                ' <div style="background-color: #0070C0" id="c"/>'
                ' <div style="background-color: #002060" id="c"/>'
                ' <div style="background-color: #7030C0" id="c"/>'
                ' <br/></div>'
                
                  '<div class="auto" id="other" style="border: solid #eee 1px; bord' +
                  'er-radius: 3px">Other colors...</div>')
              ComboHTML.Strings = (
                ' <style>'
                
                  '.colors div {float: left; border: solid silver 1px; width: 12px;' +
                  ' height: 12px; margin: 0px 2px 0px 2px;}'
                
                  '.auto {color: navy; font-size: 13px; font-family: '#39'Arial'#39'; margi' +
                  'n: 1px 2px 0px 2px;}'
                '</style>'
                
                  '<div class="colors auto"><div style="width: 14px; height: 14px; ' +
                  'background-color:rgba(0,0,0,0.0);"></div><img src="29"/></div>')
              Images = ImageList1
              Editor = editorHTML
              LivePreview = False
            end
            object btBorderCombo: THtBorderCombo
              Left = 385
              Top = 30
              Width = 60
              Height = 22
              Style = csOwnerDrawVariable
              DropDownCount = 30
              DropDownWidth = 400
              ItemHeight = 192
              ItemIndex = 0
              TabOrder = 4
              TabStop = False
              Text = 'Z'
              Items.Strings = (
                'Z')
              HTML.Strings = (
                
                  '<style>body {min-height: 192px; font-size: 13px } .x {border: do' +
                  'tted silver 1px; width:20px; height: 20px; position: absolute;}.' +
                  'x:hover, .lt:hover, .ma:hover {background: #ffea70; border-color' +
                  ': darkorange}.x:active, .lt:active, .ma:active {background: #ffe' +
                  'f90; }.ma {position: absolute; border: solid silver 1px; color: ' +
                  'gray}.lt {width: 60px; height: 10px; position: absolute; border-' +
                  'left: none; border-top: none; border-right: none; border-color: ' +
                  'silver; border-width: 1px;}.s  {box-shadow: 0 0 1 #ccc}.x, .ma {' +
                  'background: linear-gradient(top, #fff, #f5f5fe 50%, e0e0ef 100%)' +
                  '; }#all {border: solid silver 2px;}#none {border: dotted silver ' +
                  '1px;}#left {border-left: solid silver 2px;}#top {border-top: sol' +
                  'id silver 2px;}#right {border-right: solid silver 2px;}#bottom {' +
                  'border-bottom: solid silver 2px;}#all:checked {border: solid dar' +
                  'korange 2px}#none:checked {border: dotted darkorange 1px}#left:c' +
                  'hecked {border-left: solid darkorange 2px;}#top:checked {border-' +
                  'top: solid darkorange 2px;}#right:checked {border-right: solid d' +
                  'arkorange 2px;}#bottom:checked {border-bottom: solid darkorange ' +
                  '2px;}.lt:checked {border-color: darkorange}.ma:checked {border-c' +
                  'olor: darkorange; color: darkorange}.colors div {float: left; bo' +
                  'rder: solid silver 1px; width: 12px; height: 12px; margin: 0px 2' +
                  'px;}'
                
                  ' .colors div:hover {z-index: 2; border-color: orange; aborder-wi' +
                  'dth: 2px; box-shadow: 0px 0px 2px orange; }'
                ' .colors2 div {margin-top: -1px; margin-bottom: -1px}'
                ' .colors2 {clear: both}'
                
                  ' .title {clear: both; background: #dde7ee; color: navy; font-siz' +
                  'e: 13px; font-family: '#39'Arial'#39'; padding: 2px 3px; margin: 3px 0px' +
                  '}'
                
                  ' .auto {color: navy; font-size: 13px; font-family: '#39'Arial'#39'; padd' +
                  'ing: 3px 3px}'
                
                  ' .auto:hover {background: linear-gradient(top, #fff6d4, #ffe08c)' +
                  '}'
                
                  ' </style><div id="all" bs="15" set="true" class="x s" style="lef' +
                  't: 20px; top: 5px; "></div><div id="none" bs="0" set="true" clas' +
                  's="x s" style="left: 54px; top: 6px; "></div><div id="left" bs="' +
                  '3" class="x" style="left: 10px; top: 70px;" ></div><div id="top"' +
                  ' bs="0" class="x" style="left: 39px; top: 52px;" ></div><div id=' +
                  '"right" bs="1" class="x" style="left: 68px; top: 70px;" ></div><' +
                  'div id="bottom" bs="2" class="x" style="left: 39px; top: 88px;" ' +
                  '></div><div id="s1" ls="2" w="1" class="lt" style="border-bottom' +
                  '-style: solid; left: 119px; top: 5px;" ></div><div id="s2" ls="2' +
                  '" w="2" class="lt" style="border-bottom-style: solid; border-wid' +
                  'th: 2px; left: 119px; top: 20px;" ></div><div id="s3" ls="2" w="' +
                  '3" class="lt" style="border-bottom-style: solid; border-width: 3' +
                  'px; left: 119px; top: 35px;" ></div><div id="s4" ls="2" w="4" cl' +
                  'ass="lt" style="border-bottom-style: solid; border-width: 4px; l' +
                  'eft: 119px; top: 50px;" ></div><div id="s4" ls="2" w="5" class="' +
                  'lt" style="border-bottom-style: solid; border-width: 5px; left: ' +
                  '119px; top: 65px;" ></div><div id="d1" ls="3" w="1" class="lt" s' +
                  'tyle="border-bottom-style: dotted; left: 119px; top: 80px;" ></d' +
                  'iv><div id="a1" ls="4" w="1" class="lt" style="border-bottom-sty' +
                  'le: dashed; left: 119px; top: 95px;" ></div><div id="m1" p=0 cla' +
                  'ss="ma" style="padding: -2px 2px; left: 11px; top: 141px;" >A</d' +
                  'iv><div id="m2" p=2 class="ma" style="padding: -1px 3px; left: 3' +
                  '4px; top: 139px;" >A</div><div id="m3" p=5 class="ma" style="pad' +
                  'ding: 1px 5px; left: 60px; top: 135px;" >A</div><div id="m4" p=8' +
                  ' class="ma" style="padding: 3px 6px; left: 90px; top: 131px;" >A' +
                  '</div><div id="m5" p=12 class="ma" style="padding: 6px 8px; left' +
                  ': 122px; top: 125px;" >A</div><div id="mp" class="ma s" style="c' +
                  'olor: gray; padding: 0px 5px; left: 159px; top: 127px;border: no' +
                  'ne; border-radius: 9px;font-size: 18px" >+</div><div id="r1" r=0' +
                  ' class="ma" style="padding: 0 3; left: 11px; top: 165px;" >R</di' +
                  'v><div id="r2" r=3 class="ma" style="padding: 0 3; left: 39px; t' +
                  'op: 165px; border-radius: 3px;" >R</div><div id="r2" r=5 class="' +
                  'ma" style="padding: 0 3; left: 67px; top: 165px; border-radius: ' +
                  '5px;" >R</div><div id="r2" r=7 class="ma" style="padding: 0 4; l' +
                  'eft: 94px; top: 165px; border-radius: 7px;" >R</div><div id="r2"' +
                  ' r=9 class="ma" style="padding: 0 5; left: 124px; top: 165px; bo' +
                  'rder-radius: 9px;" >R</div><div id="rp" class="ma s" style="colo' +
                  'r: gray; padding: 0px 5px; left: 159px; top: 161px;border: none;' +
                  ' border-radius: 9px;font-size: 18px" >+</div><div style="border-' +
                  'left: solid silver 1px; padding-left: 10px; position: absolute; ' +
                  'left: 190px; top:0; width: 200px; height: 190px;"><div class="co' +
                  'lors auto" id="auto"><div style="width: 14px; height: 14px; back' +
                  'ground-color: #000"/>Auto</div>'
                '<div class="title">Theme colors</div>'
                '<div class="colors">'
                ' <div style="background-color: #FFFFFF" id="c"/>'
                ' <div style="background-color: #000000" id="c"/>'
                ' <div style="background-color: #EEECE1" id="c"/>'
                ' <div style="background-color: #1F497D" id="c"/>'
                ' <div style="background-color: #4F81BD" id="c"/>'
                ' <div style="background-color: #C0504D" id="c"/>'
                ' <div style="background-color: #9BBB59" id="c"/>'
                ' <div style="background-color: #8064A2" id="c"/>'
                ' <div style="background-color: #4BACC6" id="c"/>'
                ' <div style="background-color: #F79646" id="c"/>'
                ' <br/></div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #F2F2F2" id="c"/>'
                ' <div style="background-color: #7F7F7F" id="c"/>'
                ' <div style="background-color: #DDD9C3" id="c"/>'
                ' <div style="background-color: #C6D9F0" id="c"/>'
                ' <div style="background-color: #DBE5F1" id="c"/>'
                ' <div style="background-color: #F2DCDB" id="c"/>'
                ' <div style="background-color: #EBF1DD" id="c"/>'
                ' <div style="background-color: #E5E0EC" id="c"/>'
                ' <div style="background-color: #DBEEF3" id="c"/>'
                ' <div style="background-color: #FDEADA" id="c"/>'
                '</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #D8D8D8" id="c"/>'
                ' <div style="background-color: #595959" id="c"/>'
                ' <div style="background-color: #C4BD97" id="c"/>'
                ' <div style="background-color: #8DB3E2" id="c"/>'
                ' <div style="background-color: #B8CCE4" id="c"/>'
                ' <div style="background-color: #E5B9B7" id="c"/>'
                ' <div style="background-color: #D7E3BC" id="c"/>'
                ' <div style="background-color: #CCC1D9" id="c"/>'
                ' <div style="background-color: #B7DDE8" id="c"/>'
                ' <div style="background-color: #FBD5B5" id="c"/>'
                '</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #BFBFBF" id="c"/>'
                ' <div style="background-color: #3F3F3F" id="c"/>'
                ' <div style="background-color: #938953" id="c"/>'
                ' <div style="background-color: #548DD4" id="c"/>'
                ' <div style="background-color: #95B3D7" id="c"/>'
                ' <div style="background-color: #D99694" id="c"/>'
                ' <div style="background-color: #C3D69B" id="c"/>'
                ' <div style="background-color: #B2A2C7" id="c"/>'
                ' <div style="background-color: #92CDDC" id="c"/>'
                ' <div style="background-color: #FAC08F" id="c"/>'
                '</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #A5A5A5" id="c"/>'
                ' <div style="background-color: #262626" id="c"/>'
                ' <div style="background-color: #494429" id="c"/>'
                ' <div style="background-color: #17365D" id="c"/>'
                ' <div style="background-color: #366092" id="c"/>'
                ' <div style="background-color: #953734" id="c"/>'
                ' <div style="background-color: #76923C" id="c"/>'
                ' <div style="background-color: #5F497A" id="c"/>'
                ' <div style="background-color: #31859B" id="c"/>'
                ' <div style="background-color: #E36C09" id="c"/>'
                '</div>'
                '<div class="colors colors2">'
                ' <div style="background-color: #7F7F7F" id="c"/>'
                ' <div style="background-color: #0C0C0C" id="c"/>'
                ' <div style="background-color: #1D1B10" id="c"/>'
                ' <div style="background-color: #0F243E" id="c"/>'
                ' <div style="background-color: #244061" id="c"/>'
                ' <div style="background-color: #632423" id="c"/>'
                ' <div style="background-color: #4F6128" id="c"/>'
                ' <div style="background-color: #3F3151" id="c"/>'
                ' <div style="background-color: #205867" id="c"/>'
                ' <div style="background-color: #974806" id="c"/>'
                '</div>'
                '<div class="title">Standard colors</div>'
                '<div class="colors">'
                ' <div style="background-color: #C00000" id="c"/>'
                ' <div style="background-color: #FF0000" id="c"/>'
                ' <div style="background-color: #FFC000" id="c"/>'
                ' <div style="background-color: #FFFF00" id="c"/>'
                ' <div style="background-color: #92D050" id="c"/>'
                ' <div style="background-color: #00B050" id="c"/>'
                ' <div style="background-color: #00B0F0" id="c"/>'
                ' <div style="background-color: #0070C0" id="c"/>'
                ' <div style="background-color: #002060" id="c"/>'
                ' <div style="background-color: #7030C0" id="c"/>'
                ' <br/></div>'
                
                  '<div class="auto" id="other" style="border: solid #eee 1px; bord' +
                  'er-radius: 3px">Other colors...</div></div>')
              ComboHTML.Strings = (
                
                  '<style>.colors {width: 14px;height: 10pt; margin: 1px 5px} .box ' +
                  '{float:left;box-sizing:border-box;height:100%;width:100%;border:' +
                  'dotted silver 1px;}</style><div class="colors"><div class="box">' +
                  '</div></div>')
              Images = ImageList1
              Editor = editorHTML
              LivePreview = False
            end
            object ToolButton10: TToolButton
              Left = 445
              Top = 30
              Width = 8
              Caption = 'ToolButton10'
              ImageIndex = 0
              Style = tbsSeparator
            end
            object btNewTag: TToolButton
              Left = 453
              Top = 30
              Caption = '  Dodaj zna'#269'ko'
              DropdownMenu = TagMenu
              Style = tbsTextButton
            end
            object btHTMLedit: TToolButton
              Left = 534
              Top = 30
              Caption = '  Uredi HTML'
              Style = tbsTextButton
              OnClick = btHTMLeditClick
            end
            object btKonverzija: TToolButton
              Left = 605
              Top = 30
              Caption = '  Konverzija ROS polj'
              Style = tbsTextButton
              Visible = False
              OnClick = btKonverzijaClick
            end
          end
        end
      end
      object tabHTMLPreview: TTabSheet
        Caption = 'Predogled'
        ImageIndex = 1
        object HtmlViewer1: THtmlViewer
          Left = 0
          Top = 26
          Width = 1075
          Height = 684
          BorderStyle = htNone
          DefBackground = clWhite
          HistoryMaxCount = 0
          NoSelect = False
          PrintMarginBottom = 2.000000000000000000
          PrintMarginLeft = 2.000000000000000000
          PrintMarginRight = 2.000000000000000000
          PrintMarginTop = 2.000000000000000000
          PrintScale = 1.000000000000000000
          Text = ''
          OnImageRequest = HtmlViewer1ImageRequest
          Align = alClient
          TabOrder = 0
          Touch.InteractiveGestures = [igPan]
          Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
        end
        object HTMLViewerToolbar: TToolBar
          Left = 0
          Top = 0
          Width = 1075
          Height = 26
          BorderWidth = 1
          Caption = 'HTMLViewerToolbar'
          Images = cxImageList1
          TabOrder = 1
          object btPreviewSaveAsPDF: TToolButton
            Left = 0
            Top = 0
            Caption = 'btPreviewSaveAsPDF'
            ImageIndex = 55
            OnClick = btSaveAsPDFClick
          end
          object ToolButton1: TToolButton
            Left = 23
            Top = 0
            Width = 8
            Caption = 'ToolButton1'
            ImageIndex = 1
            Style = tbsSeparator
          end
          object btPreviewPrint: TToolButton
            Left = 31
            Top = 0
            Caption = 'btPreviewPrint'
            ImageIndex = 48
            OnClick = brPrintPreviewClick
          end
        end
      end
      object tabPDFPreview: TTabSheet
        Caption = 'PDF'
        ImageIndex = 2
        OnHide = tabPDFPreviewHide
      end
    end
    object pnlMask: TPanel
      Left = 0
      Top = 0
      Width = 1079
      Height = 5
      Anchors = [akLeft, akTop, akRight]
      BevelOuter = bvNone
      TabOrder = 1
      Visible = False
    end
  end
  object ImageList1: TImageList
    ColorDepth = cd32Bit
    DrawingStyle = dsTransparent
    Left = 580
    Top = 108
    Bitmap = {
      494C01013E006800040010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000000001000001002000000000000000
      0100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000848484008484840084848400848484008484
      840084848400848484008484840084848400848484FF747474E0444444831212
      1222000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004FB5EA004FB5
      EA004FB5EA004FB5EA0000000000848484000000000000000000000000000000
      000000000000000000000000000084848400747474E0848484FF727272DC4444
      4484191919301D1D1D3932323261424242814D4D4D954747478A3838386D2626
      26490F0F0F1E0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004FB5EA0072C4
      EE0072C4EE0072C4EE00000000008484840092929200BDBDBD00FEFEFE000000
      0000FCFCFC00B8B8B800999999008484840043434381717171DB848484FF7272
      72DC565656A6595959AD6B6B6BCF797979E9808080F97B7B7BEF707070D96060
      60BA434343821C1C1C3605050509000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004FB5EA0072C4
      EE0072C4EE0072C4EE000000000084848400BEBEBE00A6A6A600F2F2F2000000
      0000EDEDED009E9E9E00CBCBCB00848484001111112144444483717171DB8484
      84FF828282FB797979EB6A6A6ACD5C5C5CB3535353A1595959AC656565C37373
      73DF707070DA4F4F4F981E1E1E39000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004FB5EA0072C4
      EE0072C4EE0072C4EE000000000084848400F0F0F0008E8E8E00898989008D8D
      8D008888880093939300F1F1F10084848400000000001818182F555555A58282
      82FB777777E5585858AB2F2F2F5C1717172C0505050A1010101F2626264A4848
      488C6B6B6BD0747474E04B4B4B920C0C0C170000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004FB5EA0072C4
      EE0072C4EE0072C4EE000000000084848400F9F9F900B1B1B100C4C4C4000000
      0000B6B6B600B9B9B900FAFAFA0084848400000000001D1D1D39585858AC8181
      89FF68689CFF4647BBFF3030CBFF2E2EC9FF2A2AC4FF2828C4FF2525C2FF3131
      B6FF5151A0FF74748AFF767688FF3D3D7ECB0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004FB5EA0072C4
      EE0072C4EE0072C4EE00000000008484840000000000D3D3D300A4A4A4000000
      00009B9B9B00DADADA00000000008484840000000000323232616B6B6BCE7575
      93FFCFCCCCFF3535D0FF3132CCFF2F2FCAFFF5EDEAFFF6F0EDFF6A68D1FF2425
      C2FFDFD9D7FF5E5E97FF7C7C87FF5C5C97FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004FB5EA0072C4
      EE0072C4EE0072C4EE00000000008484840000000000EDEDED009E9E9E00BEBE
      BE00A1A1A100F3F3F30000000000848484000000000042424281787878E96E6E
      9BFFE6E3E2FF3637D2FF3435D0FF3131CCFFF6F0EDFF2D2DC6FFF7F2EFFF2627
      C2FFEBE6E2FF4D4DA3FF818185FF70708CFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004FB5EA0072C4
      EE0072C4EE0072C4EE00000000008484840000000000FEFEFE00B9B9B9008787
      8700C3C3C300000000000000000084848400000000004D4D4D95808080F96A6A
      A2FFF6F3F2FFFAF6F5FF7573D8FF3434CBFFF8F4F1FF2F2EC9FFF6F0ECFF2A2A
      C2FFF3EEECFFD2CDCBFF838384FF7D7D85FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004FB5EA0072C4
      EE0072C4EE0072C4EE0000000000848484000000000000000000000000000000
      00000000000000000000000000008484840000000000464646897B7B7BEF6D6D
      9FFFEDEAEAFF3B3BD3FFFAF6F4FF3536CFFFFAF5F3FF2F2FCAFFF7F2EFFF2A2A
      C4FFEFEAE8FF4A4AA9FF828285FF767689FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004FB5EA0072C4
      EE0072C4EE0072C4EE0000000000848484008484840084848400848484008484
      840084848400848484008484840084848400000000003838386D707070D87373
      97FFD8D7D7FFFCF8F8FF7777DFFF3737D2FFFAF7F5FFFAF5F4FF6F6ED7FF2C2D
      C7FFE6E1DFFFB6B3B2FF898989FF646494FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004FB5EA0072C4
      EE0072C4EE0072C4EE0000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000252525485F5F5FB98282
      8EFF6464A9FF4949CBFF3C3DD4FF3939D3FF3636D0FF3334CDFF3031CBFF3535
      C3FF4B4BADFF6D6E91FF797988FF484982D30000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004FB5EA000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000004FB5EA000000000000000000000000000F0F0F1E424242807070
      70DA6B6B6BD14242427F191919310C0C0C170303030508080810141414273131
      31605C5C5CB2757575E45D5D5DB6191919320000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004FB5EA000000
      0000848484008484840084848400848484008484840084848400848484008484
      8400000000004FB5EA00000000000000000000000000000000001B1B1B344E4E
      4E97747474E0717171DC545454A33C3C3C732B2B2B52353535664B4B4B916666
      66C6757575E4626262BE2E2E2E59000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484008484840084848400000000000000000084848400848484008484
      8400000000000000000000000000000000000000000000000000050505091D1D
      1D384A4A4A91747474E27C7C7CEF808080F7838383FD818181FA7D7D7DF27777
      77E75D5D5DB62E2E2E5908080810000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400848484008484840084848400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000B0B0B163030305E5252529F6C6C6CD37D7D7DF4737373E05C5C5CB33D3D
      3D77191919320000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000121C3B471D2A5E700000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000001F2C6375121C3B47000000000000000000000000000000000000
      0000000000008D8D8DFF9C9C9CFF9C9C9CFF9C9C9CFF9C9C9CFF9C9C9CFF9C9C
      9CFF9C9C9CFF9C9C9CFF9C9C9CFF8D8D8DFF0000000000000000000000000000
      000000000032000000B300000000000000910000002300000000000000F80000
      00000000000D000000D000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000121C3B474160CFF64362D8FF1E2C
      6173000000000000000000000000000000000000000000000000000000000000
      0000202E64774362D8FF415FD0F7121C3B4700000000000000004EB5EAFF4EB5
      EAFF000101019A9A9AFFEBEEE5FFCFD7C0FFCFD7C0FFCFD7C0FFCFD7C0FFCFD7
      C0FFCFD7C0FFCFD7C0FFEBEEE5FF9A9A9AFF000000007E4B69B7AF6993FFAF69
      93FF8C5475FF37212EFFAF6993FF000000FFAF6993FFAF6993FF010001FFAF69
      93FFA6638BFF23151DFF7E4B69B7000000000000000000000000000000000000
      000000000000000000000C0E0915000000000000000000000000000000000000
      0000000000000000000000000000000000002030687B4362D8FF4362D8FF4362
      D8FF1E2C6173000000000000000000000000000000000000000000000000202E
      64774362D8FF4362D8FF4362D8FF202E667A00000000000000004EB5EAFF71C4
      EEFF000101019A9A9AFFD4DBC7FF97A775FF97A775FF97A775FFB8BE9BFFA6B1
      87FF97A775FFACB68EFFF0EEE6FF9A9A9AFF00000000AF6993FFAF6993FF7748
      64FF8C5475FF3B2331FFAF6993FF4B2D3FFF9A5C81FFAF6993FF010000FFA060
      86FFA6638BFF271721FFAF6993FF000000000000000000000000000000000000
      00000000000031362552909E6EF32D32224C0000000000000000000000000000
      0000000000000000000000000000000000000000000021306C7F4362D8FF4362
      D8FF4362D8FF1E2C617300000000000000000000000000000000202E64774362
      D8FF4362D8FF4362D8FF21306B7E0000000000000000000000004EB5EAFF71C4
      EEFF000101019A9A9AFFD4DBC7FF97A775FF97A775FFAEB790FFF8F2EDFFF4EC
      E4FF9FAD80FFF5EEE7FFFFFFFFFF9A9A9AFF00000000AF6993FFAF6993FF6260
      B5FF000001FF11124AFF3030CBFF24249FFF000002FF000000FF14146EFF2223
      BBFF000000FF07072EFF1D1DB8FF13137AAD0000000000000000000000000000
      00003136255292A271F997A775FF92A271F92B30214900000000000000000000
      000000000000000000000000000000000000000000000000000021306C7F4362
      D8FF4362D8FF4362D8FF1E2C61730000000000000000202E64774362D8FF4362
      D8FF4362D8FF21306B7E000000000000000000000000000000004EB5EAFF71C4
      EEFF000101019A9A9AFFE1E4D5FFA0AD81FFB5BC97FFF7F2ECFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF9A9A9AFF00000000AF6993FFAF6993FF3B3C
      D3FFFAF6F6FF3030BEFF3132CCFF2F2FCAFFF8F2F1FFEBE6E3FF6A68D1FF2425
      C2FFF6EEEBFF1C1CAAFF1E1EBBFF1C1DB9FF0000000000000000000000003136
      255292A271F997A775FF97A775FF97A775FF93A172F82B2E2048000000000000
      0000000000000000000000000000000000000000000000000000000000002130
      6C7F4362D8FF4362D8FF4362D8FF1E2C6173202E64774362D8FF4362D8FF4362
      D8FF21306B7E00000000000000000000000000000000000000004EB5EAFF71C4
      EEFF000000009A9A9AFFFDFBF9FFE4E7DAFFF8F5F0FFFFFFFFFFFFFFFFFFE2F2
      FAFFB6E0F4FFE5F4FBFFFFFFFFFF9A9A9AFF00000000AF6993FFAF6993FF3D3D
      D4FFFBF7F6FF3637D2FF3435D0FF3131CCFFF8F4F2FF2C2DC7FFF7F2EFFF2627
      C2FFF6F0ECFF2122BDFF2020BCFF1D1DB9FF00000000000000003136255392A2
      71F997A775FF909E6FF54951387B93A172F897A775FF93A172F82B2E20480000
      0000000000000000000000000000000000000000000000000000000000000000
      000021306C7F4362D8FF4362D8FF4362D8FF4362D8FF4362D8FF4362D8FF2130
      6B7E0000000000000000000000000000000000000000000000004EB5EAFF71C4
      EEFF000000009A9A9AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA9DA
      F2FF7EC8EDFFB3DEF4FFFFFFFFFF9A9A9AFF00000000AF6993FFAF6993FF3F3F
      D7FFFBF8F7FFFBF7F6FF7473DCFF3334CDFFF9F5F2FF2E2ECAFFF8F3F0FF2829
      C4FFF6F1EEFFF6EFECFF2121BDFF1F1FBBFF0000000005060309839165DD97A7
      75FF909E6FF5262A1E40000000002B2E204893A172F897A775FF93A172F82B30
      2149000000000000000000000000000000000000000000000000000000000000
      00000000000021306C7F4362D8FF4362D8FF4362D8FF4362D8FF21306B7E0000
      00000000000000000000000000000000000000000000000000004EB5EAFF71C4
      EEFF000000009A9A9AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDEF1
      FAFFACDBF3FFE1F2FAFFFFFFFFFF9A9A9AFF00000000AF6993FFAF6993FF3F41
      D9FFFCF8F8FF3B3BD3FFFBF7F6FF3536D0FFFAF5F3FF2F2FCAFFF8F3F1FF2A2A
      C5FFF7F1EFFF2425C2FF2222BFFF2020BCFF000000000000000015170F23808C
      63D8262A1E400000000000000000000000002B2E204893A172F897A775FF93A1
      72F82B3021490000000000000000000000000000000000000000000000000000
      000000000000202E64774362D8FF4362D8FF4362D8FF4362D8FF1E2C61740000
      00000000000000000000000000000000000000000000000000004EB5EAFF71C4
      EEFF000000009A9A9AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF9A9A9AFF00000000AF6993FFAF6993FF4142
      D9FFFBFAF9FFFCF8F8FF7777DFFF3737D2FFFAF7F5FFFAF5F4FF6F6ED7FF2C2D
      C7FFF8F2F0FFF7F2EFFFF6F0EDFF2121BDFF0000000000000000000000000202
      000300000000000000000000000000000000000000002B2E204893A172F897A7
      75FF93A172F82B30214900000000000000000000000000000000000000000000
      0000202E64774362D8FF4362D8FF4362D8FF4362D8FF4362D8FF4362D8FF1E2C
      61740000000000000000000000000000000000000000000000004EB5EAFF71C4
      EEFF000000008D8D8DFF9B9B9BFF9B9B9BFF9B9B9BFF9B9B9BFF9B9B9BFF9B9B
      9BFF9B9B9BFF9B9B9BFF9B9B9BFF8D8D8DFF00000000AF6993FFAF6993FF7E7C
      E1FF4141D8FF3F3FD7FF3C3DD4FF3939D3FF3636D0FF3334CDFF3031CBFF2E2E
      C9FF2A2BC7FF2829C4FF2626C2FF171782AD0000000000000000000000000000
      00000000000000000000000000000000000000000000000000002B2E204893A1
      72F897A775FF93A172F82B30214900000000000000000000000000000000202E
      64774362D8FF4362D8FF4362D8FF21306B7E21306C7F4362D8FF4362D8FF4362
      D8FF1E2C617400000000000000000000000000000000000000004EB5EAFF71C4
      EEFF000000000001010100000000000000000000000001010101010101010101
      0101010101014EB5EAFF000000000101010100000000AF6993FFAF6993FFAF69
      93FF000000000000000000000000000000000000000000000000000000000000
      0000AF6993FFAF6993FFAF6993FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000002B2E
      204893A172F897A775FF76825AC7010100010000000000000000202E64774362
      D8FF4362D8FF4362D8FF2030697D000000000000000021306C7F4362D8FF4362
      D8FF4362D8FF1E2C6174000000000000000000000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF71C4EEFF71C4EEFF71C4EEFF71C4EEFF71C4EEFF71C4
      EEFF71C4EEFF4EB5EAFF000000000000000000000000AF6993FFAF6993FFAF69
      93FF00000000AF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FF0000
      0000AF6993FFAF6993FFAF6993FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00002B2E204874815BC60B0C07120000000000000000202E64774362D8FF4362
      D8FF4362D8FF2030697D0000000000000000000000000000000021306C7F4362
      D8FF4362D8FF4362D8FF1E2C61740000000000000000000000004EB5EAFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000004EB5EAFF000000000000000000000000AF6993FFAF6993FFAF69
      93FF00000000AF6993FFAF6993FFAF6993FFAF6993FF00000000AF6993FF0000
      0000AF6993FFAF6993FFAF6993FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000101000100000000000000001F2C63754362D8FF4362D8FF4362
      D8FF2030697D0000000000000000000000000000000000000000000000002130
      6C7F4362D8FF4362D8FF4362D8FF1D2B617200000000000000004EB5EAFF0000
      0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF000000004EB5EAFF000000000000000000000000AF6993FFAF6993FFAF69
      93FF00000000AF6993FFAF6993FFAF6993FFAF6993FF00000000AF6993FF0000
      0000AF6993FFAF6993FFAF6993FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000151D404D4160D3F94362D8FF2030
      697D000000000000000000000000000000000000000000000000000000000000
      000021306C7F4362D8FF4160D3F9151D424E0000000000000000000000000000
      0000848484FF848484FF848484FF0000000000000000848484FF848484FF8484
      84FF0000000000000000000000000000000000000000814E6DBDAF6993FFAF69
      93FF00000000AF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FF0000
      0000AF6993FFAF6993FF814E6DBD000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000151D404D202E667A0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000002030687B151D404D000000000000000000000000000000000000
      00000000000000000000848484FF848484FF848484FF848484FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00005A40267DB67F4AFCB8824CFFB6804CFEB67F4AFCAE7B48F191673DCB1E15
      0C2A000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF000000000000000000000000000000000000
      000000000000261B0F35B4804BFBB8824CFFB8824CFFB8824CFF8B6239C0AA79
      47ED1A120A240000000000000000000000000000000000000000EDE0D2FFB882
      4CFFEDE0D2FFFFFFFFFF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF0000000000000000000000007E4B69B7AF6993FFAF69
      93FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF69
      93FFAF6993FFAF6993FF7E4B69B700000000848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF0000000000000000AB7847EEB8824CFF3123
      1444000000000000000034251548B8824CFF9D7041DB412E1B5A00000000513A
      2172735230A00000000000000000000000000000000000000000B8824CFFB882
      4CFFB8824CFFEDE0D2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF000000000000000000000000AF6993FFAF6993FFAF69
      93FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF69
      93FFAF6993FFAF6993FFAF6993FF00000000848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF00000000000000006D4D2E99B8824CFF6D4D
      2E99000000000000000000000000573D2478694B2B9301010102000000003022
      1343876038BC0000000000000000000000000000000000000000EDE0D2FFB882
      4CFFB8824CFFB8824CFFC89E75FFBA8651FFC89E75FFE0C8B1FFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF000000000000000000000000AF6993FFAF6993FF7573
      D8FF3636D1FF3233CDFF3030CBFF2E2EC9FF2A2AC5FF2828C4FF2525C2FF2324
      BFFF2121BCFF1F1FBBFF1D1DB8FF13137AAD848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF000000000000000031231444B8824CFF9E71
      42DD000000000000000000000000020200036D4D2E99B6814BFD7F5B35B39167
      3DCB6650379B848484FF2828284D000000000000000000000000FFFFFFFFEDE0
      D2FFB8824CFFC69A6FFFE1C8B2FFFAF6F2FFE1C8B2FFC69A6FFFE0C8B1FFFFFF
      FFFFFFFFFFFF848484FF000000000000000000000000AF6993FFAF6993FF3B3C
      D3FFFAF6F6FF3535D0FF3132CCFF2F2FCAFFF8F2F1FFF7F2EFFF6A68D1FF2425
      C2FFF6EEEBFF2020BCFF1E1EBBFF1C1DB9FF848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF0000000000000000000000009E7142DDB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFF7F5A34B1171109213727164C453A
      2E71848484FF848484FF848484FF2828284D0000000000000000848484FFFFFF
      FFFFC89E75FFE1C8B2FFFFFFFFFFFFFFFFFFFFFFFFFFE1C8B2FFC89E75FFFFFF
      FFFFFFFFFFFF848484FF000000000000000000000000AF6993FFAF6993FF3D3D
      D4FFFBF7F6FF3637D2FF3435D0FF3131CCFFF8F4F2FF2C2DC7FFF7F2EFFF2627
      C2FFF6F0ECFF2122BDFF2020BCFF1D1DB9FF848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF000000000000000000000000553D2377B882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFF7F5A34B1020200038484
      84FF848484FF848484FF42424280848484FF0000000000000000848484FFFFFF
      FFFFBA8651FFFAF6F2FFFFFFFFFFFFFFFFFFFFFFFFFFFAF6F2FFBA8651FFFFFF
      FFFFFFFFFFFF848484FF000000000000000000000000AF6993FFAF6993FF3F3F
      D7FFFBF8F7FFFBF7F6FF7473DCFF3334CDFFF9F5F2FF2E2ECAFFF8F3F0FF2829
      C4FFF6F1EEFFF6EFECFF2121BDFF1F1FBBFF848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF00000000000000000000000019110922B882
      4CFF9E7142DD000000000000000019110922B8824CFFAB7847EE0906030C2828
      284D848484FF42424280848484FF848484FF0000000000000000848484FFFFFF
      FFFFC89E75FFE1C8B2FFFFFFFFFFFFFFFFFFFFFFFFFFE1C8B2FFC89E75FFFFFF
      FFFFFFFFFFFF848484FF000000000000000000000000AF6993FFAF6993FF3F41
      D9FFFCF8F8FF3B3BD3FFFBF7F6FF3536D0FFFAF5F3FF2F2FCAFFF8F3F1FF2A2A
      C5FFF7F1EFFF2425C2FF2222BFFF2020BCFF848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF00000000000000000000000000000000875F
      37BBB8824CFF3D2B195500000000553D2377B8824CFF7B5733AA000000000000
      00002828284D848484FF848484FF848484FF0000000000000000848484FFFFFF
      FFFFE0C8B1FFC69A6FFFE1C8B2FFFAF6F2FFE1C8B2FFC69A6FFFE0C8B1FFFFFF
      FFFFFFFFFFFF848484FF000000000000000000000000AF6993FFAF6993FF4142
      D9FFFBFAF9FFFCF8F8FF7777DFFF3737D2FFFAF7F5FFFAF5F4FF6F6ED7FF2C2D
      C7FFF8F2F0FFF7F2EFFFF6F0EDFF2121BDFF848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF000000000000000000000000000000004A34
      1F66B8824CFF6D4D2E99000000009E7142DDB8824CFF3D2B1955000000000000
      0000000000002828284D848484FF848484FF0000000000000000848484FFFFFF
      FFFFFFFFFFFFE0C8B1FFC89E75FFBA8651FFC89E75FFE0C8B1FFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF000000000000000000000000AF6993FFAF6993FF7E7C
      E1FF4141D8FF3F3FD7FF3C3DD4FF3939D3FF3636D0FF3334CDFF3031CBFF2E2E
      C9FF2A2BC7FF2829C4FF2626C2FF171782AD848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF000000000000000000000000000000000000
      0000AB7847EEAB7847EE251A0E33B8824CFF9E7142DD00000000000000000000
      000000000000000000002828284D848484FF0000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF000000000000000000000000AF6993FFAF6993FFAF69
      93FF000000000000000000000000000000000000000000000000000000000000
      0000AF6993FFAF6993FFAF6993FF00000000848484FF0000000097A775FF97A7
      75FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A7
      75FF97A775FF00000000848484FF000000000000000000000000000000000000
      00006D4D2E99B8824CFF92683ECCB8824CFF6245288800000000000000000000
      00000000000000000000000000002828284D0000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF8484
      84FF848484FF848484FF000000000000000000000000AF6993FFAF6993FFAF69
      93FF00000000AF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FF0000
      0000AF6993FFAF6993FFAF6993FF00000000848484FF0000000097A775FF97A7
      75FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A7
      75FF97A775FF00000000848484FF000000000000000000000000000000000000
      000031231444B8824CFFB8824CFFB8824CFF251A0E3300000000000000000000
      0000000000000000000000000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FFF9F9
      F9FA7A7A7ADD1A1A1A33000000000000000000000000AF6993FFAF6993FFAF69
      93FF00000000AF6993FFAF6993FFAF6993FFAF6993FF00000000AF6993FF0000
      0000AF6993FFAF6993FFAF6993FF00000000848484FF0000000097A775FF97A7
      75FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A7
      75FF97A775FF00000000848484FF000000000000000000000000000000000000
      0000000000009E7142DDB8824CFF92683ECC0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF7A7A
      7ADD1A1A1A3300000000000000000000000000000000AF6993FFAF6993FFAF69
      93FF00000000AF6993FFAF6993FFAF6993FFAF6993FF00000000AF6993FF0000
      0000AF6993FFAF6993FFAF6993FF00000000848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF828282FE848484FF1A1A
      1A330000000000000000000000000000000000000000814E6DBDAF6993FFAF69
      93FF00000000AF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FF0000
      0000AF6993FFAF6993FF814E6DBD00000000848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF000000000000000000000000000000000000000A00000010000000120000
      00130000001400000015000000160000001700000018000000190000001B0000
      001C0000001D0000001E0000001D00000014848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF00000000848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF000000000000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF00000000000000000000000000000000916B4AC1CA9464FFCA9263FFC891
      61FFC89060FFC78F5EFFC68D5DFFC58C5BFFC58B59FFC48A58FFC38957FFC288
      55FFC18755FFC18753FFC18653FF8A5F3BCC848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF00000000848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF000000002626264A848484FF848484FF8484
      84FF848484FFFFFFFFFFB8824CFFB8824CFFB8824CFFB8824CFFFFFFFFFF8484
      84FF848484FF848484FF848484FF2626264ACC9769FFFCF9F5FFFCF7F2FFFBF6
      F1FFFBF5F0FFDCB491FFFBF4EDFFFAF2ECFFFAF2EBFFF9F1E9FFD2A982FFF9F0
      E8FFF8F0E7FFF9EFE6FFF8EEE6FFC18653FF848484FF0000000097A775FF97A7
      75FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A7
      75FF97A775FF00000000848484FF00000000848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF00000000848484FF848484FF848484FF8484
      84FF848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF848484FF848484FF848484FF848484FFCD986BFFFDF9F6FFFCF7F4FFFCF7
      F2FFFBF6F1FFDCB693FFFBF4EFFFFBF4EEFFFAF3ECFFF9F1EBFFD4AB85FFF9F0
      E9FFF8F0E8FFF8EFE7FFF8EEE7FFC28754FF848484FF0000000097A775FF97A7
      75FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A7
      75FF97A775FF00000000848484FF00000000848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF00000000848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF0000000000000000848484FFCE9A6CFFE4BF9DFFE2BD9BFFE1BB
      9AFFDFB997FFDDB795FFDCB591FFDBB38FFFD9B08CFFD7AE8AFFD5AC87FFD3A9
      84FFD1A782FFD0A57EFFCEA37BFFC28855FF848484FF0000000097A775FF97A7
      75FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A7
      75FF97A775FF00000000848484FF00000000848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF00000000848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FFCF9C6EFFFEFBF8FFFCF9F6FFFCF9
      F5FFFCF8F4FFDFB996FFFBF6F1FFFBF5EFFFFBF5EFFFFAF3EDFFD6AD88FFF9F2
      EBFFF9F1EAFFFAF0E8FFF8F0E8FFC38856FF848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF00000000848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF00000000848484FF848484FF848484FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000848484FF848484FF848484FFD09D70FFFDFCF9FFFDFAF7FFFDFA
      F6FFFDF9F4FFE0BA98FFFBF6F2FFFCF6F1FFFBF6F0FFFBF4EEFFD7AF8AFFFBF3
      ECFFFAF1EBFFFAF1EAFFF9F0E9FFC38A57FF848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF00000000848484FF0000000097A775FF97A7
      75FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A7
      75FF97A775FF00000000848484FF00000000757575E6848484FF848484FF0000
      0000B8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB882
      4CFF00000000848484FF848484FF757575E6D19E71FFE6C2A1FFE5C1A0FFE3BF
      9EFFE2BD9CFFE1BC9AFFDFB997FFDEB794FFDCB592FFDAB38FFFD8B18CFFD7AE
      8AFFD5AC87FFD3A984FFD2A881FFC48A58FF848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF00000000848484FF0000000097A775FF97A7
      75FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A7
      75FF97A775FF00000000848484FF0000000026262649848484FF848484FF0000
      0000B8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB882
      4CFF00000000848484FF848484FF26262649D29F73FFFEFDFCFFFEFBF9FFFDFA
      F8FFFEFAF7FFE2BD9BFFFDF8F4FFFCF7F4FFFCF7F2FFFBF6F1FFD9B28FFFFBF4
      EFFFFAF4EDFFFAF2ECFFFAF2EBFFC48B5AFF848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF00000000848484FF0000000097A775FF97A7
      75FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A7
      75FF97A775FF00000000848484FF000000000000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF00000000000000000000000000000000D3A075FFFFFEFCFFFFFCFAFFFEFB
      F9FFFEFAF8FFE3BE9CFFFDF9F6FFFDF8F4FFFCF8F4FFFCF7F2FFDBB390FFFBF5
      F0FFFBF4EEFFFAF3EDFFFAF3ECFFC68C5BFF848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF00000000848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF000000000000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF00000000000000000000000000000000C17D4DFFE1BFA6FFC98E5FFFC88D
      5DFFC78B5CFFC68A5AFFC48858FFC38656FFC28454FFC18351FFC08150FFBE7E
      4EFFBE7D4DFFBD7C4CFFBD7C4BFFB06534FF848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF00000000848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF000000000000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF00000000000000000000000000000000C2804EFFE9D0BBFFD3A074FFD29F
      73FFD29E71FFD09D6FFFCF9B6EFFCE9A6CFFCD996AFFCD9768FFCB9567FFCA94
      65FFC99263FFC99261FFC89060FFB06635FF848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF00000000848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF000000000000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF00000000000000000000000000000000C48250FFECD7C5FFEBD3BFFFE9CF
      BAFFE7CCB4FFE5C7AFFFE2C3A8FFE1BFA2FFDEBB9DFFDCB798FFDAB392FFD8B0
      8DFFD6AC88FFD4A882FFD2A47DFFB26936FF848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF00000000848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF000000000000000000000000000000000000
      0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF0000000000000000000000000000000091613CBFC4824FFFC2814FFFC280
      4DFFC17D4AFFBF7C49FFBE7A47FFBD7745FFBB7644FFBA7542FFBA7241FFB771
      3EFFB6703CFFB46D3BFFB36C3AFF834D29C6848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF00000000848484FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000100000002000000030000
      0004000000050000000500000006000000070000000800000008000000090000
      000A0000000B0000000C0000000C00000009848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF00000000848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF000000008A6C63C0B99185FFBA9185FFBA91
      85FFBA9185FFBA9285FFBA9286FFBB9286FFBB9387FFBB9287FFBB9286FFBA92
      87FFBB9387FFBB9387FFBB9387FF8B6C63C00000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B99083FFFBF8F5FFFBF8F5FFFBF8
      F5FFFBF8F5FFDFCAC3FFFBF8F5FFFBF8F5FFFBF8F5FFFBF8F5FFE0CCC5FFFBF8
      F5FFFBF8F5FFFBF8F6FFFBF8F6FFBA9387FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000080000000C0000000D0000
      000D0000000D0000000D0000000D0000000D0000000D0000000E0000000E0000
      000E0000000E0000000E0000000D00000009B78E82FFFBF6F5FFF9F3EFFFF9F2
      EFFFF9F2EFFFCCADA4FFF9F3EFFFF9F3EEFFF9F3EEFFF9F3EFFFCDAEA5FFF9F3
      EFFFF8F3EFFFF9F2EFFFFBF8F5FFBA9286FF4362D8FF151D404D151D404D4362
      D8FF4362D8FF151D404D151D404D4362D8FF4362D8FF151D404D151D404D4362
      D8FF4362D8FF151D404D151D404D4362D8FF0000000000000000150F081D0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007B594EBFAB7C6EFFAA7C6EFFAA7B
      6EFFAA7B6DFFAA7B6CFFA97A6CFFA97A6CFFA87A6CFFA9796BFFA9796BFFA878
      6BFFA8796AFFA7786AFFA87769FF78554BC02D8F5FFF2E8F5FFF2E9061FF2E90
      61FF2F9162FF319163FF319263FF2F9264FF319264FF329365FF319565FF3296
      65FF329566FF329668FF339668FF339769FF151D404D4362D8FF4362D8FF151D
      404D151D404D4362D8FF4362D8FF151D404D151D404D4362D8FF4362D8FF151D
      404D151D404D4362D8FF4362D8FF151D404D00000000150F081D7F5A33B05D42
      2681000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000AC8071FFF9F2EEFFF9F3EEFFF9F1
      EEFFF9F1EEFFCFB2A8FFF9F1EEFFF8F1EEFFF8F2EEFFF8F1EDFFCEB0A6FFF9F1
      EDFFF9F2EDFFF9F1EDFFF9F1EEFFA8796BFF2D8D5DFF73DCBFFF73DDBFFF73DC
      BFFF73DCC0FF73DDC0FF73DDC0FF74DDC0FF74DDC0FF74DDC0FF74DDC0FF74DD
      C0FF74DDC0FF74DDC0FF74DDC0FF329366FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000050392170B8824CFF8A61
      39BF120D071A0000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000AE8273FFF9F3F0FFF7EFEAFFF7EF
      EAFFF8F2EEFFD2B7AFFFF9F2EFFFF9F2EFFFF9F3EFFFF9F3EFFFD1B7AEFFF8F3
      EFFFF8F3EFFFF9F3EEFFFAF5F2FFBE9B91FF2D8A5BFF72DCBEFF59D1A9FF5AD1
      A8FF5AD1A9FF5AD1A9FF5AD1AAFF5AD1A9FF5BD2A9FF5AD2AAFF5BD1ABFF5BD1
      ABFF5BD2AAFF5CD2ABFF74DDC0FF2F9263FF00000000727272DD848484FF1212
      122200000000000000003E3E3E77848484FF46464688585858AA848484FF8484
      84FF848484FF6A6A6ACC2C2C2C550000000000000000835D37B7B8824CFF4A34
      1F66000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000AF8374FFD3B8B0FFC5A399FFC5A2
      98FFD3B9B1FF2A8757FF2A8757FF298657FF298656FF298457FF298456FF2884
      55FF288356FF288253FF288255FF288253FF2B8859FF71DCBDFF57D0A7FF44B6
      8DFF046439FF58D0A8FF58D1A7FF58D0A8FF58D1A8FF58D1A8FF5AD1A8FF5AD1
      A9FF59D1A9FF59D1A9FF73DCBFFF2E9061FF000000003E3E3E77848484FF3E3E
      3E770000000000000000616161BB848484FF1A1A1A33585858AA848484FF1A1A
      1A3309090911727272DD797979EE0000000000000000A97546EAB8824CFF1610
      081F000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B18577FFFAF4F0FFF8F0EBFFF7F0
      EBFFF9F3F0FF2B895AFF70DBBDFF70DBBDFF70DBBDFF70DBBCFF70DBBDFF70DB
      BCFF6FDBBCFF6FDBBCFF6FDBBCFF288454FF2A8757FF70DBBDFF45B78EFF0464
      39FF046439FF046439FF046439FF046439FF046439FF046439FF046439FF0464
      39FF046439FF58D0A7FF72DCBEFF2D8E5EFF0000000012121222848484FF8484
      84FF848484FF848484FF848484FF727272DD00000000585858AA848484FF1A1A
      1A3300000000585858AA848484FF1A1A1A3300000000A97546EAB8824CFF1610
      081F000000000000000000000000000000005B40257EB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFF0000000000000000B28778FFF9F5F1FFF8F0ECFFF8F1
      EBFFFAF4F1FF2D8B5CFF71DCBDFF57D0A7FF55D0A6FF55CFA5FF55CFA5FF55CF
      A4FF55CFA4FF54CFA5FF70DBBDFF2A8757FF288454FF73DCBEFF6CD7B4FF5EBF
      9DFF046439FF7BDCBDFF7BDBBCFF7BDCBDFF7BDCBDFF7BDCBDFF7CDCBDFF7CDC
      BDFF69D6B1FF55CFA5FF71DBBDFF2D8C5CFF00000000000000006A6A6ACC7979
      79EE0000000035353566848484FF3E3E3E7700000000585858AA848484FF1A1A
      1A3309090911727272DD727272DD0000000000000000835D37B7B8824CFF4A34
      1F6600000000000000000000000000000000000000005B40257EB8824CFFB882
      4CFFB8824CFFB8824CFF0000000000000000B4887BFFD8C0B8FFC8A79DFFC8A7
      9DFFD5BCB4FF2D8E5DFF72DCBEFF58D1A8FF58D0A8FF58D1A7FF58D0A8FF57D0
      A7FF58D0A7FF57D0A7FF71DCBDFF2B8859FF288253FF6EDABBFF57CFA5FF6BD6
      B3FF66D5B0FF52CDA3FF52CEA2FF53CEA3FF52CEA4FF52CEA2FF53CEA4FF53CE
      A4FF54CFA4FF53CEA4FF70DBBDFF2C8A59FF00000000000000003E3E3E778484
      84FF35353566585858AA848484FF1A1A1A3300000000585858AA848484FF8484
      84FF848484FF6A6A6ACC12121222000000000000000050392170B8824CFF8A61
      39BF251A0E3300000000000000000000000000000000251A0E33A17241DFB882
      4CFFB8824CFFB8824CFF0000000000000000B48A7DFFFAF5F3FFF8F2EDFFF8F1
      EDFFFAF4F1FF2E9061FF73DDBFFF5BD2A9FF5AD1A9FF5AD1AAFF5AD1A9FF5AD1
      A9FF5AD1A8FF59D1A9FF72DCBEFF2D8A5BFF268051FF6EDABAFF6EDABAFF6EDA
      BBFF6EDABAFF6EDABBFF6EDABAFF6EDABBFF6EDABAFF6EDABBFF6EDABBFF6FDB
      BBFF6EDABBFF6FDBBBFF6FDBBBFF2A8757FF0000000000000000121212228484
      84FF4F4F4F99797979EE6A6A6ACC0000000000000000585858AA848484FF1A1A
      1A331A1A1A33848484FF4F4F4F990000000000000000150F081D7F5A33B0B882
      4CFF8A6139BF4A341F661610081F1610081F4A341F668A6139BFB8824CFF986E
      40D7B8824CFFB8824CFF0000000000000000B68D7EFFFAF6F3FFF9F2EDFFF9F2
      EDFFFAF4F1FF2F9263FF74DDC0FF74DDC0FF74DDC0FF73DDC0FF73DDC0FF73DC
      C0FF73DCBFFF73DDBFFF73DCBFFF2D8D5DFF267E50FF267E51FF268051FF2780
      51FF268152FF268052FF278152FF288252FF278153FF288253FF288355FF2883
      55FF288355FF298356FF298457FF298456FF0000000000000000000000006161
      61BB797979EE848484FF3E3E3E770000000000000000585858AA848484FF1A1A
      1A3312121222797979EE727272DD000000000000000000000000281D10397F5A
      33B0B8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFF7F5A33B0281D
      10395B40257EB8824CFF0000000000000000B78E81FFDDC6BFFFCBABA2FFCBAC
      A2FFD7C0B8FF319565FF329365FF319264FF2F9264FF319263FF319163FF2F91
      62FF2E9061FF2E9061FF2E8F5FFF2D8F5FFFA97B6DFFF9F2EEFFF7EFE9FFF6EF
      EAFFF6EFEAFFC3A095FFF7EFEAFFF7EFEAFFF7EEEAFFF7EEEAFFC4A196FFF7EF
      EAFFF7EFEAFFF7EFEAFFF9F3F0FFAE8273FF0000000000000000000000003535
      3566848484FF848484FF121212220000000000000000585858AA848484FF8484
      84FF848484FF727272DD2C2C2C5500000000000000000000000000000000150F
      081D50392170835D37B7A97546EAA97546EA835D37B750392170150F081D0000
      0000000000005B40257E0000000000000000B88F82FFFAF7F4FFF8F3EFFFF8F2
      EEFFF9F4F1FFD8C0B9FFFAF6F2FFFAF5F3FFFAF5F2FFFAF5F2FFD7C0B8FFFAF6
      F2FFFAF5F2FFFAF5F2FFFCF8F6FFC7A79DFFA8796BFFF9F1EEFFF9F1EDFFF9F2
      EDFFF9F1EDFFCEB0A6FFF8F1EDFFF8F2EEFFF8F1EEFFF9F1EEFFCFB2A8FFF9F1
      EEFFF9F1EEFFF9F3EEFFF9F2EEFFAC8071FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B99085FFFBF8F5FFFAF8F5FFFBF8
      F4FFFBF6F4FFDFCAC3FFFBF6F5FFFBF7F4FFFBF7F4FFFBF6F4FFDDC8C1FFFAF6
      F4FFFBF7F5FFFBF6F5FFFBF7F5FFB68C80FF78554BC0A87769FFA7786AFFA879
      6AFFA8786BFFA9796BFFA9796BFFA87A6CFFA97A6CFFA97A6CFFAA7B6CFFAA7B
      6DFFAA7B6EFFAA7C6EFFAB7C6EFF7B594EBF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008A6C63C0BA9185FFBA9185FFBA91
      85FFBA9084FFB99185FFB99084FFB99084FFB99084FFB99083FFB89083FFB98F
      83FFB78F83FFB88E82FFB78E82FF86685EC1000000090000000D0000000E0000
      000E0000000E0000000E0000000E0000000D0000000D0000000D0000000D0000
      000D0000000D0000000D0000000C000000080000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000300000004000000050000
      0005000000050000000500000005000000050000000500000005000000050000
      00050000000600000006000000050000000400000000000000001D1D1D385353
      53A07A7A7AF0535353A01D1D1D3800000000000000001D1D1D38535353A07A7A
      7AF0535353A01D1D1D3800000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000080000000C0000000D0000
      000D0000000D0000000D0000000D0000000D0000000D0000000E0000000E0000
      000E0000000E0000000E0000000D000000090000000000000000535353A04949
      498F1010101F4949498F535353A00000000000000000535353A04949498F1010
      101F4949498F535353A00000000000000000000000007E4B69B7AF6993FFAF69
      93FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF69
      93FFAF6993FFAF6993FF7E4B69B7000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007B594EBFAB7C6EFFAA7C6EFFAA7B
      6EFFAA7B6DFFAA7B6CFFA97A6CFFA97A6CFFA87A6CFFA9796BFFA9796BFFA878
      6BFFA8796AFFA7786AFFA87769FF78554BC000000000000000007A7A7AF01010
      101F000000001010101F7A7A7AF000000000000000007A7A7AF01010101F0000
      00001010101F7A7A7AF0000000000000000000000000AF6993FFAF6993FFAF69
      93FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF69
      93FFAF6993FFAF6993FFAF6993FF00000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFF000000000000000000000000B8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFF00000000AC8071FFF9F2EEFFF9F3EEFFF9F1
      EEFFF9F1EEFFCFB2A8FFF9F1EEFFF8F1EEFFF8F2EEFFF8F1EDFFCEB0A6FFF9F1
      EDFFF9F2EDFFF9F1EDFFF9F1EEFFA8796BFF0000000000000000535353A04949
      498F1010101F4949498F535353A00000000000000000535353A04949498F1010
      101F4949498F535353A0000000000000000000000000AF6993FFAF6993FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6993FFAF6993FF00000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFF000000000000000000000000B8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFF00000000AE8273FFF9F3F0FFF7EFEAFFF7EF
      EAFFF7EFEAFFC4A196FFF7EEEAFFF7EEEAFFF7EFEAFFF7EFEAFFC3A095FFF6EF
      EAFFF6EFEAFFF7EFE9FFF9F2EEFFA97B6DFF00000000000000001D1D1D385353
      53A07A7A7AF0787878E7585858AA0707070D0606060C575757A8767676E87A7A
      7AF0535353A01D1D1D38000000000000000000000000AF6993FFAF6993FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6993FFAF6993FF00000000B8824CFF4A341F66B8824CFFB882
      4CFFB8824CFFB8824CFF000000000000000000000000B8824CFFB8824CFFB882
      4CFFB8824CFF4A341F66B8824CFF00000000298456FF298457FF298356FF2883
      55FF288355FF288355FF288253FF278153FF288252FF278152FF268052FF2681
      52FF278051FF268051FF267E51FF267E50FF0000000000000000000000000000
      0000000000003D3D3D75848484FF6F6F6FD66C6C6CD5848484FF3E3E3E780000
      00000000000000000000000000000000000000000000AF6993FFAF6993FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6993FFAF6993FF00000000B8824CFF4A341F66B8824CFFB882
      4CFFB8824CFFB8824CFF000000000000000000000000B8824CFFB8824CFFB882
      4CFFB8824CFF4A341F66B8824CFF000000002A8757FF6FDBBBFF6FDBBBFF6EDA
      BBFF6FDBBBFF6EDABBFF6EDABBFF6EDABAFF6EDABBFF6EDABAFF6EDABBFF6EDA
      BAFF6EDABBFF6EDABAFF6EDABAFF268051FF0000000000000000000000000000
      000000000000020202046B6B6BCE848484FF848484FF6B6B6BD1030303050000
      00000000000000000000000000000000000000000000AF6993FFAF6993FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6993FFAF6993FF00000000B8824CFF4A341F66B8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFF4A341F66B8824CFF000000002C8A59FF70DBBDFF53CEA4FF54CF
      A4FF53CEA4FF53CEA4FF52CEA2FF52CEA4FF53CEA3FF52CEA2FF52CDA3FF66D5
      B0FF6BD6B3FF57CFA5FF6EDABBFF288253FF0000000000000000000000000000
      000000000000000000002B2B2B53848484FF848484FF2B2B2B54000000000000
      00000000000000000000000000000000000000000000AF6993FFAF6993FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6993FFAF6993FF00000000B8824CFF4A341F66B8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFF4A341F66B8824CFF000000002D8C5CFF71DBBDFF55CFA5FF69D6
      B1FF7CDCBDFF7CDCBDFF7BDCBDFF7BDCBDFF7BDCBDFF7BDBBCFF7BDCBDFF0464
      39FF5EBF9DFF6CD7B4FF73DCBEFF288454FF0000000000000000000000000000
      000000000000000000005050509B848484FF848484FF5151519D000000000000
      00000000000000000000000000000000000000000000AF6993FFAF6993FFAF69
      93FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF69
      93FFAF6993FFAF6993FFAF6993FF00000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFF00000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFF000000002D8E5EFF72DCBEFF58D0A7FF0464
      39FF046439FF046439FF046439FF046439FF046439FF046439FF046439FF0464
      39FF046439FF45B78EFF70DBBDFF2A8757FF0000000000000000000000000000
      000000000000050505097D7D7DF1757575E2747474E07B7B7BF20505050A0000
      00000000000000000000000000000000000000000000AF6993FFAF6993FFAF69
      93FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF69
      93FFAF6993FFAF6993FFAF6993FF0000000000000000B8824CFF4A341F66B882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB882
      4CFF4A341F66B8824CFF00000000000000002E9061FF73DCBFFF59D1A9FF59D1
      A9FF5AD1A9FF5AD1A8FF58D1A8FF58D1A8FF58D0A8FF58D1A7FF58D0A8FF0464
      39FF44B68DFF57D0A7FF71DCBDFF2B8859FF0000000000000000000000000000
      0000000000002E2E2E58848484FF2828284D2727274B848484FF2F2F2F5B0000
      00000000000000000000000000000000000000000000AF6993FFAF6993FFAF69
      93FF000000000000000000000000000000000000000000000000000000000000
      0000AF6993FFAF6993FFAF6993FF0000000000000000B8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFF00000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFF00000000000000002F9263FF74DDC0FF5CD2ABFF5BD2
      AAFF5BD1ABFF5BD1ABFF5AD2AAFF5BD2A9FF5AD1A9FF5AD1AAFF5AD1A9FF5AD1
      A9FF5AD1A8FF59D1A9FF72DCBEFF2D8A5BFF0000000000000000000000000000
      0000000000005C5C5CB4585858AA0000000000000000565656A75D5D5DB60000
      00000000000000000000000000000000000000000000AF6993FFAF6993FFAF69
      93FF00000000AF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FF0000
      0000AF6993FFAF6993FFAF6993FF000000000000000000000000B8824CFF4A34
      1F66B8824CFFB8824CFFB8824CFF00000000B8824CFFB8824CFFB8824CFF4A34
      1F66B8824CFF000000000000000000000000329366FF74DDC0FF74DDC0FF74DD
      C0FF74DDC0FF74DDC0FF74DDC0FF74DDC0FF74DDC0FF73DDC0FF73DDC0FF73DC
      C0FF73DCBFFF73DDBFFF73DCBFFF2D8D5DFF0000000000000000000000000000
      00000808080F797979E90D0D0D1900000000000000000C0C0C17797979E90909
      09110000000000000000000000000000000000000000AF6993FFAF6993FFAF69
      93FF00000000AF6993FFAF6993FFAF6993FFAF6993FF00000000AF6993FF0000
      0000AF6993FFAF6993FFAF6993FF000000000000000000000000B8824CFF4A34
      1F66B8824CFFB8824CFFB8824CFF00000000B8824CFFB8824CFFB8824CFF4A34
      1F66B8824CFF000000000000000000000000339769FF339668FF329668FF3295
      66FF329665FF319565FF329365FF319264FF2F9264FF319263FF319163FF2F91
      62FF2E9061FF2E9061FF2E8F5FFF2D8F5FFF0000000000000000000000000000
      00003030305D3535356600000000000000000000000000000000343434643131
      315F0000000000000000000000000000000000000000AF6993FFAF6993FFAF69
      93FF00000000AF6993FFAF6993FFAF6993FFAF6993FF00000000AF6993FF0000
      0000AF6993FFAF6993FFAF6993FF000000000000000000000000B8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFF00000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFF000000000000000000000000BA9286FFFBF8F5FFF9F2EFFFF8F3
      EFFFF9F3EFFFCDAEA5FFF9F3EFFFF9F3EEFFF9F3EEFFF9F3EFFFCCADA4FFF9F2
      EFFFF9F2EFFFF9F3EFFFFBF6F5FFB78E82FF0000000000000000000000000000
      00003B3B3B720101010100000000000000000000000000000000010101013B3B
      3B720000000000000000000000000000000000000000814E6DBDAF6993FFAF69
      93FF00000000AF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FF0000
      0000AF6993FFAF6993FF814E6DBD00000000000000000000000000000000B882
      4CFFB8824CFFB8824CFF000000000000000000000000B8824CFFB8824CFFB882
      4CFF00000000000000000000000000000000BA9387FFFBF8F6FFFBF8F6FFFBF8
      F5FFFBF8F5FFE0CCC5FFFBF8F5FFFBF8F5FFFBF8F5FFFBF8F5FFDFCAC3FFFBF8
      F5FFFBF8F5FFFBF8F5FFFBF8F5FFB99083FF0000000000000000000000000303
      0305111111200000000000000000000000000000000000000000000000001010
      101F030303060000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4CFFB8824CFFB8824CFF000000000000000000000000B8824CFFB8824CFFB882
      4CFF000000000000000000000000000000008B6C63C0BB9387FFBB9387FFBB93
      87FFBA9287FFBB9286FFBB9287FFBB9387FFBB9286FFBA9286FFBA9285FFBA91
      85FFBA9185FFBA9185FFB99185FF8A6C63C0000000030000000A0000000E0000
      000E0000000E0000000F0000000C00000003000000030000000D000000110000
      001100000012000000120000000F000000040000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000041F5587BC236AB8FF2266B6FF2064
      B4FF1F62B3FF16447EBD00000005000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000098E5123FF8D5123FF8B4F
      22FF8B4F22FF8A4E21FF8A4D21FF0000000C0000000C874B20FF864A1FFF8649
      1EFF86481EFF86471EFF85461DFF0000000E0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000053081C5FF77C6F0FF67BBEDFF60B6
      EBFF62B6EBFF2265B5FF00000007000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000B9A5F2BFF9A5E2BFF995C
      2AFF995C29FF985B29FF8B4F22FF0000000E0000000E955826FF955626FF9455
      25FF935525FF935425FF85481EFF000000110000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00005C4339CF715248FF705147FF6D4F45FF368AC9FF8DD5F5FF78CAF3FF72C5
      F1FF78C6F1FF246BB9FF000000060000000000000000CD6F2BFFCD6F2AFFCC6E
      2AFFCC6D29FFCC6D29FFCB6D28FFCA6C28FFCA6C27FFCA6B26FFCA6B25FFCA6B
      26FFCA6A25FFC96925FF0000000000000000000000089C622DFF26180A500000
      00141A1008479A5D2AFF8E5223FF0000000B0000000C975928FF955927FF190F
      074E0000001B24150957874A1FFF0000000D0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000077584EFF0000000000000000000000033A91CDFFA1E3FAFF9CDFF8FF95DB
      F7FF8ED6F6FF2872BEFF000000050000000000000000CD702BFF000000000000
      0000000000000000000000000000CB6D28FF0000000000000000000000000000
      000000000000CA6925FF00000000000000000000000200000007040200135431
      159B9C602CFF9B5F2CFF3D23107D00000006000000064227117E8E5224FF8B4F
      22FF502D159F040100190000000B000000030000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000000000000000
      00007C5E53FF0000000000000000000000012E7098BE3D95CFFF3C93CEFF3B91
      CDFF3A90CCFF296997BF000000020000000000000000CE702CFF000000000000
      0000000000000000000000000000CB6D28FF0000000000000000000000000000
      000000000000CA6A25FF00000000000000000000000100000007623D1DAA9F64
      2FFF995F2AFA1F1208450000000600000001000000010000000721140A4C8E53
      25FA8D5023FF5A3216B10000000B000000010000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000836459FF00000000000000000000000100000006000000090000000B0000
      000C0000000B00000007000000020000000000000000CD712CFF000000000000
      0000000000000000000000000000CC6D28FF0000000000000000000000000000
      000000000000CA6B26FF00000000000000000000000336220F61A16831FFA166
      30FF533317980000000700000001000000000000000000000001000000085434
      179B965A28FF8E5123FF2F1A0C67000000050000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000000000000000
      0000886B5EFF0000000000000000000000041F5587BC236AB8FF2266B6FF2064
      B4FF1F62B3FF16447EBD000000050000000000000000CE712CFF000000000000
      0000000000000000000000000000CC6E29FF0000000000000000000000000000
      000000000000CA6B26FF0000000000000000000000057C5026C5A36A32FF9D64
      2FFF1D12083E0000000200000000000000000000000000000000000000031E13
      08419B602CFF935726FF6C3C1CC9000000090000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008E7065FF0000000000000000000000053081C5FF77C6F0FF67BBEDFF60B6
      EBFF62B6EBFF2265B5FF000000070000000000000000CF712DFF000000000000
      0000000000000000000000000000CC6E2AFF0000000000000000000000000000
      000000000000CA6C26FF0000000000000000000000069F6A31F7A56C34FF9C62
      2DFF040301120000000100000000000000000000000000000000000000010504
      01159D622EFF9A5E2AFF895022F20000000B0000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000000000000000
      000094776AFF927568FF917467FF8E7064FF368AC9FF8DD5F5FF78CAF3FF72C5
      F1FF78C6F1FF246BB9FF000000060000000000000000CF722EFFCE722EFFCE71
      2DFFCE712CFFCE702CFFCD6F2CFFCD6F2BFFCD6E2AFFCC6E29FFCB6E29FFCC6D
      28FFCB6C27FFCB6C27FF000000000000000000000005A16B32F7A76F35FF9C63
      2CFF040201110000000100000000000000000000000000000000000000010504
      01159F652FFF9D632EFF8B5225F70000000A0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000997C6FFF0000000000000000000000033A91CDFFA1E3FAFF9CDFF8FF95DB
      F7FF8ED6F6FF2872BEFF000000050000000000000000CF722EFF000000000000
      0000000000000000000000000000CD6F2BFF0000000000000000000000000000
      000000000000CC6C27FF00000000000000000000000380562AC4A97136FF9E65
      2EFF1F13083B0000000200000000000000000000000000000000000000022014
      093EA16730FFA06630FF70441DC7000000080000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000001000000050000
      0008987C70FF0000000A00000009000000072D709ABF3D95CFFF3C93CEFF3B91
      CDFF3A90CCFF296997BF000000020000000000000000CF732EFF000000000000
      0000000000000000000000000000CD702CFF0000000000000000000000000000
      000000000000CB6D29FF0000000000000000000000013A27135CAA7338FFA169
      31FF58371A93000000040000000000000000000000000000000100000005593A
      1C96A26A32FF9F652FFF331F0D62000000030000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000041F5587BC236A
      B8FF2266B6FF2064B4FF1F62B3FF16447EBD0000000600000001000000020000
      00020000000200000001000000000000000000000000CF732FFF000000000000
      0000000000000000000000000000CE702CFF0000000000000000000000000000
      000000000000CC6E29FF000000000000000000000000000000036C4A23A6A66F
      34FF99662FF921150A3D0000000300000001000000010000000424170A43A16B
      33FAA56B34FF663E1DAC00000007000000010000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF000000000000000000000000000000053081C5FF77C6
      F0FF67BBEDFF60B6EBFF62B6EBFF2265B5FF0000000700000000000000000000
      00000000000000000000000000000000000000000000D07430FF000000000000
      0000000000000000000000000000CE722DFF0000000000000000000000000000
      000000000000CD6E29FF00000000000000000000000000000000030200096042
      1F91A46D32FF99632EF6462D1575150C0528140C0528462D1476A26B33F7A76F
      36FF593A1B940301010D00000001000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000004368AC9FF8DD5
      F5FF78CAF3FF72C5F1FF78C6F1FF246BB9FF0000000600000000000000000000
      00000000000000000000000000000000000000000000CF742FFF000000000000
      0000000000000000000000000000CE712DFF0000000000000000000000000000
      000000000000CC6F2AFF00000000000000000000000000000000000000000000
      00021D13092E5F3F1F93855829D1A26B32FFA56E34FF8B5C2ED15F4020951B11
      0832000000040000000100000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000033A91CDFFA1E3
      FAFF9CDFF8FF95DBF7FF8ED6F6FF2872BEFF0000000500000000000000000000
      00000000000000000000000000000000000000000000D07430FFD07430FFD073
      2FFFD0742FFFD0732EFFCF722FFFCF722DFFCE712EFFCE712DFFCD702DFFCD70
      2CFFCD6F2BFFCD6F2BFF00000000000000000000000000000000000000000000
      0000000000010000000200000003000000040000000400000003000000030000
      0001000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000012E7098BE3D95
      CFFF3C93CEFF3B91CDFF3A90CCFF296997BF0000000200000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000080000000C0000000E0000
      000E0000000E0000000E0000000F0000000F0000000F00000010000000100000
      00100000001000000011000000100000000A0000000000000000000000000000
      0000000000000000000000000001000000050000000A00000007000000020000
      0002000000070000000A00000006000000010000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000001000000050000000A00000007000000020000
      0002000000070000000A00000006000000017C5A51BFAD7E72FFAC7E72FFAC7E
      71FFAC7E71FFAC7E71FFAC7E71FFAC7D71FFAB7D70FFAB7D70FFAB7D70FFAB7D
      6FFFAB7C6FFFAA7C6FFFAA7C6FFF7A584EC10000000000000000000000000000
      00000000000000000000000000050C06315E211291EA020127870000000C0000
      000D020127901B0E8BE809042B590000000500000002000000070000000C0000
      000C0000000800000004000000070000000C0000000C00000008000000040000
      00070000000C0000000C00000008000000020000000000000000000000000000
      00000000000000000000000000050C06315E211291EA020127870000000C0000
      000D020127901B0E8BE809042B5900000005AF8275FFF9F4F0FFF6EDE8FFF6ED
      E8FFF6EDE8FFCCAEA5FFF6EDE8FFF6EDE8FFF6EDE8FFF6EDE8FFCBABA1FFF6ED
      E8FFF6EDE8FFF6EDE8FFF6EDE8FFAD8173FF0000000000000000000000000000
      00000000000000000000000000092A1C9DF25F6EEBFF242DA3FF020129900101
      2B98202AA1FF5666E8FF221596F000000009000000077B594EBFA67568FFA675
      68FF76544ABF0000000E7F5436BFB2754DFFB2744CFF7F5336BF0000000E6A45
      3CBF936154FF936154FF69453CBF000000070000000000000000000000000000
      00000000000000000000000000092A1C9DF25F6EEBFF242DA3FF020129900101
      2B98202AA1FF5666E8FF221596F000000009AF8376FFF9F4F0FFF9F4F0FFF9F4
      F0FFF9F4F0FFDFCBC4FFF9F4F0FFF9F4F0FFF9F4F0FFF9F4F0FFDEC9C2FFF9F4
      F0FFF9F4F0FFF9F4F0FFF9F4F0FFAF8175FF0000000000000000000000000000
      00000000000000000000000000061C145C936064D2FF687CF5FF2933ABFF2832
      ABFF637AF3FF585BCFFF1510548F000000060000000AAC8072FFF7EEEAFFF8EE
      E9FFA7776AFF00000015B87D54FFE8C99FFFE3BF8FFFB77D53FF00000015A777
      6BFFF7EEEAFFF8EEE9FFA7776AFF0000000B0000000000000000000000000000
      00000000000000000000000000061C145C936064D2FF687CF5FF2933ABFF2832
      ABFF637AF3FF585BCFFF1510548F00000006937A72C1C6A49AFFC5A398FFC4A2
      98FFC4A196FFC3A095FFC29F94FFC19E93FFC19C92FFC09B90FFBF9A8FFFBE99
      8EFFBD978DFFBC968BFFBC958AFF896D65C30000000A0000000F000000100000
      0010000000100000001000000011000000191F1B62A2565ED6FF5169F3FF5066
      F4FF5358D5FF1B155C970000000B000000010000000AAE8375FFF8EFEAFFF8EF
      EBFFA8786BFF00000015B98055FFE8CAA1FFE3BF90FFB88055FF00000015A879
      6DFFF8EFEAFFF8EFEBFFA8786BFF0000000B0000000A0000000F000000100000
      0010000000100000001000000011000000191F1B62A2565ED6FF5169F3FF5066
      F4FF5358D5FF1B155C970000000B000000010000000B00000011000000130000
      0013000000140000001400000015000000150000001600000017000000170000
      00170000001700000018000000170000000F836155C1B88674FFB88574FFB785
      73FFB58373FFB58372FFC6A194FFD1BAB2FF695D9CFF3F49C7FF778FF8FF768C
      F7FF3945C5FF0D0A459100000009000000010000000AB18679FFD1B5ACFFCCAD
      A3FFA97B6DFF00000014B98157FFD7B089FFCEA072FFB98056FF00000014AA7C
      6FFFD1B5ACFFCCADA3FFA97B6DFF0000000A836155C1B88674FFB88574FFB785
      73FFB87E55FFB4784FFFC6997CFFD2B5A2FF6A5B95FF3F49C7FF778FF8FF768C
      F7FF3945C5FF0D0A45910000000900000001815639BFB4784FFFB4784FFFB378
      4FFFB3774FFFB4774EFFB3774EFFB3774EFFB3774EFFB3764DFFB3764DFFB376
      4DFFB3764DFFB3764DFFB2764DFF805535C1C09181FFFFFFFFFFFBF5F2FFFAF4
      F1FFCFAEA2FFFAF4F0FFF8F5F3FF8582C2FF4652CCFF839AFBFF626ACDFF6168
      CCFF7D95FAFF414CC7FF0E0D49860000000500000009B4897CFFF9F1EDFFFAF1
      EEFFAB7C6FFF00000013BA8358FFE9CDA6FFE4C292FFBA8257FF00000013AD7E
      71FFF9F1EDFFFAF1EEFFAB7C6FFF0000000AC09181FFFFFFFFFFFBF5F2FFFAF4
      F1FFBB8358FFE8C9A0FFEDDCC4FF8076ADFF4652CCFF839AFBFF626ACDFF6168
      CCFF7D95FAFF414CC7FF0E0D498600000005BA8359FFEBD1A7FFE6C598FFE5C3
      97FFE5C396FFC7976BFFE4C293FFE5C192FFE4C091FFE4C091FFC7956AFFE3BF
      8EFFE3BE8DFFE3BD8DFFE2BD8CFFBA8359FFC29485FFFFFFFFFFF8F2EDFFF8F1
      ECFFC7A295FFF8F0EBFFF5F1EEFF5A5AC9FFBCC9FAFF8A90E2FF9694D1FF918F
      D0FF878CE0FFB8C4F9FF4340B1EC0000000600000009B68D80FFFAF3EFFFFAF3
      EFFFAC7E71FF00000012BB8359FFE9CFA7FFE5C393FFBB8358FF00000012AE81
      73FFFAF3EFFFFAF3EFFFAC7E71FF00000009C29485FFFFFFFFFFF8F2EDFFF8F1
      ECFFBC865BFFE9CBA3FFEBDBC3FF5A59C7FFBCC9FAFF8A90E2FF9694D1FF918F
      D0FF878CE0FFB8C4F9FF4340B1EC00000006BD885FFFEDD7ADFFEDD5ACFFECD5
      ABFFECD4A9FFCC9F75FFEBD2A7FFEBD1A6FFEAD0A5FFEBCFA3FFCB9E73FFEACD
      A1FFE9CCA0FFE9CB9EFFE8CA9DFFBD895EFFBB8459FFBB8458FFBA8358FFB982
      57FFBA8257FFB98156FFD7BBA5FFAA99B1FF6262CCFF9487B7FFD5BAA5FFD5B9
      A5FF8F82B5FF4B4AB9ED17173B550000000300000008B88F84FFD6BDB4FFCEB0
      A6FFAD8273FF00000010BD855AFFD8B48EFFCFA274FFBC855AFF00000010AF82
      75FFD6BDB4FFCEB0A6FFAD8273FF00000008C39788FFD3B4A9FFC9A497FFC9A4
      97FFBF895EFFD1A782FFE0C8B2FFAFA0B9FF6262CCFF9890C6FFDDCBC4FFE2D2
      CCFF9186BEFF4B4AB9ED17173B55000000039C7B58C1D2A678FFD2A679FFD2A6
      78FFD2A678FFD2A679FFD2A678FFD2A679FFD2A679FFD2A678FFD2A678FFD2A6
      78FFD2A678FFD2A678FFD2A678FF997A58C3BD875CFFEDD6B2FFE8CA9DFFE7C9
      9DFFCA9A70FFE7C79AFFEBD0AAFFEFDDC6FFDEC5AFFFEEDDC5FFEAD1ADFFEAD1
      AFFFD6B7A1FF00000012000000030000000100000007BA9387FFFBF6F3FFFBF5
      F3FFB08375FF0000000FBE875CFFEBD2ABFFE5C596FFBD865BFF0000000FB185
      77FFFBF6F3FFFBF5F3FFB08375FF00000008C4998BFFFFFFFFFFFAF4F0FFF9F4
      F0FFC18C61FFEAD0AAFFEAD0ABFFEFDEC7FFD7B8A3FFF8F5F2FFF9F3F0FFFBF7
      F5FFDAC2BAFF0000001200000003000000010000000B00000011000000130000
      0013000000140000001400000015000000150000001600000017000000170000
      00170000001700000018000000170000000FC08B5FFFEED8B6FFEED8B6FFEED8
      B6FFCB9C72FFEDD8B5FFEDD7B5FFEDD7B5FFCA9B71FFEDD7B5FFEDD7B5FFEDD7
      B5FFBA8358FF0000000C000000000000000000000007BC968AFFFBF7F5FFFBF7
      F5FFB18577FF0000000EBF885DFFECD3ADFFE5C697FFBE885DFF0000000EB287
      79FFFBF7F5FFFBF7F5FFB18577FF00000007C69C8DFFFFFFFFFFFBF6F2FFFAF5
      F1FFC49065FFECD2AEFFE8C89DFFE7C89DFFBD855AFFF9F3EEFFF9F2EEFFFAF7
      F4FFC39787FF0000000C00000000000000007F6159BFB3887BFFB3887AFFB287
      7AFFB28779FFB28679FFB18678FFB18678FFB08577FFB18577FFB08576FFB084
      76FFAF8476FFAF8375FFAF8375FF7D5D54C1D0A377FFD0A376FFCFA275FFCFA1
      74FFCEA073FFCD9F72FFCD9E71FFCC9D70FFCB9C6FFFCA9A6EFFC9996CFFC897
      6BFFC79669FF0000000B000000000000000000000006BE988DFFDCC5BDFFD1B3
      AAFFB28779FF0000000DBF8A5EFFDBB894FFCFA376FFBF895FFF0000000DB389
      7BFFDCC5BDFFD1B3AAFFB28779FF00000007C79E90FFD8BCB2FFCDAB9DFFCDAA
      9DFFC59267FFD5AD89FFCA9C72FFCB9C72FFBF885DFFCCA99CFFCCA99AFFD6B8
      ACFFC4998BFF0000000B0000000000000000B78D81FFFDFAF9FFFBF8F5FFFBF7
      F5FFFBF7F5FFCCAEA5FFFBF7F5FFFBF6F4FFFBF7F3FFFAF6F4FFCBABA1FFFBF6
      F3FFFBF5F3FFFAF5F3FFFBF6F3FFB58C7EFFC8A093FFFFFFFFFFFCF8F7FFFCF8
      F5FFCDAB9EFFFBF7F5FFFBF7F4FFFBF7F3FFCDAA9EFFFBF6F2FFFAF5F2FFFCF8
      F7FFC69C8EFF0000000B000000000000000000000006C09A90FFFDFAF8FFFDFA
      F8FFB3897BFF0000000CC08B60FFEDD6B2FFE6C89AFFC08B5FFF0000000CB58A
      7DFFFDFAF8FFFDFAF8FFB3897BFF00000006C8A093FFFFFFFFFFFCF8F7FFFCF8
      F5FFC7966AFFEED6B4FFE9CDA4FFE9CCA3FFC18A5FFFFBF6F2FFFAF5F2FFFCF8
      F7FFC69C8EFF0000000B0000000000000000B78E82FFFDFBFAFFFDFBFAFFFDFB
      FAFFFDFAFAFFDFCBC4FFFDFAF9FFFDFAF9FFFDFAF9FFFDFAF9FFDEC9C2FFFCFA
      F9FFFCFAF9FFFDFAF9FFFCFAF9FFB78C81FFC8A194FFFFFFFFFFFFFFFFFFFFFF
      FFFFD9BEB3FFFFFFFFFFFFFFFFFFFFFFFFFFD9BDB3FFFFFFFFFFFFFFFFFFFFFF
      FFFFC69E90FF00000009000000000000000000000005C29E92FFFEFCFAFFFEFB
      FAFFB58A7DFF0000000AC18D62FFF2E1C4FFF2E1C4FFC18D61FF0000000AB68D
      80FFFEFCFAFFFEFBFAFFB58A7DFF00000005C8A194FFFFFFFFFFFFFFFFFFFFFF
      FFFFC8986CFFEED9B8FFEED8B8FFEED9B7FFC38E62FFFFFFFFFFFFFFFFFFFFFF
      FFFFC69E90FF000000090000000000000000947B72C1C6A59BFFC6A49AFFC6A3
      99FFC5A398FFC5A297FFC4A197FFC4A096FFC3A095FFC29F94FFC29E93FFC29D
      92FFC19C91FFC09B90FFC09A90FF8C726AC39C8176C2D6AFA1FFD5AEA1FFD5AE
      A0FFD5AEA0FFD4ADA0FFD4AD9FFFD4AD9FFFD3AC9FFFD3AC9EFFD3AB9EFFD2AB
      9DFF997F73C30000000500000000000000000000000391756EC0C39F94FFC39F
      94FF91756EC0000000069D7B5AC0D4A678FFD4A678FF9D7B5AC0000000068869
      60C0B78E82FFB78E82FF886960C0000000039C8176C2D6AFA1FFD5AEA1FFD5AE
      A0FFCCA074FFCCA074FFCCA074FFCCA074FFCCA074FFD3AC9EFFD3AB9EFFD2AB
      9DFF997F73C30000000500000000000000000000000300000005000000050000
      0005000000060000000600000006000000060000000700000007000000070000
      0007000000080000000800000008000000050000000400000006000000070000
      0007000000070000000700000007000000070000000700000008000000080000
      0007000000050000000100000000000000000000000100000003000000040000
      0004000000030000000200000003000000040000000400000003000000020000
      0003000000040000000400000003000000010000000400000006000000070000
      0007000000070000000700000007000000070000000700000008000000080000
      0007000000050000000100000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000150F081D0000000000000000000000000000000000000000FFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFF848484FF000000000000000000000000000000007878
      78EE848484FF2323234400000000000000000000000000000000000000003535
      3566848484FF727272DD0000000000000000B8824CFF0000000000000000B882
      4CFF0000000000000000B8824CFF0000000000000000B8824CFF000000000000
      0000B8824CFF0000000000000000B8824CFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00005D4226817F5A33B0150F081D00000000000000001A1A1A33848484FF8484
      84FF848484FFD3D3D3FFFFFFFFFFE9D7C6FFF1E5DBFFEEE0D4FFF1E5DBFFE3CD
      B8FFE3CDB8FFFFFFFFFF848484FF000000000000000000000000000000004F4F
      4F99848484FF4F4F4F9900000000000000000000000000000000000000006161
      61BB848484FF464646880000000000000000B8824CFF0000000000000000B882
      4CFF0000000000000000B8824CFF0000000000000000B8824CFF000000000000
      0000B8824CFF0000000000000000B8824CFF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000120D
      071A8A6139BFB8824CFF50392170000000001A1A1A33848484FF1A1A1A330000
      00001A1A1A33848484FFE6E6E6FFFFFFFFFFFBF9F6FFDABFA4FFFBF9F6FFE3CD
      B8FFE3CDB8FFFFFFFFFF848484FF000000000000000000000000000000002323
      2344848484FF727272DD00000000000000000000000000000000121212228484
      84FF848484FF1A1A1A330000000000000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00004A341F66B8824CFF835D37B700000000848484FF3030305C000000000000
      0000000000003030305C848484FFE6E6E6FFFFFFFFFFC19262FFFFFFFFFFE4CF
      BBFFE3CDB8FFFFFFFFFF848484FF000000000000000000000000000000000000
      0000727272DD848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF6A6A6ACC000000000000000000000000B8824CFF0000000000000000B882
      4CFF0000000000000000B8824CFF0000000000000000B8824CFF000000000000
      0000B8824CFF0000000000000000B8824CFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00001610081FB8824CFFA97546EA00000000848484FF00000000000000000000
      000000000000000000001A1A1A33848484FFE6E6E6FFB8824CFFFCFAF8FFE4CF
      BBFFE3CDB8FFFFFFFFFF848484FF000000000000000000000000000000000000
      00003E3E3E77848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF3E3E3E77000000000000000000000000B8824CFF0000000000000000B882
      4CFF0000000000000000B8824CFF0000000000000000B8824CFF000000000000
      0000B8824CFF0000000000000000B8824CFF0000000000000000B8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFF5B40257E0000000000000000000000000000
      00001610081FB8824CFFA97546EA00000000848484FF3030305C000000000000
      00000000000000000000000000004637276BB08255FFBD8B59FFFFFFFEFFE4CF
      BBFFE3CDB8FFFFFFFFFF848484FF000000000000000000000000000000000000
      000012121222848484FF727272DD000000000000000012121222848484FF7878
      78EE09090911000000000000000000000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFF0000000000000000B8824CFFB882
      4CFFB8824CFFB8824CFF5B40257E000000000000000000000000000000000000
      00004A341F66B8824CFF835D37B7000000001A1A1A33848484FF1A1A1A330000
      0000848484FF000000004A3A2971B7824DFFB8824CFFD3B291FFFDFBFAFFE3CD
      B8FFE3CDB8FFFFFFFFFF848484FF000000000000000000000000000000000000
      000000000000616161BB848484FF2C2C2C55000000003E3E3E77848484FF5858
      58AA00000000000000000000000000000000B8824CFF0000000000000000B882
      4CFF0000000000000000B8824CFF0000000000000000B8824CFF000000000000
      0000B8824CFF0000000000000000B8824CFF0000000000000000B8824CFFB882
      4CFFB8824CFFA17241DF251A0E3300000000000000000000000000000000251A
      0E338A6139BFB8824CFF503921700000000000000000848484FF848484FF1A1A
      1A33848484FF3A363168B48250FFBB8754FFCEA984FFF9F5F0FFF4ECE4FFE3CD
      B8FFE3CDB8FFFFFFFFFF848484FF000000000000000000000000000000000000
      00000000000035353566848484FF4F4F4F9900000000727272DD848484FF2C2C
      2C5500000000000000000000000000000000B8824CFF0000000000000000B882
      4CFF0000000000000000B8824CFF0000000000000000B8824CFF000000000000
      0000B8824CFF0000000000000000B8824CFF0000000000000000B8824CFFB882
      4CFF986E40D7B8824CFF8A6139BF4A341F661610081F1610081F4A341F668A61
      39BFB8824CFF7F5A33B0150F081D0000000000000000848484FF1A1A1A338484
      84FF848484FF848484FFE6E6E6FFFFFFFFFFFEFDFCFFF6F0E9FFE5D1BEFFE3CD
      B8FFE3CDB8FFFFFFFFFF848484FF000000000000000000000000000000000000
      00000000000000000000787878EE787878EE1A1A1A33848484FF727272DD0000
      000000000000000000000000000000000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFF0000000000000000B8824CFF5B40
      257E281D10397F5A33B0B8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB882
      4CFF7F5A33B0281D1039000000000000000000000000848484FF1A1A1A333030
      305C848484FFD3D3D3FFFFFFFFFFE9D7C6FFE3CDB8FFE3CDB8FFE3CDB8FF8484
      84FF848484FF848484FF848484FF000000000000000000000000000000000000
      000000000000000000004F4F4F99848484FF6A6A6ACC848484FF464646880000
      000000000000000000000000000000000000B8824CFF0000000000000000B882
      4CFF0000000000000000B8824CFF0000000000000000B8824CFF000000000000
      0000B8824CFF0000000000000000B8824CFF00000000000000005B40257E0000
      000000000000150F081D50392170835D37B7A97546EAA97546EA835D37B75039
      2170150F081D000000000000000000000000000000001A1A1A33848484FF8484
      84FFE6E6E6FFFFFFFFFFEDDFD2FFE3CDB8FFE3CDB8FFE3CDB8FFE3CDB8FF8484
      84FFF8F8F8FA797979DD1A1A1A33000000000000000000000000000000000000
      0000000000000000000023232344848484FF848484FF848484FF1A1A1A330000
      000000000000000000000000000000000000B8824CFF0000000000000000B882
      4CFF0000000000000000B8824CFF0000000000000000B8824CFF000000000000
      0000B8824CFF0000000000000000B8824CFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF797979DD1A1A1A3300000000000000000000000000000000000000000000
      0000000000000000000000000000727272DD848484FF6A6A6ACC000000000000
      000000000000000000000000000000000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF818181FE8484
      84FF1A1A1A330000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B8824CFFB8824CFFB8824CFF251A
      0E3300000000000000000000000000000000000000007E4B69B7AF6993FFAF69
      93FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF69
      93FFAF6993FFAF6993FF7E4B69B7000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FFFFFFFFFFB8824CFFB8824CFFF1E6DBFFB882
      4CFF251A0E3300000000000000000000000000000000AF6993FFAF6993FFAF69
      93FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF6993FFAF69
      93FFAF6993FFAF6993FFAF6993FF00000000000000008B8B8BFF8B8B8BFF8B8B
      8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B
      8BFF8B8B8BFF8B8B8BFF8B8B8BFF000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF00000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8824CFFF1E6DBFFB8824CFFB882
      4CFFB8824CFF251A0E33000000000000000000000000AF6993FFAF6993FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6993FFAF6993FF00000000000000008B8B8BFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFF8B8B8BFF000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF00000000000000000000000000000000848484FFFFFF
      FFFF848484FF848484FF848484FF848484FFF1E6DBFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFF251A0E330000000000000000AF6993FFAF6993FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6993FFAF6993FF00000000000000008B8B8BFFFFFFFFFF97A7
      75FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A775FF97A7
      75FF97A775FFFFFFFFFF8B8B8BFF000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF00000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1E6DBFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFF251A0E3300000000AF6993FFAF6993FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6993FFAF6993FF00000000000000008B8B8BFFFFFFFFFF97A7
      75FF97A775FF97A775FF97A775FF97A775FFF1E6DBFF97A775FF97A775FF97A7
      75FFF1E6DBFFFFFFFFFF8B8B8BFF000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF00000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1E6DBFFB882
      4CFFB8824CFFB8824CFF251A0E33B8824CFF00000000AF6993FFAF6993FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6993FFAF6993FF00000000000000008B8B8BFFFFFFFFFF97A7
      75FF97A775FF97A775FF97A775FFF1E6DBFFFFFFFFFFF1E6DBFF97A775FFF1E6
      DBFFFFFFFFFFFFFFFFFF8B8B8BFF000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF00000000000000000000000000000000848484FFFFFF
      FFFF848484FF848484FF848484FF848484FF848484FF848484FF848484FFF1E6
      DBFFB8824CFFF1E6DBFFB8824CFFB8824CFF00000000AF6993FFAF6993FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000008B8B8BFFFFFFFFFF97A7
      75FF97A775FF97A775FFF1E6DBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFF8B8B8BFF000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF00000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFF1E6DBFFB8824CFFB8824CFF251A0E3300000000AF6993FFAF6993FFAF69
      93FFAF6993FFAF6993FFAF6993FFAF6993FF00000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF000000008B8B8BFFFFFFFFFFF1E6
      DBFF97A775FFF1E6DBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFF8B8B8BFF000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF00000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFF000000000000000000000000AF6993FFAF6993FFAF69
      93FFAF6993FFAF6993FFAF6993FFAF6993FF00000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008B8B8BFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC6E7F7FF8ECFEFFFC6E7
      F7FFFFFFFFFFFFFFFFFF8B8B8BFF000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF00000000000000000000000000000000848484FFFFFF
      FFFF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FFFFFFFFFF848484FF000000000000000000000000AF6993FFAF6993FFAF69
      93FF0000000000000000000000000000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008B8B8BFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8ECFEFFF7DC8EDFF8ECF
      EFFFFFFFFFFFFFFFFFFF8B8B8BFF000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF00000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF000000000000000000000000AF6993FFAF6993FFAF69
      93FF00000000AF6993FFAF6993FFAF6993FF00000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008B8B8BFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC6E7F7FF8ECFEFFFC6E7
      F7FFFFFFFFFFFFFFFFFF8B8B8BFF000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF8484
      84FF848484FF848484FF000000000000000000000000AF6993FFAF6993FFAF69
      93FF00000000AF6993FFAF6993FFAF6993FF00000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008B8B8BFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFF8B8B8BFF000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FFF8F8
      F8FA797979DD1A1A1A3300000000000000000000000000000000848484FFFFFF
      FFFF848484FF848484FF848484FF848484FF848484FFFFFFFFFF848484FFF7F7
      F7FA777777DD1A1A1A33000000000000000000000000AF6993FFAF6993FFAF69
      93FF00000000AF6993FFAF6993FFAF6993FF00000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008B8B8BFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFF8B8B8BFF000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF7979
      79DD1A1A1A330000000000000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF7777
      77DD1A1A1A3300000000000000000000000000000000814E6DBDAF6993FFAF69
      93FF00000000AF6993FFAF6993FFAF6993FF00000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008B8B8BFF8B8B8BFF8B8B
      8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B
      8BFF8B8B8BFF8B8B8BFF8B8B8BFF000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF818181FE848484FF1A1A
      1A33000000000000000000000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF808080FE848484FF1A1A
      1A33000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000006245
      2888AB7747EE9E7142DD9E7142DD0C0904110000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000001911
      09229E7142DD553D237700000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004F4F4F99848484FF6A6A
      6ACC000000000000000000000000000000002C2C2C55848484FF797979EE1212
      12221911092292683ECC31231444000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF0000000000000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFF000000000000000000000000B8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFF000000000000000000000000727272DD8484
      84FF3E3E3E77000000000000000000000000727272DD848484FF3E3E3E770000
      0000000000003D2B195592683ECC000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFF000000000000000000000000B8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFF0000000000000000000000002C2C2C558484
      84FF727272DD09090911000000003E3E3E77848484FF6A6A6ACC000000001911
      09220C090411251A0E33B8824CFF191109220000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF0000000000000000B8824CFF4A341F66B8824CFFB882
      4CFFB8824CFFB8824CFF000000000000000000000000B8824CFFB8824CFFB882
      4CFFB8824CFF4A341F66B8824CFF000000000000000000000000000000005858
      58AA848484FF4646468809090911727272DD848484FF2323234400000000251A
      0E339E7142DDAB7747EE6D4D2E99000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B8824CFF4A341F66B8824CFFB882
      4CFFB8824CFFB8824CFF000000000000000000000000B8824CFFB8824CFFB882
      4CFFB8824CFF4A341F66B8824CFF000000000000000000000000000000000909
      0911727272DD848484FF585858AA848484FF4F4F4F9900000000000000000000
      00000C0904111911092200000000000000000000000000000000000000002E21
      1340B8824CFF0000000000000000848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF0000000000000000B882
      4CFF2E211340000000000000000000000000B8824CFF4A341F66B8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFF4A341F66B8824CFF000000000000000000000000000000000000
      000035353566848484FF848484FF727272DD0909091100000000000000000000
      00000000000000000000000000000000000000000000000000002E211340B882
      4CFF2E2113400000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000002E21
      1340B8824CFF2E2113400000000000000000B8824CFF4A341F66B8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFF4A341F66B8824CFF000000000000000000000000000000000000
      00002C2C2C55848484FF848484FF727272DD0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B8824CFFB882
      4CFFB8824CFFB8824CFF00000000848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF00000000B8824CFFB882
      4CFFB8824CFFB8824CFF0000000000000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFF00000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFF000000000000000000000000000000000000
      0000727272DD848484FF585858AA848484FF4646468800000000000000000000
      00000000000000000000000000000000000000000000000000002E211340B882
      4CFF2E2113400000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000002E21
      1340B8824CFF2E211340000000000000000000000000B8824CFF4A341F66B882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB8824CFFB882
      4CFF4A341F66B8824CFF00000000000000000000000000000000000000003E3E
      3E77848484FF6A6A6ACC00000000727272DD848484FF1A1A1A33000000000000
      0000000000000000000000000000000000000000000000000000000000002E21
      1340B8824CFF0000000000000000848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF0000000000000000B882
      4CFF2E21134000000000000000000000000000000000B8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFF00000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFF00000000000000000000000000000000121212227979
      79EE848484FF232323440000000035353566848484FF6A6A6ACC000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B8824CFF4A34
      1F66B8824CFFB8824CFFB8824CFF00000000B8824CFFB8824CFFB8824CFF4A34
      1F66B8824CFF0000000000000000000000000000000000000000585858AA8484
      84FF585858AA0000000000000000000000006A6A6ACC848484FF3E3E3E770000
      0000000000000000000000000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000B8824CFF4A34
      1F66B8824CFFB8824CFFB8824CFF00000000B8824CFFB8824CFFB8824CFF4A34
      1F66B8824CFF000000000000000000000000000000002C2C2C55848484FF8484
      84FF1A1A1A330000000000000000000000002C2C2C55848484FF797979EE0909
      0911000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B8824CFFB882
      4CFFB8824CFFB8824CFFB8824CFF00000000B8824CFFB8824CFFB8824CFFB882
      4CFFB8824CFF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF0000000000000000000000000000000000000000B882
      4CFFB8824CFFB8824CFF000000000000000000000000B8824CFFB8824CFFB882
      4CFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4CFFB8824CFFB8824CFF000000000000000000000000B8824CFFB8824CFFB882
      4CFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000006245
      2888AB7747EE9E7142DD9E7142DD0C0904110000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B8824CFF9268
      3ECC000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000001911
      09229E7142DD553D237700000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4CFF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF00000000000000000000000000000000000000004F4F4F99848484FF6A6A
      6ACC000000000000000000000000000000002C2C2C55848484FF797979EE1212
      12221911092292683ECC3123144400000000000000004F4F4F99848484FF6A6A
      6ACC000000000000000000000000000000002C2C2C55848484FF797979EE1212
      122200000000000000000000000000000000000000000000000000000000B882
      4CFF0000000000000000848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF000000000000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF848484FF848484FF848484FF000000000000000000000000727272DD8484
      84FF3E3E3E77000000000000000000000000727272DD848484FF3E3E3E770000
      0000000000003D2B195592683ECC000000000000000000000000727272DD8484
      84FF3E3E3E77000000000000000000000000727272DD848484FF3E3E3E770000
      0000000000000000000000000000000000000000000000000000B8824CFF9268
      3ECC000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFFFFFFFFFFFFFFFFF848484FF0000000000000000000000002C2C2C558484
      84FF727272DD09090911000000003E3E3E77848484FF6A6A6ACC000000001911
      09220C090411251A0E33B8824CFF1911092200000000000000002C2C2C558484
      84FF727272DD09090911000000003E3E3E77848484FF6A6A6ACC000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFFFFFFFFFFFFFFFFF848484FF000000000000000000000000000000005858
      58AA848484FF4646468809090911727272DD848484FF2323234400000000251A
      0E339E7142DDAB7747EE6D4D2E99000000000000000000000000000000005858
      58AA848484FF4646468809090911727272DD848484FF23232344000000000000
      000000000000000000000000000000000000000000000000000092683ECCB882
      4CFF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFFFFFFFFFFFFFFFFF848484FF000000000000000000000000000000000909
      0911727272DD848484FF585858AA848484FF4F4F4F9900000000000000000000
      00000C0904111911092200000000000000000000000000000000000000000909
      0911727272DD848484FF585858AA848484FF4F4F4F9900000000000000000000
      0000000000000000000000000000000000000000000000000000B8824CFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFFFFFFFFFFFFFFFFF848484FF000000000000000000000000000000000000
      000035353566848484FF848484FF727272DD0909091100000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000035353566848484FF848484FF727272DD0909091100000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4CFF0000000000000000848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF000000000000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFFFFFFFFFFFFFFFFF848484FF000000000000000000000000000000000000
      00002C2C2C55848484FF848484FF727272DD0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00002C2C2C55848484FF848484FF727272DD0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B8824CFF9268
      3ECC000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF848484FF848484FF8484
      84FFFFFFFFFFFFFFFFFF848484FF000000000000000000000000000000000000
      0000727272DD848484FF585858AA848484FF4646468800000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000727272DD848484FF585858AA848484FF4646468800000000000000006245
      2888AB7747EE9E7142DD9E7142DD0C0904110000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FFFFFFFFFF9D9D9DFFE6E6
      E6FFFFFFFFFFFFFFFFFF848484FF000000000000000000000000000000003E3E
      3E77848484FF6A6A6ACC00000000727272DD848484FF1A1A1A33000000000000
      0000000000000000000000000000000000000000000000000000000000003E3E
      3E77848484FF6A6A6ACC00000000727272DD848484FF1A1A1A33000000001911
      09229E7142DD553D23770000000000000000000000000000000000000000B882
      4CFF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF9D9D9DFFE6E6E6FFFFFF
      FFFFFFFFFFFFFFFFFFFF848484FF000000000000000000000000121212227979
      79EE848484FF232323440000000035353566848484FF6A6A6ACC000000000000
      0000000000000000000000000000000000000000000000000000121212227979
      79EE848484FF232323440000000035353566848484FF6A6A6ACC000000000000
      00001911092292683ECC3123144400000000000000000000000000000000B882
      4CFF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FFE6E6E6FFFFFFFFFF8484
      84FF848484FF848484FF848484FF000000000000000000000000585858AA8484
      84FF585858AA0000000000000000000000006A6A6ACC848484FF3E3E3E770000
      0000000000000000000000000000000000000000000000000000585858AA8484
      84FF585858AA0000000000000000000000006A6A6ACC848484FF3E3E3E770000
      0000000000003D2B195592683ECC000000000000000000000000B8824CFFB882
      4CFF0000000000000000848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFF8F8F8FA797979DD1A1A1A3300000000000000002C2C2C55848484FF8484
      84FF1A1A1A330000000000000000000000002C2C2C55848484FF797979EE0909
      091100000000000000000000000000000000000000002C2C2C55848484FF8484
      84FF1A1A1A330000000000000000000000002C2C2C55848484FF797979EE2019
      11310C090411251A0E33B8824CFF191109220000000000000000251A0E33B882
      4CFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF797979DD1A1A1A3300000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000251A
      0E339E7142DDAB7747EE6D4D2E99000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484FF848484FF848484FF848484FF848484FF848484FF818181FE8484
      84FF1A1A1A330000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000C0904111911092200000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C3A182FF00000000C09C
      7DFF00000000BD9878FF00000000BB9574FF00000000B89270FF00000000B58E
      6CFF00000000C96924FF000000000000000000000000C3A182FF00000000C09C
      7DFF00000000BD9878FF00000000BB9574FF00000000B89270FF00000000B58E
      6CFF00000000B48D6BFF000000000000000000000000C96924FF00000000C09C
      7DFF00000000BD9878FF00000000BB9574FF00000000B89270FF00000000B58E
      6CFF00000000B48D6BFF00000000000000000000000050392170A17043E05039
      2170000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CA6A26FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CA6A26FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000A17043E0B8824CFFA170
      43E00000000000000000848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF000000000000000000000000C6A486FF000000000000
      0000000000000000000000000000BD9878FF0000000000000000000000000000
      000000000000CA6A26FF000000000000000000000000C6A486FF000000000000
      0000000000000000000000000000BD9878FF0000000000000000000000000000
      000000000000B58F6CFF000000000000000000000000CA6A26FF000000000000
      0000000000000000000000000000BD9878FF0000000000000000000000000000
      000000000000B58F6CFF00000000000000000000000050392170A17043E05039
      2170000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CB6B27FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CB6B27FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C9A98BFF000000000000
      0000000000000000000000000000C09D7DFF0000000000000000000000000000
      000000000000CB6D28FF000000000000000000000000C9A98BFF000000000000
      0000000000000000000000000000C09D7DFF0000000000000000000000000000
      000000000000B89271FF000000000000000000000000CB6D28FF000000000000
      0000000000000000000000000000C09D7DFF0000000000000000000000000000
      000000000000B89271FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CC6E29FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC6E29FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000050392170A17043E05039
      2170000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CCAB8FFF00000000C9A8
      8BFF00000000C6A486FF00000000C3A082FF00000000C09C7DFF00000000BD98
      78FF00000000CD6E2AFF000000000000000000000000CCAB8FFF00000000C9A8
      8BFF00000000C6A486FF00000000C3A082FF00000000C09C7DFF00000000BD98
      78FF00000000BA9674FF000000000000000000000000CD6E2AFF00000000C9A8
      8BFF00000000C6A486FF00000000C3A082FF00000000C09C7DFF00000000BD98
      78FF00000000BA9674FF000000000000000000000000A17043E0B8824CFFA170
      43E00000000000000000848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CE6F2BFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CE6F2BFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000050392170A17043E05039
      2170000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CEAF93FF000000000000
      0000000000000000000000000000C6A386FF0000000000000000000000000000
      000000000000CE702CFF000000000000000000000000CEAF93FF000000000000
      0000000000000000000000000000C6A386FF0000000000000000000000000000
      000000000000BD9878FF000000000000000000000000CE702CFF000000000000
      0000000000000000000000000000C6A386FF0000000000000000000000000000
      000000000000BD9878FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CE722DFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CE722DFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D0B195FF000000000000
      0000000000000000000000000000C9A88BFF0000000000000000000000000000
      000000000000CF732EFF000000000000000000000000D0B195FF000000000000
      0000000000000000000000000000C9A88BFF0000000000000000000000000000
      000000000000C09C7CFF000000000000000000000000CF732EFF000000000000
      0000000000000000000000000000C9A88BFF0000000000000000000000000000
      000000000000C09C7CFF00000000000000000000000050392170A17043E05039
      2170000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CF732FFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CF732FFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000A17043E0B8824CFFA170
      43E00000000000000000848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF000000000000000000000000D1B297FF00000000CFB0
      95FF00000000CEAE92FF00000000CCAC8FFF00000000C8A78AFF00000000C6A3
      86FF00000000D07430FF000000000000000000000000D37733FFD17531FFD273
      2FFFD1722EFFD0712DFFCE6F2BFFCE6E2AFFCD6C29FFCC6B28FFCB6A27FFCB69
      26FFCA6823FFC96924FF000000000000000000000000D07430FF00000000CFB0
      95FF00000000CEAE92FF00000000CCAC8FFF00000000C8A78AFF00000000C6A3
      86FF00000000C3A182FF00000000000000000000000050392170A17043E05039
      2170000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004D371F6DA07241E1B27F
      4AFB8D6338C6271A0F3700000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000004D371F6DB67E49FC64462A8C422F
      1B5D845E37BCB07D49F52E211242000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000002828284D213A474D71C4
      EEFF71C4EEFF71C4EEFF71C4EEFF71C4EEFF71C4EEFF71C4EEFF71C4EEFF71C4
      EEFF71C4EEFF71C4EEFF213A474D00000000A07241E164462A8C000000000000
      000003020104795531A9B07D49F52D1F13410000000000000000000000000000
      00000000000000000000000000000000000000000000D37733FFD17531FFD273
      2FFFD1722EFFD0712DFFCE6F2BFFCE6E2AFFCD6C29FFCC6B28FFCB6A27FFCB69
      26FFCA6823FFC96924FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF2828284D213A
      474D71C4EEFF71C4EEFF71C4EEFF71C4EEFF71C4EEFF71C4EEFF71C4EEFF71C4
      EEFF71C4EEFF71C4EEFF71C4EEFF213A474DB27F4AFB422F1B5D000000000000
      00000000000003020104765430A6795533AA0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF000000000000000000000000848484FF848484FF2828
      284D213A474D71C4EEFF71C4EEFF71C4EEFF71C4EEFF71C4EEFF71C4EEFF71C4
      EEFF71C4EEFF71C4EEFF71C4EEFF71C4EEFF8D6338C6845E37BC030201040000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C6A486FF000000000000
      0000000000000000000000000000BD9878FF0000000000000000000000000000
      000000000000B58F6CFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF848484FF8484
      84FF2828284D213A474D71C4EEFF71C4EEFF71C4EEFF71C4EEFF71C4EEFF71C4
      EEFF71C4EEFF71C4EEFF71C4EEFF71C4EEFF271A0F37B07D49F5795531A90302
      010400000000000000001C130C29735231A392683ACD765430A61F170E2E0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF000000000000000000000000848484FF848484FF8484
      84FF848484FF2828284D000000000000000000000000213A474D71C4EEFF71C4
      EEFF71C4EEFF71C4EEFF71C4EEFF71C4EEFF000000002E211242B07D49F57955
      31A90302010401010002AC7946EF95693DCF6346288B92663CCCAE7A49F42D1F
      13410000000000000000000000000000000000000000C9A98BFF000000000000
      0000000000000000000000000000C09D7DFF0000000000000000000000000000
      000000000000B89271FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF2828284D000000000000
      00000000000000000000000000000000000000000000000000002E211242B07D
      49F5795531A903020104261A0F37040301060000000003020104795531A9B07D
      49F52D1F13410000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF000000000000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF646464C2646464C2646464C28484
      84FF848484FF848484FF848484FF000000000000000000000000000000002E21
      1242B07D49F5795633AA0905030D03020104503921713F2B1959030201047955
      31A9B07D49F52D1F1341000000000000000000000000CCAB8FFF00000000C9A8
      8BFF00000000C6A486FF00000000C3A082FF00000000C09C7DFF00000000BD98
      78FF00000000BA9674FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF2D2D2D574E41347F2D2D2D578484
      84FF848484FF848484FF848484FF000000000000000000000000000000000000
      00002D1F1341AB7747EEAF7E4AF7AD7946F2B27D4BFA432F1B5E000000000302
      0104795531A9B07D49F52D1F1341000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF000000000000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF1010101F7D5B36B31010101F2121
      2140000000000000000000000000000000000000000000000000000000000000
      0000000000000C080413422F1B5E49341E671811092200000000000000000000
      000003020104795531A9B07D49F5271A0F3700000000CEAF93FF000000000000
      0000000000000000000000000000C6A386FF0000000000000000000000000000
      000000000000BD9878FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF05050509A17043E08A6139BF3F2D
      1A58120E081BB8824CFF251A0E33000000000000000000000000000000000000
      0000000000000000000000000000010000013826164F03020104000000000000
      00000000000003020104845E37BC8D6338C60000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF0000000000000000000000002828284D848484FF8484
      84FF848484FF848484FF848484FF2828284D000000006D4D2E99B8824CFF9C70
      40DB9C7040DBB8824CFFB8824CFF251A0E330000000000000000000000000000
      00000000000000000000000000000D080614B07D49F5785530A8030201040000
      00000000000000000000432F1B5EB27F4AFB00000000D0B195FF000000000000
      0000000000000000000000000000C9A88BFF0000000000000000000000000000
      000000000000C09C7CFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000092683ECCB882
      4CFFB8824CFFB8824CFFB8824CFFB8824CFF0000000000000000000000000000
      0000000000000000000000000000000000002E211242B07D49F5785530A80302
      0104000000000000000064462A8CA07241E10000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000005F43
      27838B6239C0B8824CFFB8824CFF251A0E330000000000000000000000000000
      000000000000000000000000000000000000000000002E211242B07D49F5845F
      37BB422F1B5D64462A8CB67E49FC4D371F6D00000000D1B297FF00000000CFB0
      95FF00000000CEAE92FF00000000CCAC8FFF00000000C8A78AFF00000000C6A3
      86FF00000000C3A182FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824CFF251A0E33000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000271A0F378D63
      38C6B27F4AFBA07241E14E37216E000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
      0000000000000000000000000000848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004EB5EAFF4EB5
      EAFF4EB5EAFF4EB5EAFF00000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF00000000000000004EB5EAFF4EB5
      EAFF4EB5EAFF4EB5EAFF00000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF00000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FFFFFFFFFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFFFFFFFFF848484FF00000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FFFFFFFFFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFFFFFFFFF848484FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF00000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF0000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF000000000000000000000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FFFFFFFFFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFFFFFFFFF848484FF00000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FFFFFFFFFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFFFFFFFFF848484FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF00000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF0000000000000000000000000000
      0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF0000
      0000000000000000000000000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF0000
      00000000000000000000000000000000000000000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FFFFFFFFFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFFFFFFFFF848484FF00000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FFFFFFFFFFB8824CFFB8824CFFB882
      4CFFB8824CFFB8824CFFFFFFFFFF848484FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF00000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF0000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF000000000000000000000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF00000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF00000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
      0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF0000
      0000000000000000000000000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF0000
      00000000000000000000000000000000000000000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004EB5EAFF71C4
      EEFF71C4EEFF71C4EEFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004EB5EAFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000004EB5EAFF000000000000000000000000000000004EB5EAFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000004EB5EAFF00000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF000000000000000000000000000000004EB5EAFF0000
      0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF000000004EB5EAFF000000000000000000000000000000004EB5EAFF0000
      0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF000000004EB5EAFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484FF848484FF848484FF0000000000000000848484FF848484FF8484
      84FF000000000000000000000000000000000000000000000000000000000000
      0000848484FF848484FF848484FF0000000000000000848484FF848484FF8484
      84FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF848484FF848484FF848484FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF848484FF848484FF848484FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000000000000000
      0000555555DD626262FF626262FF626262FF626262FF626262FF494949BB2020
      2055000000000000000000000000000000000000000000000000000000000000
      00006A6A6ACF848484FF848484FF848484FF848484FF19191930000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00003E3E3E77616161BB848484FF848484FF848484FF616161BB2C2C2C550000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000555555DD626262FF626262FF626262FF626262FF626262FF626262FF6262
      62FF272727660000000000000000000000000000000000000000000000000000
      00000000000022222241848484FF848484FF1C1C1C3600000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000797979EE848484FF848484FF848484FF848484FF848484FF848484FF2C2C
      2C55000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000555555DD626262FF494949BB000000000000000020202055626262FF6262
      62FF555555DD0000000000000000000000000000000000000000000000000000
      0000000000000606060C838383FD848484FF3838386D00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000585858AA35353566000000000000000000000000616161BB848484FF6161
      61BB000000000000000000000000000000000000000000000000000000000000
      00000000000046464688848484FF848484FF848484FF727272DD3E3E3E770000
      0000000000000000000000000000000000000000000000000000000000000000
      0000555555DD626262FF494949BB000000000000000000000000494949BB6262
      62FF626262FF0000000000000000000000000000000000000000000000000000
      000000000000000000006E6E6ED4848484FF545454A300000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000035353566848484FF6A6A
      6ACC000000000000000000000000000000000000000000000000000000000000
      00006A6A6ACC848484FF848484FF848484FF848484FF848484FF848484FF5858
      58AA000000000000000000000000000000000000000000000000000000000000
      0000555555DD626262FF494949BB00000000000000001A1A1A44626262FF6262
      62FF4E4E4ECC0000000000000000000000000000000000000000000000000000
      000000000000000000005252529E848484FF707070D800000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002C2C2C55727272DD848484FF4646
      4688000000000000000000000000000000000000000000000000000000003535
      3566848484FF848484FF3E3E3E7700000000000000003E3E3E77848484FF8484
      84FF232323440000000000000000000000000000000000000000000000000000
      0000555555DD626262FF626262FF626262FF626262FF626262FF626262FF5555
      55DD131313330000000000000000000000000000000000000000000000000000
      0000000000000000000035353567848484FF818181FE08080810000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF0000000000000000000000000000000000000000000000004F4F
      4F99848484FF4F4F4F9900000000000000000000000000000000585858AA8484
      84FF3E3E3E770000000000000000000000000000000000000000000000000000
      0000555555DD626262FF626262FF626262FF626262FF626262FF494949BB0D0D
      0D22000000000000000000000000000000000000000000000000000000000000
      000000000000000000001A1A1A33848484FF848484FF24242445000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000616161BB848484FF848484FF6A6A6ACC35353566000000000000
      0000000000000000000000000000000000000000000000000000000000005858
      58AA848484FF35353566000000000000000000000000000000003E3E3E778484
      84FF585858AA0000000000000000000000000000000000000000000000000000
      0000555555DD626262FF494949BB0000000000000000414141AA626262FF5B5B
      5BEE0D0D0D220000000000000000000000000000000000000000000000000000
      00000000000000000000020202047D7D7DF6848484FF4040407B000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000046464688848484FF727272DD353535660000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000005858
      58AA848484FF2C2C2C55000000000000000000000000000000003E3E3E778484
      84FF585858AA0000000000000000000000000000000000000000000000000000
      0000555555DD626262FF494949BB00000000000000001A1A1A44626262FF6262
      62FF2E2E2E770000000000000000000000000000000000000000000000000000
      0000000000000000000000000000666666C5848484FF5C5C5CB1000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000727272DD848484FF35353566000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000005858
      58AA848484FF2C2C2C55000000000000000000000000000000003E3E3E778484
      84FF585858AA0000000000000000000000000000000000000000000000000000
      0000555555DD626262FF494949BB00000000000000003A3A3A99626262FF6262
      62FF343434880000000000000000000000000000000000000000000000000000
      00000000000000000000000000004B4B4B90848484FF787878E7000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000727272DD848484FF616161BB000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000005858
      58AA848484FF2C2C2C55000000000000000000000000000000003E3E3E778484
      84FF585858AA0000000000000000000000000000000000000000000000000000
      0000555555DD626262FF626262FF626262FF626262FF626262FF626262FF6262
      62FF131313330000000000000000000000000000000000000000000000000000
      00000000000000000000000000002E2E2E59848484FF848484FF1010101E0000
      0000000000000000000000000000000000000000000000000000000000000000
      00002C2C2C55848484FF848484FF848484FF848484FF848484FF848484FF2C2C
      2C55000000000000000000000000000000000000000000000000000000005858
      58AA848484FF2C2C2C55000000000000000000000000000000003E3E3E778484
      84FF585858AA0000000000000000000000000000000000000000000000000000
      0000555555DD626262FF626262FF626262FF626262FF626262FF414141AA1A1A
      1A44000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000013131324848484FF848484FF2B2B2B540000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000001A1A1A33585858AA848484FF848484FF848484FF848484FF1A1A
      1A33000000000000000000000000000000000000000000000000000000005858
      58AA848484FF2C2C2C55000000000000000000000000000000003E3E3E778484
      84FF585858AA0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000025252548848484FF848484FF848484FF848484FF5F5F
      5FB7000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000005858
      58AA848484FF2C2C2C55000000000000000000000000000000003E3E3E778484
      84FF585858AA0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000005858
      58AA848484FF2C2C2C55000000000000000000000000000000003E3E3E778484
      84FF585858AA000000000000000000000000424D3E000000000000003E000000
      2800000040000000000100000100010000000000000800000000000000000000
      000000000000000000000000FFFFFF00FE00000000000000C2FE000000000000
      C210000000000000C210000000000000C200000000000000C210000000000000
      C292000000000000C282000000000000C286000000000000C2FE000000000000
      C200000000000000C3FF000000000000DFFB000000000000D00B000000000000
      F18F000000000000FC3F000000000000FFFF9FF9F800F253FFFF0FF0C0008001
      FDFF07E0C0008001F8FF83C1C0008000F07FC183C0008000E03FE007C8008000
      C01FF00FC8008000820FF81FC8008000C707F81FC8008000EF83F00FC8008000
      FFC1E007CB828FF1FFE0C183C0038811FFF183C1DFFB8851FFFB07E0D00B8851
      FFFF0FF0F18F8811FFFF9FF9FC3FFFFFFFFFF00FFFFFFFFF0001F807C0038001
      7FFD8C27C00380017FFD8E27C00380007FFD8E01C00380007FFDC000C0038000
      7FFDC000C00380007FFDC600C00380007FFDE230C00380007FFDE238C0038000
      7FFDF07CC0038FF14005F07EC00388114005F07FC00388514005F8FFC0078851
      7FFDFFFFC00F88110001FFFFFFFFFFFFFFFFFFFFFFFFFFFFF00F000000010001
      F00F00007FFD7FFD0000000040057FFD0000000040057FFD0006000040057FFD
      000000007FFD7FFD1FF800007FFD4005100800007FFD4005100800007FFD4005
      F00F00007FFD7FFDF00F00007FFD7FFDF00F00007FFD7FFDF00F00007FFD7FFD
      F00F00007FFD7FFDFFFF0000000100010000FFFFFFFFFFFF0000FFFFFFFF0000
      00000000DFFF0000000000008FFF00000000FFFF87FF000000008C018FFF0000
      00008C018FFF0000000080888F0300000000C8818F8300000000C08187830000
      0000C181800300000000E181C00300000000E181E01B00000000FFFFFFFF0000
      0000FFFFFFFF00000000FFFFFFFF0000C183FFFFFFFF0000C1838001FFFF0000
      C993800103810000C1839FF903810000C0039FF903810000F81F9FF903810000
      F81F9FF900010000FC3F9FF900010000FC3F800101010000F81F800180030000
      F81F8FF181030000F99F8811C1070000F18F8851C1070000F3CF8851C1070000
      F3CF8811E38F0000E7E7FFFFE38F00000000FFFFFE01FFFF0000FFFFFE01FFFF
      0000FFFFF00180030000FFFFF601BEFB0000C003F601BEFB0000FFFFF601BEFB
      0180C003F601BEFB03C0FFFFF601BEFB03C0C003F001800303C0FFFFF601BEFB
      03C0C0038001BEFB0380FFFF8003BEFB8000C003807FBEFBC001FFFF807FBEFB
      E003FFFF807F8003F00FFFFF807FFFFF0000FC00FFFFFC000000FC000000FC00
      0000FC000000FC000000FC000000FC0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000300000003000000030000000300000003000000030000000300000003
      00000003000000030000000300000003FFFFFFFFFFFFFFFFFFFFE001FFFF0000
      FFFBE001E3E36DB6FFF18001E3E36DB6FFE11001E3C30000FFF13801F0076DB6
      FFF17C01F0076DB6C0F13E01F1870000C1F11401F88F6DB6C1E18001F88F6DB6
      C0018001FC1F0000C0038001FC1F6DB6D8078001FC1F6DB6FFFFE003FE3F0000
      FFFFE007FFFF0000FFFFFFFFFFFF0000FFFFFFFFFFFFFF0F8001FFFFC003C007
      80018001C003C0039FF98001C003C0019FF98001C003C0009FF98001C003C000
      9FF98001C003C0009FFF8001C003C00080808001C003C00380808001C003C003
      8F808001C003C00388808001C003C00388808001C003C00388808001C007C007
      88808001C00FC00FFF80FFFFFFFFFFFFFFE0FFFFFFFFFFFFFFE3FFFFFFFFFFFF
      8F01C003C0030381C719FFFFFFFF0381C220C003C0030381E021FFFFFFFF0381
      E073E603C0670001F07FC7FFFFE30001F0FFC203C0430101F07FC7FFFFE38003
      E23FE603C0678103C23FFFFFFFFFC107C71FC003C003C107870FFFFFFFFFC107
      FFFFC003C003E38FFFFFFFFFFFFFE38FFFFF800FFFE0FFFFCFFF800FFFE3FFFF
      EFFF800F8F018F0FEC038001C719C71FCFFF8001C220C23FFFFF8001E021E03F
      CFFF8001E073E07FDFFF8001F07FF07FEC038001F0FFF0FFCFFF8001F07FF060
      FFFF8001E23FE223EFFF8001C23FC231EFFF8001C71FC719CC03F001870F8700
      CFFFF003FFFFFFE1FFFFF007FFFFFFF3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      AAABAAABAAAB8FFFFFFBFFFFBFFF8C03BEFBBEFBBEFB8FFFFFFBFFFFBFFFFFFF
      BEFBBEFBBEFBFFFFFFFBFFFFBFFF8FFFAAABAAABAAAB8C03FFFBFFFFBFFF8FFF
      BEFBBEFBBEFBFFFFFFFBFFFFBFFFFFFFBEFBBEFBBEFB8FFFFFFBFFFFBFFF8C03
      AAAB8003AAAB8FFFFFFFFFFFFFFFFFFFFFFFFFFF83FFFFFFFFFFFFFF01FFFFFF
      FFFF800130FF8003FFFF800038FFFFFFC00380001FFFBEFBFFFF80000C1FFFFF
      F8038380800FBEFBFFFF803FC087FFFFC0038001E003AAABFFFF8001F021FFFF
      F803800FF870BEFBFFFF8001FE38FFFFC0038080FE1CBEFBFFFFFFC0FF0CFFFF
      FFFFFFE0FF80AAABFFFFFFF9FFC1FFFFFE00FE00FFFFFFFFC200C200FFFFFFFF
      C200C200FFFFFFFFC200C200FFFFFFFFC200C200C003C003C200C200FFFFFFFF
      C200C200F01FC01FC200C200FFFFFFFFC200C200C003C003C200C200FFFFFFFF
      C200C200F01FC01FC3FFC3FFFFFFFFFFDFFBDFFBC003C003D00BD00BFFFFFFFF
      F18FF18FFFFFFFFFFC3FFC3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC003
      F00FF03FF01FFFFFF007F87FF00FFFFFF187F87FF38FF81FF1C7FC7FFF8FF00F
      F187FC7FFF0FE187F007FC3FE007E3C7F00FFC3FF83FE3C7F187FC3FF0FFE3C7
      F187FE3FF1FFE3C7F187FE3FF1FFE3C7F007FE1FF00FE3C7F00FFE1FF80FE3C7
      FFFFFC0FFFFFE3C7FFFFFFFFFFFFE3C700000000000000000000000000000000
      000000000000}
  end
  object mnuHeader: TPopupMenu
    Left = 652
    Top = 104
    object NormalItem: TMenuItem
      Action = HtActionSetHeader1
      Caption = 'Normal'
    end
    object Header1Item: TMenuItem
      Tag = 1
      Action = HtActionSetHeader1
      Caption = 'Header 1'
    end
    object Header2Item: TMenuItem
      Tag = 2
      Action = HtActionSetHeader1
      Caption = 'Header 2'
    end
    object Header3Item: TMenuItem
      Tag = 3
      Action = HtActionSetHeader1
      Caption = 'Header 3'
    end
    object Header4Item: TMenuItem
      Tag = 4
      Action = HtActionSetHeader1
      Caption = 'Header 4'
    end
    object Header5Item: TMenuItem
      Tag = 5
      Action = HtActionSetHeader1
      Caption = 'Header 5'
    end
  end
  object ImageMenu: TPopupMenu
    OnPopup = ImageMenuPopup
    Left = 744
    Top = 108
    object AlignImageLeft: TMenuItem
      Caption = 'Align left'
      GroupIndex = 1
      RadioItem = True
      OnClick = AlignImageLeftClick
    end
    object AlignImageRight: TMenuItem
      Caption = 'Align right'
      GroupIndex = 1
      RadioItem = True
      OnClick = AlignImageRightClick
    end
    object AlignImageInline: TMenuItem
      Caption = 'Inline'
      GroupIndex = 1
      RadioItem = True
      OnClick = AlignImageInlineClick
    end
    object N1: TMenuItem
      Caption = '-'
      GroupIndex = 1
    end
    object ImageDeleteItem: TMenuItem
      Caption = 'Delete'
      GroupIndex = 1
      OnClick = ImageDeleteItemClick
    end
    object TemplateItem: TMenuItem
      Caption = 'Template'
      GroupIndex = 1
    end
  end
  object TagMenu: TPopupMenu
    Left = 820
    Top = 104
    object dl1: TMenuItem
      Caption = 'DL'
      Hint = '<dl><dt>&nbsp;</dt></dl>'
      OnClick = dl1Click
    end
    object BLOCKQUOTECITE1: TMenuItem
      Caption = 'BLOCKQUOTE:CITE'
      Hint = '<blockquote type=cite>&nbsp;</blockquote>'
      OnClick = dl1Click
    end
    object HR1: TMenuItem
      Caption = 'HR'
      Hint = '<hr>&nbsp;'
      OnClick = dl1Click
    end
    object PRE1: TMenuItem
      Caption = 'PRE'
      Hint = '<pre> </pre>'
      OnClick = dl1Click
    end
    object Pagebreak1: TMenuItem
      Caption = 'Prelom strani'
      Hint = '<div style="page-break-before: always"></div>'
      object Portrait1: TMenuItem
        Caption = 'Portrait'
        Hint = 
          '<div style="page-break-before: always" orientation="portrait"></' +
          'div>'
        OnClick = dl1Click
      end
      object Landscape1: TMenuItem
        Caption = 'Landscape'
        Hint = 
          '<div style="page-break-before: always" orientation="landscape"><' +
          '/div>'
        OnClick = dl1Click
      end
      object Default1: TMenuItem
        Caption = 'Privzeto'
        Hint = '<div style="page-break-before: always"></div>'
        OnClick = dl1Click
      end
    end
  end
  object SyntaxMenu: TPopupMenu
    Left = 900
    Top = 104
    object Markdown1: TMenuItem
      Caption = 'Markdown syntax highlight'
      Hint = 'Markdown syntax highlight'
    end
    object Pascal1: TMenuItem
      Caption = 'Pascal syntax highlight'
      Hint = 'Pascal syntax highlight'
    end
    object HTML1: TMenuItem
      Caption = 'HTML syntax highlight'
      Hint = 'HTML syntax highlight'
    end
  end
  object ActionList1: TActionList
    Images = ImageList1
    Left = 988
    Top = 104
    object HtActionNew1: THtActionNew
      Category = 'HtmlEdit'
      Caption = 'New'
      Hint = 'New'
      ImageIndex = 26
    end
    object HtFileOpen1: THtFileOpen
      Category = 'HtmlEdit'
      Caption = 'HtFileOpen1'
      Dialog.DefaultExt = '.htm'
      Dialog.Filter = 
        'All Supported|*.htm;*.html;*.rtf;*.docx|RTF|*.rtf|MS Word .docx|' +
        '*.docx|All|*.*'
      ImageIndex = 9
      ShortCut = 16463
      OnAccept = HtFileOpen1Accept
    end
    object HtFileSave1: THtFileSave
      Category = 'HtmlEdit'
      Caption = '&Save'
      Hint = '&Save'
      ImageIndex = 41
      ShortCut = 16467
    end
    object HtFileSaveAs1: THtFileSaveAs
      Category = 'HtmlEdit'
      Caption = 'Shrani kot'
      Dialog.DefaultExt = '.htm'
      Dialog.Filter = 'HTML|*.htm;*.html|*.*|All'
      Dialog.Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
      Hint = 'Shrani kot'
      ImageIndex = 24
    end
    object HtActionFontBold1: THtActionFontBold
      Category = 'HtmlEdit'
      Caption = '&Bold'
      Hint = 'Bold'
      ImageIndex = 0
    end
    object HtActionFontItalic1: THtActionFontItalic
      Category = 'HtmlEdit'
      Caption = '&Italic'
      Hint = 'Italic'
      ImageIndex = 1
      ShortCut = 16457
    end
    object HtActionFontUnderline1: THtActionFontUnderline
      Category = 'HtmlEdit'
      Caption = '&Underline'
      Hint = 'Underline'
      ImageIndex = 3
      ShortCut = 16469
      Editor = editorHTML
    end
    object HtActionFontStrikeout1: THtActionFontStrikeout
      Category = 'HtmlEdit'
      Caption = '&Strikeout'
      Hint = 'Strikeout'
      ImageIndex = 2
      Editor = editorHTML
    end
    object HtActionSubscript1: THtActionSubscript
      Category = 'HtmlEdit'
      Caption = '&Subscript'
      Hint = 'Subscript'
      ImageIndex = 20
    end
    object HtActionSuperscript1: THtActionSuperscript
      Category = 'HtmlEdit'
      Caption = '&Superscript'
      Hint = 'Superscript'
      ImageIndex = 19
    end
    object HtActionAlignLeft1: THtActionAlignLeft
      Category = 'HtmlEdit'
      Caption = 'Left alignment'
      Hint = 'Left alignment'
      ImageIndex = 7
      ShortCut = 16460
    end
    object HtActionAlignRight1: THtActionAlignRight
      Category = 'HtmlEdit'
      Caption = 'Right alignment'
      Hint = 'Right alignment'
      ImageIndex = 8
      ShortCut = 16466
    end
    object HtActionAlignCenter1: THtActionAlignCenter
      Category = 'HtmlEdit'
      Caption = 'Center alignment'
      Hint = 'Center alignment'
      ImageIndex = 6
      ShortCut = 16453
    end
    object HtActionUnorderedList1: THtActionUnorderedList
      Category = 'HtmlEdit'
      Caption = 'Unordered list'
      Hint = 'Unordered list'
      ImageIndex = 16
    end
    object HtActionOrderedList1: THtActionOrderedList
      Category = 'HtmlEdit'
      Caption = 'Ordered list'
      Hint = 'Ordered list'
      ImageIndex = 15
    end
    object HtActionIncreaseIndent1: THtActionIncreaseIndent
      Category = 'HtmlEdit'
      Caption = 'Increase Indent'
      Hint = 'Increase Indent'
      ImageIndex = 22
      ShortCut = 16461
    end
    object HtActionDecreaseIndent1: THtActionDecreaseIndent
      Category = 'HtmlEdit'
      Caption = 'Decrease Indent'
      Hint = 'Decrease Indent'
      ImageIndex = 21
    end
    object HtActionCopy1: THtActionCopy
      Category = 'HtmlEdit'
      Caption = '&Copy'
      Hint = '&Copy'
      ImageIndex = 17
    end
    object HtActionPaste1: THtActionPaste
      Category = 'HtmlEdit'
      Caption = '&Paste'
      Hint = '&Paste'
      ImageIndex = 5
      OnExecute = HtActionPaste1Execute
    end
    object HtActionPasteImage1: THtActionPasteImage
      Category = 'HtmlEdit'
      Caption = 'Paste Image'
      Hint = 'Paste Image'
      ImageIndex = 25
    end
    object HtActionAddUrl1: THtActionAddUrl
      Category = 'HtmlEdit'
      Caption = 'Add URL'
      Hint = 'Add URL'
      ImageIndex = 10
      ShortCut = 16459
    end
    object HtActionSetHeader1: THtActionSetHeader
      Category = 'HtmlEdit'
      Caption = 'Header'
      Hint = 'Header'
      Editor = editorHTML
    end
    object HtActionUndo1: THtActionUndo
      Category = 'HtmlEdit'
      Caption = 'Undo'
      Hint = 'Undo'
      ImageIndex = 28
    end
    object HtTableAddRow1: THtTableAddRow
      Category = 'HtmlEdit.Table'
      Caption = 'Insert row'
      Hint = 'Insert row'
      ImageIndex = 32
    end
    object HtTableDeleteRow1: THtTableDeleteRow
      Category = 'HtmlEdit.Table'
      Caption = 'Delete row'
      Hint = 'Delete row'
      ImageIndex = 33
    end
    object HtTableInsertCol1: THtTableInsertCol
      Category = 'HtmlEdit.Table'
      Caption = 'Insert column'
      Hint = 'Insert column'
      ImageIndex = 34
    end
    object HtTableDeleteCol1: THtTableDeleteCol
      Category = 'HtmlEdit.Table'
      Caption = 'Delete column'
      Hint = 'Delete column'
      ImageIndex = 35
    end
    object HtActionAddChar1: THtActionAddChar
      Category = 'HtmlEdit'
      Caption = 'Add Char'
      Hint = 'Add Char'
      ImageIndex = 36
    end
    object HtActionCut1: THtActionCut
      Category = 'HtmlEdit'
      Caption = '&Cut'
      Hint = '&Cut'
      ImageIndex = 40
      ShortCut = 16472
    end
    object HtActionAlignFull1: THtActionAlignFull
      Category = 'HtmlEdit'
      Caption = 'HtActionAlignFull1'
    end
    object HtTableIncColspan1: THtTableIncColspan
      Category = 'HtmlEdit.Table'
      Caption = 'Increment Colspan'
      Hint = 'Increment colspan'
      ImageIndex = 43
    end
    object HtTableDecColspan1: THtTableDecColspan
      Category = 'HtmlEdit.Table'
      Caption = 'Decrement Colspan'
      Hint = 'Decrement colspan'
      ImageIndex = 44
    end
    object HtActionRedo1: THtActionRedo
      Category = 'HtmlEdit'
      Caption = 'HtActionRedo1'
      ImageIndex = 46
    end
    object HtActionVerticalAlignTop: THtActionVerticalAlignTop
      Category = 'HtmlEdit'
      Hint = 'Poravnaj na vrh'
      ImageIndex = 52
    end
    object HtActionVerticalAlignBottom: THtActionVerticalAlignBottom
      Category = 'HtmlEdit'
      Hint = 'Poravnaj na dno'
      ImageIndex = 50
    end
    object HtActionVerticalAlignMiddle: THtActionVerticalAlignMiddle
      Category = 'HtmlEdit'
      Caption = 'btActionVerticalAlignMiddle'
      Hint = 'Poravnaj na sredino'
      ImageIndex = 51
    end
    object htActionPrilepiNeoblikovano: TAction
      Category = 'HtmlEdit'
      Caption = 'Prilepi ko neoblikovano besedilo'
      ImageIndex = 60
      OnExecute = htActionPrilepiNeoblikovanoExecute
    end
  end
  object cxImageList1: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 18416204
    ImageInfo = <
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000565656DD636363FF636363FF636363FF636363FF6363
          63FF494949BB2121215500000000000000000000000000000000000000000000
          00000000000000000000565656DD636363FF636363FF636363FF636363FF6363
          63FF636363FF636363FF28282866000000000000000000000000000000000000
          00000000000000000000565656DD636363FF494949BB00000000000000002121
          2155636363FF636363FF565656DD000000000000000000000000000000000000
          00000000000000000000565656DD636363FF494949BB00000000000000000000
          0000494949BB636363FF636363FF000000000000000000000000000000000000
          00000000000000000000565656DD636363FF494949BB00000000000000001A1A
          1A44636363FF636363FF4E4E4ECC000000000000000000000000000000000000
          00000000000000000000565656DD636363FF636363FF636363FF636363FF6363
          63FF636363FF565656DD14141433000000000000000000000000000000000000
          00000000000000000000565656DD636363FF636363FF636363FF636363FF6363
          63FF494949BB0D0D0D2200000000000000000000000000000000000000000000
          00000000000000000000565656DD636363FF494949BB00000000000000004242
          42AA636363FF5B5B5BEE0D0D0D22000000000000000000000000000000000000
          00000000000000000000565656DD636363FF494949BB00000000000000001A1A
          1A44636363FF636363FF2E2E2E77000000000000000000000000000000000000
          00000000000000000000565656DD636363FF494949BB00000000000000003B3B
          3B99636363FF636363FF35353588000000000000000000000000000000000000
          00000000000000000000565656DD636363FF636363FF636363FF636363FF6363
          63FF636363FF636363FF14141433000000000000000000000000000000000000
          00000000000000000000565656DD636363FF636363FF636363FF636363FF6363
          63FF424242AA1A1A1A4400000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000006A6A6ACF848484FF848484FF848484FF848484FF1919
          1930000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000022222241848484FF848484FF1C1C1C360000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000606060C838383FD848484FF3838386D0000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000006E6E6ED4848484FF545454A30000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000005252529E848484FF707070D80000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000035353567848484FF828282FE0808
          0810000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000001A1A1A33848484FF848484FF2424
          2445000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000020202047E7E7EF6848484FF4040
          407B000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000666666C5848484FF5C5C
          5CB1000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000004B4B4B90848484FF7878
          78E7000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000002E2E2E59848484FF8484
          84FF1010101E0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000013131324848484FF8484
          84FF2B2B2B540000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000025252548848484FF848484FF8484
          84FF848484FF5F5F5FB700000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000003E3E3E77616161BB848484FF848484FF848484FF6161
          61BB2C2C2C550000000000000000000000000000000000000000000000000000
          000000000000000000007A7A7AEE848484FF848484FF848484FF848484FF8484
          84FF848484FF2C2C2C5500000000000000000000000000000000000000000000
          00000000000000000000585858AA353535660000000000000000000000006161
          61BB848484FF616161BB00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000003535
          3566848484FF6A6A6ACC00000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000000000002C2C2C557272
          72DD848484FF4646468800000000000000000000000000000000000000000000
          000000000000848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF000000000000000000000000000000000000
          0000000000000000000000000000616161BB848484FF848484FF6A6A6ACC3535
          3566000000000000000000000000000000000000000000000000000000000000
          0000000000000000000046464688848484FF727272DD35353566000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000727272DD848484FF3535356600000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000727272DD848484FF616161BB00000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000002C2C2C55848484FF848484FF848484FF848484FF8484
          84FF848484FF2C2C2C5500000000000000000000000000000000000000000000
          00000000000000000000000000001A1A1A33585858AA848484FF848484FF8484
          84FF848484FF1A1A1A3300000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000046464688848484FF848484FF848484FF7272
          72DD3E3E3E770000000000000000000000000000000000000000000000000000
          000000000000000000006A6A6ACC848484FF848484FF848484FF848484FF8484
          84FF848484FF585858AA00000000000000000000000000000000000000000000
          00000000000035353566848484FF848484FF3E3E3E7700000000000000003E3E
          3E77848484FF848484FF23232344000000000000000000000000000000000000
          0000000000004F4F4F99848484FF4F4F4F990000000000000000000000000000
          0000585858AA848484FF3E3E3E77000000000000000000000000000000000000
          000000000000585858AA848484FF353535660000000000000000000000000000
          00003E3E3E77848484FF585858AA000000000000000000000000000000000000
          000000000000585858AA848484FF2C2C2C550000000000000000000000000000
          00003E3E3E77848484FF585858AA000000000000000000000000000000000000
          000000000000585858AA848484FF2C2C2C550000000000000000000000000000
          00003E3E3E77848484FF585858AA000000000000000000000000000000000000
          000000000000585858AA848484FF2C2C2C550000000000000000000000000000
          00003E3E3E77848484FF585858AA000000000000000000000000000000000000
          000000000000585858AA848484FF2C2C2C550000000000000000000000000000
          00003E3E3E77848484FF585858AA000000000000000000000000000000000000
          000000000000585858AA848484FF2C2C2C550000000000000000000000000000
          00003E3E3E77848484FF585858AA000000000000000000000000000000000000
          000000000000585858AA848484FF2C2C2C550000000000000000000000000000
          00003E3E3E77848484FF585858AA000000000000000000000000000000000000
          000000000000585858AA848484FF2C2C2C550000000000000000000000000000
          00003E3E3E77848484FF585858AA000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF000000000000
          00004FB5EAFF4FB5EAFF4FB5EAFF4FB5EAFF00000000848484FFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FFFFFFFFFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FFFFFFFFFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FFFFFFFFFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00004FB5EAFF0000000000000000000000000000000000000000000000000000
          00000000000000000000000000004FB5EAFF0000000000000000000000000000
          00004FB5EAFF00000000848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF000000004FB5EAFF0000000000000000000000000000
          00000000000000000000848484FF848484FF848484FF00000000000000008484
          84FF848484FF848484FF00000000000000000000000000000000000000000000
          000000000000000000000000000000000000848484FF848484FF848484FF8484
          84FF000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF000000000000
          00004FB5EAFF4FB5EAFF4FB5EAFF4FB5EAFF00000000848484FFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FFFFFFFFFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FFFFFFFFFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FFFFFFFFFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF00000000848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00004FB5EAFF0000000000000000000000000000000000000000000000000000
          00000000000000000000000000004FB5EAFF0000000000000000000000000000
          00004FB5EAFF00000000848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF000000004FB5EAFF0000000000000000000000000000
          00000000000000000000848484FF848484FF848484FF00000000000000008484
          84FF848484FF848484FF00000000000000000000000000000000000000000000
          000000000000000000000000000000000000848484FF848484FF848484FF8484
          84FF000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000002828
          284D223B484D72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4
          EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF223B484D00000000000000008484
          84FF2828284D223B484D72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4
          EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF223B484D000000008484
          84FF848484FF2828284D223B484D72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4
          EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF000000008484
          84FF848484FF848484FF2828284D223B484D72C4EEFF72C4EEFF72C4EEFF72C4
          EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF000000008484
          84FF848484FF848484FF848484FF2828284D000000000000000000000000223B
          484D72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF000000008484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF2828
          284D000000000000000000000000000000000000000000000000000000008484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF646464C26464
          64C2646464C2848484FF848484FF848484FF848484FF00000000000000008484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF2D2D2D574E41
          357F2D2D2D57848484FF848484FF848484FF848484FF00000000000000008484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF1010101F7E5B
          37B31010101F2121214000000000000000000000000000000000000000008484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF05050509A271
          44E08A613ABF3F2D1B58130E081BB8824DFF251A0F3300000000000000002828
          284D848484FF848484FF848484FF848484FF848484FF2828284D000000006E4D
          2E99B8824DFF9D7041DB9D7041DBB8824DFFB8824DFF251A0F33000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000092683ECCB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000005F4328838B623AC0B8824DFFB8824DFF251A0F33000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000B8824DFF251A0F3300000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000004D37
          206DA17242E1B37F4BFB8D633AC6271B10370000000000000000000000000000
          00000000000000000000000000000000000000000000000000004D37206DB67F
          4BFC64462A8C422F1C5D855E37BCB07D4AF52E21134200000000000000000000
          0000000000000000000000000000000000000000000000000000A17242E16446
          2A8C000000000000000003020104795532A9B07D4AF52E201341000000000000
          0000000000000000000000000000000000000000000000000000B37F4BFB422F
          1C5D00000000000000000000000003020104765431A6795533AA000000000000
          00000000000000000000000000000000000000000000000000008D633AC6855E
          37BC030201040000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000271B1037B07D
          4AF5795532A90302010400000000000000001D140C29745231A392683CCD7654
          31A620170E2E0000000000000000000000000000000000000000000000002E21
          1342B07D4AF5795532A90302010401010002AC7947EF95693ECF6346298B9266
          3DCCAF7B4AF42E20134100000000000000000000000000000000000000000000
          00002E211342B07D4AF5795532A903020104261B103704030206000000000302
          0104795532A9B07D4AF52E201341000000000000000000000000000000000000
          0000000000002E211342B07D4AF5795633AA0906040D03020104503922713F2C
          1A5903020104795532A9B07D4AF52E2013410000000000000000000000000000
          000000000000000000002E201341AB7748EEB07E4BF7AE7948F2B37E4BFA432F
          1C5E0000000003020104795532A9B07D4AF52E20134100000000000000000000
          00000000000000000000000000000D090513422F1C5E49341F6718110A220000
          0000000000000000000003020104795532A9B07D4AF5271B1037000000000000
          00000000000000000000000000000000000000000000010000013827174F0302
          010400000000000000000000000003020104855E37BC8D633AC6000000000000
          000000000000000000000000000000000000000000000D090614B07D4AF57855
          31A803020104000000000000000000000000432F1C5EB37F4BFB000000000000
          00000000000000000000000000000000000000000000000000002E211342B07D
          4AF5785531A803020104000000000000000064462A8CA17242E1000000000000
          0000000000000000000000000000000000000000000000000000000000002E21
          1342B07D4AF5855F38BB422F1C5D64462A8CB67F4BFC4D37206D000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000271B10378D633AC6B37F4BFBA17242E14E37216E00000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000D378
          34FFD17632FFD27430FFD1732FFFD0722EFFCE702CFFCE6F2BFFCD6D2AFFCC6C
          29FFCB6B28FFCB6A27FFCA6924FFC96A25FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000C6A4
          86FF0000000000000000000000000000000000000000BD9879FF000000000000
          0000000000000000000000000000B58F6DFF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000C9A9
          8BFF0000000000000000000000000000000000000000C09D7EFF000000000000
          0000000000000000000000000000B89272FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000CCAB
          8FFF00000000C9A88BFF00000000C6A486FF00000000C3A082FF00000000C09C
          7EFF00000000BD9879FF00000000BA9675FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000CEAF
          93FF0000000000000000000000000000000000000000C6A386FF000000000000
          0000000000000000000000000000BD9879FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000D0B1
          95FF0000000000000000000000000000000000000000C9A88BFF000000000000
          0000000000000000000000000000C09C7DFF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000D1B2
          97FF00000000CFB095FF00000000CEAE92FF00000000CCAC8FFF00000000C8A7
          8AFF00000000C6A386FF00000000C3A182FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000C3A1
          82FF00000000C09C7EFF00000000BD9879FF00000000BB9575FF00000000B892
          71FF00000000B58E6DFF00000000C96A25FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000CA6B27FF000000000000000000000000C6A4
          86FF0000000000000000000000000000000000000000BD9879FF000000000000
          0000000000000000000000000000CA6B27FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000CB6C28FF000000000000000000000000C9A9
          8BFF0000000000000000000000000000000000000000C09D7EFF000000000000
          0000000000000000000000000000CB6E29FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000CC6F2AFF000000000000000000000000CCAB
          8FFF00000000C9A88BFF00000000C6A486FF00000000C3A082FF00000000C09C
          7EFF00000000BD9879FF00000000CD6F2BFF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000CE702CFF000000000000000000000000CEAF
          93FF0000000000000000000000000000000000000000C6A386FF000000000000
          0000000000000000000000000000CE712DFF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000CE732EFF000000000000000000000000D0B1
          95FF0000000000000000000000000000000000000000C9A88BFF000000000000
          0000000000000000000000000000CF742FFF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000CF7430FF000000000000000000000000D1B2
          97FF00000000CFB095FF00000000CEAE92FF00000000CCAC8FFF00000000C8A7
          8AFF00000000C6A386FF00000000D07531FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000C3A1
          82FF00000000C09C7EFF00000000BD9879FF00000000BB9575FF00000000B892
          71FF00000000B58E6DFF00000000B48D6CFF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000C6A4
          86FF0000000000000000000000000000000000000000BD9879FF000000000000
          0000000000000000000000000000B58F6DFF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000C9A9
          8BFF0000000000000000000000000000000000000000C09D7EFF000000000000
          0000000000000000000000000000B89272FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000CCAB
          8FFF00000000C9A88BFF00000000C6A486FF00000000C3A082FF00000000C09C
          7EFF00000000BD9879FF00000000BA9675FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000CEAF
          93FF0000000000000000000000000000000000000000C6A386FF000000000000
          0000000000000000000000000000BD9879FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000D0B1
          95FF0000000000000000000000000000000000000000C9A88BFF000000000000
          0000000000000000000000000000C09C7DFF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000D378
          34FFD17632FFD27430FFD1732FFFD0722EFFCE702CFFCE6F2BFFCD6D2AFFCC6C
          29FFCB6B28FFCB6A27FFCA6924FFC96A25FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000C96A
          25FF00000000C09C7EFF00000000BD9879FF00000000BB9575FF00000000B892
          71FF00000000B58E6DFF00000000B48D6CFF000000000000000000000000CA6B
          27FF000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000CA6B
          27FF0000000000000000000000000000000000000000BD9879FF000000000000
          0000000000000000000000000000B58F6DFF000000000000000000000000CB6C
          28FF000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000CB6E
          29FF0000000000000000000000000000000000000000C09D7EFF000000000000
          0000000000000000000000000000B89272FF000000000000000000000000CC6F
          2AFF000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000CD6F
          2BFF00000000C9A88BFF00000000C6A486FF00000000C3A082FF00000000C09C
          7EFF00000000BD9879FF00000000BA9675FF000000000000000000000000CE70
          2CFF000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000CE71
          2DFF0000000000000000000000000000000000000000C6A386FF000000000000
          0000000000000000000000000000BD9879FF000000000000000000000000CE73
          2EFF000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000CF74
          2FFF0000000000000000000000000000000000000000C9A88BFF000000000000
          0000000000000000000000000000C09C7DFF000000000000000000000000CF74
          30FF000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000D075
          31FF00000000CFB095FF00000000CEAE92FF00000000CCAC8FFF00000000C8A7
          8AFF00000000C6A386FF00000000C3A182FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000005139
          2270A27144E05139227000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000A271
          44E0B8824DFFA27144E00000000000000000848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000005139
          2270A27144E05139227000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000005139
          2270A27144E05139227000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000A271
          44E0B8824DFFA27144E00000000000000000848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000005139
          2270A27144E05139227000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000005139
          2270A27144E05139227000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000A271
          44E0B8824DFFA27144E00000000000000000848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000005139
          2270A27144E05139227000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000B8824DFF92683ECC00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000B8824DFF00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000B8824DFF0000000000000000848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000B8824DFF92683ECC00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000092683ECCB8824DFF00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000B8824DFF0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000B8824DFF0000000000000000848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000B8824DFF92683ECC00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000B8824DFF00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000B8824DFF00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000B8824DFFB8824DFF0000000000000000848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000251A0F33B8824DFF00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000008484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF848484FF848484FF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF8484
          84FF848484FF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FFFFFF
          FFFF9D9D9DFFE6E6E6FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF9D9D
          9DFFE6E6E6FFFFFFFFFFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FFE6E6
          E6FFFFFFFFFF848484FF848484FF848484FF848484FF00000000000000000000
          00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFF9F9F9FA7A7A7ADD1A1A1A3300000000000000000000
          00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF7A7A7ADD1A1A1A330000000000000000000000000000
          00000000000000000000848484FF848484FF848484FF848484FF848484FF8484
          84FF828282FE848484FF1A1A1A33000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000062452988AC7848EE9F7143DD9F7143DD0C090511000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000019110A229F7143DD563D24770000000000000000000000004F4F
          4F99848484FF6A6A6ACC000000000000000000000000000000002C2C2C558484
          84FF7A7A7AEE1212122219110A2292683ECC3123154400000000000000000000
          0000727272DD848484FF3E3E3E77000000000000000000000000727272DD8484
          84FF3E3E3E7700000000000000003D2B1A5592683ECC00000000000000000000
          00002C2C2C55848484FF727272DD09090911000000003E3E3E77848484FF6A6A
          6ACC0000000019110A220C090511251A0F33B8824DFF19110A22000000000000
          000000000000585858AA848484FF4646468809090911727272DD848484FF2323
          234400000000251A0F339F7143DDAC7848EE6E4D2E9900000000000000000000
          00000000000009090911727272DD848484FF585858AA848484FF4F4F4F990000
          000000000000000000000C09051119110A220000000000000000000000000000
          0000000000000000000035353566848484FF848484FF727272DD090909110000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000002C2C2C55848484FF848484FF727272DD000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000727272DD848484FF585858AA848484FF464646880000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000003E3E3E77848484FF6A6A6ACC00000000727272DD848484FF1A1A
          1A33000000000000000000000000000000000000000000000000000000000000
          0000121212227A7A7AEE848484FF232323440000000035353566848484FF6A6A
          6ACC000000000000000000000000000000000000000000000000000000000000
          0000585858AA848484FF585858AA0000000000000000000000006A6A6ACC8484
          84FF3E3E3E770000000000000000000000000000000000000000000000002C2C
          2C55848484FF848484FF1A1A1A330000000000000000000000002C2C2C558484
          84FF7A7A7AEE0909091100000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000004F4F
          4F99848484FF6A6A6ACC000000000000000000000000000000002C2C2C558484
          84FF7A7A7AEE1212122200000000000000000000000000000000000000000000
          0000727272DD848484FF3E3E3E77000000000000000000000000727272DD8484
          84FF3E3E3E770000000000000000000000000000000000000000000000000000
          00002C2C2C55848484FF727272DD09090911000000003E3E3E77848484FF6A6A
          6ACC000000000000000000000000000000000000000000000000000000000000
          000000000000585858AA848484FF4646468809090911727272DD848484FF2323
          2344000000000000000000000000000000000000000000000000000000000000
          00000000000009090911727272DD848484FF585858AA848484FF4F4F4F990000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000035353566848484FF848484FF727272DD090909110000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000002C2C2C55848484FF848484FF727272DD000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000727272DD848484FF585858AA848484FF464646880000
          00000000000062452988AC7848EE9F7143DD9F7143DD0C090511000000000000
          0000000000003E3E3E77848484FF6A6A6ACC00000000727272DD848484FF1A1A
          1A330000000019110A229F7143DD563D24770000000000000000000000000000
          0000121212227A7A7AEE848484FF232323440000000035353566848484FF6A6A
          6ACC000000000000000019110A2292683ECC3123154400000000000000000000
          0000585858AA848484FF585858AA0000000000000000000000006A6A6ACC8484
          84FF3E3E3E7700000000000000003D2B1A5592683ECC00000000000000002C2C
          2C55848484FF848484FF1A1A1A330000000000000000000000002C2C2C558484
          84FF7A7A7AEE201912310C090511251A0F33B8824DFF19110A22000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000251A0F339F7143DDAC7848EE6E4D2E9900000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000C09051119110A220000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000062452988AC7848EE9F7143DD9F7143DD0C090511000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000019110A229F7143DD563D24770000000000000000000000004F4F
          4F99848484FF6A6A6ACC000000000000000000000000000000002C2C2C558484
          84FF7A7A7AEE1212122219110A2292683ECC3123154400000000000000000000
          0000727272DD848484FF3E3E3E77000000000000000000000000727272DD8484
          84FF3E3E3E7700000000000000003D2B1A5592683ECC00000000000000000000
          00002C2C2C55848484FF727272DD09090911000000003E3E3E77848484FF6A6A
          6ACC0000000019110A220C090511251A0F33B8824DFF19110A22000000000000
          000000000000585858AA848484FF4646468809090911727272DD848484FF2323
          234400000000251A0F339F7143DDAC7848EE6E4D2E9900000000000000000000
          00000000000009090911727272DD848484FF585858AA848484FF4F4F4F990000
          000000000000000000000C09051119110A220000000000000000000000000000
          0000000000000000000035353566848484FF848484FF727272DD090909110000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000002C2C2C55848484FF848484FF727272DD000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000727272DD848484FF585858AA848484FF464646880000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000003E3E3E77848484FF6A6A6ACC00000000727272DD848484FF1A1A
          1A33000000000000000000000000000000000000000000000000000000000000
          0000121212227A7A7AEE848484FF232323440000000035353566848484FF6A6A
          6ACC000000000000000000000000000000000000000000000000000000000000
          0000585858AA848484FF585858AA0000000000000000000000006A6A6ACC8484
          84FF3E3E3E770000000000000000000000000000000000000000000000002C2C
          2C55848484FF848484FF1A1A1A330000000000000000000000002C2C2C558484
          84FF7A7A7AEE0909091100000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000002E211340B8824DFF0000000000000000848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          00002E211340B8824DFF2E211340000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000B8824DFFB8824DFFB8824DFFB8824DFF00000000848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          00002E211340B8824DFF2E211340000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000002E211340B8824DFF0000000000000000848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF0000
          000000000000B8824DFF2E211340000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000002E211340B8824DFF2E2113400000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF0000
          0000B8824DFFB8824DFFB8824DFFB8824DFF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000002E211340B8824DFF2E2113400000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF0000
          000000000000B8824DFF2E211340000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000B8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFF000000000000000000000000B882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000B8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFF000000000000000000000000B882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000B8824DFF4A34
          1F66B8824DFFB8824DFFB8824DFFB8824DFF000000000000000000000000B882
          4DFFB8824DFFB8824DFFB8824DFF4A341F66B8824DFF00000000B8824DFF4A34
          1F66B8824DFFB8824DFFB8824DFFB8824DFF000000000000000000000000B882
          4DFFB8824DFFB8824DFFB8824DFF4A341F66B8824DFF00000000B8824DFF4A34
          1F66B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFF4A341F66B8824DFF00000000B8824DFF4A34
          1F66B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFF4A341F66B8824DFF00000000B8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000B8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000B882
          4DFF4A341F66B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFF4A341F66B8824DFF000000000000000000000000B882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000B8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000000000000000
          0000B8824DFF4A341F66B8824DFFB8824DFFB8824DFF00000000B8824DFFB882
          4DFFB8824DFF4A341F66B8824DFF000000000000000000000000000000000000
          0000B8824DFF4A341F66B8824DFFB8824DFFB8824DFF00000000B8824DFFB882
          4DFFB8824DFF4A341F66B8824DFF000000000000000000000000000000000000
          0000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000B8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFF000000000000000000000000000000000000
          000000000000B8824DFFB8824DFFB8824DFF000000000000000000000000B882
          4DFFB8824DFFB8824DFF00000000000000000000000000000000000000000000
          000000000000B8824DFFB8824DFFB8824DFF000000000000000000000000B882
          4DFFB8824DFFB8824DFF00000000000000000000000000000000}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000001974455874536F6674776172650041646F626520496D616765526561
          647971C9653C00000012744558745469746C6500536176652041733B53617665
          9559E8FB0000005849444154785EDDD1310AC0200C85E19ED773E4063D88A393
          677BB69890165BD46411857F101EDF9203403722C24F75708698AF70C77F4802
          7CBC1780CD806793409B1B183CA38E673300BA7701DC4A802D0592014802B82A
          896AEC2868D34D800000000049454E44AE426082}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000008B8B
          8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B
          8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF00000000000000008B8B
          8BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8B8B8BFF00000000000000008B8B
          8BFFFFFFFFFF97A776FF97A776FF97A776FF97A776FF97A776FF97A776FF97A7
          76FF97A776FF97A776FF97A776FFFFFFFFFF8B8B8BFF00000000000000008B8B
          8BFFFFFFFFFF97A776FF97A776FF97A776FF97A776FF97A776FFF1E6DBFF97A7
          76FF97A776FF97A776FFF1E6DBFFFFFFFFFF8B8B8BFF00000000000000008B8B
          8BFFFFFFFFFF97A776FF97A776FF97A776FF97A776FFF1E6DBFFFFFFFFFFF1E6
          DBFF97A776FFF1E6DBFFFFFFFFFFFFFFFFFF8B8B8BFF00000000000000008B8B
          8BFFFFFFFFFF97A776FF97A776FF97A776FFF1E6DBFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8B8B8BFF00000000000000008B8B
          8BFFFFFFFFFFF1E6DBFF97A776FFF1E6DBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8B8B8BFF00000000000000008B8B
          8BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC6E7
          F7FF8ECFEFFFC6E7F7FFFFFFFFFFFFFFFFFF8B8B8BFF00000000000000008B8B
          8BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8ECF
          EFFF7EC8EDFF8ECFEFFFFFFFFFFFFFFFFFFF8B8B8BFF00000000000000008B8B
          8BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC6E7
          F7FF8ECFEFFFC6E7F7FFFFFFFFFFFFFFFFFF8B8B8BFF00000000000000008B8B
          8BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8B8B8BFF00000000000000008B8B
          8BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8B8B8BFF00000000000000008B8B
          8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B
          8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF8B8B8BFF00000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF0000000000000000000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF0000000000000000000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF0000000000000000000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF0000000000000000000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF0000000000000000000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF0000000000000000000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF0000000000000000000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF0000000000000000000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF0000000000000000000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFF848484FFF9F9F9FA7A7A7ADD1A1A1A330000000000000000000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFF848484FF7A7A7ADD1A1A1A33000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8282
          82FE848484FF1A1A1A3300000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000B8824DFFB882
          4DFFB8824DFF251A0F3300000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FFFFFFFFFFB8824DFFB882
          4DFFF1E6DBFFB8824DFF251A0F33000000000000000000000000000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8824DFFF1E6
          DBFFB8824DFFB8824DFFB8824DFF251A0F330000000000000000000000000000
          0000848484FFFFFFFFFF848484FF848484FF848484FF848484FFF1E6DBFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFF251A0F3300000000000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1E6
          DBFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF251A0F33000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFF1E6DBFFB8824DFFB8824DFFB8824DFF251A0F33B8824DFF000000000000
          0000848484FFFFFFFFFF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FFF1E6DBFFB8824DFFF1E6DBFFB8824DFFB8824DFF000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFF1E6DBFFB8824DFFB8824DFF251A0F33000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
          0000848484FFFFFFFFFF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FFFFFFFFFF848484FF0000000000000000000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF0000000000000000000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000848484FFFFFFFFFF848484FF848484FF848484FF848484FF848484FFFFFF
          FFFF848484FFF8F8F8FA797979DD1A1A1A330000000000000000000000000000
          0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFF848484FF797979DD1A1A1A33000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8181
          81FE848484FF1A1A1A3300000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000150F091D0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000005D4227817F5A34B0150F091D00000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000130D081A8A613ABFB8824DFF5139227000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000004A341F66B8824DFF835D37B700000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000001610091FB8824DFFA97647EA00000000000000000000
          0000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFF5B40267E000000000000
          000000000000000000001610091FB8824DFFA97647EA00000000000000000000
          0000B8824DFFB8824DFFB8824DFFB8824DFF5B40267E00000000000000000000
          000000000000000000004A341F66B8824DFF835D37B700000000000000000000
          0000B8824DFFB8824DFFB8824DFFA17242DF251A0F3300000000000000000000
          000000000000251A0F338A613ABFB8824DFF5139227000000000000000000000
          0000B8824DFFB8824DFF9A6E41D7B8824DFF8A613ABF4A341F661610091F1610
          091F4A341F668A613ABFB8824DFF7F5A34B0150F091D00000000000000000000
          0000B8824DFF5B40267E291D11397F5A34B0B8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFF7F5A34B0291D11390000000000000000000000000000
          00005B40267E0000000000000000150F091D51392270835D37B7A97647EAA976
          47EA835D37B751392270150F091D000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF848484FF00000000000000000000
          000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF00000000000000001A1A
          1A33848484FF848484FF848484FFD3D3D3FFFFFFFFFFE9D7C6FFF1E5DBFFEEE0
          D4FFF1E5DBFFE3CDB8FFE3CDB8FFFFFFFFFF848484FF000000001A1A1A338484
          84FF1A1A1A33000000001A1A1A33848484FFE6E6E6FFFFFFFFFFFBF9F6FFDABF
          A4FFFBF9F6FFE3CDB8FFE3CDB8FFFFFFFFFF848484FF00000000848484FF3030
          305C0000000000000000000000003030305C848484FFE6E6E6FFFFFFFFFFC192
          63FFFFFFFFFFE4CFBBFFE3CDB8FFFFFFFFFF848484FF00000000848484FF0000
          0000000000000000000000000000000000001A1A1A33848484FFE6E6E6FFB882
          4DFFFCFAF8FFE4CFBBFFE3CDB8FFFFFFFFFF848484FF00000000848484FF3030
          305C00000000000000000000000000000000000000004637286BB08256FFBD8B
          5AFFFFFFFEFFE4CFBBFFE3CDB8FFFFFFFFFF848484FF000000001A1A1A338484
          84FF1A1A1A3300000000848484FF000000004A3A2A71B7824EFFB8824DFFD3B2
          91FFFDFBFAFFE3CDB8FFE3CDB8FFFFFFFFFF848484FF00000000000000008484
          84FF848484FF1A1A1A33848484FF3A363268B48251FFBB8755FFCEA984FFF9F5
          F0FFF4ECE4FFE3CDB8FFE3CDB8FFFFFFFFFF848484FF00000000000000008484
          84FF1A1A1A33848484FF848484FF848484FFE6E6E6FFFFFFFFFFFEFDFCFFF6F0
          E9FFE5D1BEFFE3CDB8FFE3CDB8FFFFFFFFFF848484FF00000000000000008484
          84FF1A1A1A333030305C848484FFD3D3D3FFFFFFFFFFE9D7C6FFE3CDB8FFE3CD
          B8FFE3CDB8FF848484FF848484FF848484FF848484FF00000000000000001A1A
          1A33848484FF848484FFE6E6E6FFFFFFFFFFEDDFD2FFE3CDB8FFE3CDB8FFE3CD
          B8FFE3CDB8FF848484FFF9F9F9FA7A7A7ADD1A1A1A3300000000000000000000
          000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF7A7A7ADD1A1A1A330000000000000000000000000000
          000000000000848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF828282FE848484FF1A1A1A33000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000797979EE848484FF232323440000000000000000000000000000
          00000000000035353566848484FF727272DD0000000000000000000000000000
          0000000000004F4F4F99848484FF4F4F4F990000000000000000000000000000
          000000000000616161BB848484FF464646880000000000000000000000000000
          00000000000023232344848484FF727272DD0000000000000000000000000000
          000012121222848484FF848484FF1A1A1A330000000000000000000000000000
          00000000000000000000727272DD848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF6A6A6ACC000000000000000000000000000000000000
          000000000000000000003E3E3E77848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF3E3E3E77000000000000000000000000000000000000
          0000000000000000000012121222848484FF727272DD00000000000000001212
          1222848484FF797979EE09090911000000000000000000000000000000000000
          0000000000000000000000000000616161BB848484FF2C2C2C55000000003E3E
          3E77848484FF585858AA00000000000000000000000000000000000000000000
          000000000000000000000000000035353566848484FF4F4F4F99000000007272
          72DD848484FF2C2C2C5500000000000000000000000000000000000000000000
          000000000000000000000000000000000000797979EE797979EE1A1A1A338484
          84FF727272DD0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000004F4F4F99848484FF6A6A6ACC8484
          84FF464646880000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000023232344848484FF848484FF8484
          84FF1A1A1A330000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000727272DD848484FF6A6A
          6ACC000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000B8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000
          000000000000B8824DFF0000000000000000B8824DFF0000000000000000B882
          4DFF0000000000000000B8824DFF0000000000000000B8824DFFB8824DFF0000
          000000000000B8824DFF0000000000000000B8824DFF0000000000000000B882
          4DFF0000000000000000B8824DFF0000000000000000B8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000
          000000000000B8824DFF0000000000000000B8824DFF0000000000000000B882
          4DFF0000000000000000B8824DFF0000000000000000B8824DFFB8824DFF0000
          000000000000B8824DFF0000000000000000B8824DFF0000000000000000B882
          4DFF0000000000000000B8824DFF0000000000000000B8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000
          000000000000B8824DFF0000000000000000B8824DFF0000000000000000B882
          4DFF0000000000000000B8824DFF0000000000000000B8824DFFB8824DFF0000
          000000000000B8824DFF0000000000000000B8824DFF0000000000000000B882
          4DFF0000000000000000B8824DFF0000000000000000B8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000
          000000000000B8824DFF0000000000000000B8824DFF0000000000000000B882
          4DFF0000000000000000B8824DFF0000000000000000B8824DFFB8824DFF0000
          000000000000B8824DFF0000000000000000B8824DFF0000000000000000B882
          4DFF0000000000000000B8824DFF0000000000000000B8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000080000
          000C0000000E0000000E0000000E0000000E0000000F0000000F0000000F0000
          001000000010000000100000001000000011000000100000000A7C5B52BFAD7F
          73FFAC7F73FFAC7F72FFAC7F72FFAC7F72FFAC7F72FFAC7E72FFAB7E71FFAB7E
          71FFAB7E71FFAB7E70FFAB7D70FFAA7D70FFAA7D70FF7A594FC1AF8276FFF9F4
          F0FFF6EDE8FFF6EDE8FFF6EDE8FFCCAEA5FFF6EDE8FFF6EDE8FFF6EDE8FFF6ED
          E8FFCBABA1FFF6EDE8FFF6EDE8FFF6EDE8FFF6EDE8FFAD8174FFAF8377FFF9F4
          F0FFF9F4F0FFF9F4F0FFF9F4F0FFDFCBC4FFF9F4F0FFF9F4F0FFF9F4F0FFF9F4
          F0FFDEC9C2FFF9F4F0FFF9F4F0FFF9F4F0FFF9F4F0FFAF8176FF937A72C1C6A4
          9AFFC5A398FFC4A298FFC4A196FFC3A095FFC29F94FFC19E93FFC19C92FFC09B
          90FFBF9A8FFFBE998EFFBD978DFFBC968BFFBC958AFF8A6D65C30000000B0000
          0011000000130000001300000014000000140000001500000015000000160000
          001700000017000000170000001700000018000000170000000F81573ABFB479
          50FFB47950FFB37950FFB37850FFB4784FFFB3784FFFB3784FFFB3784FFFB377
          4EFFB3774EFFB3774EFFB3774EFFB3774EFFB2774EFF805637C1BA835AFFEBD1
          A7FFE6C598FFE5C397FFE5C396FFC7976CFFE4C293FFE5C192FFE4C091FFE4C0
          91FFC7956BFFE3BF8EFFE3BE8DFFE3BD8DFFE2BD8CFFBA835AFFBD8860FFEDD7
          ADFFEDD5ACFFECD5ABFFECD4A9FFCC9F76FFEBD2A7FFEBD1A6FFEAD0A5FFEBCF
          A3FFCB9E74FFEACDA1FFE9CCA0FFE9CB9EFFE8CA9DFFBD895FFF9C7B59C1D2A6
          79FFD2A67AFFD2A679FFD2A679FFD2A67AFFD2A679FFD2A67AFFD2A67AFFD2A6
          79FFD2A679FFD2A679FFD2A679FFD2A679FFD2A679FF9A7A59C30000000B0000
          0011000000130000001300000014000000140000001500000015000000160000
          001700000017000000170000001700000018000000170000000F7F615ABFB388
          7CFFB3887BFFB2877BFFB2877AFFB2867AFFB18679FFB18679FFB08578FFB185
          78FFB08577FFB08477FFAF8477FFAF8376FFAF8376FF7E5E55C1B78D81FFFDFA
          F9FFFBF8F5FFFBF7F5FFFBF7F5FFCCAEA5FFFBF7F5FFFBF6F4FFFBF7F3FFFAF6
          F4FFCBABA1FFFBF6F3FFFBF5F3FFFAF5F3FFFBF6F3FFB58C7FFFB78E82FFFDFB
          FAFFFDFBFAFFFDFBFAFFFDFAFAFFDFCBC4FFFDFAF9FFFDFAF9FFFDFAF9FFFDFA
          F9FFDEC9C2FFFCFAF9FFFCFAF9FFFDFAF9FFFCFAF9FFB78C81FF947B72C1C6A5
          9BFFC6A49AFFC6A399FFC5A398FFC5A297FFC4A197FFC4A096FFC3A095FFC29F
          94FFC29E93FFC29D92FFC19C91FFC09B90FFC09A90FF8D726AC3000000030000
          0005000000050000000500000006000000060000000600000006000000070000
          0007000000070000000700000008000000080000000800000005}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000001000000050000000A0000
          00070000000200000002000000070000000A0000000600000001000000000000
          000000000000000000000000000000000000000000050C07315E221391EA0201
          27870000000C0000000D020128901C0F8CE809052C5900000005000000000000
          000000000000000000000000000000000000000000092B1C9EF2606FEBFF252E
          A3FF02012A9002012C98212BA1FF5767E8FF231696F000000009000000000000
          000000000000000000000000000000000000000000061C155C936165D2FF697D
          F5FF2A34ABFF2933ABFF647BF3FF595CCFFF1610548F000000060000000A0000
          000F000000100000001000000010000000100000001100000019201B62A2575F
          D6FF526AF3FF5167F4FF5459D5FF1B165C970000000B00000001846156C1B886
          75FFB88575FFB78574FFB58374FFB58373FFC6A194FFD1BAB2FF6A5E9CFF404A
          C7FF788FF8FF778CF7FF3A46C5FF0D0A46910000000900000001C09181FFFFFF
          FFFFFBF5F2FFFAF4F1FFCFAEA2FFFAF4F0FFF8F5F3FF8582C2FF4753CCFF839A
          FBFF636BCDFF6269CCFF7E95FAFF424DC7FF0E0D498600000005C29485FFFFFF
          FFFFF8F2EDFFF8F1ECFFC7A295FFF8F0EBFFF5F1EEFF5B5BC9FFBCC9FAFF8A90
          E2FF9694D1FF918FD0FF878CE0FFB8C4F9FF4441B1EC00000006BB845AFFBB84
          59FFBA8359FFB98258FFBA8258FFB98157FFD7BBA5FFAA99B1FF6363CCFF9487
          B7FFD5BAA5FFD5B9A5FF8F82B5FF4D4CB9ED18183B5500000003BD875DFFEDD6
          B2FFE8CA9DFFE7C99DFFCA9A71FFE7C79AFFEBD0AAFFEFDDC6FFDEC5AFFFEEDD
          C5FFEAD1ADFFEAD1AFFFD6B7A1FF000000120000000300000001C08B60FFEED8
          B6FFEED8B6FFEED8B6FFCB9C73FFEDD8B5FFEDD7B5FFEDD7B5FFCA9B72FFEDD7
          B5FFEDD7B5FFEDD7B5FFBA8359FF0000000C0000000000000000D0A378FFD0A3
          77FFCFA276FFCFA175FFCEA074FFCD9F73FFCD9E72FFCC9D71FFCB9C70FFCA9A
          6FFFC9996DFFC8976CFFC7966AFF0000000B0000000000000000C8A093FFFFFF
          FFFFFCF8F7FFFCF8F5FFCDAB9EFFFBF7F5FFFBF7F4FFFBF7F3FFCDAA9EFFFBF6
          F2FFFAF5F2FFFCF8F7FFC69C8EFF0000000B0000000000000000C8A194FFFFFF
          FFFFFFFFFFFFFFFFFFFFD9BEB3FFFFFFFFFFFFFFFFFFFFFFFFFFD9BDB3FFFFFF
          FFFFFFFFFFFFFFFFFFFFC69E90FF0000000900000000000000009D8177C2D6AF
          A1FFD5AEA1FFD5AEA0FFD5AEA0FFD4ADA0FFD4AD9FFFD4AD9FFFD3AC9FFFD3AC
          9EFFD3AB9EFFD2AB9DFF9A7F73C3000000050000000000000000000000040000
          0006000000070000000700000007000000070000000700000007000000070000
          0008000000080000000700000005000000010000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000020000
          00070000000C0000000C0000000800000004000000070000000C0000000C0000
          000800000004000000070000000C0000000C0000000800000002000000077B5A
          4FBFA67669FFA67669FF76554BBF0000000E7F5537BFB2764EFFB2754DFF7F54
          37BF0000000E6A463DBF936255FF936255FF69463DBF000000070000000AAC80
          73FFF7EEEAFFF8EEE9FFA7786BFF00000015B87E55FFE8C99FFFE3BF8FFFB77E
          54FF00000015A7786CFFF7EEEAFFF8EEE9FFA7786BFF0000000B0000000AAE83
          76FFF8EFEAFFF8EFEBFFA8796CFF00000015B98056FFE8CAA1FFE3BF90FFB880
          56FF00000015A87A6EFFF8EFEAFFF8EFEBFFA8796CFF0000000B0000000AB186
          7AFFD1B5ACFFCCADA3FFA97C6EFF00000014B98158FFD7B089FFCEA073FFB980
          57FF00000014AA7D70FFD1B5ACFFCCADA3FFA97C6EFF0000000A00000009B489
          7DFFF9F1EDFFFAF1EEFFAB7D70FF00000013BA8359FFE9CDA6FFE4C292FFBA82
          58FF00000013AD7F72FFF9F1EDFFFAF1EEFFAB7D70FF0000000A00000009B68D
          80FFFAF3EFFFFAF3EFFFAC7F72FF00000012BB835AFFE9CFA7FFE5C393FFBB83
          59FF00000012AE8174FFFAF3EFFFFAF3EFFFAC7F72FF0000000900000008B88F
          84FFD6BDB4FFCEB0A6FFAD8274FF00000010BD855BFFD8B48EFFCFA275FFBC85
          5BFF00000010AF8276FFD6BDB4FFCEB0A6FFAD8274FF0000000800000007BA93
          87FFFBF6F3FFFBF5F3FFB08376FF0000000FBE875DFFEBD2ABFFE5C596FFBD86
          5CFF0000000FB18578FFFBF6F3FFFBF5F3FFB08376FF0000000800000007BC96
          8AFFFBF7F5FFFBF7F5FFB18578FF0000000EBF885EFFECD3ADFFE5C697FFBE88
          5EFF0000000EB2877AFFFBF7F5FFFBF7F5FFB18578FF0000000700000006BE98
          8DFFDCC5BDFFD1B3AAFFB2877AFF0000000DBF8A5FFFDBB894FFCFA377FFBF89
          60FF0000000DB3897CFFDCC5BDFFD1B3AAFFB2877AFF0000000700000006C09A
          90FFFDFAF8FFFDFAF8FFB3897CFF0000000CC08B61FFEDD6B2FFE6C89AFFC08B
          60FF0000000CB58A7EFFFDFAF8FFFDFAF8FFB3897CFF0000000600000005C29E
          92FFFEFCFAFFFEFBFAFFB58A7EFF0000000AC18D63FFF2E1C4FFF2E1C4FFC18D
          62FF0000000AB68D80FFFEFCFAFFFEFBFAFFB58A7EFF00000005000000039175
          6EC0C39F94FFC39F94FF91756EC0000000069D7B5AC0D4A679FFD4A679FF9D7B
          5AC000000006886960C0B78E82FFB78E82FF886960C000000003000000010000
          0003000000040000000400000003000000020000000300000004000000040000
          0003000000020000000300000004000000040000000300000001}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000001000000050000000A0000
          00070000000200000002000000070000000A0000000600000001000000000000
          000000000000000000000000000000000000000000050C07315E221391EA0201
          27870000000C0000000D020128901C0F8CE809052C5900000005000000000000
          000000000000000000000000000000000000000000092B1C9EF2606FEBFF252E
          A3FF02012A9002012C98212BA1FF5767E8FF231696F000000009000000000000
          000000000000000000000000000000000000000000061C155C936165D2FF697D
          F5FF2A34ABFF2933ABFF647BF3FF595CCFFF1610548F000000060000000A0000
          000F000000100000001000000010000000100000001100000019201B62A2575F
          D6FF526AF3FF5167F4FF5459D5FF1B165C970000000B00000001846156C1B886
          75FFB88575FFB78574FFB87F56FFB47950FFC6997DFFD2B5A2FF6B5C95FF404A
          C7FF788FF8FF778CF7FF3A46C5FF0D0A46910000000900000001C09181FFFFFF
          FFFFFBF5F2FFFAF4F1FFBB8359FFE8C9A0FFEDDCC4FF8077ADFF4753CCFF839A
          FBFF636BCDFF6269CCFF7E95FAFF424DC7FF0E0D498600000005C29485FFFFFF
          FFFFF8F2EDFFF8F1ECFFBC865CFFE9CBA3FFEBDBC3FF5B5AC7FFBCC9FAFF8A90
          E2FF9694D1FF918FD0FF878CE0FFB8C4F9FF4441B1EC00000006C39788FFD3B4
          A9FFC9A497FFC9A497FFBF895FFFD1A782FFE0C8B2FFAFA0B9FF6363CCFF9890
          C6FFDDCBC4FFE2D2CCFF9186BEFF4D4CB9ED18183B5500000003C4998BFFFFFF
          FFFFFAF4F0FFF9F4F0FFC18C62FFEAD0AAFFEAD0ABFFEFDEC7FFD7B8A3FFF8F5
          F2FFF9F3F0FFFBF7F5FFDAC2BAFF000000120000000300000001C69C8DFFFFFF
          FFFFFBF6F2FFFAF5F1FFC49066FFECD2AEFFE8C89DFFE7C89DFFBD855BFFF9F3
          EEFFF9F2EEFFFAF7F4FFC39787FF0000000C0000000000000000C79E90FFD8BC
          B2FFCDAB9DFFCDAA9DFFC59268FFD5AD89FFCA9C73FFCB9C73FFBF885EFFCCA9
          9CFFCCA99AFFD6B8ACFFC4998BFF0000000B0000000000000000C8A093FFFFFF
          FFFFFCF8F7FFFCF8F5FFC7966BFFEED6B4FFE9CDA4FFE9CCA3FFC18A60FFFBF6
          F2FFFAF5F2FFFCF8F7FFC69C8EFF0000000B0000000000000000C8A194FFFFFF
          FFFFFFFFFFFFFFFFFFFFC8986DFFEED9B8FFEED8B8FFEED9B7FFC38E63FFFFFF
          FFFFFFFFFFFFFFFFFFFFC69E90FF0000000900000000000000009D8177C2D6AF
          A1FFD5AEA1FFD5AEA0FFCCA075FFCCA075FFCCA075FFCCA075FFCCA075FFD3AC
          9EFFD3AB9EFFD2AB9DFF9A7F73C3000000050000000000000000000000040000
          0006000000070000000700000007000000070000000700000007000000070000
          0008000000080000000700000005000000010000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000030000
          000A0000000E0000000E0000000E0000000F0000000C00000003000000030000
          000D000000110000001100000012000000120000000F00000004000000098E52
          24FF8D5224FF8B5023FF8B5023FF8A4F22FF8A4E22FF0000000C0000000C874C
          21FF864B20FF864A1FFF86491FFF86481FFF85471EFF0000000E0000000B9A60
          2CFF9A5F2CFF995D2BFF995D2AFF985C2AFF8B5023FF0000000E0000000E9559
          27FF955727FF945626FF935626FF935526FF85491FFF00000011000000089C63
          2EFF27180B50000000141B1108479A5E2BFF8E5324FF0000000B0000000C975A
          29FF955A28FF1A10074E0000001B25150A57874B20FF0000000D000000020000
          0007040201135432169B9C612DFF9B602DFF3E24107D00000006000000064228
          127E8E5325FF8B5023FF502E159F040201190000000B00000003000000010000
          0007623D1DAA9F6530FF99612CFA201309450000000600000001000000010000
          000722150A4C8F5526FA8D5124FF5A3317B10000000B00000001000000033623
          1061A16932FFA16731FF53331798000000070000000100000000000000000000
          0001000000085434189B965B29FF8E5224FF301B0C6700000005000000057C50
          27C5A36B33FF9D6530FF1E13093E000000020000000000000000000000000000
          0000000000031F1309419B612DFF935827FF6C3E1CC900000009000000069F6B
          32F7A56D35FF9C632EFF05030212000000010000000000000000000000000000
          000000000001060402159D632FFF9A5F2BFF895123F20000000B00000005A16C
          33F7A77036FF9C642DFF05030211000000010000000000000000000000000000
          000000000001060402159F6630FF9D642FFF8B5426F70000000A000000038057
          2AC4A97237FF9E662FFF1F14093B000000020000000000000000000000000000
          00000000000220150A3EA16831FFA06731FF70451EC700000008000000013A28
          135CAA7439FFA16A32FF58381B93000000040000000000000000000000000000
          000100000005593B1D96A26B33FF9F6630FF33200E6200000003000000000000
          00036D4B24A6A67035FF9A6730F921160A3D0000000300000001000000010000
          000424180B43A16C34FAA56C35FF663F1EAC0000000700000001000000000000
          00000403010960432091A46E33FF9A652FF6462E1675150D0628140D0628462E
          1576A26C34F7A77037FF593B1C940402010D0000000100000000000000000000
          000000000000000000021D140A2E5F401F9385592AD1A26C33FFA56F35FF8B5E
          2FD15F4120951B12093200000004000000010000000000000000000000000000
          0000000000000000000000000001000000020000000300000004000000040000
          0003000000030000000100000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000004205688BC246B
          B8FF2367B6FF2165B4FF2063B3FF17457FBD0000000500000000000000000000
          00000000000000000000000000000000000000000000000000053181C5FF78C6
          F0FF68BBEDFF61B6EBFF63B6EBFF2366B5FF0000000700000000000000000000
          000000000000000000005D433BCF725349FF715248FF6E5046FF378AC9FF8DD5
          F5FF79CAF3FF73C5F1FF79C6F1FF256CB9FF0000000600000000000000000000
          0000000000000000000078594FFF0000000000000000000000033B91CDFFA1E3
          FAFF9CDFF8FF95DBF7FF8ED6F6FF2973BEFF0000000500000000000000000000
          000000000000000000007D5F54FF0000000000000000000000012F7099BE3E95
          CFFF3D93CEFF3C91CDFF3B90CCFF2A6997BF0000000200000000000000000000
          0000000000000000000083655AFF000000000000000000000001000000060000
          00090000000B0000000C0000000B000000070000000200000000000000000000
          00000000000000000000886C5FFF000000000000000000000004205688BC246B
          B8FF2367B6FF2165B4FF2063B3FF17457FBD0000000500000000000000000000
          000000000000000000008E7166FF0000000000000000000000053181C5FF78C6
          F0FF68BBEDFF61B6EBFF63B6EBFF2366B5FF0000000700000000000000000000
          0000000000000000000094786BFF927669FF917568FF8E7165FF378AC9FF8DD5
          F5FF79CAF3FF73C5F1FF79C6F1FF256CB9FF0000000600000000000000000000
          00000000000000000000997D70FF0000000000000000000000033B91CDFFA1E3
          FAFF9CDFF8FF95DBF7FF8ED6F6FF2973BEFF0000000500000000000000000000
          00010000000500000008987D71FF0000000A00000009000000072E709ABF3E95
          CFFF3D93CEFF3C91CDFF3B90CCFF2A6997BF0000000200000000000000000000
          0004205688BC246BB8FF2367B6FF2165B4FF2063B3FF17457FBD000000060000
          0001000000020000000200000002000000010000000000000000000000000000
          00053181C5FF78C6F0FF68BBEDFF61B6EBFF63B6EBFF2366B5FF000000070000
          0000000000000000000000000000000000000000000000000000000000000000
          0004378AC9FF8DD5F5FF79CAF3FF73C5F1FF79C6F1FF256CB9FF000000060000
          0000000000000000000000000000000000000000000000000000000000000000
          00033B91CDFFA1E3FAFF9CDFF8FF95DBF7FF8ED6F6FF2973BEFF000000050000
          0000000000000000000000000000000000000000000000000000000000000000
          00012F7099BE3E95CFFF3D93CEFF3C91CDFF3B90CCFF2A6997BF000000020000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000CD70
          2CFFCD702BFFCC6F2BFFCC6E2AFFCC6E2AFFCB6E29FFCA6D29FFCA6D28FFCA6C
          27FFCA6C26FFCA6C27FFCA6B26FFC96A26FF000000000000000000000000CD71
          2CFF0000000000000000000000000000000000000000CB6E29FF000000000000
          0000000000000000000000000000CA6A26FF000000000000000000000000CE71
          2DFF0000000000000000000000000000000000000000CB6E29FF000000000000
          0000000000000000000000000000CA6B26FF000000000000000000000000CD72
          2DFF0000000000000000000000000000000000000000CC6E29FF000000000000
          0000000000000000000000000000CA6C27FF000000000000000000000000CE72
          2DFF0000000000000000000000000000000000000000CC6F2AFF000000000000
          0000000000000000000000000000CA6C27FF000000000000000000000000CF72
          2EFF0000000000000000000000000000000000000000CC6F2BFF000000000000
          0000000000000000000000000000CA6D27FF000000000000000000000000CF73
          2FFFCE732FFFCE722EFFCE722DFFCE712DFFCD702DFFCD702CFFCD6F2BFFCC6F
          2AFFCB6F2AFFCC6E29FFCB6D28FFCB6D28FF000000000000000000000000CF73
          2FFF0000000000000000000000000000000000000000CD702CFF000000000000
          0000000000000000000000000000CC6D28FF000000000000000000000000CF74
          2FFF0000000000000000000000000000000000000000CD712DFF000000000000
          0000000000000000000000000000CB6E2AFF000000000000000000000000CF74
          30FF0000000000000000000000000000000000000000CE712DFF000000000000
          0000000000000000000000000000CC6F2AFF000000000000000000000000D075
          31FF0000000000000000000000000000000000000000CE732EFF000000000000
          0000000000000000000000000000CD6F2AFF000000000000000000000000CF75
          30FF0000000000000000000000000000000000000000CE722EFF000000000000
          0000000000000000000000000000CC702BFF000000000000000000000000D075
          31FFD07531FFD07430FFD07530FFD0742FFFCF7330FFCF732EFFCE722FFFCE72
          2EFFCD712EFFCD712DFFCD702CFFCD702CFF0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          00001D1D1D38535353A07B7B7BF0535353A01D1D1D3800000000000000001D1D
          1D38535353A07B7B7BF0535353A01D1D1D380000000000000000000000000000
          0000535353A04949498F1010101F4949498F535353A000000000000000005353
          53A04949498F1010101F4949498F535353A00000000000000000000000000000
          00007B7B7BF01010101F000000001010101F7B7B7BF000000000000000007B7B
          7BF01010101F000000001010101F7B7B7BF00000000000000000000000000000
          0000535353A04949498F1010101F4949498F535353A000000000000000005353
          53A04949498F1010101F4949498F535353A00000000000000000000000000000
          00001D1D1D38535353A07B7B7BF0787878E7585858AA0707070D0606060C5757
          57A8777777E87B7B7BF0535353A01D1D1D380000000000000000000000000000
          00000000000000000000000000003D3D3D75848484FF6F6F6FD66D6D6DD58484
          84FF3E3E3E780000000000000000000000000000000000000000000000000000
          0000000000000000000000000000020202046B6B6BCE848484FF848484FF6B6B
          6BD1030303050000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000002B2B2B53848484FF848484FF2B2B
          2B54000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000005050509B848484FF848484FF5151
          519D000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000050505097D7D7DF1757575E2747474E07C7C
          7CF20505050A0000000000000000000000000000000000000000000000000000
          00000000000000000000000000002E2E2E58848484FF2828284D2727274B8484
          84FF2F2F2F5B0000000000000000000000000000000000000000000000000000
          00000000000000000000000000005C5C5CB4585858AA00000000000000005656
          56A75D5D5DB60000000000000000000000000000000000000000000000000000
          000000000000000000000808080F797979E90D0D0D1900000000000000000C0C
          0C17797979E90909091100000000000000000000000000000000000000000000
          000000000000000000003030305D353535660000000000000000000000000000
          0000343434643131315F00000000000000000000000000000000000000000000
          000000000000000000003B3B3B72010101010000000000000000000000000000
          0000010101013B3B3B7200000000000000000000000000000000000000000000
          0000000000000303030511111120000000000000000000000000000000000000
          0000000000001010101F03030306000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000007E4B
          69B7AF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A
          93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FF7E4B69B70000000000000000AF6A
          93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A
          93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FF0000000000000000AF6A
          93FFAF6A93FF0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000AF6A93FFAF6A93FF0000000000000000AF6A
          93FFAF6A93FF0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000AF6A93FFAF6A93FF0000000000000000AF6A
          93FFAF6A93FF0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000AF6A93FFAF6A93FF0000000000000000AF6A
          93FFAF6A93FF0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000AF6A93FFAF6A93FF0000000000000000AF6A
          93FFAF6A93FF0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000AF6A93FFAF6A93FF0000000000000000AF6A
          93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A
          93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FF0000000000000000AF6A
          93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A
          93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FF0000000000000000AF6A
          93FFAF6A93FFAF6A93FF00000000000000000000000000000000000000000000
          00000000000000000000AF6A93FFAF6A93FFAF6A93FF0000000000000000AF6A
          93FFAF6A93FFAF6A93FF00000000AF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A
          93FFAF6A93FF00000000AF6A93FFAF6A93FFAF6A93FF0000000000000000AF6A
          93FFAF6A93FFAF6A93FF00000000AF6A93FFAF6A93FFAF6A93FFAF6A93FF0000
          0000AF6A93FF00000000AF6A93FFAF6A93FFAF6A93FF0000000000000000AF6A
          93FFAF6A93FFAF6A93FF00000000AF6A93FFAF6A93FFAF6A93FFAF6A93FF0000
          0000AF6A93FF00000000AF6A93FFAF6A93FFAF6A93FF0000000000000000824F
          6DBDAF6A93FFAF6A93FF00000000AF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A
          93FFAF6A93FF00000000AF6A93FFAF6A93FF824F6DBD00000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000B8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFF000000000000000000000000B882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000B8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFF000000000000000000000000B882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000B8824DFF4A34
          1F66B8824DFFB8824DFFB8824DFFB8824DFF000000000000000000000000B882
          4DFFB8824DFFB8824DFFB8824DFF4A341F66B8824DFF00000000B8824DFF4A34
          1F66B8824DFFB8824DFFB8824DFFB8824DFF000000000000000000000000B882
          4DFFB8824DFFB8824DFFB8824DFF4A341F66B8824DFF00000000B8824DFF4A34
          1F66B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFF4A341F66B8824DFF00000000B8824DFF4A34
          1F66B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFF4A341F66B8824DFF00000000B8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000B8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000B882
          4DFF4A341F66B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFF4A341F66B8824DFF000000000000000000000000B882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000B8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000000000000000
          0000B8824DFF4A341F66B8824DFFB8824DFFB8824DFF00000000B8824DFFB882
          4DFFB8824DFF4A341F66B8824DFF000000000000000000000000000000000000
          0000B8824DFF4A341F66B8824DFFB8824DFFB8824DFF00000000B8824DFFB882
          4DFFB8824DFF4A341F66B8824DFF000000000000000000000000000000000000
          0000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000B8824DFFB882
          4DFFB8824DFFB8824DFFB8824DFF000000000000000000000000000000000000
          000000000000B8824DFFB8824DFFB8824DFF000000000000000000000000B882
          4DFFB8824DFFB8824DFF00000000000000000000000000000000000000000000
          000000000000B8824DFFB8824DFFB8824DFF000000000000000000000000B882
          4DFFB8824DFFB8824DFF00000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000080000
          000C0000000D0000000D0000000D0000000D0000000D0000000D0000000D0000
          000E0000000E0000000E0000000E0000000E0000000D000000097B5A4FBFAB7D
          6FFFAA7D6FFFAA7C6FFFAA7C6EFFAA7C6DFFA97B6DFFA97B6DFFA87B6DFFA97A
          6CFFA97A6CFFA8796CFFA87A6BFFA7796BFFA8786AFF78564BC0AC8072FFF9F2
          EEFFF9F3EEFFF9F1EEFFF9F1EEFFCFB2A8FFF9F1EEFFF8F1EEFFF8F2EEFFF8F1
          EDFFCEB0A6FFF9F1EDFFF9F2EDFFF9F1EDFFF9F1EEFFA87A6CFFAE8274FFF9F3
          F0FFF7EFEAFFF7EFEAFFF7EFEAFFC4A196FFF7EEEAFFF7EEEAFFF7EFEAFFF7EF
          EAFFC3A095FFF6EFEAFFF6EFEAFFF7EFE9FFF9F2EEFFA97C6EFF2A8457FF2A84
          58FF2A8357FF298356FF298356FF298356FF298254FF288154FF298253FF2881
          53FF278053FF278153FF288052FF278052FF277F52FF277F51FF2B8758FF70DB
          BBFF70DBBBFF6FDABBFF70DBBBFF6FDABBFF6FDABBFF6FDABAFF6FDABBFF6FDA
          BAFF6FDABBFF6FDABAFF6FDABBFF6FDABAFF6FDABAFF278052FF2D8A5AFF71DB
          BDFF54CEA4FF55CFA4FF54CEA4FF54CEA4FF53CEA2FF53CEA4FF54CEA3FF53CE
          A2FF53CDA3FF67D5B0FF6CD6B3FF58CFA5FF6FDABBFF298254FF2E8C5DFF72DB
          BDFF56CFA5FF6AD6B1FF7DDCBDFF7DDCBDFF7CDCBDFF7CDCBDFF7CDCBDFF7CDB
          BCFF7CDCBDFF05653AFF5FBF9DFF6DD7B4FF74DCBEFF298455FF2E8E5FFF73DC
          BEFF59D0A7FF05653AFF05653AFF05653AFF05653AFF05653AFF05653AFF0565
          3AFF05653AFF05653AFF05653AFF46B78EFF71DBBDFF2B8758FF2F9062FF74DC
          BFFF5AD1A9FF5AD1A9FF5BD1A9FF5BD1A8FF59D1A8FF59D1A8FF59D0A8FF59D1
          A7FF59D0A8FF05653AFF45B68DFF58D0A7FF72DCBDFF2C885AFF309264FF75DD
          C0FF5DD2ABFF5CD2AAFF5CD1ABFF5CD1ABFF5BD2AAFF5CD2A9FF5BD1A9FF5BD1
          AAFF5BD1A9FF5BD1A9FF5BD1A8FF5AD1A9FF73DCBEFF2E8A5CFF339367FF75DD
          C0FF75DDC0FF75DDC0FF75DDC0FF75DDC0FF75DDC0FF75DDC0FF75DDC0FF74DD
          C0FF74DDC0FF74DCC0FF74DCBFFF74DDBFFF74DCBFFF2E8D5EFF34976AFF3496
          69FF339669FF339567FF339666FF329566FF339366FF329265FF309265FF3292
          64FF329164FF309163FF2F9062FF2F9062FF2F8F60FF2E8F60FFBA9286FFFBF8
          F5FFF9F2EFFFF8F3EFFFF9F3EFFFCDAEA5FFF9F3EFFFF9F3EEFFF9F3EEFFF9F3
          EFFFCCADA4FFF9F2EFFFF9F2EFFFF9F3EFFFFBF6F5FFB78E82FFBA9387FFFBF8
          F6FFFBF8F6FFFBF8F5FFFBF8F5FFE0CCC5FFFBF8F5FFFBF8F5FFFBF8F5FFFBF8
          F5FFDFCAC3FFFBF8F5FFFBF8F5FFFBF8F5FFFBF8F5FFB99083FF8B6C63C0BB93
          87FFBB9387FFBB9387FFBA9287FFBB9286FFBB9287FFBB9387FFBB9286FFBA92
          86FFBA9285FFBA9185FFBA9185FFBA9185FFB99185FF8A6C63C0}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          20000000000000040000000000000000000000000000000000008A6C63C0B991
          85FFBA9185FFBA9185FFBA9185FFBA9285FFBA9286FFBB9286FFBB9387FFBB92
          87FFBB9286FFBA9287FFBB9387FFBB9387FFBB9387FF8B6C63C0B99083FFFBF8
          F5FFFBF8F5FFFBF8F5FFFBF8F5FFDFCAC3FFFBF8F5FFFBF8F5FFFBF8F5FFFBF8
          F5FFE0CCC5FFFBF8F5FFFBF8F5FFFBF8F6FFFBF8F6FFBA9387FFB78E82FFFBF6
          F5FFF9F3EFFFF9F2EFFFF9F2EFFFCCADA4FFF9F3EFFFF9F3EEFFF9F3EEFFF9F3
          EFFFCDAEA5FFF9F3EFFFF8F3EFFFF9F2EFFFFBF8F5FFBA9286FF2E8F60FF2F8F
          60FF2F9062FF2F9062FF309163FF329164FF329264FF309265FF329265FF3393
          66FF329566FF339666FF339567FF339669FF349669FF34976AFF2E8D5EFF74DC
          BFFF74DDBFFF74DCBFFF74DCC0FF74DDC0FF74DDC0FF75DDC0FF75DDC0FF75DD
          C0FF75DDC0FF75DDC0FF75DDC0FF75DDC0FF75DDC0FF339367FF2E8A5CFF73DC
          BEFF5AD1A9FF5BD1A8FF5BD1A9FF5BD1A9FF5BD1AAFF5BD1A9FF5CD2A9FF5BD2
          AAFF5CD1ABFF5CD1ABFF5CD2AAFF5DD2ABFF75DDC0FF309264FF2C885AFF72DC
          BDFF58D0A7FF45B68DFF05653AFF59D0A8FF59D1A7FF59D0A8FF59D1A8FF59D1
          A8FF5BD1A8FF5BD1A9FF5AD1A9FF5AD1A9FF74DCBFFF2F9062FF2B8758FF71DB
          BDFF46B78EFF05653AFF05653AFF05653AFF05653AFF05653AFF05653AFF0565
          3AFF05653AFF05653AFF05653AFF59D0A7FF73DCBEFF2E8E5FFF298455FF74DC
          BEFF6DD7B4FF5FBF9DFF05653AFF7CDCBDFF7CDBBCFF7CDCBDFF7CDCBDFF7CDC
          BDFF7DDCBDFF7DDCBDFF6AD6B1FF56CFA5FF72DBBDFF2E8C5DFF298254FF6FDA
          BBFF58CFA5FF6CD6B3FF67D5B0FF53CDA3FF53CEA2FF54CEA3FF53CEA4FF53CE
          A2FF54CEA4FF54CEA4FF55CFA4FF54CEA4FF71DBBDFF2D8A5AFF278052FF6FDA
          BAFF6FDABAFF6FDABBFF6FDABAFF6FDABBFF6FDABAFF6FDABBFF6FDABAFF6FDA
          BBFF6FDABBFF70DBBBFF6FDABBFF70DBBBFF70DBBBFF2B8758FF277F51FF277F
          52FF278052FF288052FF278153FF278053FF288153FF298253FF288154FF2982
          54FF298356FF298356FF298356FF2A8357FF2A8458FF2A8457FFA97C6EFFF9F2
          EEFFF7EFE9FFF6EFEAFFF6EFEAFFC3A095FFF7EFEAFFF7EFEAFFF7EEEAFFF7EE
          EAFFC4A196FFF7EFEAFFF7EFEAFFF7EFEAFFF9F3F0FFAE8274FFA87A6CFFF9F1
          EEFFF9F1EDFFF9F2EDFFF9F1EDFFCEB0A6FFF8F1EDFFF8F2EEFFF8F1EEFFF9F1
          EEFFCFB2A8FFF9F1EEFFF9F1EEFFF9F3EEFFF9F2EEFFAC8072FF78564BC0A878
          6AFFA7796BFFA87A6BFFA8796CFFA97A6CFFA97A6CFFA87B6DFFA97B6DFFA97B
          6DFFAA7C6DFFAA7C6EFFAA7C6FFFAA7D6FFFAB7D6FFF7B5A4FBF000000090000
          000D0000000E0000000E0000000E0000000E0000000E0000000D0000000D0000
          000D0000000D0000000D0000000D0000000D0000000C00000008}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000000000004463D8FF151E
          414D151E414D4463D8FF4463D8FF151E414D151E414D4463D8FF4463D8FF151E
          414D151E414D4463D8FF4463D8FF151E414D151E414D4463D8FF151E414D4463
          D8FF4463D8FF151E414D151E414D4463D8FF4463D8FF151E414D151E414D4463
          D8FF4463D8FF151E414D151E414D4463D8FF4463D8FF151E414D000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000007272
          72DD848484FF1212122200000000000000003E3E3E77848484FF464646885858
          58AA848484FF848484FF848484FF6A6A6ACC2C2C2C5500000000000000003E3E
          3E77848484FF3E3E3E770000000000000000616161BB848484FF1A1A1A335858
          58AA848484FF1A1A1A3309090911727272DD7A7A7AEE00000000000000001212
          1222848484FF848484FF848484FF848484FF848484FF727272DD000000005858
          58AA848484FF1A1A1A3300000000585858AA848484FF1A1A1A33000000000000
          00006A6A6ACC7A7A7AEE0000000035353566848484FF3E3E3E77000000005858
          58AA848484FF1A1A1A3309090911727272DD727272DD00000000000000000000
          00003E3E3E77848484FF35353566585858AA848484FF1A1A1A33000000005858
          58AA848484FF848484FF848484FF6A6A6ACC1212122200000000000000000000
          000012121222848484FF4F4F4F997A7A7AEE6A6A6ACC00000000000000005858
          58AA848484FF1A1A1A331A1A1A33848484FF4F4F4F9900000000000000000000
          000000000000616161BB7A7A7AEE848484FF3E3E3E7700000000000000005858
          58AA848484FF1A1A1A33121212227A7A7AEE727272DD00000000000000000000
          00000000000035353566848484FF848484FF1212122200000000000000005858
          58AA848484FF848484FF848484FF727272DD2C2C2C5500000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000150F091D0000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000150F
          091D7F5A34B05D42278100000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000005139
          2270B8824DFF8A613ABF130D081A000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000835D
          37B7B8824DFF4A341F6600000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000A976
          47EAB8824DFF1610091F00000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000A976
          47EAB8824DFF1610091F000000000000000000000000000000005B40267EB882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFF000000000000000000000000835D
          37B7B8824DFF4A341F6600000000000000000000000000000000000000005B40
          267EB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000000000005139
          2270B8824DFF8A613ABF251A0F3300000000000000000000000000000000251A
          0F33A17242DFB8824DFFB8824DFFB8824DFF000000000000000000000000150F
          091D7F5A34B0B8824DFF8A613ABF4A341F661610091F1610091F4A341F668A61
          3ABFB8824DFF9A6E41D7B8824DFFB8824DFF0000000000000000000000000000
          0000291D11397F5A34B0B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFF7F5A34B0291D11395B40267EB8824DFF0000000000000000000000000000
          000000000000150F091D51392270835D37B7A97647EAA97647EA835D37B75139
          2270150F091D00000000000000005B40267E0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000080000
          000C0000000D0000000D0000000D0000000D0000000D0000000D0000000D0000
          000E0000000E0000000E0000000E0000000E0000000D000000097B5A4FBFAB7D
          6FFFAA7D6FFFAA7C6FFFAA7C6EFFAA7C6DFFA97B6DFFA97B6DFFA87B6DFFA97A
          6CFFA97A6CFFA8796CFFA87A6BFFA7796BFFA8786AFF78564BC0AC8072FFF9F2
          EEFFF9F3EEFFF9F1EEFFF9F1EEFFCFB2A8FFF9F1EEFFF8F1EEFFF8F2EEFFF8F1
          EDFFCEB0A6FFF9F1EDFFF9F2EDFFF9F1EDFFF9F1EEFFA87A6CFFAE8274FFF9F3
          F0FFF7EFEAFFF7EFEAFFF8F2EEFFD2B7AFFFF9F2EFFFF9F2EFFFF9F3EFFFF9F3
          EFFFD1B7AEFFF8F3EFFFF8F3EFFFF9F3EEFFFAF5F2FFBE9B91FFAF8375FFD3B8
          B0FFC5A399FFC5A298FFD3B9B1FF2B8758FF2B8758FF2A8658FF2A8657FF2A84
          58FF2A8457FF298456FF298357FF298254FF298256FF298254FFB18578FFFAF4
          F0FFF8F0EBFFF7F0EBFFF9F3F0FF2C895BFF71DBBDFF71DBBDFF71DBBDFF71DB
          BCFF71DBBDFF71DBBCFF70DBBCFF70DBBCFF70DBBCFF298455FFB28779FFF9F5
          F1FFF8F0ECFFF8F1EBFFFAF4F1FF2E8B5DFF72DCBDFF58D0A7FF56D0A6FF56CF
          A5FF56CFA5FF56CFA4FF56CFA4FF55CFA5FF71DBBDFF2B8758FFB4887CFFD8C0
          B8FFC8A79DFFC8A79DFFD5BCB4FF2E8E5EFF73DCBEFF59D1A8FF59D0A8FF59D1
          A7FF59D0A8FF58D0A7FF59D0A7FF58D0A7FF72DCBDFF2C885AFFB48A7EFFFAF5
          F3FFF8F2EDFFF8F1EDFFFAF4F1FF2F9062FF74DDBFFF5CD2A9FF5BD1A9FF5BD1
          AAFF5BD1A9FF5BD1A9FF5BD1A8FF5AD1A9FF73DCBEFF2E8A5CFFB68D7FFFFAF6
          F3FFF9F2EDFFF9F2EDFFFAF4F1FF309264FF75DDC0FF75DDC0FF75DDC0FF74DD
          C0FF74DDC0FF74DCC0FF74DCBFFF74DDBFFF74DCBFFF2E8D5EFFB78E81FFDDC6
          BFFFCBABA2FFCBACA2FFD7C0B8FF329566FF339366FF329265FF309265FF3292
          64FF329164FF309163FF2F9062FF2F9062FF2F8F60FF2E8F60FFB88F82FFFAF7
          F4FFF8F3EFFFF8F2EEFFF9F4F1FFD8C0B9FFFAF6F2FFFAF5F3FFFAF5F2FFFAF5
          F2FFD7C0B8FFFAF6F2FFFAF5F2FFFAF5F2FFFCF8F6FFC7A79DFFB99085FFFBF8
          F5FFFAF8F5FFFBF8F4FFFBF6F4FFDFCAC3FFFBF6F5FFFBF7F4FFFBF7F4FFFBF6
          F4FFDDC8C1FFFAF6F4FFFBF7F5FFFBF6F5FFFBF7F5FFB68C80FF8A6C63C0BA91
          85FFBA9185FFBA9185FFBA9084FFB99185FFB99084FFB99084FFB99084FFB990
          83FFB89083FFB98F83FFB78F83FFB88E82FFB78E82FF87685FC1000000030000
          0004000000050000000500000005000000050000000500000005000000050000
          0005000000050000000500000006000000060000000500000004}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF00000000000000000000000000000000000000000000
          00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF000000000000000000000000000000002626264A8484
          84FF848484FF848484FF848484FFFFFFFFFFB8824DFFB8824DFFB8824DFFB882
          4DFFFFFFFFFF848484FF848484FF848484FF848484FF2626264A848484FF8484
          84FF848484FF848484FF848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF0000000000000000848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000848484FF848484FF848484FF767676E68484
          84FF848484FF00000000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFF00000000848484FF848484FF767676E6262626498484
          84FF848484FF00000000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFFB8824DFF00000000848484FF848484FF26262649000000000000
          00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF00000000000000000000000000000000000000000000
          00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF00000000000000000000000000000000000000000000
          00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF00000000000000000000000000000000000000000000
          00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF00000000000000000000000000000000000000000000
          00000000000000000000848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          6100000018744558745469746C6500496E736572745461626C653B5461626C65
          3B8C16AABE000001C749444154785EA5524F4BD451143D6F1884FA025104B588
          70D12750AC08A4F52C82FE8088D1B65A887B5BB86C3F5388947E8668146C682A
          9082A05D09A5528886818B99C69977AFE7722F3E8870E30F0EF7DC73DEBBEFDE
          F77E09C0FF8063F3A2E5549B7DBBAA295D870A44A988428D334A0EAE8C999EE6
          E00265ECF7BA1F52ED495BA76F0DE36040612038A0D9EF0B7A831C5A769DE89B
          177C40BC7EFF03551141A797D1FCBC6355210A42A0623C20602EC10958EE9D54
          8DECFEF98BDDBD8E2D281B25C62072E8A69112CC611148330B5F746EE20ACD30
          282EB67FE2EEE8390839E05DCDAF7CC7E48D8BE4A5C0E3FA4754C44BBA18468C
          02780C2F4E8771043882902DBDDB6652DA36FEB2B5891C6D6703B567CD75E799
          88E25525B93D72C647004CC4626B0BF7C6CE334F845FE2F3E5754C8D5F824AE9
          F25163CD47504D8811A26D5FE41EA2BB180331963101AA662CB57FF90D93678B
          C4C2EA86BF4016F754517FF535468A75507FC63B2367CBFBAAE2C59B0D4C5CBB
          50BAA0D7687EC3839B978F2E11C4C3FA9A5FA2A26C365304E56781733F118144
          E623A7FB4F5BADCAD0A9AB2AF1076A39D5627946CF61115EA9BBFFFB93953A4D
          0C1115221D837F7D25BAC92A9FE43B043810F45DBEFACC950000000049454E44
          AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000001974455874536F6674776172650041646F626520496D616765526561
          647971C9653C0000001C744558745469746C6500566572746963616C6C3B416C
          69676E3B426F74746F6DF2CD02540000004449444154785EEDD3A11500200884
          E19BDA09D8C1111C138F6024E0110CF2DE4FFC12C0CCFC360E0E806AFD00B54A
          2AF081B1663F10AA177A11C82210A5A7AC7F2397D40646648DE762BDB5140000
          000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000001974455874536F6674776172650041646F626520496D616765526561
          647971C9653C0000001C744558745469746C6500566572746963616C6C3B416C
          69676E3B43656E7465723B629BD40000005C49444154785EBD93ED09C0300844
          6FEA4CE00E192163DAFB23858A503F88F0841078261C4244B40A0B26408157B0
          CEC6171304775E107051C043062F20FA17F7029212907941EAFF140CA7104D09
          D2F182428418DB85FE36B2B57800A7225FC2DB1EFDE90000000049454E44AE42
          6082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000001974455874536F6674776172650041646F626520496D616765526561
          647971C9653C00000019744558745469746C6500566572746963616C6C3B416C
          69676E3B546F702F58299C0000004449444154785EDDD3B10D00200844D19BDA
          09D8C1111813C1564D449A8B26CF108ADF0111B157FE30034D3B36221E0EFB35
          60B708033164FC1870048104B240FD1AFD2B1926187D8B035B52D60000000049
          454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000001974455874536F6674776172650041646F626520496D616765526561
          647971C9653C0000002D744558745469746C6500466F6E743B436F6C6F723B43
          68616E67653B426172733B526962626F6E3B5374616E646172643B5180D88200
          0000ED49444154785EB591A1CAC2501886C5556F423159C52B70C1E0A245FE6C
          3169D1220CB760370D0DE635B1FCA0C1AE7720BB040766FDFFE31BDE73387C6E
          8A88E161FBC69EE78C7D05A5D4477C27E04D7F13A0C0F1AD006597B2A6FE6E20
          D2A7F33ACB93C330F4B20229A93390E4C9E041EE518AC4BFE858A2918111355B
          2D701E718E391B392B50A19C00F92C05254BF665C09C96C31A389434BE0C244F
          E43268F783E540443CB97B7EBEC1E15AFFC0061C7E8278A165CC05B9FB4804C6
          600E8A9C9B6067BF6376CF806BC92D464FA04B610856590149035C19D0ECC119
          545F0526E046E99FF71770003579D81DD20F644AF0FD35A30000000049454E44
          AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000001974455874536F6674776172650041646F626520496D616765526561
          647971C9653C00000013744558745469746C6500507265766965773B5072696E
          749891A1F3000000A049444154785EB591310AC2401045BD53CE61E349AC3C80
          2C967B000BEFA0957880B0B5BD901C208D85458A7C79B091A9C675831F3E9F19
          9837C3EE4AD2227F8A10821C4F391B17E009408CF101A416408C33A40A60ED03
          7C7D079C53A7DD296973B891D4E50086B7C75697D4EBF91A496AFA6500363264
          444DBF0CC0D96C36A2A6FFDF0BB0EEDDA0F5FE5AF7067978F6EFBF60878139F2
          2F20F316D716B0C86FD7A232874F6FDDE60000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          61000000017352474200AECE1CE90000000467414D410000B18F0BFC61050000
          00097048597300000EC200000EC20115284A800000016849444154384FA552BB
          4A4341103D112BB5B310EC44C447D4C6606114DFADA09F21D8098220165AD80B
          7E466C23BEA2374623F888828D56167E81A0C23E3C3349C40D0998782EBB33B3
          33E7ECEEECC57F1193697779FF986646FC95BDC518632F7E252A72278C679B4A
          81926B418825F73794531668187F12A875254173C906A871E4AA283751775868
          BFC7C74504EF1CACB3F0C6C25A0EFA8ED659C761188B658D35A9E00A9FB9085D
          E9038E23B48E2555A82713A1379343DBC4249C77E8CFDD207E758B78FE0ECEF9
          A5B0072CF02E86E7B929746C6E29811A784A8EA2737B4777F5DEE331318C8791
          21F5030129F6FCBA0F4FF1B6B1AE4795989532D314E3817C81E2F42A0594C0CA
          97E971BC9F67E0B9A32C5821D23AE61DF385C4E04F1C08C80E42E0DD60A46922
          C8A5BEEC355ED756F5885AC2BCF4875EF80AF32D97F88ACE4836C58EB3C818A3
          C5F20A72122B7D60AC2FE17D2A10A817F2BFE815289CD6953AD008A70A806FF3
          97F7AEACA06A220000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000001974455874536F6674776172650041646F626520496D616765526561
          647971C9653C00000021744558745469746C65004170706C793B4F4B3B436865
          636B3B426172733B526962626F6E3B6463C8680000009449444154785EC59341
          0A83400C4547BAEAB6E0097A912E2DB8D2BBB8F1201EC19BD82B74E3294AC159
          C52F2464182498B6D0C5239B798F309040445FF1FB40370E4728787E14A8C004
          2EBE80CA0B20F0008523A032CF3B08B97CF2C81BA97C054F703B220B229FC1CC
          8FDE1AB1E57C8316C424D2677295CB7B7FD0680498B206AC4894B53D0189BC40
          0D823720943C4DFE7F8D2B585260AAC36B7FD80000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000001974455874536F6674776172650041646F626520496D616765526561
          647971C9653C00000023744558745469746C650043616E63656C3B53746F703B
          457869743B426172733B526962626F6E3B4C9696B20000009449444154785E95
          93410A834010047D5C2027F3093F104C6461C5CD37F312C5D3641AD27810BAF1
          5030CC587510B68B88EE3BDCFAA46236F0FB190E66CA7B12C9125EFE24F1771E
          584C9009234626230FE514F1F21B2E8E22A2650654A42999011951320322A265
          E0FFF6411301219B88935F49511129F3A622567611C8B3905DA462794FD693EC
          231B5C2C19795E78CE131CCC3FD2409CCC2C3656140000000049454E44AE4260
          82}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          61000000017352474200AECE1CE90000000467414D410000B18F0BFC61050000
          00097048597300000EC200000EC20115284A800000016B49444154384F6364C0
          015A5A5AFE43996050535383552D8620B24698266C6230C004A5195E6DF547B1
          1104401AD15D0202D8D46217C40190D5C29D031264E15786F2F0833F1FEF3288
          796F04EB65018B2001219B3EC677478A188134DC16A03750FC9D6678F71F8806
          8963B80064406F6FEF7F3E3E3EA80C6EF0E9D327280B084006006D06DB3A6BD6
          ACFFC400903A782C10037E7FBACFF0E5CE5A86DF9F1F414590A29118F0E3E569
          865F6F2F33FC7A73092A82C7805F7FFE31DC7EF194E1E3B79F501106060E094B
          0676097306763123A8081603403100A2EFBC7CC2B0FCD81E86E5C7F732BCFDFC
          032CC7CA2BCBC02DEFC9C0C22D05E683004E177CFAFE99E1EBAFEF0CF75F3F62
          5872743BC3BBCF3F199EBEFDCAD0B86E01C38BF7DFA0AA880C83671F5E32AC3B
          738061F1D14D0CDF7EFD60587E623BC3F3F71FC17228E900CA64DAF0D4FB9F77
          4820C36DA037700155711986AD6BD663E646100025247E7E7E280F37F8F8F123
          0300664CC3146FD068750000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          61000000017352474200AECE1CE90000000467414D410000B18F0BFC61050000
          00097048597300000EC200000EC20115284A80000001E349444154384FA5524D
          48545114FE4644749CA91C19822141D118D2729162E82466B992082C5ABA7325
          B81384405B5410A88B5170E12268E34244855A8C983A34342851A9611BDB3482
          05A3AB127F7AEFDEBE7367267C8303A2E771EEF79D77CFF9EEB9E73D9CD75CB2
          8C76CF2C10EE0AEF19EB7031D6C2B32D6B6F91F1BDBC74608A739914A6E97133
          35198133DBA904725D492C3F8D0ECBD1F2899619A239E141E92AF63FC4A09582
          AD6C68CB866DD3C91551D98A6E3116648E6D4D3BAE70108FA12232477F87E2A6
          9011BA1A8D21188DC3D3DC02A515AEC53FA166F9336A56BE4029FDD039032668
          E5C266DB1D5C7EFACC145003DF420D083C7F694ED55AE36B7D2DD6EB6E18EE10
          9064CDA7727E09DBFD4F4CAB12335356422AAE5E59A33859B6802960E6F7D6DB
          F8F33E0ACD13E5852D8544C57DC5FDB5FAEBFF6387809C20053B8747B0646822
          C85757228B48F4F59A1625DE3DFA6BE6C364A740A22A088FBB00C3891F4CD0D8
          D8DB83EF4221CA027EBC9A9AC4218BFC3E375E2493EC4A3A83F32BCCFEF2A3F7
          F1107E965463B97100AF8B8218E81C97CF8C919D5D7C6CEEC760D7047E5F2AC7
          E6FD30DAB7B61E1901B61511ACADB825C0595806A3EB6FE1F3FA0D971FC65B74
          D1708BFB999A93EC26FD4D8A224CAF4C511CA4D14B5F4D51E01F2927038376C9
          74FC0000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000010000000100803000000282D0F
          53000000017352474200AECE1CE90000000467414D410000B18F0BFC61050000
          0072504C5445848484EAB54FEEC472FFFFFFFEFEFEB9B9B9878787C3C3C3EDED
          ED9E9E9EBEBEBEA1A1A1F3F3F3D3D3D3A4A4A49B9B9BDADADAF9F9F9B1B1B1C4
          C4C4B6B6B6FAFAFAF0F0F08E8E8E8989898D8D8D888888939393F1F1F1A6A6A6
          F2F2F2CBCBCB929292BDBDBDFCFCFCB8B8B89999990000003858182100000026
          74524E53FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFF00A77A81BC000000097048597300000EC300000EC301C7
          6FA8640000006B49444154285355CED712C01010405121D27BEF3DFFFF8BD9B0
          42EEC30EC730C82D2210AEC4787748302C71FE064B095F0894520448015E8214
          3099013677DC1F787E104626C4094B3303F2A26415AF35346DD70FE3A4219817
          7866D5B0ED363BCE4B00F4FB87FCB18C9007D9EC1079177499B0000000004945
          4E44AE426082}
      end>
  end
  object dlgSaveAsPDF: TSaveDialog
    Filter = 'PDF Dokument (*.pdf)|*.pdf'
    Left = 728
    Top = 284
  end
  object NetHTTPRequest1: TNetHTTPRequest
    Client = NetHTTPClient1
    Left = 860
    Top = 276
  end
  object NetHTTPClient1: TNetHTTPClient
    UserAgent = 'Embarcadero URI Client/1.0'
    Left = 860
    Top = 216
  end
  object memAttr: TFDMemTable
    AfterPost = memAttrAfterPost
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 816
    Top = 484
    object memAttrTag: TStringField
      FieldName = 'Tag'
      Size = 50
    end
    object memAttrAtribut: TStringField
      FieldName = 'Atribut'
      Size = 100
    end
    object memAttrVrednost: TStringField
      FieldName = 'Vrednost'
      Size = 200
    end
  end
  object dsMemAttr: TDataSource
    DataSet = memAttr
    Left = 884
    Top = 484
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PreviewOptions.PreviewBoundsRect = {C1010000E2000000BF0500002D030000}
    Version = 0
    Left = 576
    Top = 432
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxPDFViewerReportLink
      PrinterPage.CenterOnPageH = True
      PrinterPage.CenterOnPageV = True
      PrinterPage.DMPaper = 9
      PrinterPage.Footer = 4216
      PrinterPage.Header = 4216
      PrinterPage.Margins.Bottom = 4216
      PrinterPage.Margins.Left = 4216
      PrinterPage.Margins.Right = 4216
      PrinterPage.Margins.Top = 4216
      PrinterPage.Orientation = poAuto
      PrinterPage.PageSize.X = 210000
      PrinterPage.PageSize.Y = 297000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 2
      ReportDocument.CreationDate = 46372.396313541660000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object mnuPaste: TPopupMenu
    Images = cxImageList1
    Left = 580
    Top = 177
    object mnuiPrilepineoblikovanobesedilo: TMenuItem
      Action = htActionPrilepiNeoblikovano
      Caption = 'Prilepi neoblikovano besedilo'
    end
    object mnuiPrilepioblikovanobesedilo: TMenuItem
      Action = HtActionPaste1
      Caption = 'Prilepi oblikovano besedilo'
    end
  end
end
