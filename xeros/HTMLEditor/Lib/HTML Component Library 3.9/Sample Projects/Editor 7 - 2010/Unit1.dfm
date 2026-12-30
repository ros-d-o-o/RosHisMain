object Form1: TForm1
  Left = 303
  Top = 223
  Width = 1740
  Height = 900
  Caption = 'HTML Editor Demo'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 272
    Top = 57
    Height = 781
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1724
    Height = 29
    Caption = 'ToolBar1'
    Images = ImageList1
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 2
      Action = HtActionNew1
    end
    object ToolButton2: TToolButton
      Left = 23
      Top = 2
      Action = HtFileOpen1
    end
    object ToolButton3: TToolButton
      Left = 46
      Top = 2
      Action = HtFileSaveAs1
    end
    object ToolButton4: TToolButton
      Left = 69
      Top = 2
      Action = HtActionCopy1
    end
    object ToolButton23: TToolButton
      Left = 92
      Top = 2
      Action = HtActionCut1
      ImageIndex = 28
    end
    object ToolButton5: TToolButton
      Left = 115
      Top = 2
      Action = HtActionPaste1
    end
    object ToolButton6: TToolButton
      Left = 138
      Top = 2
      Action = HtActionPasteImage1
    end
    object ToolButton21: TToolButton
      Left = 161
      Top = 2
      Action = HtActionUndo1
      ImageIndex = 32
    end
    object ToolButton22: TToolButton
      Left = 184
      Top = 2
      Action = HtActionRedo1
      ImageIndex = 33
    end
    object FindBtn: TToolButton
      Left = 207
      Top = 2
      Caption = 'FindBtn'
      ImageIndex = 34
      OnClick = FindBtnClick
    end
    object ToolButton7: TToolButton
      Left = 230
      Top = 2
      Action = HtActionFontBold1
    end
    object ToolButton8: TToolButton
      Left = 253
      Top = 2
      Action = HtActionFontItalic1
    end
    object ToolButton9: TToolButton
      Left = 276
      Top = 2
      Action = HtActionFontUnderline1
    end
    object ToolButton10: TToolButton
      Left = 299
      Top = 2
      Action = HtActionFontStrikeout1
    end
    object ToolButton11: TToolButton
      Left = 322
      Top = 2
      Action = HtActionSubscript1
    end
    object ToolButton12: TToolButton
      Left = 345
      Top = 2
      Action = HtActionSuperscript1
    end
    object ToolButton13: TToolButton
      Left = 368
      Top = 2
      Action = HtActionAlignLeft1
    end
    object ToolButton14: TToolButton
      Left = 391
      Top = 2
      Action = HtActionAlignCenter1
    end
    object ToolButton15: TToolButton
      Left = 414
      Top = 2
      Action = HtActionAlignRight1
    end
    object ToolButton16: TToolButton
      Left = 437
      Top = 2
      Action = HtActionUnorderedList1
    end
    object ToolButton17: TToolButton
      Left = 460
      Top = 2
      Action = HtActionOrderedList1
    end
    object ToolButton18: TToolButton
      Left = 483
      Top = 2
      Action = HtActionDecreaseIndent1
    end
    object ToolButton19: TToolButton
      Left = 506
      Top = 2
      Action = HtActionIncreaseIndent1
    end
    object ToolButton20: TToolButton
      Left = 529
      Top = 2
      Action = HtActionAddUrl1
    end
    object AddImageBtn: TToolButton
      Left = 552
      Top = 2
      Caption = 'AddImageBtn'
      ImageIndex = 25
      OnClick = AddImageBtnClick
    end
    object HtAddTableCombo1: THtAddTableCombo
      Left = 575
      Top = 2
      Width = 114
      Height = 21
      Style = csOwnerDrawVariable
      DropDownCount = 30
      ItemHeight = 193
      ItemIndex = 0
      TabOrder = 0
      Text = 'Z'
      Items.Strings = (
        'Z')
      HTML.Strings = (
        '<style> td {width: 18px; height: 16px; border: solid gray 1px;}'
        ' td:hover {background: orange}'
        ' td:checked {background: orange}'
        
          '.title {background: #dde7ee; color: navy; font-size: 13px; font-' +
          'family: '#39'Arial'#39'; padding: 2px 3px; margin: 3px 0px}</style>'
        
          '<div class="title"><xtemplate>TABLE</xtemplate>      <label><inp' +
          'ut type="check" id="fullwidth">100% width</label></div><table ce' +
          'llspacing="2"><tr><td id="1"/><td id="2"/><td id="3"/><td id="4"' +
          '/><td id="5"/><td id="6"/><td id="7"/><td id="8"/><td id="9"/><t' +
          'd id="10"/></tr>'
        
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
        '<img src="31" style="vertical-align: middle"/> Add Table')
      DropDownWidth = 200
      Images = ImageList1
      Editor = E
    end
    object AddCharBtn: TToolButton
      Left = 689
      Top = 2
      Action = HtActionAddChar1
      ImageIndex = 35
    end
    object MergeCellsBtn: TToolButton
      Left = 712
      Top = 2
      Hint = 'Merge cells'
      Caption = 'Merge cells'
      ImageIndex = 27
      OnClick = MergeCellsBtnClick
    end
    object TreeBtn: TToolButton
      Left = 735
      Top = 2
      AllowAllUp = True
      Caption = 'TreeBtn'
      ImageIndex = 36
      Style = tbsCheck
      OnClick = TreeBtnClick
    end
    object ToolButton24: TToolButton
      Left = 758
      Top = 2
      Caption = 'ToolButton24'
      ImageIndex = 23
      OnClick = ToolButton24Click
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 838
    Width = 1724
    Height = 24
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    object HtTagNavigator1: THtTagNavigator
      Left = 0
      Top = 0
      Width = 545
      Height = 22
      Caption = 'HtTagNavigator1'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clSilver
      Font.Height = 16
      Font.Name = 'Courier New'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      HTML.Strings = (
        '<a id=0><b>h1</b></a>')
      Styles.Strings = (
        
          'a {text-decoration: none; color: #903050} a:hover {border: solid' +
          ' red 1px}')
      HighlightTextColor = 0
      Editor = E
      SelectionColor = '#FF207020'
    end
  end
  object E: THtmlEditor
    Left = 275
    Top = 57
    Width = 1449
    Height = 781
    Cursor = crIBeam
    Align = alClient
    Caption = 'E'
    Color = clWindow
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = 16
    Font.Name = 'Times New Roman'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 2
    TabStop = True
    HTML.Strings = (
      '<style>body {font-family: Arial;}'
      
        '  h1, h2, h3, h4 {color: #507090; font-family: '#39'Segoe UI'#39'; font-' +
        'weight: normal;}'
      '  dd {font-style: italic}'
      '  dt {color: navy; }'
      '</style>'
      '<h1>HTML Editor Library</h1>'
      '<blockquote>'
      
        '  <blockquote type="cite"><b><i>Note</i></b><i>: This document h' +
        'as been entirely created using&nbsp;the HTML Editor demo applica' +
        'tion.</i><i>&nbsp;</i></blockquote>'
      '</blockquote>'
      '<h2>Basic features</h2>'
      '<ul>'
      '  <li><b>WYSIWYG</b>&nbsp;editing.</li>'
      
        '  <li>Does not use IE or other libraries (<b>100%</b>&nbsp;<b>na' +
        'tive</b>&nbsp;Delphi code).</li>'
      
        '  <li>Supports all Delphi versions from <span style="color: #FF6' +
        '600;"><b>Delphi 6</b></span>&nbsp;to <b><span style="color: #FF6' +
        '600">XE8</span></b>.</li>'
      
        '  <li><b>Unicode</b>&nbsp;support for Delphi 6 - 2007 (requires ' +
        'TNTUnicode).</li>'
      '  <li><b>Scalable</b>&nbsp;(High DPI&nbsp; support).</li>'
      
        '  <li>Live <b>spellchecking</b>&nbsp;and <b>autocorrection</b>&n' +
        'bsp;(built-in support for <b>Addict</b>).</li>'
      '  <li>Full support for HTML tags and CSS&nbsp;properties.</li>'
      '  <li>Full access from Delphi code to DOM and Styles.</li>'
      '  <li>Images, lists, blocks, font styles</li>'
      
        '  <li>Copy from/paste to MS Word, browsers and other application' +
        's</li>'
      
        '  <li>Embedded <b>Markdown</b>&nbsp;and <b>Pascal</b>&nbsp;synta' +
        'x highlighting.</li>'
      '</ul>'
      '<h2>Getting started</h2>'
      
        '<p>To start using the editor simply drop a&nbsp;<b>THtmlEditor</' +
        'b>&nbsp;component on a form and set&nbsp;its HTML:TStrings prope' +
        'rty or call <span style="font-family: Courier New">Editor.HTML.L' +
        'oadfromFile</span>&nbsp;function in code.</p>'
      
        '<p>Don'#39't leave HTML&nbsp;blank, at least <span style="font-famil' +
        'y: '#39'Courier New'#39'">&lt;p>&amp;nbsp;&lt;/p></span>&nbsp;code is re' +
        'quired.</p>'
      
        '<p><b>THtmlEditor</b>&nbsp;is ready to use and most of&nbsp;it'#39's' +
        ' function are accessible via keyboard (f.e. Ctrl+B for <b>bold</' +
        'b>). </p>'
      '<h2>Using Editor commands</h2>'
      
        '<p><img align="right" src="file://stdactions.png"/>All basic com' +
        'mands are accessible via actions. Place&nbsp;an ActionList on th' +
        'e form and use the&nbsp;<b>New standard action</b>&nbsp;command ' +
        'to add actions from the HtmlEdit group. </p>'
      '<h3>The available pre-defined&nbsp;actions are:</h3>'
      
        '<p>&nbsp; &nbsp; THtActionNew - new document<br/>&nbsp; &nbsp; T' +
        'HtFileOpen,- open file.<br/>&nbsp; &nbsp; THtFileSaveAs,- save f' +
        'ile as.<br/>&nbsp; &nbsp; THtActionCopy - copy to clipboard<br/>' +
        '&nbsp; &nbsp; THtActionPaste -paste from clipboard.<br/>&nbsp; &' +
        'nbsp; THtActionPasteImage - paste image from clipboard.<br/>&nbs' +
        'p; &nbsp; THtActionFontBold - set&nbsp;font bold.<br/>&nbsp; &nb' +
        'sp; THtActionFontItalic - set&nbsp;font italic.<br/>&nbsp; &nbsp' +
        '; THtActionFontUnderline - set&nbsp;font underline.<br/>&nbsp; &' +
        'nbsp; THtActionFontStrikeout - set&nbsp;font strikeout.<br/>&nbs' +
        'p; &nbsp; THtActionSubscript - subscript.<br/>&nbsp; &nbsp; THtA' +
        'ctionSuperscript - superscript.<br/>&nbsp; &nbsp; THtActionAlign' +
        'Left - set paragraph alignment to left.<br/>&nbsp; &nbsp; THtAct' +
        'ionAlignRight - set paragraph alignment to right.<br/>&nbsp; &nb' +
        'sp; THtActionAlignCenter - set paragraph alignment to center.<br' +
        '/>&nbsp; &nbsp; THtActionUnorderedList - convert selection to un' +
        'ordered list.<br/>&nbsp; &nbsp; THtActionOrderedList - - convert' +
        ' '
      
        'selection to ordered list.<br/>&nbsp; &nbsp; THtActionIncreaseIn' +
        'dent - increase block or list indent.<br/>&nbsp; &nbsp; THtActio' +
        'nDecreaseIndent - decrease block or list indent.<br/>&nbsp; &nbs' +
        'p; THtActionAddUrl - convert selection to URL (link).<br/>&nbsp;' +
        ' &nbsp; THtActionSetHeader- convert current block to header (hea' +
        'der level are defined by ActionComponent tag).</p>'
      
        '<p>To control font name and size use <b>THtFontCombo</b>&nbsp;an' +
        'd <b>THtFontSizeC</b><b>ombo</b>&nbsp;components. Just place the' +
        'm on toolbar and set Editor property if there is more than one T' +
        'HtmlEditor component on form.</p>'
      '<p/>'
      '<h2>Basic Editor properties:</h2>'
      '<dl>'
      '  <dt>Doc: THtDocument</dt>'
      
        '  <dd>Current document object (see HTML Component Library docume' +
        'ntation)</dd>'
      '  <dt>Caret: THtCaret</dt>'
      '  <dd>Current caret positon and state</dd>'
      '  <dt>TextStyle: THtTextStyle</dt>'
      '  <dd>Current text styles (at caret)</dd>'
      '  <dt>OffsetX, OffsetY: integer</dt>'
      
        '  <dd>Offset (in screen pixels) of document (equal to negative s' +
        'crollbars positions)&nbsp;&nbsp;&nbsp;&nbsp;</dd>'
      '  <dt>DesignerElement: TElement</dt>'
      '  <dd>Highligted block element containing caret.</dd>'
      '  <dt>Scale: integer</dt>'
      
        '  <dd>Current document scale in&nbsp;percent.&nbsp; Default =100' +
        ' (%)</dd>'
      '  <dt>History: THtEditorStateStack;</dt>'
      '  <dd>Undo history</dd>'
      '</dl>'
      '<h2>Spellchecking</h2>'
      
        '<p>To use&nbsp;Addict library enable<span style="font-family: '#39'C' +
        'ourier New'#39'">&nbsp;$DEFINE ADDICT</span>&nbsp;in \VCL\htmlinc.in' +
        'c before installing the package. </p>'
      
        '<p>Add <b>TAddictSpell</b>&nbsp;component on the form and set <b' +
        '>THtmlEditor.AddictSpell</b>&nbsp;property.&nbsp; </p>'
      
        '<p>To use another spellchecking library you&nbsp;will&nbsp;need&' +
        'nbsp;to&nbsp;write handlers for&nbsp;the <b>OnSpellCheck</b>&nbs' +
        'p;and <b>OnWordCorrection</b>&nbsp;events.</p>'
      
        '<p>You can enable/disable live spellchecking and autocorrection ' +
        'by using&nbsp;the <b>Spellchecking</b>&nbsp;and <b>WordCorrectio' +
        'n</b>&nbsp;properties.</p>'
      '<h2>Text style functions</h2>'
      
        '<p>Many&nbsp;text style functions are accessible via&nbsp;the <b' +
        '>THtmlEditor.TextStyle</b>&nbsp;class.</p>'
      '<p>It has&nbsp;the following properties</p>'
      
        '<pre class="sourcecode"><code><b>  property</b>&nbsp;Bold: boole' +
        'an;'
      '&nbsp; <b>property</b>&nbsp;Italic: boolean;'
      '&nbsp; <b>property</b>&nbsp;Underline: boolean;'
      '&nbsp; <b>property</b>&nbsp;StrikeOut: boolean;'
      '&nbsp; <b>property</b>&nbsp;Subscript: boolean;'
      '&nbsp; <b>property</b>&nbsp;SuperScript: boolean;'
      '&nbsp; <b>property</b> FontName: <b>string</b>;'
      '&nbsp; <b>property</b>&nbsp;FontSize: integer;'
      '&nbsp; <b>property</b>&nbsp;Color: cardinal;'
      '&nbsp; <b>property</b>&nbsp;BGColor: cardinal;'
      '&nbsp; <b>property</b>&nbsp;TextTransform: TCSSTextTransform;'
      
        '&nbsp; <b>property</b>&nbsp;Alignment: THAlignment; <br/></code>' +
        '</pre>'
      
        '<p>Changing these properties will change style of current select' +
        'ion, or current word at cursor&nbsp; (if nothing is selected) or' +
        '&nbsp;style&nbsp;of&nbsp;subsequent text entered by user.&nbsp;<' +
        '/p>'
      '<h2>Changing&nbsp;document scale</h2>'
      
        '<p><strong pbzloc="126">THtmlEditor</strong> has a deicated prop' +
        'erty to make it simple to alter the scale of the document. Simpl' +
        'y alter <strong pbzloc="128">THtmlEditor.Scale</strong> and the ' +
        'document and its contents will be fully rescaled.&nbsp;</p>'
      
        '<p>For examaple, place TTrackBar on form, set its&nbsp;Position ' +
        'to 100 and Min/Max&nbsp; to 50-200.</p>'
      
        '<p>Add TrackBar.OnChange handler:<span style="color:#800000; fon' +
        't-weight:bold; "/></p>'
      
        '<pre><span color="navy"><b>procedure</b></span><span color="navy' +
        '"><b> </b></span>TForm1.TrackBar1Change(Sender: <span color="nav' +
        'y">tobject</span>);'
      '<span color="navy"><b>begin</b></span><span color="navy"><b>'
      '  </b></span>E.Scale:=TrackBar1.Position'
      '<span color="navy"><b>end</b></span>; </pre>'
      
        '<pre><span style="color:#800000; font-weight:bold; "/><span styl' +
        'e="color:#800080; "/></pre>'
      '<h2>Enabling Unicode for non-Unicode Delphi</h2>'
      
        '<p>To use Unicode in old Delphi you should have <b>TntUnicode</b' +
        '>&nbsp;library installed.</p>'
      
        '<p>Open /VCL/htmlinc.inc file,&nbsp;uncomment $WIDESTRINGS defin' +
        'e and recompile&nbsp;library package.</p>'
      '<h2>Adding&nbsp;images to document</h2>'
      '<p>To add image to document use</p>'
      
        '<pre style="color:#000000;background:#ffffff;"><pre><span style=' +
        '"color:#800000; font-weight:bold; "/><span color="navy"><b>funct' +
        'ion</b></span><span color="navy"><b>  </b></span>AddImageAtCurso' +
        'r(<span color="navy"><b>const</b></span><span color="navy"><b> <' +
        '/b></span>Url: <span color="navy">string</span>; AWidth: <span c' +
        'olor="navy">integer</span>=<span color="blue">0</span>; AHeight:' +
        ' <span color="navy">integer</span>=<span color="blue">0</span>; ' +
        '<span color="navy"><b>const</b></span><span color="navy"><b> </b' +
        '></span>Align: <span color="navy">string</span>=<span color="blu' +
        'e">'#39#39'</span>): TImageElement; <span style="color:#800080; "/></p' +
        're></pre>'
      
        '<p>To set image alignment&nbsp;use Align parameter - set it to '#39 +
        'right'#39' or '#39'left'#39'.</p>'
      '<p>To embed image to document use</p>'
      
        '<pre><span color="navy"><b>function</b></span><span color="navy"' +
        '/> AddImageAtCursor(<span color="navy"><b>const</b></span><span ' +
        'color="navy"><b> </b></span>ImageData: TBytes; Url: <span color=' +
        '"navy">string</span>=<span color="blue">'#39#39'</span>): TImageElemen' +
        't;<span color="navy"><b/></span> </pre>'
      '<h2>Working with Lists&nbsp;</h2>'
      
        '<pre><span color="navy"><b>procedure</b></span><span color="navy' +
        '"><b> </b></span>SetListStyle(<span color="navy"><b>const</b></s' +
        'pan><span color="navy"><b> </b></span>ListStyle: <span color="na' +
        'vy">string</span>);</pre>'
      
        '<p>Convert&nbsp;the current&nbsp;block&nbsp;to&nbsp;a list.&nbsp' +
        ';Set ListStyle to ul for unordered list or ol for ordered list.&' +
        'nbsp;</p>'
      
        '<pre><span color="navy"/><span color="navy"><b>procedure</b></sp' +
        'an><span color="navy"><b> </b></span>UnListSelection(<span color' +
        '="navy"><b>const</b></span><span color="navy"><b> </b></span>New' +
        'Tag: <span color="navy">string</span>=<span color="blue">'#39'p'#39'</sp' +
        'an>); </pre>'
      '<p>Convert the current list to paragraph.</p>'
      
        '<pre><span color="navy"><b>procedure</b></span><span color="navy' +
        '"><b> </b></span>IncreaseIdent; </pre>'
      
        '<p>&nbsp;Increase the&nbsp;indent of the current list item (crea' +
        'te sublist)</p>'
      
        '<pre><span color="navy"><b>procedure</b></span><span color="navy' +
        '"><b> </b></span>DecreaseIdent;</pre>'
      
        '<p>Decrease the indent of the current list item or remove the li' +
        'st style.</p>'
      '<h2>Caret moving</h2>'
      
        '<p>There is a comprehensive suite of methods for managing caret ' +
        'movement and positioning:&nbsp;</p>'
      
        '<pre><span color="navy"><b>   </b></span><span color="navy"><b>p' +
        'rocedure</b></span><span color="navy"><b> </b></span>CaretStart;'
      
        '   <span color="navy"><b>procedure</b></span><span color="navy">' +
        '<b> </b></span>CaretEnd;'
      
        '   <span color="navy"><b>procedure</b></span><span color="navy">' +
        '<b> </b></span>CaretLineStart;'
      
        '   <span color="navy"><b>procedure</b></span><span color="navy">' +
        '<b> </b></span>CaretLineEnd;'
      
        '   <span color="navy"><b>function</b></span><span color="navy"><' +
        'b>  </b></span>CaretNext: <span color="navy">boolean</span>;'
      
        '   <span color="navy"><b>function</b></span><span color="navy"><' +
        'b>  </b></span>CaretPrevious: <span color="navy">boolean</span>;'
      
        '   <span color="navy"><b>procedure</b></span><span color="navy">' +
        '<b> </b></span>CaretNextWord;'
      
        '   <span color="navy"><b>procedure</b></span><span color="navy">' +
        '<b> </b></span>CaretPreviousWord;'
      
        '   <span color="navy"><b>procedure</b></span><span color="navy">' +
        '<b> </b></span>CaretNextCell;'
      
        '   <span color="navy"><b>procedure</b></span><span color="navy">' +
        '<b> </b></span>CaretPreviousCell;'
      
        '   <span color="navy"><b>procedure</b></span><span color="navy">' +
        '<b> </b></span>CaretFirstCell;'
      
        '   <span color="navy"><b>procedure</b></span><span color="navy">' +
        '<b> </b></span>CaretLastCell;'
      
        '   <span color="navy"><b>function</b></span><span color="navy"><' +
        'b>  </b></span>CaretDown: <span color="navy">boolean</span>;'
      
        '   <span color="navy"><b>function</b></span><span color="navy"><' +
        'b>  </b></span>CaretUp: <span color="navy">boolean</span>;'
      
        '   <span color="navy"><b>procedure</b></span><span color="navy">' +
        '<b> </b></span>CaretPageUp;'
      
        '   <span color="navy"><b>procedure</b></span><span color="navy">' +
        '<b> </b></span>CaretPageDown;'
      
        '   <span color="navy"><b>procedure</b></span><span color="navy">' +
        '<b> </b></span>CarettoStartof(E: TElement);'
      
        '   <span color="navy"><b>procedure</b></span><span color="navy">' +
        '<b> </b></span>CarettoEndof(E: TElement);'
      
        '   <span color="navy"><b>procedure</b></span><span color="navy">' +
        '<b> </b></span>CaretParaStart;'
      
        '   <span color="navy"><b>procedure</b></span><span color="navy">' +
        '<b> </b></span>CaretParaEnd; </pre>'
      '<p/>'
      '<h2>Adding objects to document</h2>'
      
        '<p>There are functions and procedures to add various types of ob' +
        'jects into the current document.&nbsp;</p>'
      
        '<pre><span color="navy"/><span color="navy"><b>procedure</b></sp' +
        'an><span color="navy"><b> </b></span>AddChar(Key: <span color="n' +
        'avy">char</span>);</pre>'
      '<p>Add one char&nbsp;at caret position.</p>'
      
        '<pre><span color="navy"/><span color="navy"><b>procedure</b></sp' +
        'an><span color="navy"><b> </b></span>AddString(<span color="navy' +
        '"><b>const</b></span><span color="navy"><b> </b></span>Str: hstr' +
        'ing);</pre>'
      '<p>Add string at caret position.</p>'
      
        '<pre><span color="navy"/><span color="navy"><b>procedure</b></sp' +
        'an><span color="navy"><b> </b></span>AddHTMLAtCursor(<span color' +
        '="navy"><b>const</b></span><span color="navy"><b> </b></span>HTM' +
        'L: hstring);</pre>'
      
        '<p>Add HTML at caret position. If HTML contains block elements c' +
        'urrent block element will be split.</p>'
      
        '<pre><span color="navy"/><span color="navy"><b>function</b></spa' +
        'n><span color="navy"><b>  </b></span>AddPara: TElement;</pre>'
      '<p>Add paragraph at caret position.</p>'
      
        '<pre><span color="navy"/><span color="navy"><b>function</b></spa' +
        'n><span color="navy"><b>  </b></span>AddHR: TElement;</pre>'
      '<p>Add horizontal divider at caret position.</p>'
      
        '<pre><span color="navy"/><span color="navy"><b>function</b></spa' +
        'n><span color="navy"><b>  </b></span>AddLineBreak(AddAfter: TEle' +
        'ment=<span color="navy"><b>nil</b></span>): TElement; &nbsp;</pr' +
        'e>'
      '<p>Add line break at cursor or after AddAfter element.</p>'
      
        '<pre><span color="navy"><b>function</b></span><span color="navy"' +
        '><b>  </b></span>AddImageAtCursor(<span color="navy"><b>const</b' +
        '></span><span color="navy"><b> </b></span>ImageData: TBytes; Url' +
        ': <span color="navy">string</span>=<span color="blue">'#39#39'</span>)' +
        ': TImageElement; </pre>'
      '<p>Add&nbsp;embedded image at caret position.</p>'
      
        '<pre><span color="navy"/><span color="navy"><b>function</b></spa' +
        'n><span color="navy"/> AddImageAtCursor(<span color="navy"><b>co' +
        'nst</b></span><span color="navy"><b> </b></span>Url: <span color' +
        '="navy">string</span>; AWidth: <span color="navy">integer</span>' +
        '=<span color="blue">0</span>; AHeight: <span color="navy">intege' +
        'r</span>=<span color="blue">0</span>; <span color="navy"><b>cons' +
        't</b></span><span color="navy"><b> </b></span>Align: <span color' +
        '="navy">string</span>=<span color="blue">'#39#39'</span>): TImageEleme' +
        'nt; </pre>'
      '<p>Add image and set its alignment (left/right)</p>'
      '<h2>Selection</h2>'
      
        '<pre><span color="navy"/><span color="navy"><b>procedure</b></sp' +
        'an><span color="navy"><b> </b></span>SelectWordAtCursor; </pre>'
      '<p>Select word at caret position.</p>'
      
        '<pre><span color="navy"/><span color="navy"><b>procedure</b></sp' +
        'an><span color="navy"><b> </b></span>DeleteSelection(DeleteEmpty' +
        'Elements: <span color="navy">boolean</span>=true);</pre>'
      
        '<p>Delete selection. DeleteEmptyElements=true means that empty b' +
        'lock or inline element in selection will be deleted.</p>'
      
        '<pre><span color="navy"><b>procedure</b></span><span color="navy' +
        '"><b> </b></span>TagSelection(<span color="navy"><b>const</b></s' +
        'pan><span color="navy"><b> </b></span>Tag: <span color="navy">st' +
        'ring</span>; attributes: <span color="navy">string</span>=<span ' +
        'color="blue">'#39#39'</span>);</pre>'
      
        '<p>Wrap selected elements&nbsp;by tag.&nbsp;Additional attribute' +
        's could be added to tag.</p>'
      
        '<pre><span color="navy"/><span color="navy"><b>procedure</b></sp' +
        'an><span color="navy"><b> </b></span>UntagSelection(<span color=' +
        '"navy"><b>const</b></span><span color="navy"><b> </b></span>Tag:' +
        ' <span color="navy">string</span>; <span color="navy"><b>const</' +
        'b></span><span color="navy"><b> </b></span>attributes: <span col' +
        'or="navy">string</span>=<span color="blue">'#39#39'</span>);</pre>'
      '<p>Remove parent tag from selected elements.</p>'
      
        '<pre><span color="navy"><b>procedure</b></span><span color="navy' +
        '"><b> </b></span>Current.SelectPara;<br/></pre>'
      '<p>Select paragraph at caret position.</p>'
      '<h2>Caret context&nbsp;&nbsp;&nbsp;</h2>'
      
        '<pre><span color="navy"/><span color="navy"><b>function</b></spa' +
        'n><span color="navy"><b>  </b></span>CharAtCursor: <span color="' +
        'navy">char</span>;'
      
        '<span color="navy"><b>function</b></span><span color="navy"><b> ' +
        ' </b></span>WordAtCursor: hstring;</pre>'
      '<p>Get&nbsp;the&nbsp;character/word at caret position.</p>'
      
        '<pre><span color="navy"/><span color="navy"><b>function</b></spa' +
        'n><span color="navy"><b>  </b></span>CurrentIsText: <span color=' +
        '"navy">boolean</span>;</pre>'
      '<p>Check if the current element is a text element.</p>'
      
        '<pre><span color="navy"/><span color="navy"><b>function</b></spa' +
        'n><span color="navy"><b>  </b></span>CurrentText: TTextElement;&' +
        'nbsp;&nbsp;</pre>'
      '<p>Get the current text element.<br/></p>'
      '<p/>'
      '<h2>Keyboard shortcuts<span color="navy"><b/></span></h2>'
      '<dl>'
      '  <dt>Ctrl+Left/Right</dt>'
      '  <dd>Next/Previous word</dd>'
      '  <dt>Ctrl+Up/Down</dt>'
      '  <dd>Paragraph start/End or Next/Previous </dd>'
      '  <dt>Ctrl+Home/End</dt>'
      '  <dd>Start/End of document</dd>'
      '  <dt>Ctrl+Alt+1..5</dt>'
      '  <dd>Header 1..5</dd>'
      '  <dt>Ctrl+1, 2, 5</dt>'
      '  <dd>Line spacing 1, 2, 1.5</dd>'
      '  <dt>Ctrl+Shift+A</dt>'
      '  <dd>Upper case</dd>'
      '  <dt>Ctrl+Shift+K</dt>'
      '  <dd>Lower case</dd>'
      '  <dt>Ctrl+B</dt>'
      '  <dd>Bold</dd>'
      '  <dt>Ctrl+I</dt>'
      '  <dd>Italic</dd>'
      '  <dt>Ctrl+U</dt>'
      '  <dd>Underline</dd>'
      '  <dt>Ctrl+E</dt>'
      '  <dd>Center alignment</dd>'
      '  <dt>Ctrl+L</dt>'
      '  <dd>Left alignment</dd>'
      '  <dt>Ctrl+R </dt>'
      '  <dd>Right alignment</dd>'
      '  <dt>Ctrl+C/Ctrl+Ins</dt>'
      '  <dd>Copy to clipboard</dd>'
      '  <dt>Ctrl+V/Shift+Ins</dt>'
      '  <dd>Paste from clipboard</dd>'
      '  <dt>Ctrl+Z </dt>'
      '  <dd>Undo</dd>'
      '  <dt>Ctrl+M</dt>'
      '  <dd>Increase indent</dd>'
      '  <dt>Ctrl+Shift+M</dt>'
      '  <dd>Decrease indent</dd>'
      '  <dt>Ctrl+Alt+C</dt>'
      '  <dd>'#169'</dd>'
      '  <dt>Ctrl+Alt+R</dt>'
      '  <dd>'#174'</dd>'
      '  <dt>Ctrl+Alt+T</dt>'
      '  <dd>'#8482'</dd>'
      '  <dt>Ctrl+Alt+-</dt>'
      '  <dd>'#8212'</dd>'
      '  <dt>Ctrl+-</dt>'
      '  <dd>'#8211'</dd>'
      '  <dt>Ctrl+Shift++</dt>'
      '  <dd>Superscript</dd>'
      '  <dt>Ctrl++</dt>'
      '  <dd>Subscript&nbsp;</dd>'
      '  <dt>Shift+Enter</dt>'
      '  <dd>Soft line-break</dd>'
      '  <dd>&nbsp;</dd>'
      '</dl>'
      '<h2 style="">Autoreplace</h2>'
      '<p>Following&nbsp;sequences will be replaced</p>'
      '<ul>'
      '  <li>(c)&nbsp;-&nbsp;'#169'</li>'
      '  <li>(tm) - '#8482'</li>'
      '  <li>(r) - '#174'</li>'
      '  <li>'#8230' - '#8230' </li>'
      '  <li>&nbsp;* at line start - unordered list</li>'
      '  <li>1.&nbsp;&nbsp;at line start-&nbsp;orderd&nbsp;list </li>'
      '  <li>--&nbsp;- '#8212'</li>'
      '  <li>---+Enter - horizontal divider</li>'
      '</ul>'
      '<h2>Tag Navigator component</h2>'
      
        '<p><img align="right" src="file://htnavigator.png"/>Tag navigato' +
        'r component is&nbsp;used&nbsp;to show path to current element (f' +
        'rom document root) and highlight block element in document. Simp' +
        'ly place it on the form and set its width.</p>'
      
        '<p>To highlight block in document simply hover mouse on block na' +
        'me.</p>'
      '<p>&nbsp;</p>')
    OnGetImage = EGetImage
    Styles.Strings = (
      'body {margin: 8 8} '
      'td, th {resize: horizontal}'
      'img {draggable: true; resize: both}')
    TouchScroll = False
    HighlightTextColor = 0
    OnCaretMoved = ECaretMoved
    AfterLoad = EAfterLoad
    BlockHighlightColor = 1356914784
    Encoding = heDefault
    Options = [eoCaretVisible, eoAnimateCaret, eoEmbedDroppedImages]
    DefaultParaTag = 'p'
    IsControl = True
  end
  object ToolBar2: TToolBar
    Left = 0
    Top = 29
    Width = 1724
    Height = 28
    Caption = 'ToolBar2'
    Images = ImageList1
    TabOrder = 3
    object HtFontCombo1: THtFontCombo
      Left = 0
      Top = 2
      Width = 253
      Height = 24
      Style = csOwnerDrawFixed
      DropDownCount = 16
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemHeight = 18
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
        'Aharoni'
        'Algerian'
        'Andalus'
        'Angsana New'
        'AngsanaUPC'
        'Aparajita'
        'Arabic Transparent'
        'Arabic Typesetting'
        'Arial'
        'Arial Baltic'
        'Arial Black'
        'Arial CE'
        'Arial Cyr'
        'Arial CYR'
        'Arial Greek'
        'Arial Narrow'
        'Arial TUR'
        'Baskerville Old Face'
        'Batang'
        'BatangChe'
        'Bauhaus 93'
        'Bell MT'
        'Berlin Sans FB'
        'Berlin Sans FB Demi'
        'Bernard MT Condensed'
        'Bodoni MT Poster Compressed'
        'Book Antiqua'
        'Bookman Old Style'
        'Bookshelf Symbol 7'
        'Britannic Bold'
        'Broadway'
        'Browallia New'
        'BrowalliaUPC'
        'Brush Script MT'
        'Calibri'
        'Calibri Light'
        'Californian FB'
        'Cambria'
        'Cambria Math'
        'Candara'
        'Centaur'
        'Century'
        'Century Gothic'
        'Chiller'
        'Colonna MT'
        'Comic Sans MS'
        'Consolas'
        'Constantia'
        'Cooper Black'
        'Corbel'
        'Cordia New'
        'CordiaUPC'
        'Courier'
        'Courier New'
        'Courier New Baltic'
        'Courier New CE'
        'Courier New Cyr'
        'Courier New CYR'
        'Courier New Greek'
        'Courier New TUR'
        'DaunPenh'
        'David'
        'DFKai-SB'
        'DilleniaUPC'
        'DokChampa'
        'Dotum'
        'DotumChe'
        'Dubai'
        'Dubai Light'
        'Dubai Medium'
        'Ebrima'
        'Estrangelo Edessa'
        'EucrosiaUPC'
        'Euphemia'
        'FangSong'
        'Footlight MT Light'
        'Franklin Gothic Medium'
        'FrankRuehl'
        'FreesiaUPC'
        'Freestyle Script'
        'Gabriola'
        'Gadugi'
        'Garamond'
        'Gautami'
        'Georgia'
        'Gisha'
        'Gulim'
        'GulimChe'
        'Gungsuh'
        'GungsuhChe'
        'Harlow Solid Italic'
        'Harrington'
        'High Tower Text'
        'Impact'
        'Informal Roman'
        'IrisUPC'
        'Iskoola Pota'
        'JasmineUPC'
        'Jokerman'
        'Juice ITC'
        'KaiTi'
        'Kalinga'
        'Kartika'
        'Khmer UI'
        'KodchiangUPC'
        'Kokila'
        'Kristen ITC'
        'Kunstler Script'
        'Lao UI'
        'Latha'
        'Leelawadee'
        'Levenim MT'
        'LilyUPC'
        'Lucida Bright'
        'Lucida Calligraphy'
        'Lucida Console'
        'Lucida Fax'
        'Lucida Handwriting'
        'Lucida Sans'
        'Lucida Sans Typewriter'
        'Lucida Sans Unicode'
        'Magneto'
        'Malgun Gothic'
        'Mangal'
        'Marlett'
        'Matura MT Script Capitals'
        'Meiryo'
        'Meiryo UI'
        'Microsoft Himalaya'
        'Microsoft JhengHei'
        'Microsoft JhengHei UI'
        'Microsoft JhengHei '#1055#1086#1083#1091#1078#1080#1088#1085#1099#1081
        'Microsoft New Tai Lue'
        'Microsoft PhagsPa'
        'Microsoft Sans Serif'
        'Microsoft Tai Le'
        'Microsoft Uighur'
        'Microsoft YaHei'
        'Microsoft YaHei UI'
        'Microsoft YaHei '#1055#1086#1083#1091#1078#1080#1088#1085#1099#1081
        'Microsoft Yi Baiti'
        'MingLiU'
        'MingLiU_HKSCS'
        'MingLiU_HKSCS-ExtB'
        'MingLiU-ExtB'
        'Miriam'
        'Miriam Fixed'
        'Mistral'
        'Modern No. 20'
        'Mongolian Baiti'
        'Monospac821 BT'
        'Monotype Corsiva'
        'MoolBoran'
        'MS Gothic'
        'MS Mincho'
        'MS Outlook'
        'MS PGothic'
        'MS PMincho'
        'MS Reference Sans Serif'
        'MS Reference Specialty'
        'MS UI Gothic'
        'MT Extra'
        'MV Boli'
        'Narkisim'
        'Niagara Engraved'
        'Niagara Solid'
        'Nirmala UI'
        'NSimSun'
        'Nyala'
        'Old English Text MT'
        'Onyx'
        'Palatino Linotype'
        'Parchment'
        'Plantagenet Cherokee'
        'Playbill'
        'PMingLiU'
        'PMingLiU-ExtB'
        'Poor Richard'
        'Raavi'
        'Ravie'
        'Roboto'
        'Roboto Bk'
        'Roboto Cn'
        'Roboto Lt'
        'Roboto Medium'
        'Roboto Th'
        'Rod'
        'Sakkal Majalla'
        'Segoe Print'
        'Segoe Script'
        'Segoe UI'
        'Segoe UI Light'
        'Segoe UI Semibold'
        'Segoe UI Semilight'
        'Segoe UI Symbol'
        'Shonar Bangla'
        'Showcard Gothic'
        'Shruti'
        'SimHei'
        'Simplified Arabic'
        'Simplified Arabic Fixed'
        'SimSun'
        'SimSun-ExtB'
        'Snap ITC'
        'Stencil'
        'Sylfaen'
        'Symbol'
        'Tahoma'
        'Tempus Sans ITC'
        'Times New Roman'
        'Times New Roman Baltic'
        'Times New Roman CE'
        'Times New Roman Cyr'
        'Times New Roman CYR'
        'Times New Roman Greek'
        'Times New Roman TUR'
        'Traditional Arabic'
        'Trebuchet MS'
        'Tunga'
        'Utsaah'
        'Vani'
        'Verdana'
        'Vijaya'
        'Viner Hand ITC'
        'Vivaldi'
        'Vladimir Script'
        'Vrinda'
        'Webdings'
        'Wide Latin'
        'Wingdings'
        'Wingdings 2'
        'Wingdings 3'
        'ZWAdobeF')
      Editor = E
      LivePreview = False
      FavoriteFonts.Strings = (
        'Arial'
        'Calibri'
        'Courier New'
        'Segoe UI'
        'Tahoma'
        'Times New Roman'
        'Verdana')
      ShowFontHint = True
    end
    object HtFontSizeCombo1: THtFontSizeCombo
      Left = 253
      Top = 2
      Width = 60
      Height = 22
      Style = csOwnerDrawVariable
      DropDownCount = 30
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ItemHeight = 18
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
      Editor = E
      LivePreview = False
    end
    object HtTextColorCombo1: THtTextColorCombo
      Left = 313
      Top = 2
      Width = 67
      Height = 21
      Style = csOwnerDrawVariable
      DropDownCount = 30
      ItemHeight = 192
      ItemIndex = 0
      TabOrder = 2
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
          ' height: 12px; margin: -2px 2px 0px 2px;}'
        
          '.auto {color: navy; font-size: 13px; font-family: '#39'Arial'#39'; paddi' +
          'ng: 3px 3px}'
        '</style>'
        
          '<div class="colors auto"><div style="width: 14px; height: 14px; ' +
          'background-color:#507090;"></div><img src="30"/></div>')
      DropDownWidth = 190
      Images = ImageList1
      SelectedColor = -11505520
      Editor = E
      LivePreview = False
    end
    object HtBgColorCombo1: THtBgColorCombo
      Left = 380
      Top = 2
      Width = 64
      Height = 21
      Style = csOwnerDrawVariable
      DropDownCount = 30
      ItemHeight = 192
      ItemIndex = 0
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
          ' height: 11px; margin: 0px 2px 2px 2px;}'
        
          '.auto {color: navy; font-size: 13px; font-family: '#39'Arial'#39'; margi' +
          'n: 1px 2px 2px 2px;}'
        '</style>'
        
          '<div class="colors auto"><div style="width: 14px; height: 12px; ' +
          'background-color:rgba(0,0,0,0.0);"></div><img src="29"/></div>')
      DropDownWidth = 190
      Images = ImageList1
      Editor = E
      LivePreview = False
    end
    object HtBorderCombo1: THtBorderCombo
      Left = 444
      Top = 2
      Width = 74
      Height = 21
      Style = csOwnerDrawVariable
      DropDownCount = 30
      ItemHeight = 192
      ItemIndex = 0
      TabOrder = 4
      TabStop = False
      Text = 'z'
      Items.Strings = (
        'z')
      HTML.Strings = (
        
          '<style>body {min-height: 192px; font-size: 13px } .x {border: do' +
          'tted silver 1px; width:20px; height: 20px; position: absolute;}'
        
          '.x:hover, .lt:hover, .ma:hover {background: #ffea70; border-colo' +
          'r: darkorange}'
        '.x:active, .lt:active, .ma:active {background: #ffef90; }'
        '.ma {position: absolute; border: solid silver 1px; color: gray}'
        
          '.lt {width: 60px; height: 10px; position: absolute; border-left:' +
          ' none; border-top: none; border-right: none; border-color: silve' +
          'r; border-width: 1px;}'
        '.s  {box-shadow: 0 0 1 #ccc}'
        
          '.x, .ma {background: linear-gradient(top, #fff, #f5f5fe 50%, e0e' +
          '0ef 100%); }'
        '#all {border: solid silver 2px;}'
        '#none {border: dotted silver 1px;}'
        '#left {border-left: solid silver 2px;}'
        '#top {border-top: solid silver 2px;}'
        '#right {border-right: solid silver 2px;}'
        '#bottom {border-bottom: solid silver 2px;}'
        '#all:checked {border: solid darkorange 2px}'
        '#none:checked {border: dotted darkorange 1px}'
        '#left:checked {border-left: solid darkorange 2px;}'
        '#top:checked {border-top: solid darkorange 2px;}'
        '#right:checked {border-right: solid darkorange 2px;}'
        '#bottom:checked {border-bottom: solid darkorange 2px;}'
        '.lt:checked {border-color: darkorange}'
        
          '.ma:checked {border-color: darkorange; color: darkorange}.colors' +
          ' div {float: left; border: solid silver 1px; width: 12px; height' +
          ': 12px; margin: 0px 2px;}'
        
          ' .colors div:hover {z-index: 2; border-color: orange; aborder-wi' +
          'dth: 2px; box-shadow: 0px 0px 2px orange; }'
        ' .colors2 div {margin-top: -1px; margin-bottom: -1px}'
        ' .colors2 {clear: both}'
        
          ' .title {clear: both; background: #dde7ee; color: navy; font-siz' +
          'e: 13px; font-family: '#39'Arial'#39'; padding: 2px 3px; margin: 2px 0px' +
          '}'
        
          ' .auto {color: navy; font-size: 13px; font-family: '#39'Arial'#39'; padd' +
          'ing: 3px 3px}'
        
          ' .auto:hover {background: linear-gradient(top, #fff6d4, #ffe08c)' +
          '}'
        ' </style>'
        
          '<div id="all" bs="15" set="true" class="x s" style="left: 20px; ' +
          'top: 5px; "></div>'
        
          '<div id="none" bs="0" set="true" class="x s" style="left: 54px; ' +
          'top: 6px; "></div>'
        
          '<div id="left" bs="3" class="x" style="left: 10px; top: 70px;" >' +
          '</div>'
        
          '<div id="top" bs="0" class="x" style="left: 39px; top: 52px;" ><' +
          '/div>'
        
          '<div id="right" bs="1" class="x" style="left: 68px; top: 70px;" ' +
          '></div>'
        
          '<div id="bottom" bs="2" class="x" style="left: 39px; top: 88px;"' +
          ' ></div>'
        
          '<div id="s1" ls="2" w="1" class="lt" style="border-bottom-style:' +
          ' solid; left: 119px; top: 5px;" ></div>'
        
          '<div id="s2" ls="2" w="2" class="lt" style="border-bottom-style:' +
          ' solid; border-width: 2px; left: 119px; top: 20px;" ></div>'
        
          '<div id="s3" ls="2" w="3" class="lt" style="border-bottom-style:' +
          ' solid; border-width: 3px; left: 119px; top: 35px;" ></div>'
        
          '<div id="s4" ls="2" w="4" class="lt" style="border-bottom-style:' +
          ' solid; border-width: 4px; left: 119px; top: 50px;" ></div>'
        
          '<div id="s4" ls="2" w="5" class="lt" style="border-bottom-style:' +
          ' solid; border-width: 5px; left: 119px; top: 65px;" ></div>'
        
          '<div id="d1" ls="3" w="1" class="lt" style="border-bottom-style:' +
          ' dotted; left: 119px; top: 80px;" ></div>'
        
          '<div id="a1" ls="4" w="1" class="lt" style="border-bottom-style:' +
          ' dashed; left: 119px; top: 95px;" ></div>'
        
          '<div id="m1" p=0 class="ma" style="padding: -2px 2px; left: 11px' +
          '; top: 141px;" >A</div>'
        
          '<div id="m2" p=2 class="ma" style="padding: -1px 3px; left: 34px' +
          '; top: 139px;" >A</div>'
        
          '<div id="m3" p=5 class="ma" style="padding: 1px 5px; left: 60px;' +
          ' top: 135px;" >A</div>'
        
          '<div id="m4" p=8 class="ma" style="padding: 3px 6px; left: 90px;' +
          ' top: 131px;" >A</div>'
        
          '<div id="m5" p=12 class="ma" style="padding: 6px 8px; left: 122p' +
          'x; top: 125px;" >A</div>'
        ''
        
          '<div id="mp" class="ma s" style="color: gray; padding: 0px 5px; ' +
          'left: 159px; top: 127px;border: none; border-radius: 9px;font-si' +
          'ze: 18px" >+</div>'
        
          '<div id="r1" r=0 class="ma" style="padding: 0 3; left: 11px; top' +
          ': 165px;" >R</div>'
        
          '<div id="r2" r=3 class="ma" style="padding: 0 3; left: 39px; top' +
          ': 165px; border-radius: 3px;" >R</div>'
        
          '<div id="r3" r=5 class="ma" style="padding: 0 3; left: 67px; top' +
          ': 165px; border-radius: 5px;" >R</div>'
        
          '<div id="r4" r=7 class="ma" style="padding: 0 4; left: 94px; top' +
          ': 165px; border-radius: 7px;" >R</div>'
        
          '<div id="r5" r=9 class="ma" style="padding: 0 5; left: 124px; to' +
          'p: 165px; border-radius: 9px;" >R</div>'
        
          '<div id="rp" class="ma s" style="color: gray; padding: 0px 5px; ' +
          'left: 159px; top: 161px;border: none; border-radius: 9px;font-si' +
          'ze: 18px" >+</div>'
        
          '<div style="border-left: solid silver 1px; padding-left: 10px; p' +
          'osition: absolute; left: 190px; top:0; width: 200px; height: 190' +
          'px;"><div class="colors auto" id="auto"><div style="width: 14px;' +
          ' height: 14px; background-color: #000"/>Auto</div>'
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
        
          '<style>.colors {width: 14px;height: 10pt; margin: 1px 5px} .box ' +
          '{float:left;box-sizing:border-box;height:100%;width:100%;border:' +
          'dotted silver 1px;}</style><div class="colors"><div class="box">' +
          '</div></div>')
      DropDownWidth = 400
      Images = ImageList1
      Editor = E
      LivePreview = False
    end
  end
  object LeftPages: TPageControl
    Left = 0
    Top = 57
    Width = 272
    Height = 781
    ActivePage = TabSheet1
    Align = alLeft
    TabOrder = 4
    TabPosition = tpBottom
    Visible = False
    OnChange = LeftPagesChange
    object TabSheet1: TTabSheet
      Caption = 'Navigation'
      object TreePanel: THtPanel
        Left = 0
        Top = 0
        Width = 264
        Height = 755
        Align = alClient
        Caption = 'TreePanel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = 16
        Font.Name = 'Times'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        HorizontalScrollBar = hsbAuto
        HTML.Strings = (
          '<html/> ')
        OnElementClick = TreePanelElementClick
        Styles.Strings = (
          'body {background: white;   '
          
            '  font-family: Verdana; font-size: 9pt; color: #305090; padding:' +
            ' 3px 3px;}'
          'h1,h2,h3,h4,h5 {white-space: nowrap; cursor: pointer;  }'
          
            'h1:hover, h2:hover, h3:hover, h4:hover, h5:hover {text-decoratio' +
            'n: underline}'
          'h1 {font-size: 14pt}'
          'h2 {margin-left: 10px; font-size: 12pt}'
          'h3 {margin-left: 20px; font-size: 10pt}'
          'h4 {margin-left: 30px; font-size: 9pt}'
          'h5 {margin-left: 40px; font-size: 8pt}'
          ''
          ''
          '')
        VerticalScrollBar = hsbAlways
        HighlightTextColor = 0
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Search'
      ImageIndex = 1
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 264
        Height = 28
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        object SearchEdit: TEdit
          Left = 3
          Top = 2
          Width = 169
          Height = 21
          TabOrder = 0
          OnChange = SearchEditChange
        end
      end
      object SearchPanel: THtPanel
        Left = 0
        Top = 28
        Width = 264
        Height = 727
        Align = alClient
        Caption = 'ThumbPanel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = 16
        Font.Name = 'Times'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnUrlClick = SearchPanelUrlClick
        Styles.Strings = (
          'body {'
          ' background: white ;'
          ' Color: #202020;'
          ' font-size: 10pt;'
          ' font-face: Calibri;'
          ' padding: 5 5;'
          '}'
          'a {color: #202020; text-decoration: none;}'
          'a:hover {text-decoration: underline}'
          
            'h3 {text-align: center; color: #aaa; margin: 10 0 5 0; border-bo' +
            'ttom: solid #aaa 1px}'
          'span {color: #A09000; font-weight: bold}')
        VerticalScrollBar = hsbAlways
        HighlightTextColor = 0
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Changes'
      ImageIndex = 2
      object ChangesPanel: THtPanel
        Left = 0
        Top = 0
        Width = 264
        Height = 755
        Align = alClient
        Caption = 'ThumbPanel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = 16
        Font.Name = 'Times'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        Styles.Strings = (
          'body {'
          ' background: white ;'
          ' Color: #202020;'
          ' font-size: 11pt;'
          ' font-face: Calibri;'
          ' padding: 5 5;'
          '}'
          'div {margin: 10px 5px}'
          '.added {color: green}'
          '.deleted {color: maroon}'
          '.author {color: #202020 !important}'
          '')
        VerticalScrollBar = hsbAlways
        HighlightTextColor = 0
      end
    end
    object TabSheet4: TTabSheet
      Caption = 'CSS'
      ImageIndex = 3
      object CSSPanel: THtPanel
        Left = 0
        Top = 0
        Width = 264
        Height = 755
        Align = alClient
        Caption = 'CSSPanel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = 17
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        HorizontalScrollBar = hsbAlways
        Styles.Strings = (
          
            'body {font-family: '#39'Segoe UI'#39'; font-size: 10pt; background: whit' +
            'e}'
          '.propname {color: red}'
          '.propvalue {margin-left: 5px; color: blue}')
        VerticalScrollBar = hsbAlways
        HighlightTextColor = 0
      end
    end
  end
  object ImageList1: TImageList
    DrawingStyle = dsTransparent
    Left = 32
    Top = 88
    Bitmap = {
      494C0101250040002C0010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      000000000000360000002800000040000000A0000000010020000000000000A0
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
      000000000000000000000000000000000000000000000000000000000000CC66
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CC66
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CC66
      00000000000000000000CC660000CC660000CC660000CC660000CC6600000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CC66
      0000CC660000CC660000CC660000FFFFFF00FFFFFF00FFECCC00CC6600000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CC66
      00000000000000000000CC660000CC660000CC660000CC660000CC6600000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CC66
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CC66
      00000000000000000000CC660000CC660000CC660000CC660000CC6600000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CC66
      0000CC660000CC660000CC660000FFFFFF00FFFFFF00FFECCC00CC6600000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CC66
      00000000000000000000CC660000CC660000CC660000CC660000CC6600000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CC66
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC660000CC660000CC66
      0000CC660000CC66000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC660000FFFFFF00FFFF
      FF00FFECCC00CC66000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC660000CC660000CC66
      0000CC660000CC66000000000000000000000000000000000000000000000000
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
      00000000000000000000000000000000000000000000CC666600CC6600009933
      0000000000000000000000000000000000000000000000000000000000000000
      000099330000CC660000CC666600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000033666600CC9999000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC663300CC660000CC66
      0000CC660000000000000000000000000000000000000000000000000000CC66
      0000CC660000CC660000CC663300000000000000000000000000000000000000
      0000000000000000000000000000000000006699CC000099FF0033669900CC99
      9900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CC663300CC66
      0000CC660000CC66330000000000000000000000000000000000CC663300CC66
      0000CC660000CC66330000000000000000000000000000000000000000000000
      00000000000000000000000000000000000033CCFF0066CCFF003399FF003366
      9900CC9999000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC660000CC660000CC66
      0000CC660000CC6600000000000000000000CC660000CC660000CC660000CC66
      0000CC6600000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CC66
      3300CC660000CC660000CC9966000000000000000000CC996600CC660000CC66
      0000CC6633000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000066CCFF0066CCFF000099
      FF0033669900CC99990000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC660000FF660000FF66
      0000CC660000CC6600000000000000000000CC660000CC660000FF660000FF66
      0000CC6600000000000000000000000000000000000099330000CC660000CC66
      0000CC660000CC660000CC660000CC660000CC660000CC996600000000000000
      000099330000CC660000CC3300000000000000000000CC330000CC6600009933
      00000000000000000000CC996600CC660000CC660000CC660000CC660000CC66
      0000CC660000CC6600009933000000000000000000000000000066CCFF0033CC
      FF000099FF0033669900CC999900000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC660000000000000000
      0000CC660000FF6600000000000000000000FF660000CC660000000000000000
      0000CC66000000000000000000000000000000000000CC660000CC660000CC66
      0000CC660000CC660000CC660000CC660000CC660000CC663300000000000000
      0000CC999900CC660000CC660000CC996600CC996600CC660000CC6600000000
      00000000000000000000CC663300CC660000CC660000CC660000CC660000CC66
      0000CC660000CC660000CC6600000000000000000000000000000000000066CC
      FF0033CCFF003399CC00666666000000000099666600CC999900CCCC9900CC99
      990000000000000000000000000000000000000000000000000000000000FF66
      0000CC66000000000000000000000000000000000000CC660000FF6600000000
      00000000000000000000000000000000000000000000CC660000CC660000CC66
      0000CC66000099330000CC999900CC999900CC99990000000000000000000000
      00000000000099330000CC660000CC660000CC660000CC660000993300000000
      0000000000000000000000000000CC999900CC999900CC99990099330000CC66
      0000CC660000CC660000CC660000000000000000000000000000000000000000
      000066CCFF00C6D6EF0096969600A4A0A000FFECCC00FFFFCC00FFFFCC00FFFF
      CC00D7D7D700CC9999000000000000000000000000000000000000000000CC66
      0000000000000000000000000000000000000000000000000000CC6600000000
      00000000000000000000000000000000000000000000CC660000FF990000CC66
      0000CC660000CC660000CC996600000000000000000000000000000000000000
      000000000000CC663300CC660000CC330000CC330000CC660000CC6633000000
      00000000000000000000000000000000000000000000CC996600CC660000CC66
      0000CC660000FF990000CC660000000000000000000000000000000000000000
      000000000000C0C0C000CCCC9900FFECCC00FFFFCC00FFFFCC00FFFFCC00FFFF
      CC00F8F8F800F1F1F100CC999900000000000000000000000000FF660000FF66
      0000000000000000000000000000000000000000000000000000FF660000FF66
      00000000000000000000000000000000000000000000CC660000FF990000CC66
      0000CC660000CC660000CC660000CC6666000000000000000000000000000000
      000000000000CC663300CC660000CC330000CC330000CC660000CC6633000000
      000000000000000000000000000000000000CC666600CC660000CC660000CC66
      0000CC660000FF990000CC660000000000000000000000000000000000000000
      000000000000CC999900F0CAA600F0CAA600FFFFCC00FFFFCC00FFFFCC00F8F8
      F800FFFFFF00FFFFFF00CCCCCC000000000000000000FF660000CC6600000000
      000000000000000000000000000000000000000000000000000000000000CC66
      0000FF66000000000000000000000000000000000000CC660000FF990000CC99
      330000000000CC660000FF990000CC660000CC66330000000000000000000000
      000000000000CC330000CC660000CC660000CC660000CC660000CC3300000000
      0000000000000000000000000000CC663300CC660000FF990000CC6600000000
      0000CC993300FF990000CC660000000000000000000000000000000000000000
      000000000000F0CAA600FFFF9900FFCC9900FFFFCC00FFFFCC00F8F8F800FFFF
      FF00FFFFFF00F8F8F800FFECCC00CC99990000000000FF660000CC6600000000
      000000000000000000000000000000000000000000000000000000000000CC66
      0000FF66000000000000000000000000000000000000CC663300FF993300CC99
      33000000000000000000CC660000FF990000FF660000CC660000CC666600CC99
      6600CC660000CC660000CC660000CC996600CC996600CC660000CC660000CC66
      0000CC996600CC666600CC660000FF660000FF990000CC660000000000000000
      0000CC993300FF993300CC663300000000000000000000000000000000000000
      000000000000F0CAA600F0CAA600FFCC9900FFECCC00FFFFCC00FFFFCC00F8F8
      F800F8F8F800FFFFCC00FFFFCC00CC99990000000000FF660000CC6600000000
      000000000000000000000000000000000000000000000000000000000000CC66
      0000FF66000000000000000000000000000000000000CC663300FFCC6600CC66
      6600000000000000000000000000CC663300FF660000FF990000CC660000CC66
      0000CC660000CC66000099330000000000000000000099330000CC660000CC66
      0000CC660000CC660000FF990000FF660000CC66330000000000000000000000
      0000CC666600FFCC6600CC663300000000000000000000000000000000000000
      000000000000F0CAA600FFECCC00FFCC9900FFCC9900FFECCC00FFFFCC00FFFF
      CC00FFFFCC00FFFFCC00FFECCC00CC9999000000000000000000CC660000FF66
      0000000000000000000000000000000000000000000000000000FF660000CC66
      00000000000000000000000000000000000000000000CC996600CC9966000000
      000000000000000000000000000000000000CC999900CC660000CC660000CC66
      0000CC660000CC66330000000000000000000000000000000000CC663300CC66
      0000CC660000CC660000CC660000CC9999000000000000000000000000000000
      000000000000CC996600CC996600000000000000000000000000000000000000
      000000000000CC999900FFECCC00FFECCC00F0CAA600FFCC9900FFECCC00FFFF
      CC00FFFFCC00FFFFCC00D7D7D70000000000000000000000000000000000CC66
      0000CC660000FF660000FF660000FF660000FF660000CC660000CC6600000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F0CAA600FFFFFF00F8F8F800FFCC9900FFCC9900FFCC
      9900FFECCC00FFFFCC00CC999900000000000000000000000000000000000000
      0000FF660000CC660000CC660000CC660000CC660000FF660000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C0C0C000FFECCC00FFECCC00FFFF9900FFEC
      CC00F0CAA600CC99990000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CC999900CC999900F0CAA600F0CA
      A600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CC999900CC99
      9900CC999900CC999900CC999900CC999900CC999900CC999900CC999900CC99
      9900CC999900CC999900CC999900000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009933000099330000000000000000000000000000993300009933
      0000000000000000000000000000000000000000000000000000CC99990099FF
      FF0099FFFF0099FFFF0099FFFF0099FFFF0099FFFF0099FFFF0099FFFF0099FF
      FF0099FFFF0099FFFF00CC999900000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000066666600666666006666
      6600666666006666660066666600666666006666660066666600666666006666
      6600666666006666660066666600000000000000000000000000000000000000
      0000CC6600009933000099330000993300000000000099330000993300009933
      0000993300000000000000000000000000000000000000000000CC99990099FF
      FF0099FFFF004D4D4D0099FFFF0099FFFF0099FFFF0099FFFF0099FFFF0099FF
      FF0099FFFF0099FFFF00CC999900000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000086868600FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0086868600000000000000000000000000000000000000
      0000993300000000000000000000993300000000000099330000000000000000
      0000993300000000000000000000000000000000000000000000CC99990099FF
      FF0055555500868686004D4D4D0099FFFF0099FFFF0099FFFF0099FFFF0099FF
      FF0099FFFF0099FFFF00CC999900000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000086868600FFFFFF000066
      CC000066CC000066CC000066CC000066CC000066CC000066CC000066CC000066
      CC000066CC00FFFFFF0086868600000000000000000000000000000000000000
      000099330000993300000000000099330000000000009933000000000000CC66
      0000993300000000000000000000000000000000000000000000CC9999005555
      5500C0C0C00096969600868686004D4D4D0099FFFF0099FFFF0099FFFF009966
      000099FFFF0099FFFF00CC999900000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000086868600FFFFFF000066
      CC0000FFFF0000FFFF000066CC0000FFFF0000FFFF000066CC0000FFFF0000FF
      FF000066CC00FFFFFF0086868600000000000000000000000000000000000000
      0000CC6600009933000099330000993300009696960099330000993300009933
      00009933000000000000000000000000000000000000000000004D4D4D00CBCB
      CB0099999900C0C0C00096969600868686004D4D4D0099FFFF0099FFFF00FF66
      66009966000099FFFF00CC99990000000000CC660000CC660000CC660000CC66
      00000000000000000000000000000000000000000000CC660000CC660000CC66
      0000CC6600000000000000000000000000000000000099999900FFFFFF000066
      CC0000FFFF0000FFFF000066CC0000FFFF0000FFFF000066CC0000FFFF0000FF
      FF000066CC00FFFFFF0099999900000000000000000000000000000000000000
      000000000000CC66000099330000993300009966330099330000993300009933
      0000000000000000000000000000000000000000000055555500C0C0C0008080
      8000A4A0A000B2B2B200C0C0C00096969600868686003333330099FFFF00FF66
      6600CC66000099FFFF00CC9999000000000000000000CC660000996600000000
      0000000000000000000000000000000000000000000000000000CC6600009966
      0000000000000000000000000000000000000000000099999900FFFFFF000066
      CC000066CC000066CC000066CC000066CC000066CC000066CC000066CC000066
      CC000066CC00FFFFFF0099999900000000000000000000000000000000000000
      000000000000000000000000000099666600DDDDDD0055555500000000000000
      00000000000000000000000000000000000055555500CBCBCB00FFFFFF00C0C0
      C00080808000A4A0A00096969600C0C0C000969696008080800033333300FF66
      6600CC66330099FFFF00CC999900000000000000000000000000CC6600009966
      0000000000000000000000000000000000000000000000000000CC6600009966
      0000000000000000000000000000000000000000000099999900FFFFFF000066
      CC0000FFFF0000FFFF000066CC0000FFFF0000FFFF000066CC0000FFFF0000FF
      FF000066CC00FFFFFF0099999900000000000000000000000000000000000000
      0000000000000000000099666600DDDDDD0086868600CBCBCB00555555000000
      0000000000000000000000000000000000000000000055555500CBCBCB00FFFF
      FF00C0C0C000808080005F5F5F0077777700C0C0C0009696960077777700FF66
      6600FF33330099FFFF00CC99990000000000000000000000000000000000CC66
      0000CC660000CC660000CC660000CC660000CC660000CC660000CC6600009966
      00000000000000000000000000000000000000000000A4A0A000F8F8F8000066
      CC0000FFFF0000FFFF000066CC0000FFFF0000FFFF000066CC0000FFFF0000FF
      FF000066CC00F8F8F800A4A0A000000000000000000000000000000000000000
      0000000000000000000086868600DDDDDD0055555500CBCBCB00996666000000
      000000000000000000000000000000000000000000000000000055555500CBCB
      CB00F1F1F100777777003333330077777700CBCBCB00FF333300FF666600FF33
      330099FFFF0099FFFF00CC999900000000000000000000000000000000000000
      0000CC6600009966000000000000000000000000000000000000CC6600009966
      00000000000000000000000000000000000000000000A4A0A000F8F8F8000066
      CC000066CC000066CC000066CC000066CC000066CC000066CC000066CC000066
      CC000066CC00F8F8F800A4A0A000000000000000000000000000000000000000
      00000000000099666600DDDDDD00555555000000000077777700CBCBCB005555
      5500000000000000000000000000000000000000000000000000F0CAA6005555
      5500CBCBCB00F1F1F10033333300CBCBCB0086868600F0CAA600FF333300F0CA
      A600D7D7D700C0C0C000CC999900000000000000000000000000000000000000
      000000000000CC66000099660000000000000000000000000000CC6600009966
      00000000000000000000000000000000000000000000B2B2B200F1F1F1000066
      CC0000FFFF0000FFFF000066CC0000FFFF0000FFFF000066CC0000FFFF0000FF
      FF000066CC00F1F1F100B2B2B200000000000000000000000000000000000000
      0000000000008686860086868600000000000000000000000000777777009966
      6600000000000000000000000000000000000000000000000000F0CAA6006666
      660086868600CBCBCB004242420086868600FF33330099FFFF0099FFFF00CC99
      9900CC999900CC999900CC999900000000000000000000000000000000000000
      00000000000000000000CC660000996600000000000000000000CC6600009966
      00000000000000000000000000000000000000000000B2B2B200F1F1F1000066
      CC0000FFFF0000FFFF000066CC0000FFFF0000FFFF000066CC0000FFFF0000FF
      FF000066CC00F1F1F100B2B2B200000000000000000000000000000000000000
      000099666600DDDDDD005555550000000000000000000000000077777700CBCB
      CB00555555000000000000000000000000000000000000000000F0CAA6007777
      770099FFFF00868686004D4D4D00F0CAA60099FFFF0099FFFF00D7D7D700CC99
      660066CCFF003399CC00CC996600000000000000000000000000000000000000
      0000000000000000000000000000CC6600009966000000000000CC6600009966
      00000000000000000000000000000000000000000000B2B2B200DDDDDD000066
      CC000066CC000066CC000066CC000066CC000066CC000066CC000066CC000066
      CC000066CC00DDDDDD00B2B2B200000000000000000000000000000000000000
      0000777777005555550000000000000000000000000000000000000000007777
      7700996666000000000000000000000000000000000000000000FFCCCC008686
      860099FFFF00CBCBCB007777770099FFFF0099FFFF0099FFFF00D7D7D700CC99
      660066CCFF00CC99660000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CC66000099660000CC6600009966
      00000000000000000000000000000000000000000000B2B2B200DDDDDD00DDDD
      DD00DDDDDD00DDDDDD00DDDDDD00DDDDDD00DDDDDD00DDDDDD00DDDDDD00DDDD
      DD00DDDDDD00DDDDDD00B2B2B200000000000000000000000000000000000000
      0000555555000000000000000000000000000000000000000000000000000000
      0000777777000000000000000000000000000000000000000000F0CAA6009696
      9600868686009696960099FFFF0099FFFF0099FFFF0099FFFF00D7D7D700CC99
      6600CC9999000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC660000CC6600009966
      00000000000000000000000000000000000000000000B2B2B200B2B2B200B2B2
      B200B2B2B200B2B2B200B2B2B200B2B2B200B2B2B200B2B2B200B2B2B200B2B2
      B200B2B2B200B2B2B200B2B2B200000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F0CAA600F0CA
      A600F0CAA600F0CAA600F0CAA600F0CAA600F0CAA600F0CAA600C0C0C000CC99
      6600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CC6600009966
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000996666009966
      660099333300A4A0A000CBCBCB00CBCBCB00CBCBCB00CBCBCB00CBCBCB00A4A0
      A000993333009933330099666600000000000000000099999900777777006666
      6600777777007777770077777700777777007777770077777700777777007777
      7700777777006666660077777700969696000000000000000000CC999900CC99
      9900CC999900CC999900CC999900CC999900CC999900CC999900CC999900CC99
      9900CC999900CC999900CC999900000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC666600CC666600CC66
      6600CC66660086868600B2B2B200D7D7D700F8F8F800FFFFFF00F8F8F800C0C0
      C0009933330099333300CC666600996666009696960096969600868686008686
      8600868686008686860086868600868686008686860086868600868686008686
      8600868686008686860086868600777777000000000000000000CC999900FFEC
      CC00FFECCC00FFECCC00F0CAA600F0CAA600F0CAA600F0CAA600FFCC9900FFCC
      9900FFCC9900FFCC9900CC999900000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC666600CC666600CC66
      6600CC6666008686860099333300CC666600E3E3E300F8F8F800FFFFFF00C0C0
      C0009933330099333300CC666600996666009696960099CC990099CC990099CC
      990099CC990099CC990099CC990099CC990099CCCC0099CCCC0099CCCC0099CC
      CC0099FFCC0099CCCC0086868600666666000000000000000000CC999900FFEC
      CC00FFECCC00FFECCC00FFECCC00F0CAA600F0CAA600F0CAA600F0CAA600FFCC
      9900FFCC9900F0CAA600CC99990000000000FFCC6600FFCC6600FFCC6600FFCC
      6600FFCC6600FFCC6600FFCC6600FFCC6600FFCC6600FFCC6600FFCC6600FFCC
      6600FFCC6600FFCC6600FFCC6600FFCC660000000000CC666600CC666600CC66
      6600CC666600969696009933330099333300C0C0C000F1F1F100FFFFFF00FFCC
      CC009933330099333300CC666600996666009999990033993300339933003399
      3300339933003399330033993300339966006699660066CC990066CCCC0099FF
      FF0099FFFF0099FFCC0086868600666666000000000000000000CC999900F1F1
      F100FFECCC00FFECCC00FFECCC00FFECCC00F0CAA600F0CAA600F0CAA600F0CA
      A600FFCC9900F0CAA600CC99990000000000FFCC6600FFFFFF00FFFFFF00FFCC
      6600FFCC9900FFCC9900FFECCC00FFECCC00FFECCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC00F1F1F100FFCC660000000000CC666600CC666600CC66
      6600CC666600CC9999009933330099333300A4A0A000D7D7D700FFFFFF00FFCC
      CC009933330099333300CC666600996666009999990000660000003300000066
      000000660000006600000066000000660000003300000066000066CC660099FF
      FF0099FFFF0099FFFF0086868600666666000000000000000000CC999900F1F1
      F100FFECCC00FFECCC00FFECCC00FFECCC00F0CAA600F0CAA600F0CAA600F0CA
      A600F0CAA600FFCC9900CC99990000000000FFCC6600FFFFFF00FFFFFF00FFCC
      6600FFCC9900FFCC9900FFECCC00FFECCC00FFECCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC00F1F1F100FFCC660000000000CC666600CC666600CC66
      6600CC666600CC999900CC999900CC99990096969600B2B2B200FFCCCC00CC99
      99009933330099333300CC66660099666600A4A0A00000330000003300000033
      000000330000003300000033000000330000003300000066000066CC990099FF
      CC0066FF990066CC990086868600666666000000000000000000C0C0C000FFFF
      FF00F1F1F100FFECCC00FFECCC00FFECCC00FFECCC00FFECCC00F0CAA600F0CA
      A600F0CAA600F0CAA600CC99990000000000FFCC6600FFFFFF00FFFFFF00FFCC
      6600FFCC9900FFCC9900FFECCC00FFECCC00FFECCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC00F1F1F100FFCC660000000000CC666600CC666600CC66
      6600CC666600CC666600CC666600CC666600CC666600CC666600CC666600CC66
      6600CC666600CC666600CC66660099666600A4A0A00000660000006600000033
      0000003300000033000000330000006600003399330033CC660066CC660099CC
      3300CC993300CC99330096969600666666000000000000000000C0C0C000FFFF
      FF00F8F8F800F1F1F100FFECCC00FFECCC00FFECCC00FFECCC00FFECCC00F0CA
      A600F0CAA600F0CAA600CC99990000000000FFCC6600FFCC6600FFCC6600FFCC
      6600FFCC9900FFCC9900FFECCC00FFECCC00FFECCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC00F1F1F100FFCC660000000000CC666600CC666600CC66
      6600CC999900CC999900CC999900CC999900CC999900CC999900CC999900CC99
      9900CC999900CC999900CC66660099666600B2B2B20033993300339933000066
      00000033000000330000006600003399330099CC33009999330099993300CC99
      0000FF990000FF99000096969600666666000000000000000000C0C0C000FFFF
      FF00F8F8F800F8F8F800FFECCC00FFECCC00FFECCC00FFECCC00FFECCC00FFEC
      CC00F0CAA600F0CAA600CC99990000000000FF996600FFFFFF00FFFFFF00FF99
      6600FFCC9900FFCC9900FFECCC00FFECCC00FFECCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC00F1F1F100FF99660000000000CC66660099663300D7D7
      D700F8F8F800F1F1F100F8F8F800F8F8F800F8F8F800F8F8F800F8F8F800F8F8
      F800F8F8F800CBCBCB00CC66660099666600B2B2B20066CC660066CC66000080
      000000660000006600000066000066660000CC660000CC660000CC660000CC66
      0000CC660000CC66000096969600666666000000000000000000C0C0C000FFFF
      FF00FFFFFF00F8F8F800F8F8F800F1F1F100FFECCC00FFECCC00FFECCC00FFEC
      CC00F0CAA600F0CAA600CC99990000000000FF996600FFFFFF00FFFFFF00FF99
      6600FFCC9900FFCC9900FFECCC00FFECCC00FFECCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC00F1F1F100FF99660000000000CC666600CC663300DDDD
      DD00F8F8F800F1F1F100F1F1F100F1F1F100F1F1F100F1F1F100F1F1F100F1F1
      F100F8F8F800CBCBCB00CC66660099666600B2B2B2003399330033CC33003399
      0000669933003399330099993300CC993300CC663300CC660000CC330000CC33
      0000CC660000CC66000096969600666666000000000000000000F0CAA600FFFF
      FF00FFFFFF00FFFFFF00F8F8F800F1F1F100FFECCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00F0CAA600CC99990000000000FF996600FFFFFF00FFFFFF00FF99
      6600FFCC9900FFCC9900FFECCC00FFECCC00FFECCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC00F1F1F100FF99660000000000CC666600CC663300DDDD
      DD00F1F1F100D7D7D700D7D7D700D7D7D700D7D7D700D7D7D700D7D7D700D7D7
      D700F1F1F100CBCBCB00CC66660099666600C0C0C00099CC330099CC330099CC
      6600FFCC9900FFCC9900FFFF9900FFFF9900FFCC6600CC993300CC663300CC66
      3300993300009933000096969600666666000000000000000000F0CAA600FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00F8F8F800F1F1F100FFECCC00FFECCC00FFEC
      CC00D7D7D700C0C0C000CC99990000000000FF993300FFFFFF00FFFFFF00FF99
      3300FFCC9900FFCC9900FFECCC00FFECCC00FFECCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC00F1F1F100FF99330000000000CC666600CC663300DDDD
      DD00F1F1F100D7D7D700DDDDDD00DDDDDD00DDDDDD00DDDDDD00DDDDDD00D7D7
      D700F1F1F100CBCBCB00CC66660099666600C0C0C000FFCC9900FFCC6600FFCC
      6600FFCC6600FFCC6600FFCC6600FFCC6600FFCC6600FFFF9900FFFFCC00FFEC
      CC00CC9966009966330096969600666666000000000000000000F0CAA600FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F8F8F800F8F8F800FFECCC00CC99
      9900CC999900CC999900CC99990000000000FF993300FF993300FF993300FF99
      3300FF993300FF993300FF993300FF993300FF993300FF993300FF993300FF99
      3300FF993300FF993300FF993300FF99330000000000CC666600CC663300DDDD
      DD00F1F1F100E3E3E300E3E3E300E3E3E300E3E3E300E3E3E300E3E3E300E3E3
      E300F1F1F100CBCBCB00CC66660099666600CBCBCB00FFCC9900FFCC9900FFCC
      3300FF993300FFCC3300FFCC6600FFCC3300FFCC6600FFCC9900FFECCC00FFEC
      CC00FFFFCC00FFECCC0086868600666666000000000000000000F0CAA600FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D7D7D700CC99
      6600FFCC6600FF993300CC99660000000000FF993300FFFFFF00FFFFFF00FF99
      3300FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FF993300FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FF99330000000000CC666600CC663300DDDD
      DD00F1F1F100D7D7D700D7D7D700D7D7D700D7D7D700D7D7D700D7D7D700D7D7
      D700F1F1F100CBCBCB00CC66660099666600CBCBCB00F0CAA600F0CAA600FFCC
      9900FFCC9900F0CAA600F0CAA600F0CAA600F0CAA600FFCC9900F0CAA600F0CA
      A600FFCC9900F0CAA60086868600777777000000000000000000FFCCCC00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D7D7D700CC99
      6600FFCC6600CC9966000000000000000000FF993300FFFFFF00FFFFFF00FF99
      3300FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FF993300FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FF99330000000000CC666600CC663300D7D7
      D700F8F8F800F1F1F100F1F1F100F1F1F100F1F1F100F1F1F100F1F1F100F1F1
      F100F8F8F800CBCBCB00CC66660099666600CBCBCB00F0CAA600F0CAA600F0CA
      A600F0CAA600F0CAA600F0CAA600F0CAA600F0CAA600F0CAA600F0CAA600F0CA
      A600FFCC9900CCCC990096969600A4A0A0000000000000000000F0CAA600F8F8
      F800F8F8F800F8F8F800F8F8F800F8F8F800F8F8F800F8F8F800D7D7D700CC99
      6600CC999900000000000000000000000000FF993300FF993300FF993300FF99
      3300FF993300FF993300FF993300FF993300FF993300FF993300FF993300FF99
      3300FF993300FF993300FF993300FF993300000000000000000099663300C0C0
      C000D7D7D700CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCC
      CC00D7D7D700CC9999009933330000000000C0C0C000C0C0C000C0C0C000C0C0
      C000B2B2B200B2B2B200B2B2B200B2B2B200B2B2B200B2B2B200A4A0A000A4A0
      A000A4A0A0009999990099999900000000000000000000000000F0CAA600F0CA
      A600F0CAA600F0CAA600F0CAA600F0CAA600F0CAA600F0CAA600C0C0C000CC99
      6600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000996666009966
      6600996666009966660099666600996666009966660099666600996666009966
      6600996666009966660099666600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000055555500FFEC
      CC00F0CAA600F0CAA600F0CAA600FFCC9900FFCC9900FFCC9900FFCC6600FFCC
      9900FFCC9900FFCC990099666600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B7886700E19C
      6500E0996100D18D580000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000666699000066CC006666
      9900FFECCC00F0CAA600F0CAA600F0CAA600FFCC9900FFCC9900FFCC9900FFCC
      6600FFCC6600FFCC990099666600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C2B8B300B18D
      770000000000CBC4C100E1DFDE0000000000CC320000CC320000CC320000CC32
      0000CC320000CC320000CC320000CC320000CC320000CC320000CC320000CC32
      0000CC320000000000000000000000000000CC320000CC320000CC320000CC32
      0000CC320000CC320000CC320000CC320000CC320000CC320000CC320000CC32
      0000CC32000000000000000000000000000000000000000000003399FF000066
      CC0077777700FFECCC00F0CAA600F0CAA600F0CAA600FFCC9900FFCC9900FFCC
      9900FFCC6600FFCC990099666600000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B39C
      8D00C18D6600D5D1CF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000996666003399
      FF000066CC0066669900FFECCC00F0CAA600F0CAA600F0CAA600FFCC9900FFCC
      9900FFCC9900FFCC990099666600000000000000000000000000646464005E5E
      5E007D7D7D00CFCFCF004F4F4F004A4A4A004747470044444400CECECE000000
      0000C3936D00CC966900000000000000000000000000000000005E5E5E000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000005E5E
      5E00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000099666600F8F8
      F8003399FF003366990099666600996666009966660099666600CC999900FFCC
      9900FFCC9900FFCC990099666600000000000000000000000000000000007878
      780098989800000000007A7A7A003030300021212100CECECE00B9977C00E1E0
      DF00B49F9000E7AE7E00000000000000000000000000000000005E5E5E005E5E
      5E00000000000000000000000000FF650000CC650000CC650000CC320000CC32
      0000CC32000000000000000000000000000000000000000000005E5E5E005E5E
      5E00000000000000000000000000FF650000CC650000CC650000CC320000CC32
      0000CC320000000000000000000000000000000000000000000099666600FFFF
      FF00F1F1F10096969600CC999900F0CAA600F0CAA600CCCC9900CC996600CC99
      9900FFCC9900FFCC990099666600000000000000000000000000000000000000
      00006464640098989800393939002E2E2E00C0C0C00000000000E1E0DF00C59E
      7A00DBAB8100B5A0910000000000000000005E5E5E005E5E5E0065CC650065CC
      99005E5E5E000000000000000000FF650000FF650000FF650000FF650000FF65
      0000FF650000000000000000000000000000000000005E5E5E0065CC650065CC
      99005E5E5E005E5E5E0000000000FF650000FF650000FF650000FF650000FF65
      0000FF6500000000000000000000000000000000000000000000CC996600FFFF
      FF00F8F8F80099996600F0CAA600FFECCC00FFECCC00FFFFFF00CCCC99009966
      6600F0CAA600FFCC990099666600000000000000000000000000000000000000
      00000000000044444400424242007D7D7D000000000000000000000000000000
      0000000000000000000000000000000000005E5E5E0065FF650065FF650065CC
      990000CC00005E5E5E0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000005E5E5E0065FF650065CC990000CC
      000000CC00005E5E5E0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CC996600FFFF
      FF00FFFFFF0099666600EAEAEA00EAEAEA00FFECCC00F8F8F800F0CAA6009966
      6600F0CAA600F0CAA60099666600000000000000000000000000000000000000
      0000898989004F4F4F0044444400000000000000000000000000000000000000
      0000000000000000000000000000000000005E5E5E005E5E5E0065CC990000CC
      00005E5E5E000000000000000000FF650000CC650000CC650000CC320000CC32
      0000CC320000CC320000CC320000CC320000000000005E5E5E0065FF650065CC
      99005E5E5E005E5E5E0000000000FF650000CC650000CC650000CC320000CC32
      0000CC320000CC320000CC320000CC3200000000000000000000CC996600FFFF
      FF00FFFFFF00CC999900CCCCCC00F1F1F100EAEAEA00FFFFCC00F0CAA6009966
      6600F0CAA600F0CAA6009966660000000000000000000000000000000000C4C4
      C4005D5D5D00575757009C9C9C00646464000000000000000000000000000000
      00000000000000000000000000000000000000000000000000005E5E5E005E5E
      5E00000000000000000000000000FF650000FF650000FF650000FF650000FF65
      0000FF650000FF650000FF650000FF65000000000000000000005E5E5E005E5E
      5E00000000000000000000000000FF650000FF650000FF650000FF650000FF65
      0000FF650000FF650000FF650000FF6500000000000000000000CC996600FFFF
      FF00FFFFFF00C0C0C000CC999900CCCCCC00EAEAEA00F0CAA600CC999900CC99
      6600F0CAA600A4A0A00099666600000000000000000000000000B8B8B8006C6C
      6C00626262008B8B8B00000000009191910078787800DEDEDE00000000000000
      00000000000000000000000000000000000000000000000000005E5E5E000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000005E5E
      5E00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CC996600FFFF
      FF00FFFFFF00FFFFFF00C0C0C000CC9999009966660099996600CC9999009966
      6600996666009966660099666600000000000000000000000000808080007D7D
      7D007A7A7A0076767600DFDFDF006E6E6E006868680064646400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CC996600FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C0C0C0009966
      6600FF996600FF993300CC663300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CC320000CC320000CC320000CC32
      0000CC320000CC320000CC320000CC320000CC320000CC320000CC320000CC32
      0000CC320000000000000000000000000000CC320000CC320000CC320000CC32
      0000CC320000CC320000CC320000CC320000CC320000CC320000CC320000CC32
      0000CC3200000000000000000000000000000000000000000000FF996600FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CCCCCC009966
      6600FFCC6600CC66660000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF996600F1F1
      F100F1F1F100F1F1F100F1F1F100F1F1F100F1F1F100F1F1F100C0C0C0009966
      6600CC9966000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF996600CC99
      6600CC996600CC996600CC996600CC996600CC996600CC996600CC9966009966
      6600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CC99990099656500996565009965650099656500996565009965
      650099656500996565009965650000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004C4C4C004C4C4C000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CC999900F1F1F100EAEAEA00EAEAEA00EAEAEA00EAEAEA00EAEA
      EA00EAEAEA00FFECCC009965650000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000004C4C4C005E5E5E005E5E5E004C4C
      4C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CC999900EAEAEA00FFECCC00FFECCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC009965650000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CC996500CC99
      6500CC996500CC996500FFFFFF00FFFFFF000000000000000000646464005E5E
      5E007D7D7D00CFCFCF004F4F4F004A4A4A004747470044444400CECECE000000
      000000000000000000000000000000000000CC999900B2B2B2005E5E5E004C4C
      4C00000000004C4C4C004C4C4C004C4C4C005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E005E5E5E00CC999900000000000000000000000000000000000000
      000000000000CC999900F1F1F100FFCC9900FFCC9900FFCC9900FFCC9900FFCC
      9900FFCC9900FFECCC009965650000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0CAA600CC99
      6500FFECCC00FFECCC00FFFFFF00FFFFFF000000000000000000000000007878
      780098989800000000007A7A7A003030300021212100CECECE00000000000000
      00000000000000000000000000000000000000000000CC999900CC9999000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC999900996565009965
      650099656500CC999900F8F8F800FFECCC00FFECCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC009965650000000000FFFFFF00FFFFFF004C4C4C004141
      410038383800FFFFFF00282828001B1B1B001515150015151500C0C0C000F0CA
      A600CC996500FFECCC00FFFFFF00FFFFFF000000000000000000000000000000
      00006464640098989800393939002E2E2E00C0C0C00000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC999900F1F1F100EAEA
      EA00EAEAEA00CC999900F8F8F800FFECCC00FFECCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC009965650000000000FFFFFF00FFFFFF00FFFFFF009696
      9600B2B2B200FFFFFF00C0C0C0002828280038383800F1F1F100FFFFFF00FFFF
      FF00F0CAA600CC996500FFFFFF00FFFFFF000000000000000000000000000000
      00000000000044444400424242007D7D7D000000000000000000000000000000
      000000000000000000000000000000000000000000004C4C4C004C4C4C000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC999900EAEAEA00FFEC
      CC00FFECCC00CC999900FFFFFF00FFCC9900FFCC9900FFCC9900FFCC9900FFCC
      9900FFCC9900E3E3E3009965650000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0080808000C0C0C0004C4C4C0032323200C0C0C000FFFFFF00CC996500F0CA
      A600FF996500CC996500FFFFFF00FFFFFF000000000000000000000000000000
      0000898989004F4F4F0044444400000000000000000000000000000000000000
      0000000000000000000000000000000000004C4C4C005E5E5E005E5E5E004C4C
      4C00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC999900F1F1F100FFCC
      9900FFCC9900CC999900FFFFFF00FFECCC00FFECCC00FFECCC00FFECCC00FFEC
      CC00F1F1F100E3E3E3009965650000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00F1F1F100545454004141410096969600FFFFFF00FFFFFF00FFECCC00CC99
      6500CC996500FFECCC00FFFFFF00FFFFFF00000000000000000000000000C4C4
      C4005D5D5D00575757009C9C9C00646464000000000000000000B7886700E19C
      6500E0996100D18D58000000000000000000CC999900B2B2B2005E5E5E004C4C
      4C00000000004C4C4C004C4C4C004C4C4C005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E005E5E5E00CC9999000000000000000000CC999900F8F8F800FFEC
      CC00FFECCC00CC999900FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E3E3
      E300CBCBCB00B2B2B200CC99650000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00CBCBCB005454540054545400F1F1F100FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000B8B8B8006C6C
      6C00626262008B8B8B00000000009191910078787800DEDEDE00C2B8B300B18D
      770000000000CBC4C100E1DFDE000000000000000000CC999900CC9999000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC999900F8F8F800FFEC
      CC00FFECCC00CC999900FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CC99
      9900CC999900CC999900CC99990000000000FFFFFF00FFFFFF00FFFFFF00F1F1
      F100767676005E5E5E00B2B2B20086868600FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000808080007D7D
      7D007A7A7A0076767600DFDFDF006E6E6E00686868006464640000000000B39C
      8D00C18D6600D5D1CF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC999900FFFFFF00FFCC
      9900FFCC9900CC999900FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CC99
      9900FFCC6500CC9965000000000000000000FFFFFF00FFFFFF00FFFFFF00A4A0
      A00076767600B2B2B200FFFFFF00C0C0C00096969600FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C3936D00CC9669000000000000000000000000004C4C4C004C4C4C000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC999900FFFFFF00FFEC
      CC00FFECCC00CC999900CC999900CC999900CC999900CC999900CC999900CC99
      9900CC999900000000000000000000000000FFFFFF00FFFFFF00969696008686
      86008080800076767600D7D7D7005E5E5E00545454004C4C4C00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B9977C00E1E0
      DF00B49F9000E7AE7E0000000000000000004C4C4C005E5E5E005E5E5E004C4C
      4C00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC999900FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00E3E3E300CBCBCB00B2B2B200CC9965000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000E1E0DF00C59E
      7A00DBAB8100B5A091000000000000000000CC999900B2B2B2005E5E5E004C4C
      4C00000000004C4C4C004C4C4C004C4C4C005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E005E5E5E00CC9999000000000000000000CC999900FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00CC999900CC999900CC999900CC9999000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC999900CC9999000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC999900FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00CC999900FFCC6500CC996500000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CC999900CC999900CC99
      9900CC999900CC999900CC999900CC999900CC99990000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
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
      0000000000000000000000000000000000009932320099323200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF99000000000000FF99
      000000000000FF99000000000000FF99000000000000FF99000000000000FF99
      00000000000099323200000000000000000000000000FF99000000000000FF99
      000000000000FF99000000000000FF99000000000000FF99000000000000FF99
      000000000000FF9900000000000000000000000000009932320000000000FF99
      000000000000FF99000000000000FF99000000000000FF99000000000000FF99
      000000000000FF99000000000000000000000000000000000000993232000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009932320000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000099323200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000099323200000000000000
      0000000000004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C
      4C004C4C4C00CC999900000000000000000000000000FF990000000000000000
      0000000000000000000000000000FF9900000000000000000000000000000000
      00000000000099323200000000000000000000000000FF990000000000000000
      0000000000000000000000000000FF9900000000000000000000000000000000
      000000000000FF99000000000000000000000000000099323200000000000000
      0000000000000000000000000000FF9900000000000000000000000000000000
      000000000000FF99000000000000000000009932320099323200993232000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009932320000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000099323200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF990000000000000000
      0000000000000000000000000000FF9900000000000000000000000000000000
      00000000000099323200000000000000000000000000FF990000000000000000
      0000000000000000000000000000FF9900000000000000000000000000000000
      000000000000FF99000000000000000000000000000099323200000000000000
      0000000000000000000000000000FF9900000000000000000000000000000000
      000000000000FF99000000000000000000009932320099323200993232000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009932320000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000099323200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000099323200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF99000000000000FF99
      000000000000FF99000000000000FF99000000000000FF99000000000000FF99
      00000000000099323200000000000000000000000000FF99000000000000FF99
      000000000000FF99000000000000FF99000000000000FF99000000000000FF99
      000000000000FF9900000000000000000000000000009932320000000000FF99
      000000000000FF99000000000000FF99000000000000FF99000000000000FF99
      000000000000FF99000000000000000000000000000000000000993232000000
      0000000000004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C
      4C004C4C4C00CC99990000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009932320000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000099323200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000009932320099323200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF990000000000000000
      0000000000000000000000000000FF9900000000000000000000000000000000
      00000000000099323200000000000000000000000000FF990000000000000000
      0000000000000000000000000000FF9900000000000000000000000000000000
      000000000000FF99000000000000000000000000000099323200000000000000
      0000000000000000000000000000FF9900000000000000000000000000000000
      000000000000FF99000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009932320000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000099323200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000009932320099323200993232000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF990000000000000000
      0000000000000000000000000000FF9900000000000000000000000000000000
      00000000000099323200000000000000000000000000FF990000000000000000
      0000000000000000000000000000FF9900000000000000000000000000000000
      000000000000FF99000000000000000000000000000099323200000000000000
      0000000000000000000000000000FF9900000000000000000000000000000000
      000000000000FF99000000000000000000000000000099323200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009932320000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000099323200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000009932320099323200000000000000
      0000000000004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C
      4C004C4C4C00CC999900000000000000000000000000FF99000000000000FF99
      000000000000FF99000000000000FF99000000000000FF99000000000000FF99
      0000000000009932320000000000000000000000000099323200993232009932
      3200993232009932320099323200993232009932320099323200993232009932
      320099323200993232000000000000000000000000009932320000000000FF99
      000000000000FF99000000000000FF99000000000000FF99000000000000FF99
      000000000000FF99000000000000000000000000000099323200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC0032CCCC003299
      CC00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008686860086868600868686008686
      8600FFFFFF008686860086868600FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC0099CCFF0099FF
      FF0032CCFF003299CC000099CC000099CC000099CC00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00868686002828280028282800282828002828
      28008686860028282800CBCBCB00FFFFFF000000000099323200993232009932
      3200993232009932320099323200993232009932320099323200993232009932
      320099323200993232000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E00CC999900FFFFFF00FFFFFF00FFFFFF003299CC0065CCFF0099FF
      FF0099FFFF0065CCFF0065CCFF0065CCFF0065CCFF0032CCFF003299CC000099
      CC00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF008686860028282800CBCBCB008686860028282800CBCB
      CB0028282800CBCBCB00FFFFFF00868686000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC0065CCFF0099FF
      FF0099FFFF0099FFFF0099FFFF0099FFFF0065CCFF0065CCFF0065CCFF0032CC
      FF003299CC00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF008686860028282800CBCBCB00FFFFFF00FFFFFF00868686000000
      0000CBCBCB00FFFFFF0028282800FFFFFF0000000000FF990000000000000000
      0000000000000000000000000000FF9900000000000000000000000000000000
      000000000000FF99000000000000000000005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E00CC999900FFFFFF00FFFFFF00FFFFFF003299CC003299CC00C6D6
      EF0099FFFF0099FFFF0099FFFF0099FFFF0099FFFF0099FFFF0065CCFF0065CC
      FF0032CCFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF008686860028282800CBCBCB00FFFFFF00868686008686860000000000CBCB
      CB00FFFFFF002828280065656500FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC0065CCFF003299
      CC0099FFFF0099FFFF0099FFFF0099FFFF0099FFFF0099FFFF0099FFFF0065CC
      FF0065CCFF000099CC00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008686
      860028282800CBCBCB00FFFFFF0028282800FFFFFF0000000000FFFFFF00FFFF
      FF00000000006565650028282800FFFFFF0000000000FF990000000000000000
      0000000000000000000000000000FF9900000000000000000000000000000000
      000000000000FF9900000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E00CC999900FFFFFF00FFFFFF00FFFFFF003299CC0099FFFF003299
      CC00C6D6EF0099FFFF0099FFFF0099FFFF0099FFFF0099FFFF0099FFFF0065CC
      FF00008000000099CC00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF002828
      2800CBCBCB00FFFFFF0028282800FFFFFF00FFFFFF0086868600CBCBCB002828
      2800FFFFFF008686860028282800FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC0099FFFF0065CC
      FF003299CC000099CC000099CC000099CC00C6D6EF0099FFFF0099FFFF000080
      000065FF9900008000000099CC00FFFFFF00FFFFFF00FFFFFF0086868600CBCB
      CB00FFFFFF00282828008686860086868600FFFFFF00FFFFFF00868686002828
      2800FFFFFF008686860065656500FFFFFF0000000000FF99000000000000FF99
      000000000000FF99000000000000FF99000000000000FF99000000000000FF99
      000000000000FF99000000000000000000005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E00CC999900FFFFFF00FFFFFF00FFFFFF003299CC0099FFFF0099FF
      FF0065CCFF0065CCFF0065CCFF0065CCFF003299CC00C6D6EF000080000065CC
      650032CC650032CC320000800000FFFFFF00FFFFFF00FFFFFF0028282800FFFF
      FF0086868600282828000000000000000000868686008686860028282800CBCB
      CB00FFFFFF0065656500FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC0099FFFF0099FF
      FF0099FFFF0099FFFF0099FFFF0065CCFF0065CCFF003299CC000099CC000099
      320032CC3200009932000099CC00FFFFFF00FFFFFF00FFFFFF0028282800FFFF
      FF00CBCBCB000000000086868600868686000000000028282800CBCBCB00FFFF
      FF0065656500FFFFFF00FFFFFF00FFFFFF0000000000FF990000000000000000
      0000000000000000000000000000FF9900000000000000000000000000000000
      000000000000FF9900000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E00CC999900FFFFFF00FFFFFF00FFFFFF003299CC00CCFFFF0099FF
      FF0099FFFF00CCFFFF00CCFFFF0099FFFF0099FFFF0065CCFF0065CCFF000080
      00000099320000800000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008686
      860000000000CBCBCB00FFFFFF000000000028282800CBCBCB00FFFFFF006565
      6500FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC0099CCFF00CCFF
      FF00CCFFFF0099CCFF000099CC000099CC000099CC000099CC000099CC000080
      000000990000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00868686002828
      2800CBCBCB00FFFFFF002828280028282800CBCBCB00FFFFFF0065656500FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FF990000000000000000
      0000000000000000000000000000FF9900000000000000000000000000000000
      000000000000FF99000000000000000000005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E00CC999900FFFFFF00FFFFFF00FFFFFF00FFFFFF0032CCCC003299
      CC000099CC000099CC00FFFFFF00FFFFFF00FFFFFF00FFFFFF00008000000099
      000000800000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0028282800CBCB
      CB00FFFFFF0065656500CBCBCB00FFFFFF00FFFFFF0065656500FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00008000000080000000800000008000000080
      0000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0086868600FFFFFF00FFFF
      FF0065656500FFFFFF00656565006565650065656500FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FF99000000000000FF99
      000000000000FF99000000000000FF99000000000000FF99000000000000FF99
      000000000000FF9900000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF003299
      CC003299CC009696960096969600868686008686860086868600868686008686
      8600868686008686860086868600FFFFFF00FFFFFF00FFFFFF00FFFFFF003299
      CC003299CC009965650099656500996565009965650099656500996565009965
      6500996565009965650099656500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC0099CC
      FF0099CCFF009696960099CC990099CC990099CC990099CC990099CCCC0099CC
      CC0099CCCC0099FFCC0086868600FFFFFF00FFFFFF00FFFFFF003299CC0099CC
      FF0099CCFF00CBCBCB00FFECCC00F1F1F100EAEAEA00EAEAEA00EAEAEA00EAEA
      EA00EAEAEA00EAEAEA0099656500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC0099FFFF0099FF
      FF0099FFFF009999990000650000006500000065000000650000003200000065
      000099FFFF0099FFFF0086868600FFFFFF00FFFFFF003299CC0099FFFF0099FF
      FF0099FFFF00CBCBCB00FFECCC00FFECCC00FFECCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC0099656500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC0099FFFF0099FF
      FF0099FFFF00A4A0A00000320000003200000032000000320000003200000065
      000099FFCC0065FF990086868600FFFFFF00FFFFFF003299CC0099FFFF0099FF
      FF0099FFFF00CBCBCB00EAEAEA00FFECCC00FFECCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC0099656500FFFFFF005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E00CC999900FFFFFF00FFFFFF00FFFFFF00FFFFFF004C4C4C004C4C
      4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C00CC99
      9900FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC0099FFFF0099FF
      FF0099FFFF00A4A0A000006500000032000000320000003200003299320032CC
      650099CC3200CC99320096969600FFFFFF00FFFFFF003299CC0099FFFF0099FF
      FF0099FFFF00CBCBCB00EAEAEA00FFECCC00FFECCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC0099656500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC00CCFFFF0099FF
      FF0099FFFF00B2B2B20065CC6500008000000065000000650000CC650000CC65
      0000CC650000CC65000096969600FFFFFF00FFFFFF003299CC00CCFFFF0099FF
      FF0099FFFF00CBCBCB00F1F1F100EAEAEA00FFECCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00EAEAEA0099656500FFFFFF005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E00CC999900FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004C4C4C004C4C4C004C4C4C004C4C
      4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C
      4C004C4C4C00CC999900FFFFFF00FFFFFF00FFFFFF003299CC00CCFFFF00CCFF
      FF0099FFFF00B2B2B20032993200329900006599320099993200CC653200CC65
      0000CC320000CC65000096969600FFFFFF00FFFFFF003299CC00CCFFFF00CCFF
      FF0099FFFF00CBCBCB00F8F8F800FFECCC00FFECCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00F1F1F10099656500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC00CCFFFF00CCFF
      FF00CCFFFF00C0C0C00099CC320099CC6500FFCC9900FFFF9900FFCC6500CC99
      3200CC6532009932000096969600FFFFFF00FFFFFF003299CC00CCFFFF00CCFF
      FF00CCFFFF00CBCBCB00F8F8F800F8F8F800F1F1F100F1F1F100EAEAEA00EAEA
      EA00F1F1F100EAEAEA0099656500FFFFFF005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E00CC999900FFFFFF00FFFFFF00FFFFFF00FFFFFF004C4C4C004C4C
      4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C00CC99
      9900FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC00CCFFFF00F0FB
      FF00CCFFFF00CBCBCB00FFCC9900FFCC3200FF993200FFCC6500FFCC6500FFCC
      9900FFECCC00FFFFCC0086868600FFFFFF00FFFFFF003299CC00CCFFFF00F0FB
      FF00CCFFFF00CBCBCB00F8F8F800FFFFFF00FFFFFF00F8F8F800F8F8F800EAEA
      EA00C0C0C000CC99990099656500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC00CCFFFF00F0FB
      FF00F0FBFF00CBCBCB00F0CAA600FFCC9900FFCC9900F0CAA600F0CAA600FFCC
      9900F0CAA600FFCC990086868600FFFFFF00FFFFFF003299CC00CCFFFF00F0FB
      FF00F0FBFF00CBCBCB00F8F8F800FFFFFF00FFFFFF00FFFFFF00FFFFFF00CCCC
      CC00FF996500CC999900FFFFFF00FFFFFF005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E00CC999900FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004C4C4C004C4C4C004C4C4C004C4C
      4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C
      4C004C4C4C00CC999900FFFFFF00FFFFFF00FFFFFF003299CC00CCFFFF00FFFF
      FF00F0FBFF00CBCBCB00F0CAA600F0CAA600F0CAA600F0CAA600F0CAA600F0CA
      A600F0CAA600FFCC990096969600FFFFFF00FFFFFF003299CC00CCFFFF00FFFF
      FF00F0FBFF00CBCBCB00F1F1F100F8F8F800F8F8F800F1F1F100F8F8F800F0CA
      A600CC9999003299CC00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC00F0FBFF00FFFF
      FF00FFFFFF00CBCBCB00B2B2B200B2B2B200B2B2B200B2B2B200A4A0A000A4A0
      A000A4A0A0009999990099999900FFFFFF00FFFFFF003299CC00F0FBFF00FFFF
      FF00FFFFFF00CBCBCB00CBCBCB00CBCBCB00CBCBCB00CBCBCB00CBCBCB00CBCB
      CB0099CCCC003299CC00FFFFFF00FFFFFF005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E00CC999900FFFFFF00FFFFFF00FFFFFF00FFFFFF004C4C4C004C4C
      4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C00CC99
      9900FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC00F0FBFF00F8F8
      F80099CCCC0099CCCC0099CCCC0099CCCC0099CCCC0099CCCC00C0DCC000CCFF
      FF0099CCFF003299CC00FFFFFF00FFFFFF00FFFFFF003299CC00F0FBFF00F8F8
      F80099CCCC0099CCCC0099CCCC0099CCCC0099CCCC0099CCCC00C0DCC000CCFF
      FF0099CCFF003299CC00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC00F0FBFF00CCCC
      CC00CC9999009965650099656500996565009965650099656500CC999900EAEA
      EA0099CCFF003299CC00FFFFFF00FFFFFF00FFFFFF003299CC00F0FBFF00CCCC
      CC00CC9999009965650099656500996565009965650099656500CC999900EAEA
      EA0099CCFF003299CC00FFFFFF00FFFFFF005E5E5E005E5E5E005E5E5E005E5E
      5E005E5E5E005E5E5E005E5E5E005E5E5E005E5E5E00CC999900FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004C4C4C004C4C4C004C4C4C004C4C
      4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C4C004C4C
      4C004C4C4C00CC999900FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC00C6D6
      EF0099999900DDDDDD00FFECCC00FFECCC00FFECCC00CBCBCB0090A9AD0099CC
      FF003299CC00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299CC00C6D6
      EF0099999900DDDDDD00FFECCC00FFECCC00FFECCC00CBCBCB0090A9AD0099CC
      FF003299CC00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299
      CC003299CC0096969600969696009696960096969600969696003299CC003299
      CC00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003299
      CC003299CC0096969600969696009696960096969600969696003299CC003299
      CC00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CC996500CC999900CC99
      9900CC999900CC999900CC999900CC999900CC999900CC999900CC999900CC99
      9900CC999900CC999900CC999900FFFFFF00FFFFFF00CC996500CC999900CC99
      9900CC999900CC999900CC999900CC999900CC999900CC999900CC999900CC99
      9900CC999900CC999900CC999900FFFFFF00FFFFFF00CC996500CC999900CC99
      9900CC999900CC999900CC999900CC999900CC999900CC999900CC999900CC99
      9900CC999900CC999900CC999900FFFFFF00FFFFFF00CC996500CC999900CC99
      9900CC999900CC999900CC999900CC999900CC999900CC999900CC999900CC99
      9900CC999900CC999900CC999900FFFFFF00CC999900F8F8F800F8F8F800F8F8
      F800F8F8F800FFFFCC00FFFFCC00FFFFCC00FFFFCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC00FFCC9900CC999900CC999900F8F8F800F8F8F800F8F8
      F800F8F8F800FFFFCC00FFFFCC00FFFFCC00FFFFCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC00FFCC9900CC999900CC999900F8F8F800F8F8F800F8F8
      F800F8F8F800FFFFCC00FFFFCC00FFFFCC00FFFFCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC00FFCC9900CC999900CC999900F8F8F800F8F8F800F8F8
      F800F8F8F800FFFFCC00FFFFCC00FFFFCC00FFFFCC00FFECCC00FFECCC00FFEC
      CC00FFECCC00FFECCC00FFCC9900CC999900CC999900FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F8F8F800F8F8F800F8F8F800FFFFCC00FFFFCC00FFEC
      CC00FFECCC00FFECCC00FFECCC00CC999900CC999900FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F8F8F800F8F8F800F8F8F800FFFFCC00FFFFCC00FFEC
      CC00FFECCC00FFECCC00FFECCC00CC999900CC999900FFFFFF00FFFFFF008000
      0000800000008000000080000000800000008000000080000000800000008000
      0000FFECCC00FFECCC00FFECCC00CC999900CC999900FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F8F8F800F8F8F800F8F8F800FFFFCC00FFFFCC00FFEC
      CC00FFECCC00FFECCC00FFECCC00CC999900CC999900FFFFFF00FFFFFF006500
      000065000000650000006500000065000000650000006500000099656500F8F8
      F800FFECCC00FFECCC00FFECCC00CC999900CC999900FFFFFF00FFFFFF00FFFF
      FF00D7D7D70099323200993232009932320099323200F0CAA600FFFFCC00FFFF
      CC00FFECCC00FFECCC00FFECCC00CC999900CC999900FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F8F8F800F8F8F800FFFFCC00FFFF
      CC00FFECCC00FFECCC00FFECCC00CC999900CC999900FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0099323200DDDDDD00CC65650099323200CC656500FFECCC00FFFF
      CC00FFECCC00FFECCC00FFECCC00CC999900CC999900FFFFFF00FFFFFF00FFFF
      FF00CC9999006500000065000000FFFFFF00FFFFFF00CC999900650000009965
      6500FFFFCC00FFECCC00FFECCC00CC999900CC999900FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00F8F8F800CC65650099323200CC999900FFFFFF00F8F8F800F8F8
      F800FFFFCC00FFECCC00FFECCC00CC999900CC999900FFFFFF00FFFFFF00FFFF
      FF00FFFFFF009965650080000000800000008000000080000000FFFFFF00F8F8
      F800FFFFCC00FFECCC00FFECCC00CC999900CC999900FFFFFF00FFFFFF00FFFF
      FF00FFFFFF009932320099323200E3E3E300FFCCCC0099323200CC656500F8F8
      F800FFFFCC00FFECCC00FFECCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00CC9999006500000065000000FFFFFF00FFFFFF00FFFFFF00650000006500
      0000F8F8F800FFFFCC00FFECCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00D7D7D7009932320099656500FFFFFF00FFFFFF00F8F8
      F800F8F8F800FFFFCC00FFECCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00CC99990080000000FFFFFF00FFFFFF00FFFFFF00CC99990080000000F8F8
      F800F8F8F800FFFFCC00FFECCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0099323200F0CAA600FFFFFF00F8F8F8009932320099323200F8F8
      F800F8F8F800FFFFCC00FFECCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00CC9999006500000065000000FFFFFF00FFFFFF00CC999900650000009965
      6500F8F8F800FFFFCC00FFECCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF009932320099323200F8F8F800FFFFFF00FFFF
      FF00F8F8F800FFFFCC00FFECCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00CC99990080000000FFFFFF00FFFFFF00FFFFFF00CC99990080000000FFFF
      FF00F8F8F800FFFFCC00FFECCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0099323200F1F1F100FFFFFF00CC9999009932320099323200FFFF
      FF00F8F8F800FFFFCC00FFECCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00CC999900650000006500000065000000650000006500000065000000FFFF
      FF00F8F8F800F8F8F800FFFFCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00CC65650099323200F0CAA600FFFFFF00FFFF
      FF00F8F8F800F8F8F800FFFFCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00CC99990080000000FFFFFF00FFFFFF00FFFFFF00CC99990080000000FFFF
      FF00F8F8F800F8F8F800FFFFCC00CC999900C0C0C000FFFFFF00FFFFFF00CC99
      9900CC999900CC999900CC999900CC99990099323200CC999900CC999900CC99
      9900CC999900F8F8F800FFFFCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00CC9999006500000065000000FFFFFF00FFFFFF00CC999900650000009965
      6500FFFFFF00F8F8F800FFFFCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00F0CAA60099323200CC656500FFFFFF00FFFF
      FF00FFFFFF00F8F8F800FFFFCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00CC99990080000000FFFFFF00FFFFFF00FFFFFF00CC99990080000000FFFF
      FF00FFFFFF00F8F8F800FFFFCC00CC999900C0C0C000FFFFFF00FFFFFF009932
      0000993200009932000099320000993200009932000099320000993200009932
      000099320000F8F8F800FFFFCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00CC9999006500000065000000FFFFFF00FFFFFF00FFFFFF00650000006500
      0000FFFFFF00F8F8F800FFFFCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00F8F8F8009932320099323200F8F8F800FFFF
      FF00FFFFFF00F8F8F800FFFFCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00CC99990080000000FFFFFF00FFFFFF00FFFFFF00CC99990080000000FFFF
      FF00FFFFFF00F8F8F800FFFFCC00CC999900C0C0C000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF009965650099323200CC656500F8F8F800FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00F8F8F800FFFFCC00CC999900F0CAA600FFFFFF00FFFFFF00FFFF
      FF00CC9999006500000065000000FFFFFF00FFFFFF00CC999900650000009965
      6500FFFFFF00FFFFFF00F8F8F800CC999900F0CAA600FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CC65650099323200D7D7D700FFFF
      FF00FFFFFF00FFFFFF00F8F8F800CC999900F0CAA600FFFFFF00FFFFFF00FFFF
      FF00CC99990080000000FFFFFF00FFFFFF00FFFFFF00CC99990080000000FFFF
      FF00FFFFFF00FFFFFF00F8F8F800CC999900F0CAA600FFFFFF00FFFFFF00FFFF
      FF00FFFFFF009932320099323200F1F1F100FFFFFF00E3E3E30099323200FFFF
      FF00FFFFFF00FFFFFF00F8F8F800CC999900F0CAA600FFFFFF00FFFFFF006500
      000065000000650000006500000065000000650000006500000099656500FFFF
      FF00FFFFFF00FFFFFF00F8F8F800CC999900F0CAA600FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CC99990099323200CC656500F8F8
      F800FFFFFF00FFFFFF00F8F8F800CC999900F0CAA600FFFFFF00FFFFFF00FFFF
      FF00CC99990080000000FFFFFF00FFFFFF00FFFFFF00CC99990080000000FFFF
      FF00FFFFFF00FFFFFF00F8F8F800CC999900F0CAA600FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00CC65650099323200FFCCCC00F1F1F1009965650099323200FFFF
      FF00FFFFFF00FFFFFF00F8F8F800CC999900F0CAA600FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F8F8F800CC999900F0CAA600FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00D7D7D7009932320099323200993232009932
      3200EAEAEA00FFFFFF00F8F8F800CC999900F0CAA600FFFFFF00FFFFFF008000
      0000800000008000000080000000FFFFFF008000000080000000800000008000
      0000FFFFFF00FFFFFF00F8F8F800CC999900F0CAA600FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00F1F1F1009965650099323200CC656500E3E3E30099323200FFFF
      FF00FFFFFF00FFFFFF00F8F8F800CC999900F0CAA600FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F8F8F800CC999900F0CAA600FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F8F8F800CC999900F0CAA600FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F8F8F800CC999900F0CAA600FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F8F8F800CC999900F0CAA600FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F8F8F800CC996500F0CAA600FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F8F8F800CC996500F0CAA600FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F8F8F800CC996500F0CAA600FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F8F8F800CC996500FFFFFF00F0CAA600F0CAA600F0CA
      A600F0CAA600F0CAA600F0CAA600C0C0C000C0C0C000C0C0C000C0C0C000CC99
      9900CC999900CC999900CC999900FFFFFF00FFFFFF00F0CAA600F0CAA600F0CA
      A600F0CAA600F0CAA600F0CAA600C0C0C000C0C0C000C0C0C000C0C0C000CC99
      9900CC999900CC999900CC999900FFFFFF00FFFFFF00F0CAA600F0CAA600F0CA
      A600F0CAA600F0CAA600F0CAA600C0C0C000C0C0C000C0C0C000C0C0C000CC99
      9900CC999900CC999900CC999900FFFFFF00FFFFFF00F0CAA600F0CAA600F0CA
      A600F0CAA600F0CAA600F0CAA600C0C0C000C0C0C000C0C0C000C0C0C000CC99
      9900CC999900CC999900CC999900FFFFFF00424D3E000000000000003E000000
      2800000040000000A00000000100010000000000000500000000000000000000
      000000000000000000000000FFFFFF00FFFF000000000000FFFF000000000000
      EFFF000000000000EFFF000000000000EC1F000000000000E01F000000000000
      EC1F000000000000EFFF000000000000EC1F000000000000E01F000000000000
      EC1F000000000000EFFF00000000000083FF00000000000083FF000000000000
      83FF000000000000FFFF000000000000FF8FF1FF9FFFFFFFFF87E1FF0FFFFFFF
      FFC3C3FF07FF8307FFE187FF83FF830780318C01C1FFB33780301C01E10FE79F
      80781E01F003EFDF81F81F81F801CFCF80F81F01F8019FE788781E11F8009FE7
      8C000031F8009FE78E018071F800CFCF9F03C0F9F801E01FFFFFFFFFFC01F03F
      FFFFFFFFFE03FFFFFFFFFFFFFF0FFFFFFFFFC001FFFFFFFFF9CFC001FFFF8001
      F087C001FFFF8001F6B7C001FFFF8001F2A7C001FFFF8001F007C0010F878001
      F80F80019FCF8001FE3F0001CFCF8001FC1F8001E00F8001FC1FC001F3CF8001
      F88FC001F9CF8001F9CFC001FCCF8001F1C7C001FE4F8001F3E7C003FF0F8001
      F7F7C007FF8F8001FFFFC00FFFCFFFFFC0018000C001FFFF80000000C001FFFF
      80000000C001000080000000C001000080000000C001000080000000C0010000
      80000000C001000080000000C001000080000000C001000080000000C0010000
      80000000C001000080000000C001000080000000C001000080000000C0030000
      80000000C0070000C0010001C00FFFFFFFFFFFFFFFFFC001FFFFFFFFFFFFC001
      FFC3FFFFFFFF8001FFC900070007C001FFE3FFFFFFFFC001C013DFFFEFFFC001
      E403CE07CE07C001F04306078207C001F8FF03FF03FFC001F1FF06008200C001
      E0FFCE00CE00C001C23FDFFFEFFFC001C03FFFFFFFFFC001FFFF00070007C003
      FFFFFFFFFFFFC007FFFFFFFFFFFFC00FFFFFF8010000FFFF9FFFF8010000FFFF
      0FFFF8010000C01F0801F8010000E43F9FFF80010000F07FFFFF80010000F8FF
      9FFF80010000F1FF0FFF80010000E0C3080180010000C2099FFF80010000C023
      FFFF80030000FFF39FFF80070000FFC30FFF801F0000FFC30801801F0000FFFF
      9FFF803F0000FFFFFFFF807F0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3FFF
      AAABAAABAAABDFFFFFFBFFFFBFFFB803BEFBBEFBBEFB1FFFFFFBFFFFBFFFFFFF
      BEFBBEFBBEFB1FFFFFFBFFFFBFFFBFFFAAABAAABAAABD803FFFBFFFFBFFF3FFF
      BEFBBEFBBEFBFFFFFFFBFFFFBFFF1FFFBEFBBEFBBEFBBFFFFFFBFFFFBFFF3803
      AAAB8003AAABBFFFFFFFFFFFFFFFFFFF000000000000FFFF000000000000FFFF
      0000000000008003000000000000FFFF000000000000BEFB000000000000FFFF
      000000000000BEFB000000000000FFFF000000000000AAAB000000000000FFFF
      000000000000BEFB000000000000FFFF000000000000BEFB000000000000FFFF
      000000000000AAAB000000000000FFFF00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000}
  end
  object ActionList1: TActionList
    Left = 72
    Top = 85
    object HtActionFontBold1: THtActionFontBold
      Category = 'HtmlEdit'
      Caption = '&Bold'
      Hint = 'Bold'
      ImageIndex = 0
      ShortCut = 16450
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
      ImageIndex = 2
      ShortCut = 16469
    end
    object HtActionFontStrikeout1: THtActionFontStrikeout
      Category = 'HtmlEdit'
      Caption = '&Strikeout'
      Hint = 'Strikeout'
      ImageIndex = 3
      ShortCut = 16467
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
    object HtActionNew1: THtActionNew
      Category = 'HtmlEdit'
      Caption = 'New'
      Hint = 'New'
      ImageIndex = 26
    end
    object HtActionAlignLeft1: THtActionAlignLeft
      Category = 'HtmlEdit'
      Caption = 'Left alignment'
      Hint = 'Left alignment'
      ImageIndex = 6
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
      ImageIndex = 7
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
      ImageIndex = 21
      ShortCut = 16461
    end
    object HtActionDecreaseIndent1: THtActionDecreaseIndent
      Category = 'HtmlEdit'
      Caption = 'Decrease Indent'
      Hint = 'Decrease Indent'
      ImageIndex = 22
    end
    object HtActionCopy1: THtActionCopy
      Category = 'HtmlEdit'
      Caption = '&Copy'
      Enabled = False
      Hint = '&Copy'
      ImageIndex = 17
      ShortCut = 16451
    end
    object HtActionPaste1: THtActionPaste
      Category = 'HtmlEdit'
      Caption = '&Paste'
      Hint = '&Paste'
      ImageIndex = 5
      ShortCut = 16470
    end
    object HtFileOpen1: THtFileOpen
      Category = 'HtmlEdit'
      Caption = 'HtFileOpen1'
      Dialog.DefaultExt = '.htm'
      Dialog.Filter = 'HTML|*.htm;*.html|*.*|*.*'
      ImageIndex = 9
      ShortCut = 16463
    end
    object HtFileSaveAs1: THtFileSaveAs
      Category = 'HtmlEdit'
      Caption = 'HtFileSaveAs1'
      Dialog.DefaultExt = '.htm'
      Dialog.Filter = 'HTML|*.htm;*.html|*.*|*.*'
      Dialog.Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
      ImageIndex = 24
    end
    object HtActionPasteImage1: THtActionPasteImage
      Category = 'HtmlEdit'
      Caption = 'Paste Image'
      Hint = 'Paste Image'
      ImageIndex = 4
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
    end
    object HtActionUndo1: THtActionUndo
      Category = 'HtmlEdit'
      Caption = 'Undo'
      Enabled = False
      Hint = 'Undo'
      ImageIndex = 28
    end
    object HtActionRedo1: THtActionRedo
      Category = 'HtmlEdit'
      Caption = 'HtActionRedo1'
      Enabled = False
      Hint = 'Redo last action'
      ImageIndex = 45
    end
    object HtActionCut1: THtActionCut
      Category = 'HtmlEdit'
      Caption = '&Cut'
      Enabled = False
      Hint = 'Cut'
      ImageIndex = 40
      ShortCut = 16472
    end
    object HtActionAddChar1: THtActionAddChar
      Category = 'HtmlEdit'
      Caption = 'Add Char'
      Hint = 'Add Char'
      ImageIndex = 36
    end
  end
  object SearchTimer: TTimer
    Enabled = False
    Interval = 500
    OnTimer = SearchTimerTimer
    Left = 76
    Top = 158
  end
  object PrintDialog1: TPrintDialog
    Left = 571
    Top = 209
  end
end
