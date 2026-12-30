object DXSpellForm: TDXSpellForm
  Left = 0
  Top = 0
  Caption = 'DevExpress Spellchecker Sample'
  ClientHeight = 827
  ClientWidth = 1317
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object HtmlEditor1: THtmlEditor
    Left = 0
    Top = 0
    Width = 1153
    Height = 827
    Cursor = crIBeam
    Align = alLeft
    Caption = 'HtmlEditor1'
    Color = clWindow
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = 16
    Font.Name = 'Times New Roman'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
    TabStop = True
    Touch.InteractiveGestures = [igZoom, igPan, igPressAndTap]
    Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
    Touch.ParentTabletOptions = False
    Touch.TabletOptions = [toPressAndHold, toSmoothScrolling]
    HTML.Strings = (
      '<style>'
      ''
      ' body {font-family: Arial; font-size: 16px; }'
      ''
      '  a {color: navy }'
      ''
      
        '  h1, h2, h3, h4 {color: #507090; font-family: '#39'Segoe UI'#39'; font-' +
        'weight: normal;}'
      '  dd {font-style: italic}'
      '  dt {color: navy; }'
      ' @page {margin-bottom: 30px}'
      ''
      '</style>'
      ''
      
        '<footer><style>footer {position: running(footer); text-align: ce' +
        'nter; border-top: solid #aaa 1px; text-align: center; font-size:' +
        ' 9pt; left: 5%; width: 90%; }></style>'
      
        'Page <span class="page"><style>.page:before {content: counter(pa' +
        'ge)}</style></span></footer>'
      '<body>'
      '<h1> HTML Editor Library</h1>'
      '<blockquote>'
      
        '  <blockquote type="cite"><b><i>Note</i></b><i>: This document h' +
        'as been entirely created using&nbsp;the'
      
        '   <a href="http://delphihtmlcomponents.com/htedit.zip" class="h' +
        'int--top hint--success" data-hint="Download Editor Application">' +
        ' HTML Editor demo application. </a></i><i>&nbsp;</i></blockquote' +
        '>'
      '</blockquote>'
      '<h2>Basic features</h2>'
      '<ul>'
      '  <li><b>WYSIWYG</b>&nbsp;editing. </li>'
      
        '  <li>Does not use IE or other libraries (<b>100%</b>&nbsp;<b>na' +
        'tive</b>&nbsp;Delphi code).</li>'
      
        '  <li>Supports all Delphi versions from <span style="color: #FF6' +
        '600;"><b>Delphi 5</b></span>&nbsp;to <b><span style="color: #FF6' +
        '600">10.2 Tokyo</span></b>.</li>'
      
        '  <li>Supports all platforms and frameworks - <b>VCL Win32/64, F' +
        'MX Win32/64, OSX, Android, iOS, Linux</b></li>'
      
        '  <li><b>Unicode</b>&nbsp;support for Delphi 5 - 2007 (requires ' +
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
      
        '  <li>Import <b>RTF</b> and <b>DOCX</b> files (all platforms)</l' +
        'i>'
      '</ul>'
      '<h2>Getting started</h2>'
      
        '<p>To start using the editor simply drop a&nbsp;<b>THtmlEditor</' +
        'b>&nbsp;component on a form and set&nbsp;its HTML:TStrings prope' +
        'rty or call <span style="font-family: '#39'Courier New'#39'">Editor.HTML' +
        '.LoadfromFile</span>&nbsp;function in code.</p>'
      
        '<p>Don'#39't leave HTML&nbsp;blank, at least <span style="font-famil' +
        'y: '#39'Courier New'#39'">&lt;p>&amp;nbsp;&lt;/p></span>&nbsp;code is re' +
        'quired.</p>'
      
        '<p><b>THtmlEditor</b>&nbsp;is ready to use and most of&nbsp;it'#39's' +
        ' function are accessible via keyboard (f.e. Ctrl+B for <b>bold</' +
        'b>). </p>'
      '<h2>Using Editor commands</h2>'
      
        '<p><img align="right" src="stdactions.png"/>All basic commands a' +
        're accessible via actions. Place&nbsp;an ActionList on the form ' +
        'and use the&nbsp;<b>New standard action</b>&nbsp;command to add ' +
        'actions from the HtmlEdit group. </p>'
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
      '<h2 title="Spellchecking">Spellchecking</h2>'
      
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
      '  <dd>-</dd>'
      '  <dt>Ctrl+-</dt>'
      '  <dd>-</dd>'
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
      '  <li>--&nbsp;- -</li>'
      '  <li>---+Enter - horizontal divider</li>'
      '</ul>'
      '<h2>Tag Navigator component</h2>'
      
        '<p><img align="right" src="file://htnavigator.png"/>Tag navigato' +
        'r component is&nbsp;used&nbsp;to show path to current element (f' +
        'rom document root) and highlight block element in document. Simp' +
        'ly place it on the form and set its width.</p>'
      
        '<p>To highlight block in document simply hover mouse on block na' +
        'me.</p>'
      '<p>&nbsp;</p>'
      '</body>')
    Styles.Strings = (
      'body {margin: 8 8} td, th {resize: horizontal}')
    TouchScroll = False
    HighlightTextColor = 0
    SpellChecking = True
    OnSpellCheck = HtmlEditor1SpellCheck
    BlockHighlightColor = 1356914784
    Encoding = heDefault
    Options = [eoCaretVisible, eoAnimateCaret]
    DefaultParaTag = 'p'
  end
  object Button1: TButton
    Left = 1176
    Top = 32
    Width = 75
    Height = 25
    Caption = 'Spellcheck'
    TabOrder = 1
    OnClick = Button1Click
  end
  object dxSpellChecker1: TdxSpellChecker
    AutoLoadDictionaries = True
    DictionaryItems = <
      item
        DictionaryTypeClassName = 'TdxHunspellDictionary'
        DictionaryType.DictionaryPath = 'en_US.dic'
        DictionaryType.GrammarPath = 'en_US.aff'
        DictionaryType.Language = 1033
      end>
    Left = 80
    Top = 96
  end
end
