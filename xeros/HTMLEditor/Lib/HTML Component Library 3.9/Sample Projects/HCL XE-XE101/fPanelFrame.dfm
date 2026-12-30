object PanelFrame: TPanelFrame
  Left = 0
  Top = 0
  Width = 1065
  Height = 609
  TabOrder = 0
  object StartPanel: THtPanel
    Left = 0
    Top = 0
    Width = 1065
    Height = 338
    Align = alTop
    Caption = 'StartPanel'
    Color = clGray
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = 16
    Font.Name = 'Times'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    PopupMenu = PopupMenu1
    TabOrder = 0
    Touch.InteractiveGestures = [igZoom, igPan, igPressAndTap]
    Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
    Touch.ParentTabletOptions = False
    Touch.TabletOptions = [toPressAndHold, toSmoothScrolling]
    AutoHeight = True
    HTML.Strings = (
      '<script type="passcript">'
      '</script>'
      '<h3>HTML Panel</h3>'
      
        '<span color="yellow">THtPanel</span> is the most featured HTML c' +
        'omponent.<br>'
      
        'Just drop it on the form and set HTML property to get browser-li' +
        'ke HTML viewer with'
      '<ul>'
      '<li>'
      '<popup-menu>'
      
        '<item caption="Set Bold" onclick="this.css('#39'font-weight:bold'#39')"/' +
        '>'
      '</popup-menu>'
      'Auto scrollbars</li>'
      '<li>'
      '<popup-menu>'
      '<item caption="Set Italic"/>'
      '</popup-menu>'
      'Auto image loading (from files and web)</li>'
      '<li>Gestures support on touch screens</li>'
      '<li>Ctrl+wheel zoom</li>'
      '<li>Text selection and copying</li>'
      '<li>Hints (title attributes)</li>'
      
        '<li>Animations and transitons (for elements with :hover or :acti' +
        've styles).</li>'
      '</ul>'
      
        '<a href="save" class="button" onclick="Form.SaveToPDF()">Save to' +
        ' PDF</a>'
      
        '<a href="print" class="button" onclick="Form.PrintPreview()">Pri' +
        'nt Preview</a>'
      ''
      ''
      ''
      ''
      '')
    Images = Form1.ImageList1
    Styles.Strings = (
      'body {font-family: '#39'Segoe UI'#39'; color: white; padding: 10 10}'
      'a {color: yellow}'
      
        'pre {background: white; color: black; margin: 10 20; padding: 5 ' +
        '5; border: dashed black 1px}'
      '.button {border: solid silver 1px;'
      ' color: white;'
      ' text-decoration: none;'
      ' position: relative;'
      
        '  border-radius: 5px; display: inline-block; padding: 3px 3px; b' +
        'ox-shadow: 3 3 3 #303030;'
      ' margin-right: 10px;'
      'background: #666'
      '}'
      '.button:hover {color: yellow}'
      '.button:active {left:1px; top:1px; box-shadow: 2 2 2 #303030;}')
    HighlightTextColor = 0
  end
  object HtPanel1: THtPanel
    Left = 0
    Top = 338
    Width = 1065
    Height = 271
    Align = alClient
    Caption = 'HtPanel1'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = 16
    Font.Name = 'Times'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    Touch.InteractiveGestures = [igZoom, igPan, igPressAndTap]
    Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
    Touch.ParentTabletOptions = False
    Touch.TabletOptions = [toPressAndHold, toSmoothScrolling]
    HorizontalScrollBar = hsbAlways
    HTML.Strings = (
      
        '                         <!DOCTYPE html PUBLIC "-//W3C//DTD HTML' +
        ' 4.01//EN"'
      '"http://www.w3.org/TR/html4/strict.dtd">'
      ''
      '<html lang=en>'
      ' <head>'
      '  <title>Selectors Level 3</title>'
      ''
      '  <style>'
      '  h4 { margin-top: 1.75em; margin-bottom: 1em; }'
      'h5 { margin-top: 1.5em; margin-bottom: 1em; }'
      'h4 + h5 { margin-top: 1em; }'
      'li { margin: 0.25em 0; }'
      
        'pre { padding: 0 0.6em; font-size: 1em; margin: 1em 2em; white-s' +
        'pace: pre; }'
      '.example { background: #DDEEFF; color: black; padding: 1em; }'
      '.example > :first-child { margin-top: 0; }'
      '.example > :last-child { margin-bottom: 0; }'
      '.code, code, var { font-family: monospace; font-size: 1em; }'
      
        'table.selectorsReview { font-size: smaller; border-collapse: col' +
        'lapse; }'
      
        'table.selectorsReview th { text-align: left; background: gray; c' +
        'olor: white; }'
      
        'table.selectorsReview td, table.selectorsReview th { padding: 0.' +
        '3em 1em 0 0.25em; }'
      
        'table.selectorsReview th .pattern { width: 20%; font-family: mon' +
        'ospace; }'
      'table.selectorsReview th .meaning { width: 45%; }'
      'table.selectorsReview tr .described { width: 25%; }'
      
        'table.selectorsReview tr .origin { width: 10%; text-align: cente' +
        'r; }'
      'table.selectorsReview td { vertical-align: top; }'
      'table.tprofile { border-collapse: collapse; }'
      'table.tprofile th.title { background: gray; color: white; }'
      'table.tprofile th { width: 29%; }'
      'table.tprofile td { width: 71%; }'
      
        'table.tprofile td, table.tprofile th { border: ridge medium gray' +
        '; padding: 0.15em 0.25em; }'
      '.toc { list-style-type: none; }'
      '.subtoc ul { list-style-type: none; }'
      '.subtoc ol { list-style-type: none; }'
      '.profile { margin: 2em; }'
      
        '.issue { border: red double; color: black; background: #FFEEEE; ' +
        'padding: 1em; }'
      
        '.note { margin: 1em 0 1em 2em; font-style: italic; color: green;' +
        ' }'
      '.e-mail { font-size: 90%; }'
      'ul.changes { font-size: smaller; }'
      '.figure { text-align: center; }'
      ''
      ''
      '/* Style for a "Recommendation" */'
      ''
      '/*'
      
        '   Copyright 1997-2003 W3C (MIT, ERCIM, Keio). All Rights Reserv' +
        'ed.'
      '   The following software licensing rules apply:'
      '   http://www.w3.org/Consortium/Legal/copyright-software */'
      ''
      '/* $Id: base.css,v 1.27 2013-01-14 15:02:50 denis Exp $ */'
      ''
      'body {'
      '  padding: 10px 1em 1em 10px;'
      '  margin: 0;'
      '  font-family: sans-serif;'
      '  color: black;'
      '  background: white;'
      '  background-position: top left;'
      '  background-attachment: fixed;'
      '  background-repeat: no-repeat;'
      '}'
      ':link { color: #00C; background: transparent }'
      ':visited { color: #609; background: transparent }'
      'a:active { color: #C00; background: transparent }'
      ''
      
        'a:link img, a:visited img { border-style: none } /* no border on' +
        ' img links */'
      ''
      
        'a img { color: white; }        /* trick to hide the border in Ne' +
        'tscape 4 */'
      
        '@media all {                   /* hide the next rule from Netsca' +
        'pe 4 */'
      '  a img { color: inherit; }    /* undo the color change above */'
      '}'
      ''
      'th, td { /* ns 4 */'
      '  font-family: sans-serif;'
      '}'
      ''
      'h1, h2, h3, h4, h5, h6 { text-align: left }'
      '/* background should be transparent, but WebTV has a bug */'
      'h1, h2, h3 { color: #005A9C; background: white }'
      'h1 { font: 170% sans-serif }'
      'h2 { font: 140% sans-serif }'
      'h3 { font: 120% sans-serif }'
      'h4 { font: bold 100% sans-serif }'
      'h5 { font: italic 100% sans-serif }'
      'h6 { font: small-caps 100% sans-serif }'
      ''
      '.hide { display: none }'
      ''
      'div.head { margin-bottom: 1em }'
      'div.head h1 { margin-top: 2em; clear: both }'
      'div.head table { margin-left: 2em; margin-top: 2em }'
      ''
      'p.copyright { font-size: small }'
      'p.copyright small { font-size: small }'
      ''
      '@media screen {  /* hide from IE3 */'
      'a[href]:hover { background: #ffa }'
      '}'
      ''
      'pre { margin-left: 2em }'
      '/*'
      'p {'
      '  margin-top: 0.6em;'
      '  margin-bottom: 0.6em;'
      '}'
      '*/'
      'dt, dd { margin-top: 0; margin-bottom: 0 } /* opera 3.50 */'
      'dt { font-weight: bold }'
      ''
      'ul.toc, ol.toc {'
      '  list-style: disc;'#9'      /* Mac NS has problem with '#39'none'#39' */'
      '  list-style: none;'
      '}'
      ''
      '@media aural {'
      '  h1, h2, h3 { stress: 20; richness: 90 }'
      '  .hide { speak: none }'
      '  p.copyright { volume: x-soft; speech-rate: x-fast }'
      '  dt { pause-before: 63ms }'
      '  pre { speak-punctuation: code }'
      '}'
      ''
      ''
      ''
      '</style>'
      ''
      ' <body>'
      '  <div class=head>'
      ''
      '   <h1 id=title>Selectors Level 3</h1>'
      ''
      
        '   <h2 class="no-num no-toc" id=longstatus-date>W3C Recommendati' +
        'on'
      '    29 September 2011</h2>'
      ''
      '   <dl>'
      '    <dt>This version:'
      ''
      
        '    <dd> <a href="http://www.w3.org/TR/2011/REC-css3-selectors-2' +
        '0110929/">'
      '     http://www.w3.org/TR/2011/REC-css3-selectors-20110929/</a>'
      '     <!-- <a href="http://dev.w3.org/csswg/selectors3">'
      '             http://dev.w3.org/csswg/selectors3</a> -->'
      ''
      '     <dt>Latest version:'
      ''
      '    <dd><a href="http://www.w3.org/TR/css3-selectors/">'
      '     http://www.w3.org/TR/css3-selectors/</a>'
      ''
      '    <dt>Latest Selectors specification:'
      ''
      '    <dd><a href="http://www.w3.org/TR/selectors/">'
      '     http://www.w3.org/TR/selectors/</a>'
      ''
      '    <dt>Previous version:'
      ''
      
        '    <dd> <a href="http://www.w3.org/TR/2009/PR-css3-selectors-20' +
        '091215/">'
      '     http://www.w3.org/TR/2009/PR-css3-selectors-20091215/</a>'
      ''
      '    <dt><a name=editors-list></a>Editors:'
      ''
      
        '    <dd class=vcard><a class="url fn" href="http://www.tantek.co' +
        'm/"'
      '     lang=tr>Tantek &Ccedil;elik</a> (Invited Expert)'
      ''
      '    <dd class=vcard><a class="url fn"'
      
        '     href="http://fantasai.inkedblade.net/contact">Elika J. Etem' +
        'ad</a>'
      '     (Invited Expert)'
      ''
      
        '    <dd class=vcard><span class=fn>Daniel Glazman</span> (Disrup' +
        'tive'
      '     Innovations SARL)'
      ''
      
        '    <dd class=vcard><a class="url fn" href="mailto:ian@hixie.ch"' +
        '>Ian'
      '     Hickson</a> (<span class=company><a'
      '     href="http://www.google.com/">Google</a></span>)'
      ''
      
        '    <dd class=vcard><span class=fn>Peter Linss</span> (former ed' +
        'itor, <span'
      '     class=company><a'
      '     href="http://www.netscape.com/">Netscape/AOL</a></span>)'
      ''
      
        '    <dd class=vcard><span class=fn>John Williams</span> (former ' +
        'editor, <span'
      
        '     class=company><a href="http://www.quark.com/">Quark, Inc.</' +
        'a></span>)'
      '   </dl>'
      ''
      
        '   <p>Please refer to the <a href="http://www.w3.org/Style/2011/' +
        'REC-css3-selectors-20110929-errata.html"><strong>errata</strong>' +
        '</a> for this document, which may include some normative correct' +
        'ions.</p>'
      ''
      
        '   <p>See also <a href="http://www.w3.org/2003/03/Translations/b' +
        'yTechnology?technology=css3-selectors"> <strong>translations</st' +
        'rong></a>.</p>'
      ''
      '   <!--begin-copyright-->'
      
        '<p class="copyright"><a href="http://www.w3.org/Consortium/Legal' +
        '/ipr-notice#Copyright">Copyright</a> &copy; 2011 <a href="http:/' +
        '/www.w3.org/"><acronym title="World Wide Web Consortium">W3C</ac' +
        'ronym></a><sup>&reg;</sup> (<a href="http://www.csail.mit.edu/">' +
        '<acronym title="Massachusetts Institute of Technology">MIT</acro' +
        'nym></a>, <a href="http://www.ercim.eu/"><acronym title="Europea' +
        'n Research Consortium for Informatics and Mathematics">ERCIM</ac' +
        'ronym></a>, <a href="http://www.keio.ac.jp/">Keio</a>), All Righ' +
        'ts Reserved. W3C <a href="http://www.w3.org/Consortium/Legal/ipr' +
        '-notice#Legal_Disclaimer">liability</a>, <a href="http://www.w3.' +
        'org/Consortium/Legal/ipr-notice#W3C_Trademarks">trademark</a> an' +
        'd <a href="http://www.w3.org/Consortium/Legal/copyright-document' +
        's">document use</a> rules apply.</p>'
      '   <!--end-copyright-->'
      '   <hr title="Separator for header">'
      '  </div>'
      ''
      '  <h2 class="no-num no-toc" id=abstract>Abstract</h2>'
      ''
      
        '  <p><em>Selectors</em> are patterns that match against elements' +
        ' in a tree,'
      
        '   and as such form one of several technologies that can be used' +
        ' to select'
      
        '   nodes in an XML document. Selectors have been optimized for u' +
        'se with HTML'
      
        '   and XML, and are designed to be usable in performance-critica' +
        'l code.'
      ''
      
        '  <p><acronym title="Cascading Style Sheets">CSS</acronym> (Casc' +
        'ading Style'
      
        '   Sheets) is a language for describing the rendering of <acrony' +
        'm'
      '   title="Hypertext Markup Language">HTML</acronym> and <acronym'
      
        '   title="Extensible Markup Language">XML</acronym> documents on' +
        ' screen, on'
      
        '   paper, in speech, etc. CSS uses Selectors for binding style p' +
        'roperties to'
      '   elements in the document.'
      ''
      
        '  <p>This document describes the selectors that already exist in' +
        ' <abbr'
      '   title="CSS level 1">CSS1</abbr> <a href="#CSS1"'
      
        '   rel=biblioentry>[CSS1]<!--{{CSS1}}--></a> and <abbr title="CS' +
        'S level'
      '   2">CSS2</abbr> <a href="#CSS21"'
      
        '   rel=biblioentry>[CSS21]<!--{{!CSS21}}--></a>, and further int' +
        'roduces new'
      
        '   selectors for <abbr title="CSS level 3">CSS3</abbr> and other' +
        ' languages'
      '   that may need them.'
      ''
      '  <p>Selectors define the following function:'
      ''
      '  <pre>expression &#x2217; element &rarr; boolean</pre>'
      ''
      
        '  <p>That is, given an element and a selector, this specificatio' +
        'n defines'
      '   whether that element matches the selector.'
      ''
      
        '  <p>These expressions can also be used, for instance, to select' +
        ' a set of'
      
        '   elements, or a single element from a set of elements, by eval' +
        'uating the'
      
        '   expression across all the elements in a subtree. <acronym tit' +
        'le="Simple'
      
        '   Tree Transformation Sheets">STTS</acronym> (Simple Tree Trans' +
        'formation'
      
        '   Sheets), a language for transforming XML trees, uses this mec' +
        'hanism. <a'
      '   href="#STTS3" rel=biblioentry>[STTS3]<!--{{STTS3}}--></a>'
      ''
      
        '  <h2 class="no-num no-toc" id=status>Status of this document</h' +
        '2>'
      '  <!--begin-status-->'
      ''
      
        '  <p id="xxx"><em>This section describes the status of this docu' +
        'ment at the time of'
      
        '   its publication. Other documents may supersede this document.' +
        ' A list of'
      
        '   current W3C publications and the latest revision of this tech' +
        'nical report'
      
        '   can be found in the <a href="http://www.w3.org/TR/">W3C techn' +
        'ical reports'
      '   index at http://www.w3.org/TR/.</a></em>'
      ''
      '  <p>This document was produced by the <a'
      
        '   href="http://www.w3.org/Style/CSS/members">CSS Working Group<' +
        '/a> as a <a'
      
        '   href="http://www.w3.org/Consortium/Process/tr#RecsPR">Propose' +
        'd'
      '   Recommendation.</a>'
      ''
      
        '  <p>A W3C Recommendation is a mature document that has been wid' +
        'ely'
      
        '   reviewed and has been shown to be implementable. W3C encourag' +
        'es everybody'
      
        '   to implement this specification. Comments may be sent to the ' +
        '(<a'
      
        '   href="http://lists.w3.org/Archives/Public/www-style/">archive' +
        'd</a>) public'
      '   mailing list <a'
      
        '   href="mailto:www-style@w3.org?Subject=%5Bcss3-selectors%5D%20' +
        'PUT%20SUBJECT%20HERE">www-style@w3.org</a>'
      
        '   (see <a href="http://www.w3.org/Mail/Request">instructions</a' +
        '>). When'
      
        '   sending e-mail, please put the text &#8220;css3-selectors&#82' +
        '21; in the'
      
        '   subject, preferably like this: &#8220;[<!---->css3-selectors<' +
        '!---->]'
      '   <em>&hellip;summary of comment&hellip;</em>&#8221;'
      ''
      
        '<p>This document has been reviewed by W3C Members, by software d' +
        'evelopers, and by other W3C groups and interested parties, and i' +
        's endorsed by the Director as a W3C Recommendation. It is a stab' +
        'le document and may be used as reference material or cited from ' +
        'another document. W3C'#39's role in making the Recommendation is to ' +
        'draw attention to the specification and to promote its widesprea' +
        'd deployment. This enhances the functionality and interoperabili' +
        'ty of the Web.</p>'
      ''
      
        '  <p>This document was produced by a group operating under the <' +
        'a'
      
        '   href="http://www.w3.org/Consortium/Patent-Policy-20040205/">5' +
        '&nbsp;February'
      '   2004 W3C Patent Policy</a>. W3C maintains a <a'
      '   href="http://www.w3.org/2004/01/pp-impl/32061/status"'
      
        '   rel=disclosure>public list of any patent disclosures</a> made' +
        ' in'
      
        '   connection with the deliverables of the group; that page also' +
        ' includes'
      
        '   instructions for disclosing a patent. An individual who has a' +
        'ctual'
      
        '   knowledge of a patent which the individual believes contains ' +
        '<a'
      
        '   href="http://www.w3.org/Consortium/Patent-Policy-20040205/#de' +
        'f-essential">Essential'
      
        '   Claim(s)</a> must disclose the information in accordance with' +
        ' <a'
      
        '   href="http://www.w3.org/Consortium/Patent-Policy-20040205/#se' +
        'c-Disclosure">'
      '   section&nbsp;6 of the W3C Patent Policy</a>.</p>'
      '  <!--end-status-->'
      ''
      '  <p>A separate <a'
      
        '   href="/Style/CSS/Test/CSS3/Selectors/20091025/reports/CR-ImpR' +
        'eport.html">'
      
        '   implementation report</a> contains a test suite and shows sev' +
        'eral'
      '   implementations of the specification.'
      ''
      
        '  <p id=changes>This document is the same as the previous, Propo' +
        'sed Recommendation'
      
        '   version, except for editorial changes to the front matter, an' +
        'd updating of references.'
      ''
      ''
      '  <h2 class="no-num no-toc" id=contents>Table of Contents</h2>'
      '  <!--begin-toc-->'
      ''
      '  <ul class=toc>'
      
        '   <li><a href="#context"><span class=secno>1. </span>Introducti' +
        'on</a>'
      '    <ul class=toc>'
      '     <li><a href="#dependencies"><span class=secno>1.1.'
      '      </span>Dependencies</a>'
      ''
      
        '     <li><a href="#terminology"><span class=secno>1.2. </span>Te' +
        'rminology</a>'
      ''
      ''
      
        '     <li><a href="#changesFromCSS2"><span class=secno>1.3. </spa' +
        'n>Changes'
      '      from CSS2</a>'
      '    </ul>'
      ''
      
        '   <li><a href="#selectors"><span class=secno>2. </span>Selector' +
        's</a>'
      ''
      
        '   <li><a href="#casesens"><span class=secno>3. </span>Case sens' +
        'itivity</a>'
      ''
      
        '   <li><a href="#selector-syntax"><span class=secno>4. </span>Se' +
        'lector'
      '    syntax</a>'
      ''
      '   <li><a href="#grouping"><span class=secno>5. </span>Groups of'
      '    selectors</a>'
      ''
      
        '   <li><a href="#simple-selectors"><span class=secno>6. </span>S' +
        'imple'
      '    selectors</a>'
      '    <ul class=toc>'
      
        '     <li><a href="#type-selectors"><span class=secno>6.1. </span' +
        '>Type'
      '      selector</a>'
      '      <ul class=toc>'
      
        '       <li><a href="#typenmsp"><span class=secno>6.1.1. </span>T' +
        'ype selectors'
      '        and namespaces</a>'
      '      </ul>'
      ''
      '     <li><a href="#universal-selector"><span class=secno>6.2.'
      '      </span>Universal selector </a>'
      '      <ul class=toc>'
      
        '       <li><a href="#univnmsp"><span class=secno>6.2.1. </span>U' +
        'niversal'
      '        selector and namespaces</a>'
      '      </ul>'
      ''
      '     <li><a href="#attribute-selectors"><span class=secno>6.3.'
      '      </span>Attribute selectors</a>'
      '      <ul class=toc>'
      
        '       <li><a href="#attribute-representation"><span class=secno' +
        '>6.3.1.'
      '        </span>Attribute presence and value selectors</a>'
      ''
      
        '       <li><a href="#attribute-substrings"><span class=secno>6.3' +
        '.2.'
      '        </span>Substring matching attribute selectors</a>'
      ''
      
        '       <li><a href="#attrnmsp"><span class=secno>6.3.3. </span>A' +
        'ttribute'
      '        selectors and namespaces</a>'
      ''
      
        '       <li><a href="#def-values"><span class=secno>6.3.4. </span' +
        '>Default'
      '        attribute values in DTDs</a>'
      '      </ul>'
      ''
      
        '     <li><a href="#class-html"><span class=secno>6.4. </span>Cla' +
        'ss'
      '      selectors</a>'
      ''
      
        '     <li><a href="#id-selectors"><span class=secno>6.5. </span>I' +
        'D'
      '      selectors</a>'
      ''
      '     <li><a href="#pseudo-classes"><span class=secno>6.6.'
      '      </span>Pseudo-classes</a>'
      '      <ul class=toc>'
      
        '       <li><a href="#dynamic-pseudos"><span class=secno>6.6.1. <' +
        '/span>Dynamic'
      '        pseudo-classes</a>'
      '        <ul class=toc>'
      
        '         <li><a href="#the-link-pseudo-classes-link-and-visited"' +
        '><span'
      
        '          class=secno>6.6.1.1. </span>The link pseudo-classes: :' +
        'link and'
      '          :visited</a>'
      ''
      
        '         <li><a href="#the-user-action-pseudo-classes-hover-act"' +
        '><span'
      
        '          class=secno>6.6.1.2. </span>The user action pseudo-cla' +
        'sses :hover,'
      '          :active, and :focus</a>'
      '        </ul>'
      ''
      
        '       <li><a href="#target-pseudo"><span class=secno>6.6.2. </s' +
        'pan>The'
      '        target pseudo-class :target</a>'
      ''
      
        '       <li><a href="#lang-pseudo"><span class=secno>6.6.3. </spa' +
        'n>The'
      '        language pseudo-class :lang</a>'
      ''
      
        '       <li><a href="#UIstates"><span class=secno>6.6.4. </span>T' +
        'he UI element'
      '        states pseudo-classes</a>'
      '        <ul class=toc>'
      
        '         <li><a href="#enableddisabled"><span class=secno>6.6.4.' +
        '1. </span>The'
      '          :enabled and :disabled pseudo-classes</a>'
      ''
      
        '         <li><a href="#checked"><span class=secno>6.6.4.2. </spa' +
        'n>The'
      '          :checked pseudo-class</a>'
      ''
      
        '         <li><a href="#indeterminate"><span class=secno>6.6.4.3.' +
        ' </span>The'
      '          :indeterminate pseudo-class</a>'
      '        </ul>'
      ''
      
        '       <li><a href="#structural-pseudos"><span class=secno>6.6.5' +
        '.'
      '        </span>Structural pseudo-classes</a>'
      '        <ul class=toc>'
      
        '         <li><a href="#root-pseudo"><span class=secno>6.6.5.1. <' +
        '/span>:root'
      '          pseudo-class</a>'
      ''
      
        '         <li><a href="#nth-child-pseudo"><span class=secno>6.6.5' +
        '.2.'
      '          </span>:nth-child() pseudo-class</a>'
      ''
      
        '         <li><a href="#nth-last-child-pseudo"><span class=secno>' +
        '6.6.5.3.'
      '          </span>:nth-last-child() pseudo-class</a>'
      ''
      
        '         <li><a href="#nth-of-type-pseudo"><span class=secno>6.6' +
        '.5.4.'
      '          </span>:nth-of-type() pseudo-class</a>'
      ''
      
        '         <li><a href="#nth-last-of-type-pseudo"><span class=secn' +
        'o>6.6.5.5.'
      '          </span>:nth-last-of-type() pseudo-class</a>'
      ''
      
        '         <li><a href="#first-child-pseudo"><span class=secno>6.6' +
        '.5.6.'
      '          </span>:first-child pseudo-class</a>'
      ''
      
        '         <li><a href="#last-child-pseudo"><span class=secno>6.6.' +
        '5.7.'
      '          </span>:last-child pseudo-class</a>'
      ''
      
        '         <li><a href="#first-of-type-pseudo"><span class=secno>6' +
        '.6.5.8.'
      '          </span>:first-of-type pseudo-class</a>'
      ''
      
        '         <li><a href="#last-of-type-pseudo"><span class=secno>6.' +
        '6.5.9.'
      '          </span>:last-of-type pseudo-class</a>'
      ''
      
        '         <li><a href="#only-child-pseudo"><span class=secno>6.6.' +
        '5.10.'
      '          </span>:only-child pseudo-class</a>'
      ''
      
        '         <li><a href="#only-of-type-pseudo"><span class=secno>6.' +
        '6.5.11.'
      '          </span>:only-of-type pseudo-class</a>'
      ''
      '         <li><a href="#empty-pseudo"><span class=secno>6.6.5.12.'
      '          </span>:empty pseudo-class</a>'
      '        </ul>'
      ''
      '       <li><a href="#content-selectors"><span class=secno>6.6.6.'
      '        </span>Blank</a>'
      ''
      
        '       <li><a href="#negation"><span class=secno>6.6.7. </span>T' +
        'he negation'
      '        pseudo-class</a>'
      '      </ul>'
      '    </ul>'
      ''
      '   <li><a href="#pseudo-elements"><span class=secno>7.'
      '    </span>Pseudo-elements</a>'
      '    <ul class=toc>'
      
        '     <li><a href="#first-line"><span class=secno>7.1. </span>The' +
        ' ::first-line'
      '      pseudo-element</a>'
      '      <ul class=toc>'
      
        '       <li><a href="#first-formatted-line"><span class=secno>7.1' +
        '.1.'
      '        </span>First formatted line definition in CSS</a>'
      '      </ul>'
      ''
      
        '     <li><a href="#first-letter"><span class=secno>7.2. </span>T' +
        'he'
      '      ::first-letter pseudo-element</a>'
      '      <ul class=toc>'
      
        '       <li><a href="#application-in-css"><span class=secno>7.2.1' +
        '.'
      '        </span>Application in CSS</a>'
      '      </ul>'
      ''
      
        '     <li><a href="#selection"><span class=secno>7.3. </span>Blan' +
        'k</a>'
      ''
      
        '     <li><a href="#gen-content"><span class=secno>7.4. </span>Th' +
        'e ::before'
      '      and ::after pseudo-elements</a>'
      '    </ul>'
      ''
      
        '   <li><a href="#combinators"><span class=secno>8. </span>Combin' +
        'ators</a>'
      '    <ul class=toc>'
      
        '     <li><a href="#descendant-combinators"><span class=secno>8.1' +
        '.'
      '      </span>Descendant combinator</a>'
      ''
      
        '     <li><a href="#child-combinators"><span class=secno>8.2. </s' +
        'pan>Child'
      '      combinators</a>'
      ''
      
        '     <li><a href="#sibling-combinators"><span class=secno>8.3. <' +
        '/span>Sibling'
      '      combinators</a>'
      '      <ul class=toc>'
      
        '       <li><a href="#adjacent-sibling-combinators"><span class=s' +
        'ecno>8.3.1.'
      '        </span>Adjacent sibling combinator</a>'
      ''
      
        '       <li><a href="#general-sibling-combinators"><span class=se' +
        'cno>8.3.2.'
      '        </span>General sibling combinator</a>'
      '      </ul>'
      '    </ul>'
      ''
      
        '   <li><a href="#specificity"><span class=secno>9. </span>Calcul' +
        'ating a'
      '    selector'#39's specificity</a>'
      ''
      
        '   <li><a href="#w3cselgrammar"><span class=secno>10. </span>The' +
        ' grammar of'
      '    Selectors</a>'
      '    <ul class=toc>'
      
        '     <li><a href="#grammar"><span class=secno>10.1. </span>Gramm' +
        'ar</a>'
      ''
      
        '     <li><a href="#lex"><span class=secno>10.2. </span>Lexical s' +
        'canner</a>'
      '    </ul>'
      ''
      
        '   <li><a href="#profiling"><span class=secno>11. </span>Profile' +
        's</a>'
      ''
      
        '   <li><a href="#Conformance"><span class=secno>12. </span>Confo' +
        'rmance and'
      '    requirements</a>'
      ''
      '   <li><a href="#Tests"><span class=secno>13. </span>Tests</a>'
      ''
      
        '   <li><a href="#ACKS"><span class=secno>14. </span>Acknowledgem' +
        'ents</a>'
      ''
      
        '   <li><a href="#references"><span class=secno>15. </span>Refere' +
        'nces</a>'
      '    <ul class=toc>'
      '     <li><a href="#normative-references"><span class=secno>15.1.'
      '      </span>Normative References</a>'
      ''
      
        '     <li><a href="#informative-references"><span class=secno>15.' +
        '2.'
      '      </span>Informative References</a>'
      '    </ul>'
      '  </ul>'
      '  <!--end-toc-->'
      ''
      '  <h2 id=context><span class=secno>1. </span>Introduction</h2>'
      ''
      
        '  <p>Selectors Level 1 and Selectors Level 2 are defined as the ' +
        'subsets of'
      '   selector functionality defined in the <a'
      '   href="http://www.w3.org/TR/REC-CSS1">CSS1</a> and <a'
      '   href="http://www.w3.org/TR/CSS21/">CSS2.1</a> specifications,'
      '   respectively.'
      ''
      
        '  <h3 id=dependencies><span class=secno>1.1. </span>Dependencies' +
        '</h3>'
      ''
      
        '  <p>Some features of this specification are specific to CSS, or' +
        ' have'
      
        '   particular limitations or rules specific to CSS. In this spec' +
        'ification,'
      
        '   these have been described in terms of CSS2.1. <a href="#CSS21' +
        '"'
      '   rel=biblioentry>[CSS21]<!--{{!CSS21}}--></a>'
      ''
      
        '  <h3 id=terminology><span class=secno>1.2. </span>Terminology</' +
        'h3>'
      ''
      
        '  <p>All of the text of this specification is normative except e' +
        'xamples,'
      '   notes, and sections explicitly marked as non-normative.'
      ''
      '  <p>Additional terminology is defined in the <a'
      
        '   href="http://www.w3.org/TR/CSS21/conform.html#defs">Definitio' +
        'ns</a>'
      
        '   section of <a href="#CSS21" rel=biblioentry>[CSS21]<!--{{!CSS' +
        '21}}--></a>.'
      
        '   Examples of document source code and fragments are given in X' +
        'ML [[XML10]'
      '   or HTML [[HTML40]] syntax.'
      ''
      
        '  <h3 id=changesFromCSS2><span class=secno>1.3. </span>Changes f' +
        'rom CSS2</h3>'
      ''
      '  <p><em>This section is non-normative.</em>'
      ''
      
        '  <p>The main differences between the selectors in CSS2 and thos' +
        'e in'
      '   Selectors are:'
      ''
      '  <ul>'
      
        '   <li>the list of basic definitions (selector, group of selecto' +
        'rs, simple'
      
        '    selector, etc.) has been changed; in particular, what was re' +
        'ferred to in'
      
        '    CSS2 as a simple selector is now called a sequence of simple' +
        ' selectors,'
      
        '    and the term "simple selector" is now used for the component' +
        's of this'
      '    sequence'
      ''
      
        '   <li>an optional namespace component is now allowed in element' +
        ' type'
      '    selectors, the universal selector and attribute selectors'
      ''
      
        '   <li>a <a href="#general-sibling-combinators">new combinator</' +
        'a> has been'
      '    introduced'
      ''
      
        '   <li>new simple selectors including substring matching attribu' +
        'te selectors,'
      '    and new pseudo-classes'
      ''
      
        '   <li>new pseudo-elements, and introduction of the "::" convent' +
        'ion for'
      '    pseudo-elements'
      ''
      '   <li>the grammar has been rewritten'
      ''
      
        '   <li>profiles to be added to specifications integrating Select' +
        'ors and'
      
        '    defining the set of selectors which is actually supported by' +
        ' each'
      '    specification'
      ''
      
        '   <li>Selectors are now a CSS3 Module and an independent specif' +
        'ication;'
      
        '    other specifications can now refer to this document independ' +
        'ently of CSS'
      ''
      '   <li>the specification now has its own test suite'
      '  </ul>'
      ''
      '  <h2 id=selectors><span class=secno>2. </span>Selectors</h2>'
      ''
      
        '  <p><em>This section is non-normative, as it merely summarizes ' +
        'the following'
      '   sections.</em>'
      ''
      
        '  <p>A Selector represents a structure. This structure can be us' +
        'ed as a'
      
        '   condition (e.g. in a CSS rule) that determines which elements' +
        ' a selector'
      
        '   matches in the document tree, or as a flat description of the' +
        ' HTML or XML'
      '   fragment corresponding to that structure.'
      ''
      
        '  <p>Selectors may range from simple element names to rich conte' +
        'xtual'
      '   representations.'
      ''
      '  <p>The following table summarizes the Selector syntax:'
      ''
      '  <table class=selectorsReview>'
      '   <thead>'
      '    <tr>'
      '     <th class=pattern>Pattern'
      ''
      '     <th class=meaning>Meaning'
      ''
      '     <th class=described>Described in section'
      ''
      '     <th class=origin>First defined in CSS level'
      ''
      '   <tbody>'
      '    <tr>'
      '     <td class=pattern>*'
      ''
      '     <td class=meaning>any element'
      ''
      
        '     <td class=described><a href="#universal-selector">Universal' +
        ' selector</a>'
      ''
      '     <td class=origin>2'
      ''
      '    <tr>'
      '     <td class=pattern>E'
      ''
      '     <td class=meaning>an element of type E'
      ''
      
        '     <td class=described><a href="#type-selectors">Type selector' +
        '</a>'
      ''
      '     <td class=origin>1'
      ''
      '    <tr>'
      '     <td class=pattern>E[foo]'
      ''
      '     <td class=meaning>an E element with a "foo" attribute'
      ''
      
        '     <td class=described><a href="#attribute-selectors">Attribut' +
        'e'
      '      selectors</a>'
      ''
      '     <td class=origin>2'
      ''
      '    <tr>'
      '     <td class=pattern>E[foo="bar"]'
      ''
      
        '     <td class=meaning>an E element whose "foo" attribute value ' +
        'is exactly'
      '      equal to "bar"'
      ''
      
        '     <td class=described><a href="#attribute-selectors">Attribut' +
        'e'
      '      selectors</a>'
      ''
      '     <td class=origin>2'
      ''
      '    <tr>'
      '     <td class=pattern>E[foo~="bar"]'
      ''
      
        '     <td class=meaning>an E element whose "foo" attribute value ' +
        'is a list of'
      
        '      whitespace-separated values, one of which is exactly equal' +
        ' to "bar"'
      ''
      
        '     <td class=described><a href="#attribute-selectors">Attribut' +
        'e'
      '      selectors</a>'
      ''
      '     <td class=origin>2'
      ''
      '    <tr>'
      '     <td class=pattern>E[foo^="bar"]'
      ''
      
        '     <td class=meaning>an E element whose "foo" attribute value ' +
        'begins'
      '      exactly with the string "bar"'
      ''
      
        '     <td class=described><a href="#attribute-selectors">Attribut' +
        'e'
      '      selectors</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E[foo$="bar"]'
      ''
      
        '     <td class=meaning>an E element whose "foo" attribute value ' +
        'ends exactly'
      '      with the string "bar"'
      ''
      
        '     <td class=described><a href="#attribute-selectors">Attribut' +
        'e'
      '      selectors</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E[foo*="bar"]'
      ''
      
        '     <td class=meaning>an E element whose "foo" attribute value ' +
        'contains the'
      '      substring "bar"'
      ''
      
        '     <td class=described><a href="#attribute-selectors">Attribut' +
        'e'
      '      selectors</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E[foo|="en"]'
      ''
      '     <td class=meaning>an E element whose "foo" attribute has a'
      
        '      hyphen-separated list of values beginning (from the left) ' +
        'with "en"'
      ''
      
        '     <td class=described><a href="#attribute-selectors">Attribut' +
        'e'
      '      selectors</a>'
      ''
      '     <td class=origin>2'
      ''
      '    <tr>'
      '     <td class=pattern>E:root'
      ''
      '     <td class=meaning>an E element, root of the document'
      ''
      
        '     <td class=described><a href="#structural-pseudos">Structura' +
        'l'
      '      pseudo-classes</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E:nth-child(n)'
      ''
      
        '     <td class=meaning>an E element, the n-th child of its paren' +
        't'
      ''
      
        '     <td class=described><a href="#structural-pseudos">Structura' +
        'l'
      '      pseudo-classes</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E:nth-last-child(n)'
      ''
      
        '     <td class=meaning>an E element, the n-th child of its paren' +
        't, counting'
      '      from the last one'
      ''
      
        '     <td class=described><a href="#structural-pseudos">Structura' +
        'l'
      '      pseudo-classes</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E:nth-of-type(n)'
      ''
      
        '     <td class=meaning>an E element, the n-th sibling of its typ' +
        'e'
      ''
      
        '     <td class=described><a href="#structural-pseudos">Structura' +
        'l'
      '      pseudo-classes</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E:nth-last-of-type(n)'
      ''
      
        '     <td class=meaning>an E element, the n-th sibling of its typ' +
        'e, counting'
      '      from the last one'
      ''
      
        '     <td class=described><a href="#structural-pseudos">Structura' +
        'l'
      '      pseudo-classes</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E:first-child'
      ''
      '     <td class=meaning>an E element, first child of its parent'
      ''
      
        '     <td class=described><a href="#structural-pseudos">Structura' +
        'l'
      '      pseudo-classes</a>'
      ''
      '     <td class=origin>2'
      ''
      '    <tr>'
      '     <td class=pattern>E:last-child'
      ''
      '     <td class=meaning>an E element, last child of its parent'
      ''
      
        '     <td class=described><a href="#structural-pseudos">Structura' +
        'l'
      '      pseudo-classes</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E:first-of-type'
      ''
      '     <td class=meaning>an E element, first sibling of its type'
      ''
      
        '     <td class=described><a href="#structural-pseudos">Structura' +
        'l'
      '      pseudo-classes</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E:last-of-type'
      ''
      '     <td class=meaning>an E element, last sibling of its type'
      ''
      
        '     <td class=described><a href="#structural-pseudos">Structura' +
        'l'
      '      pseudo-classes</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E:only-child'
      ''
      '     <td class=meaning>an E element, only child of its parent'
      ''
      
        '     <td class=described><a href="#structural-pseudos">Structura' +
        'l'
      '      pseudo-classes</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E:only-of-type'
      ''
      '     <td class=meaning>an E element, only sibling of its type'
      ''
      
        '     <td class=described><a href="#structural-pseudos">Structura' +
        'l'
      '      pseudo-classes</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E:empty'
      ''
      
        '     <td class=meaning>an E element that has no children (includ' +
        'ing text'
      '      nodes)'
      ''
      
        '     <td class=described><a href="#structural-pseudos">Structura' +
        'l'
      '      pseudo-classes</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E:link<br>'
      '      E:visited'
      ''
      
        '     <td class=meaning>an E element being the source anchor of a' +
        ' hyperlink of'
      
        '      which the target is not yet visited (:link) or already vis' +
        'ited'
      '      (:visited)'
      ''
      
        '     <td class=described><a href="#link">The link pseudo-classes' +
        '</a>'
      ''
      '     <td class=origin>1'
      ''
      '    <tr>'
      '     <td class=pattern>E:active<br>'
      '      E:hover<br>'
      '      E:focus'
      ''
      '     <td class=meaning>an E element during certain user actions'
      ''
      
        '     <td class=described><a href="#useraction-pseudos">The user ' +
        'action'
      '      pseudo-classes</a>'
      ''
      '     <td class=origin>1 and 2'
      ''
      '    <tr>'
      '     <td class=pattern>E:target'
      ''
      
        '     <td class=meaning>an E element being the target of the refe' +
        'rring URI'
      ''
      
        '     <td class=described><a href="#target-pseudo">The target pse' +
        'udo-class</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E:lang(fr)'
      ''
      
        '     <td class=meaning>an element of type E in language "fr" (th' +
        'e document'
      '      language specifies how language is determined)'
      ''
      
        '     <td class=described><a href="#lang-pseudo">The :lang() pseu' +
        'do-class</a>'
      ''
      '     <td class=origin>2'
      ''
      '    <tr>'
      '     <td class=pattern>E:enabled<br>'
      '      E:disabled'
      ''
      
        '     <td class=meaning>a user interface element E which is enabl' +
        'ed or'
      '      disabled'
      ''
      
        '     <td class=described><a href="#UIstates">The UI element stat' +
        'es'
      '      pseudo-classes</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E:checked<!--<br>E:indeterminate-->'
      ''
      '     <td class=meaning>a user interface element E which is'
      '      checked<!-- or in an'
      '      indeterminate state--> (for instance a'
      '      radio-button or checkbox)'
      ''
      
        '     <td class=described><a href="#UIstates">The UI element stat' +
        'es'
      '      pseudo-classes</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E::first-line'
      ''
      '     <td class=meaning>the first formatted line of an E element'
      ''
      '     <td class=described><a href="#first-line">The ::first-line'
      '      pseudo-element</a>'
      ''
      '     <td class=origin>1'
      ''
      '    <tr>'
      '     <td class=pattern>E::first-letter'
      ''
      
        '     <td class=meaning>the first formatted letter of an E elemen' +
        't'
      ''
      
        '     <td class=described><a href="#first-letter">The ::first-let' +
        'ter'
      '      pseudo-element</a>'
      ''
      '     <td class=origin>1'
      ''
      '    <tr>'
      '     <td class=pattern>E::before'
      ''
      '     <td class=meaning>generated content before an E element'
      ''
      '     <td class=described><a href="#gen-content">The ::before'
      '      pseudo-element</a>'
      ''
      '     <td class=origin>2'
      ''
      '    <tr>'
      '     <td class=pattern>E::after'
      ''
      '     <td class=meaning>generated content after an E element'
      ''
      '     <td class=described><a href="#gen-content">The ::after'
      '      pseudo-element</a>'
      ''
      '     <td class=origin>2'
      ''
      '    <tr>'
      '     <td class=pattern>E.warning'
      ''
      
        '     <td class=meaning>an E element whose class is "warning" (th' +
        'e document'
      '      language specifies how class is determined).'
      ''
      
        '     <td class=described><a href="#class-html">Class selectors</' +
        'a>'
      ''
      '     <td class=origin>1'
      ''
      '    <tr>'
      '     <td class=pattern>E#myid'
      ''
      '     <td class=meaning>an E element with ID equal to "myid".'
      ''
      
        '     <td class=described><a href="#id-selectors">ID selectors</a' +
        '>'
      ''
      '     <td class=origin>1'
      ''
      '    <tr>'
      '     <td class=pattern>E:not(s)'
      ''
      
        '     <td class=meaning>an E element that does not match simple s' +
        'elector s'
      ''
      
        '     <td class=described><a href="#negation">Negation pseudo-cla' +
        'ss</a>'
      ''
      '     <td class=origin>3'
      ''
      '    <tr>'
      '     <td class=pattern>E F'
      ''
      '     <td class=meaning>an F element descendant of an E element'
      ''
      
        '     <td class=described><a href="#descendant-combinators">Desce' +
        'ndant'
      '      combinator</a>'
      ''
      '     <td class=origin>1'
      ''
      '    <tr>'
      '     <td class=pattern>E &gt; F'
      ''
      '     <td class=meaning>an F element child of an E element'
      ''
      
        '     <td class=described><a href="#child-combinators">Child comb' +
        'inator</a>'
      ''
      '     <td class=origin>2'
      ''
      '    <tr>'
      '     <td class=pattern>E + F'
      ''
      
        '     <td class=meaning>an F element immediately preceded by an E' +
        ' element'
      ''
      
        '     <td class=described><a href="#adjacent-sibling-combinators"' +
        '>Adjacent'
      '      sibling combinator</a>'
      ''
      '     <td class=origin>2'
      ''
      '    <tr>'
      '     <td class=pattern>E ~ F'
      ''
      '     <td class=meaning>an F element preceded by an E element'
      ''
      
        '     <td class=described><a href="#general-sibling-combinators">' +
        'General'
      '      sibling combinator</a>'
      ''
      '     <td class=origin>3'
      '  </table>'
      ''
      
        '  <p>The meaning of each selector is derived from the table abov' +
        'e by'
      
        '   prepending "matches" to the contents of each cell in the "Mea' +
        'ning" column.'
      ''
      
        '  <h2 id=casesens><span class=secno>3. </span>Case sensitivity</' +
        'h2>'
      ''
      
        '  <p>All Selectors syntax is case-insensitive within the ASCII r' +
        'ange (i.e.'
      
        '   [a-z] and [A-Z] are equivalent), except for parts that are no' +
        't under the'
      
        '   control of Selectors. The case sensitivity of document langua' +
        'ge element'
      
        '   names, attribute names, and attribute values in selectors dep' +
        'ends on the'
      '   document language. For example, in HTML, element names are'
      
        '   case-insensitive, but in XML, they are case-sensitive. Case s' +
        'ensitivity of'
      '   namespace prefixes is defined in <a href="#CSS3NAMESPACE"'
      '   rel=biblioentry>[CSS3NAMESPACE]<!--{{!CSS3NAMESPACE}}--></a>.'
      ''
      
        '  <h2 id=selector-syntax><span class=secno>4. </span>Selector sy' +
        'ntax</h2>'
      ''
      
        '  <p>A <dfn id=selector>selector</dfn> is a chain of one or more' +
        ' <a'
      
        '   href="#sequence">sequences of simple selectors</a> separated ' +
        'by <a'
      '   href="#combinators">combinators</a>. One <a'
      
        '   href="#pseudo-elements">pseudo-element</a> may be appended to' +
        ' the last'
      '   sequence of simple selectors in a selector.'
      ''
      
        '  <p>A <dfn id=sequence-of-simple-selectors><a name=sequence>seq' +
        'uence of'
      '   simple selectors</a></dfn> is a chain of <a'
      
        '   href="#simple-selectors-dfn">simple selectors</a> that are no' +
        't separated'
      
        '   by a <a href="#combinators">combinator</a>. It always begins ' +
        'with a <a'
      '   href="#type-selectors">type selector</a> or a <a'
      
        '   href="#universal-selector">universal selector</a>. No other t' +
        'ype selector'
      '   or universal selector is allowed in the sequence.'
      ''
      
        '  <p>A <dfn id=simple-selector><a name=simple-selectors-dfn></a>' +
        '<a'
      
        '   href="#simple-selectors">simple selector</a></dfn> is either ' +
        'a <a'
      '   href="#type-selectors">type selector</a>, <a'
      '   href="#universal-selector">universal selector</a>, <a'
      '   href="#attribute-selectors">attribute selector</a>, <a'
      
        '   href="#class-html">class selector</a>, <a href="#id-selectors' +
        '">ID'
      '   selector</a>, or <a href="#pseudo-classes">pseudo-class</a>.'
      ''
      '  <p><dfn id=combinators0>Combinators</dfn> are: whitespace,'
      
        '   &quot;greater-than sign&quot; (U+003E, <code>&gt;</code>), &q' +
        'uot;plus'
      
        '   sign&quot; (U+002B, <code>+</code>) and &quot;tilde&quot; (U+' +
        '007E,'
      
        '   <code>~</code>). White space may appear between a combinator ' +
        'and the'
      
        '   simple selectors around it. <a name=whitespace></a>Only the c' +
        'haracters'
      
        '   "space" (U+0020), "tab" (U+0009), "line feed" (U+000A), "carr' +
        'iage return"'
      
        '   (U+000D), and "form feed" (U+000C) can occur in whitespace. O' +
        'ther'
      
        '   space-like characters, such as "em-space" (U+2003) and "ideog' +
        'raphic space"'
      '   (U+3000), are never part of whitespace.'
      ''
      
        '  <p>The elements of a document tree that are represented by a s' +
        'elector are'
      
        '   the <dfn id=subjects-of-the-selector><a name=subject></a>subj' +
        'ects of the'
      
        '   selector</dfn>. A selector consisting of a single sequence of' +
        ' simple'
      
        '   selectors represents any element satisfying its requirements.' +
        ' Prepending'
      
        '   another sequence of simple selectors and a combinator to a se' +
        'quence'
      
        '   imposes additional matching constraints, so the subjects of a' +
        ' selector are'
      
        '   always a subset of the elements represented by the last seque' +
        'nce of simple'
      '   selectors.'
      ''
      
        '  <p>An empty selector, containing no sequence of simple selecto' +
        'rs and no'
      
        '   pseudo-element, is an <a href="#Conformance">invalid selector' +
        '</a>.'
      ''
      
        '  <p>Characters in Selectors can be escaped with a backslash acc' +
        'ording to the'
      
        '   same <a href="http://www.w3.org/TR/CSS21/syndata.html#charact' +
        'ers">escaping'
      '   rules</a> as CSS. <a href="#CSS21"'
      '   rel=biblioentry>[CSS21]<!--{{!CSS21}}--></a>.'
      ''
      
        '  <p id=nsdecl>Certain selectors support namespace prefixes. The' +
        ' mechanism by'
      
        '   which namespace prefixes are <dfn id=declared>declared</dfn> ' +
        'should be'
      
        '   specified by the language that uses Selectors. If the languag' +
        'e does not'
      
        '   specify a namespace prefix declaration mechanism, then no pre' +
        'fixes are'
      '   declared. In CSS, namespace prefixes are declared with the <a'
      
        '   href="http://www.w3.org/TR/css3-namespace/#declaration"><code' +
        '>@namespace</code></a>'
      '   rule. <a href="#CSS3NAMESPACE"'
      '   rel=biblioentry>[CSS3NAMESPACE]<!--{{!CSS3NAMESPACE}}--></a>'
      ''
      
        '  <h2 id=grouping><span class=secno>5. </span>Groups of selector' +
        's</h2>'
      ''
      
        '  <p>A comma-separated list of selectors represents the union of' +
        ' all elements'
      
        '   selected by each of the individual selectors in the list. (A ' +
        'comma is'
      
        '   U+002C.) For example, in CSS when several selectors share the' +
        ' same'
      
        '   declarations, they may be grouped into a comma-separated list' +
        '. White space'
      '   may appear before and/or after the comma.'
      ''
      '  <div class=example>'
      '   <p>CSS example:</p>'
      ''
      
        '   <p>In this example, we condense three rules with identical de' +
        'clarations'
      '    into one. Thus,</p>'
      ''
      '   <pre>h1 { font-family: sans-serif }'
      'h2 { font-family: sans-serif }'
      'h3 { font-family: sans-serif }</pre>'
      ''
      '   <p>is equivalent to:</p>'
      ''
      '   <pre>h1, h2, h3 { font-family: sans-serif }</pre>'
      '  </div>'
      ''
      
        '  <p><strong>Warning</strong>: the equivalence is true in this e' +
        'xample'
      
        '   because all the selectors are valid selectors. If just one of' +
        ' these'
      
        '   selectors were invalid, the entire group of selectors would b' +
        'e invalid.'
      
        '   This would invalidate the rule for all three heading elements' +
        ', whereas in'
      
        '   the former case only one of the three individual heading rule' +
        's would be'
      '   invalidated.'
      ''
      '  <div class=example>'
      '   <p>Invalid CSS example:</p>'
      ''
      '   <pre>h1 { font-family: sans-serif }'
      'h2..foo { font-family: sans-serif }'
      'h3 { font-family: sans-serif }</pre>'
      ''
      '   <p>is not equivalent to:</p>'
      ''
      '   <pre>h1, h2..foo, h3 { font-family: sans-serif }</pre>'
      ''
      
        '   <p>because the above selector (<code>h1, h2..foo, h3</code>) ' +
        'is entirely'
      
        '    invalid and the entire style rule is dropped. (When the sele' +
        'ctors are not'
      
        '    grouped, only the rule for <code>h2..foo</code> is dropped.)' +
        '</p>'
      '  </div>'
      ''
      
        '  <h2 id=simple-selectors><span class=secno>6. </span>Simple sel' +
        'ectors</h2>'
      ''
      
        '  <h3 id=type-selectors><span class=secno>6.1. </span>Type selec' +
        'tor</h3>'
      ''
      
        '  <p>A <dfn id=type-selector>type selector</dfn> is the name of ' +
        'a document'
      '   language element type written using the syntax of <a'
      
        '   href="http://www.w3.org/TR/css3-namespace/#css-qnames">CSS qu' +
        'alified'
      '   names</a> <a href="#CSS3NAMESPACE"'
      
        '   rel=biblioentry>[CSS3NAMESPACE]<!--{{!CSS3NAMESPACE}}--></a>.' +
        ' A type'
      
        '   selector represents an instance of the element type in the do' +
        'cument tree.'
      ''
      '  <div class=example>'
      '   <p>Example:</p>'
      ''
      
        '   <p>The following selector represents an <code>h1</code> eleme' +
        'nt in the'
      '    document tree:</p>'
      ''
      '   <pre>h1</pre>'
      '  </div>'
      ''
      
        '  <h4 id=typenmsp><span class=secno>6.1.1. </span>Type selectors' +
        ' and'
      '   namespaces</h4>'
      ''
      
        '  <p>Type selectors allow an optional namespace component: a nam' +
        'espace prefix'
      
        '   that has been previously <a href="#nsdecl">declared</a> may b' +
        'e prepended'
      
        '   to the element name separated by the namespace separator &quo' +
        't;vertical'
      
        '   bar&quot; (U+007C, <code>|</code>). (See, e.g., <a href="#XML' +
        '-NAMES"'
      
        '   rel=biblioentry>[XML-NAMES]<!--{{XML-NAMES}}--></a> for the u' +
        'se of'
      '   namespaces in XML.)'
      ''
      
        '  <p>The namespace component may be left empty (no prefix before' +
        ' the'
      
        '   namespace separator) to indicate that the selector is only to' +
        ' represent'
      '   elements with no namespace.'
      ''
      
        '  <p>An asterisk may be used for the namespace prefix, indicatin' +
        'g that the'
      
        '   selector represents elements in any namespace (including elem' +
        'ents with no'
      '   namespace).'
      ''
      
        '  <p>Element type selectors that have no namespace component (no' +
        ' namespace'
      
        '   separator) represent elements without regard to the element'#39's' +
        ' namespace'
      
        '   (equivalent to "<code>*|</code>") unless a default namespace ' +
        'has been <a'
      
        '   href="#nsdecl">declared</a> for namespaced selectors (e.g. in' +
        ' CSS, in the'
      
        '   style sheet). If a default namespace has been declared, such ' +
        'selectors'
      '   will represent only elements in the default namespace.'
      ''
      
        '  <p>A type selector containing a namespace prefix that has not ' +
        'been'
      
        '   previously <a href="#nsdecl">declared</a> for namespaced sele' +
        'ctors is an'
      '   <a href="#Conformance">invalid</a> selector.'
      ''
      
        '  <p>In a namespace-aware client, the name part of element type ' +
        'selectors'
      
        '   (the part after the namespace separator, if it is present) wi' +
        'll only match'
      '   against the <a'
      
        '   href="http://www.w3.org/TR/REC-xml-names/#NT-LocalPart">local' +
        ' part</a> of'
      '   the element'#39's <a'
      
        '   href="http://www.w3.org/TR/REC-xml-names/#ns-qualnames">quali' +
        'fied'
      '   name</a>.'
      ''
      '  <p>In summary:'
      ''
      '  <dl>'
      '   <dt><code>ns|E</code>'
      ''
      '   <dd>elements with name E in namespace ns'
      ''
      '   <dt><code>*|E</code>'
      ''
      
        '   <dd>elements with name E in any namespace, including those wi' +
        'thout a'
      '    namespace'
      ''
      '   <dt><code>|E</code>'
      ''
      '   <dd>elements with name E without a namespace'
      ''
      '   <dt><code>E</code>'
      ''
      
        '   <dd>if no default namespace has been <a href="#nsdecl">declar' +
        'ed</a> for'
      
        '    selectors, this is equivalent to *|E. Otherwise it is equiva' +
        'lent to ns|E'
      '    where ns is the default namespace.'
      '  </dl>'
      ''
      '  <div class=example>'
      '   <p>CSS examples:</p>'
      ''
      '   <pre>@namespace foo url(http://www.example.com);'
      ' foo|h1 { color: blue }  /* first rule */'
      ' foo|* { color: yellow } /* second rule */'
      ' |h1 { color: red }      /* ...*/'
      ' *|h1 { color: green }'
      ' h1 { color: green }</pre>'
      ''
      
        '   <p>The first rule (not counting the <code>@namespace</code> a' +
        't-rule) will'
      
        '    match only <code>h1</code> elements in the "http://www.examp' +
        'le.com"'
      '    namespace.</p>'
      ''
      
        '   <p>The second rule will match all elements in the "http://www' +
        '.example.com"'
      '    namespace.</p>'
      ''
      
        '   <p>The third rule will match only <code>h1</code> elements wi' +
        'th no'
      '    namespace.</p>'
      ''
      
        '   <p>The fourth rule will match <code>h1</code> elements in any' +
        ' namespace'
      '    (including those without any namespace).</p>'
      ''
      
        '   <p>The last rule is equivalent to the fourth rule because no ' +
        'default'
      '    namespace has been defined.</p>'
      '  </div>'
      ''
      
        '  <h3 id=universal-selector><span class=secno>6.2. </span>Univer' +
        'sal selector</h3>'
      ''
      
        '  <p>The <dfn id=universal-selector0>universal selector</dfn>, w' +
        'ritten as a'
      
        '   <a href="http://www.w3.org/TR/css3-namespace/#css-qnames">CSS' +
        ' qualified'
      '   name</a> <a href="#CSS3NAMESPACE"'
      
        '   rel=biblioentry>[CSS3NAMESPACE]<!--{{!CSS3NAMESPACE}}--></a> ' +
        'with an'
      
        '   asterisk (<code>*</code> U+002A) as the local name, represent' +
        's the'
      
        '   qualified name of any element type. It represents any single ' +
        'element in'
      
        '   the document tree in any namespace (including those without a' +
        ' namespace)'
      
        '   if no default namespace has been specified for selectors. If ' +
        'a default'
      
        '   namespace has been specified, see <a href="#univnmsp">Univers' +
        'al selector'
      '   and Namespaces</a> below.'
      ''
      
        '  <p>If a universal selector represented by <code>*</code> (i.e.' +
        ' without a'
      '   namespace prefix) is not the only component of a <a'
      
        '   href="#sequence">sequence of simple selectors</a> selectors o' +
        'r is'
      
        '   immediately followed by a <a href="#pseudo-elements">pseudo-e' +
        'lement</a>,'
      
        '   then the <code>*</code> may be omitted and the universal sele' +
        'ctor'#39's'
      '   presence implied.'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      '   <ul>'
      
        '    <li><code>*[hreflang|=en]</code> and <code>[hreflang|=en]</c' +
        'ode> are'
      '     equivalent,'
      ''
      
        '    <li><code>*.warning</code> and <code>.warning</code> are equ' +
        'ivalent,'
      ''
      
        '    <li><code>*#myid</code> and <code>#myid</code> are equivalen' +
        't.'
      '   </ul>'
      '  </div>'
      ''
      
        '  <p class=note><strong>Note:</strong> it is recommended that th' +
        'e'
      
        '   <code>*</code> not be omitted, because it decreases the poten' +
        'tial'
      
        '   confusion between, for example, <code style="white-space: now' +
        'rap">div'
      '   :first-child</code> and <code style="white-space:'
      
        '   nowrap">div:first-child</code>. Here, <code style="white-spac' +
        'e:'
      '   nowrap">div *:first-child</code> is more readable.'
      ''
      
        '  <h4 id=univnmsp><span class=secno>6.2.1. </span>Universal sele' +
        'ctor and'
      '   namespaces</h4>'
      ''
      
        '  <p>The universal selector allows an optional namespace compone' +
        'nt. It is'
      '   used as follows:'
      ''
      '  <dl>'
      '   <dt><code>ns|*</code>'
      ''
      '   <dd>all elements in namespace ns'
      ''
      '   <dt><code>*|*</code>'
      ''
      '   <dd>all elements'
      ''
      '   <dt><code>|*</code>'
      ''
      '   <dd>all elements without a namespace'
      ''
      '   <dt><code>*</code>'
      ''
      
        '   <dd>if no default namespace has been specified, this is equiv' +
        'alent to *|*.'
      
        '    Otherwise it is equivalent to ns|* where ns is the default n' +
        'amespace.'
      '  </dl>'
      ''
      
        '  <p>A universal selector containing a namespace prefix that has' +
        ' not been'
      '   previously <a href="#nsdecl">declared</a> is an <a'
      '   href="#Conformance">invalid</a> selector.'
      ''
      
        '  <h3 id=attribute-selectors><span class=secno>6.3. </span>Attri' +
        'bute'
      '   selectors</h3>'
      ''
      
        '  <p>Selectors allow the representation of an element'#39's attribut' +
        'es. When a'
      
        '   selector is used as an expression to match against an element' +
        ', attribute'
      
        '   selectors must be considered to match an element if that elem' +
        'ent has an'
      
        '   attribute that matches the attribute represented by the attri' +
        'bute'
      '   selector.'
      ''
      
        '  <h4 id=attribute-representation><span class=secno>6.3.1. </spa' +
        'n>Attribute'
      '   presence and value selectors</h4>'
      ''
      '  <p>CSS2 introduced four attribute selectors:'
      ''
      '  <dl>'
      '   <dt><code>[att]</code>'
      ''
      
        '   <dd>Represents an element with the <code>att</code> attribute' +
        ', whatever'
      '    the value of the attribute.'
      ''
      '   <dt><code>[att=val]</code>'
      ''
      
        '   <dd>Represents an element with the <code>att</code> attribute' +
        ' whose value'
      '    is exactly "val".'
      ''
      '   <dt><code>[att~=val]</code>'
      ''
      
        '   <dd>Represents an element with the <code>att</code> attribute' +
        ' whose value'
      
        '    is a <a href="#whitespace">whitespace</a>-separated list of ' +
        'words, one of'
      
        '    which is exactly "val". If "val" contains whitespace, it wil' +
        'l never'
      
        '    represent anything (since the words are <em>separated</em> b' +
        'y spaces).'
      
        '    Also if "val" is the empty string, it will never represent a' +
        'nything.'
      ''
      '   <dt><code>[att|=val]</code>'
      ''
      
        '   <dd>Represents an element with the <code>att</code> attribute' +
        ', its value'
      
        '    either being exactly "val" or beginning with "val" immediate' +
        'ly followed'
      
        '    by "-" (U+002D). This is primarily intended to allow languag' +
        'e subcode'
      
        '    matches (e.g., the <code>hreflang</code> attribute on the <c' +
        'ode>a</code>'
      '    element in HTML) as described in BCP 47 (<a href="#BCP47"'
      
        '    rel=biblioentry>[BCP47]<!--{{BCP47}}--></a>) or its successo' +
        'r. For'
      
        '    <code>lang</code> (or <code>xml:lang</code>) language subcod' +
        'e matching,'
      '    please see <a href="#lang-pseudo">the <code>:lang</code>'
      '    pseudo-class</a>.'
      '  </dl>'
      ''
      '  <p>Attribute values must be CSS <a'
      
        '   href="http://www.w3.org/TR/CSS21/syndata.html#value-def-ident' +
        'ifier">identifiers</a>'
      
        '   or <a href="http://www.w3.org/TR/CSS21/syndata.html#strings">' +
        'strings</a>.'
      
        '   <a href="#CSS21" rel=biblioentry>[CSS21]<!--{{!CSS21}}--></a>' +
        ' The'
      
        '   case-sensitivity of attribute names and values in selectors d' +
        'epends on the'
      '   document language.'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      
        '   <p>The following attribute selector represents an <code>h1</c' +
        'ode> element'
      
        '    that carries the <code>title</code> attribute, whatever its ' +
        'value:</p>'
      ''
      '   <pre>h1[title]</pre>'
      ''
      
        '   <p>In the following example, the selector represents a <code>' +
        'span</code>'
      
        '    element whose <code>class</code> attribute has exactly the v' +
        'alue'
      '    "example":</p>'
      ''
      '   <pre>span[class="example"]</pre>'
      ''
      
        '   <p>Multiple attribute selectors can be used to represent seve' +
        'ral'
      
        '    attributes of an element, or several conditions on the same ' +
        'attribute.'
      
        '    Here, the selector represents a <code>span</code> element wh' +
        'ose'
      
        '    <code>hello</code> attribute has exactly the value "Clevelan' +
        'd" and whose'
      
        '    <code>goodbye</code> attribute has exactly the value "Columb' +
        'us":</p>'
      ''
      '   <pre>span[hello="Cleveland"][goodbye="Columbus"]</pre>'
      ''
      
        '   <p>The following CSS rules illustrate the differences between' +
        ' "=" and'
      
        '    "~=". The first selector would match, for example, an <code>' +
        'a</code>'
      '    element with the value "copyright copyleft copyeditor" on a'
      
        '    <code>rel</code> attribute. The second selector would only m' +
        'atch an'
      
        '    <code>a</code> element with an <code>href</code> attribute h' +
        'aving the'
      '    exact value "http://www.w3.org/".</p>'
      ''
      '   <pre>a[rel~="copyright"] { ... }'
      'a[href="http://www.w3.org/"] { ... }</pre>'
      ''
      
        '   <p>The following selector represents an <code>a</code> elemen' +
        't whose'
      '    <code>hreflang</code> attribute is exactly "fr".</p>'
      ''
      '   <pre>a[hreflang=fr]</pre>'
      ''
      
        '   <p>The following selector represents an <code>a</code> elemen' +
        't for which'
      
        '    the value of the <code>hreflang</code> attribute begins with' +
        ' "en",'
      '    including "en", "en-US", and "en-scouse":</p>'
      ''
      '   <pre>a[hreflang|="en"]</pre>'
      ''
      
        '   <p>The following selectors represent a <code>DIALOGUE</code> ' +
        'element'
      '    whenever it has one of two different values for an attribute'
      '    <code>character</code>:</p>'
      ''
      '   <pre>DIALOGUE[character=romeo]'
      'DIALOGUE[character=juliet]</pre>'
      '  </div>'
      ''
      
        '  <h4 id=attribute-substrings><span class=secno>6.3.2. </span>Su' +
        'bstring'
      '   matching attribute selectors</h4>'
      ''
      
        '  <p>Three additional attribute selectors are provided for match' +
        'ing'
      '   substrings in the value of an attribute:'
      ''
      '  <dl>'
      '   <dt><code>[att^=val]</code>'
      ''
      
        '   <dd>Represents an element with the <code>att</code> attribute' +
        ' whose value'
      
        '    begins with the prefix "val". If "val" is the empty string t' +
        'hen the'
      '    selector does not represent anything.'
      ''
      '   <dt><code>[att$=val]</code>'
      ''
      
        '   <dd>Represents an element with the <code>att</code> attribute' +
        ' whose value'
      
        '    ends with the suffix "val". If "val" is the empty string the' +
        'n the'
      '    selector does not represent anything.'
      ''
      '   <dt><code>[att*=val]</code>'
      ''
      
        '   <dd>Represents an element with the <code>att</code> attribute' +
        ' whose value'
      
        '    contains at least one instance of the substring "val". If "v' +
        'al" is the'
      '    empty string then the selector does not represent anything.'
      '  </dl>'
      ''
      '  <p>Attribute values must be CSS <a'
      
        '   href="http://www.w3.org/TR/CSS21/syndata.html#value-def-ident' +
        'ifier">identifiers</a>'
      
        '   or <a href="http://www.w3.org/TR/CSS21/syndata.html#strings">' +
        'strings</a>.'
      
        '   <a href="#CSS21" rel=biblioentry>[CSS21]<!--{{!CSS21}}--></a>' +
        ' The'
      
        '   case-sensitivity of attribute names in selectors depends on t' +
        'he document'
      '   language.'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      
        '   <p>The following selector represents an HTML <code>object</co' +
        'de>,'
      '    referencing an image:</p>'
      ''
      '   <pre>object[type^="image/"]</pre>'
      ''
      
        '   <p>The following selector represents an HTML anchor <code>a</' +
        'code> with an'
      
        '    <code>href</code> attribute whose value ends with ".html".</' +
        'p>'
      ''
      '   <pre>a[href$=".html"]</pre>'
      ''
      '   <p>The following selector represents an HTML paragraph with a'
      
        '    <code>title</code> attribute whose value contains the substr' +
        'ing "hello"</p>'
      ''
      '   <pre>p[title*="hello"]</pre>'
      '  </div>'
      ''
      
        '  <h4 id=attrnmsp><span class=secno>6.3.3. </span>Attribute sele' +
        'ctors and'
      '   namespaces</h4>'
      ''
      
        '  <p>The attribute name in an attribute selector is given as a <' +
        'a'
      
        '   href="http://www.w3.org/TR/css3-namespace/#css-qnames">CSS qu' +
        'alified'
      '   name</a>: a namespace prefix that has been previously <a'
      
        '   href="#nsdecl">declared</a> may be prepended to the attribute' +
        ' name'
      '   separated by the namespace separator &quot;vertical bar&quot;'
      '   (<code>|</code>). In keeping with the Namespaces in the XML'
      
        '   recommendation, default namespaces do not apply to attributes' +
        ', therefore'
      
        '   attribute selectors without a namespace component apply only ' +
        'to attributes'
      
        '   that have no namespace (equivalent to "<code>|attr</code>"; t' +
        'hese'
      
        '   attributes are said to be in the "per-element-type namespace ' +
        'partition").'
      
        '   An asterisk may be used for the namespace prefix indicating t' +
        'hat the'
      
        '   selector is to match all attribute names without regard to th' +
        'e attribute'#39's'
      '   namespace.'
      ''
      
        '  <p>An attribute selector with an attribute name containing a n' +
        'amespace'
      
        '   prefix that has not been previously <a href="#nsdecl">declare' +
        'd</a> is an'
      '   <a href="#Conformance">invalid</a> selector.'
      ''
      '  <div class=example>'
      '   <p>CSS examples:</p>'
      ''
      '   <pre>@namespace foo "http://www.example.com";'
      '[foo|att=val] { color: blue }'
      '[*|att] { color: yellow }'
      '[|att] { color: green }'
      '[att] { color: green }</pre>'
      ''
      '   <p>The first rule will match only elements with the attribute'
      
        '    <code>att</code> in the "http://www.example.com" namespace w' +
        'ith the value'
      '    "val".</p>'
      ''
      
        '   <p>The second rule will match only elements with the attribut' +
        'e'
      
        '    <code>att</code> regardless of the namespace of the attribut' +
        'e (including'
      '    no namespace).</p>'
      ''
      
        '   <p>The last two rules are equivalent and will match only elem' +
        'ents with the'
      
        '    attribute <code>att</code> where the attribute is not in a n' +
        'amespace.</p>'
      '  </div>'
      ''
      
        '  <h4 id=def-values><span class=secno>6.3.4. </span>Default attr' +
        'ibute values'
      '   in DTDs</h4>'
      ''
      
        '  <p>Attribute selectors represent attribute values in the docum' +
        'ent tree. How'
      
        '   that document tree is constructed is outside the scope of Sel' +
        'ectors. In'
      
        '   some document formats default attribute values can be defined' +
        ' in a DTD or'
      
        '   elsewhere, but these can only be selected by attribute select' +
        'ors if they'
      
        '   appear in the document tree. Selectors should be designed so ' +
        'that they'
      
        '   work whether or not the default values are included in the do' +
        'cument tree.'
      ''
      
        '  <p>For example, a XML UA may, but is <em>not</em> required to ' +
        'read an'
      
        '   "external subset" of the DTD but <em>is</em> required to look' +
        ' for default'
      
        '   attribute values in the document'#39's "internal subset." (See, e' +
        '.g., <a'
      
        '   href="#XML10" rel=biblioentry>[XML10]<!--{{XML10}}--></a> for' +
        ' definitions'
      
        '   of these subsets.) Depending on the UA, a default attribute v' +
        'alue defined'
      
        '   in the external subset of the DTD might or might not appear i' +
        'n the'
      '   document tree.'
      ''
      
        '  <p>A UA that recognizes an XML namespace may, but is not requi' +
        'red to use'
      
        '   its knowledge of that namespace to treat default attribute va' +
        'lues as if'
      
        '   they were present in the document. (For example, an XHTML UA ' +
        'is not'
      
        '   required to use its built-in knowledge of the XHTML DTD. See,' +
        ' e.g., <a'
      
        '   href="#XML-NAMES" rel=biblioentry>[XML-NAMES]<!--{{XML-NAMES}' +
        '}--></a> for'
      '   details on namespaces in XML 1.0.)'
      ''
      
        '  <p class=note><strong>Note:</strong> Typically, implementation' +
        's choose to'
      '   ignore external subsets. This corresponds to the behaviour of'
      
        '   non-validating processors as defined by the XML specification' +
        '.'
      ''
      '  <div class=example>'
      '   <p>Example:</p>'
      ''
      '   <p>Consider an element <code>EXAMPLE</code> with an attribute'
      
        '    <code>radix</code> that has a default value of <code>"decima' +
        'l"</code>.'
      '    The DTD fragment might be</p>'
      ''
      '   <pre'
      
        '    class=dtd-example>&lt;!ATTLIST EXAMPLE radix (decimal,octal)' +
        ' "decimal"></pre>'
      ''
      '   <p>If the style sheet contains the rules</p>'
      ''
      
        '   <pre>EXAMPLE[radix=decimal] { /*... default property settings' +
        ' ...*/ }'
      'EXAMPLE[radix=octal]   { /*... other settings...*/ }</pre>'
      ''
      
        '   <p>the first rule might not match elements whose <code>radix<' +
        '/code>'
      
        '    attribute is set by default, i.e. not set explicitly. To cat' +
        'ch all cases,'
      
        '    the attribute selector for the default value must be dropped' +
        ':</p>'
      ''
      
        '   <pre>EXAMPLE                { /*... default property settings' +
        ' ...*/ }'
      'EXAMPLE[radix=octal]   { /*... other settings...*/ }</pre>'
      ''
      
        '   <p>Here, because the selector <code>EXAMPLE[radix=octal]</cod' +
        'e> is more'
      
        '    specific than the type selector alone, the style declaration' +
        's in the'
      
        '    second rule will override those in the first for elements th' +
        'at have a'
      
        '    <code>radix</code> attribute value of <code>"octal"</code>. ' +
        'Care has to'
      
        '    be taken that all property declarations that are to apply on' +
        'ly to the'
      
        '    default case are overridden in the non-default cases'#39' style ' +
        'rules.</p>'
      '  </div>'
      ''
      
        '  <h3 id=class-html><span class=secno>6.4. </span>Class selector' +
        's</h3>'
      ''
      
        '  <p>Working with HTML, authors may use the "period" notation (a' +
        'lso known as'
      '   "full stop", U+002E, <code>.</code>) as an alternative to the'
      
        '   <code>~=</code> notation when representing the <code>class</c' +
        'ode>'
      '   attribute. Thus, for HTML, <code>div.value</code> and'
      
        '   <code>div[class~=value]</code> have the same meaning. The att' +
        'ribute value'
      '   must immediately follow the full stop (<code>.</code>).'
      ''
      
        '  <p>UAs may apply selectors using the period (.) notation in XM' +
        'L documents'
      
        '   if the UA has namespace-specific knowledge that allows it to ' +
        'determine'
      
        '   which attribute is the "class" attribute for the respective n' +
        'amespace. One'
      
        '   such example of namespace-specific knowledge is the prose in ' +
        'the'
      
        '   specification for a particular namespace (e.g. SVG 1.0 <a hre' +
        'f="#SVG11"'
      '   rel=biblioentry>[SVG11]<!--{{SVG11}}--></a> describes the <a'
      
        '   href="http://www.w3.org/TR/2001/PR-SVG-20010719/styling.html#' +
        'ClassAttribute">SVG'
      
        '   <code>class</code> attribute</a> and how a UA should interpre' +
        't it, and'
      '   similarly MathML 1.01 <a href="#MATHML"'
      
        '   rel=biblioentry>[MATHML]<!--{{MATHML}}--></a> describes the <' +
        'a'
      
        '   href="http://www.w3.org/1999/07/REC-MathML-19990707/chapter2.' +
        'html#sec2.3.4">MathML'
      '   <code>class</code> attribute</a>.)'
      ''
      '  <div class=example>'
      '   <p>CSS examples:</p>'
      ''
      '   <p>We can assign style information to all elements with'
      '    <code>class~="pastoral"</code> as follows:</p>'
      ''
      
        '   <pre>*.pastoral { color: green }  /* all elements with class~' +
        '=pastoral */</pre>'
      ''
      '   <p>or just</p>'
      ''
      
        '   <pre>.pastoral { color: green }  /* all elements with class~=' +
        'pastoral */</pre>'
      ''
      '   <p>The following assigns style only to H1 elements with'
      '    <code>class~="pastoral"</code>:</p>'
      ''
      
        '   <pre>H1.pastoral { color: green }  /* H1 elements with class~' +
        '=pastoral */</pre>'
      ''
      
        '   <p>Given these rules, the first <code>H1</code> instance belo' +
        'w would not'
      '    have green text, while the second would:</p>'
      ''
      '   <pre>&lt;H1&gt;Not green&lt;/H1&gt;'
      '&lt;H1 class="pastoral"&gt;Very green&lt;/H1&gt;</pre>'
      ''
      
        '   <p>The following rule matches any <code>P</code> element whos' +
        'e'
      '    <code>class</code> attribute has been assigned a list of <a'
      
        '    href="#whitespace">whitespace</a>-separated values that incl' +
        'udes both'
      '    <code>pastoral</code> and <code>marine</code>:</p>'
      ''
      '   <pre>p.pastoral.marine { color: green }</pre>'
      ''
      
        '   <p>This rule matches when <code>class="pastoral blue aqua mar' +
        'ine"</code>'
      
        '    but does not match for <code>class="pastoral blue"</code>.</' +
        'p>'
      '  </div>'
      ''
      
        '  <p class=note><strong>Note:</strong> Because CSS gives conside' +
        'rable power'
      
        '   to the "class" attribute, authors could conceivably design th' +
        'eir own'
      
        '   "document language" based on elements with almost no associat' +
        'ed'
      
        '   presentation (such as <code>DIV</code> and <code>SPAN</code> ' +
        'in HTML) and'
      
        '   assigning style information through the "class" attribute. Au' +
        'thors should'
      
        '   avoid this practice since the structural elements of a docume' +
        'nt language'
      
        '   often have recognized and accepted meanings and author-define' +
        'd classes may'
      '   not.'
      ''
      
        '  <p class=note><strong>Note:</strong> If an element has multipl' +
        'e class'
      
        '   attributes, their values must be concatenated with spaces bet' +
        'ween the'
      
        '   values before searching for the class. As of this time the wo' +
        'rking group'
      
        '   is not aware of any manner in which this situation can be rea' +
        'ched,'
      '   however, so this behavior is explicitly non-normative in this'
      '   specification.'
      ''
      
        '  <h3 id=id-selectors><span class=secno>6.5. </span>ID selectors' +
        '</h3>'
      ''
      
        '  <p>Document languages may contain attributes that are declared' +
        ' to be of'
      
        '   type ID. What makes attributes of type ID special is that no ' +
        'two such'
      
        '   attributes can have the same value in a conformant document, ' +
        'regardless of'
      
        '   the type of the elements that carry them; whatever the docume' +
        'nt language,'
      
        '   an ID typed attribute can be used to uniquely identify its el' +
        'ement. In'
      
        '   HTML all ID attributes are named "id"; XML applications may n' +
        'ame ID'
      '   attributes differently, but the same restriction applies.'
      ''
      
        '  <p>An ID-typed attribute of a document language allows authors' +
        ' to assign an'
      
        '   identifier to one element instance in the document tree. An I' +
        'D selector'
      
        '   contains a &quot;number sign&quot; (U+0023, <code>#</code>) i' +
        'mmediately'
      '   followed by the ID value, which must be an CSS <a'
      
        '   href="http://www.w3.org/TR/CSS21/syndata.html#value-def-ident' +
        'ifier">identifiers</a>.'
      
        '   An ID selector represents an element instance that has an ide' +
        'ntifier that'
      '   matches the identifier in the ID selector.'
      ''
      
        '  <p>Selectors does not specify how a UA knows the ID-typed attr' +
        'ibute of an'
      
        '   element. The UA may, e.g., read a document'#39's DTD, have the in' +
        'formation'
      '   hard-coded or ask the user.'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      
        '   <p>The following ID selector represents an <code>h1</code> el' +
        'ement whose'
      '    ID-typed attribute has the value "chapter1":</p>'
      ''
      '   <pre>h1#chapter1</pre>'
      ''
      
        '   <p>The following ID selector represents any element whose ID-' +
        'typed'
      '    attribute has the value "chapter1":</p>'
      ''
      '   <pre>#chapter1</pre>'
      ''
      
        '   <p>The following selector represents any element whose ID-typ' +
        'ed attribute'
      '    has the value "z98y".</p>'
      ''
      '   <pre>*#z98y</pre>'
      '  </div>'
      ''
      
        '  <p class=note><strong>Note:</strong> In XML 1.0 <a href="#XML1' +
        '0"'
      
        '   rel=biblioentry>[XML10]<!--{{XML10}}--></a>, the information ' +
        'about which'
      
        '   attribute contains an element'#39's IDs is contained in a DTD or ' +
        'a schema.'
      
        '   When parsing XML, UAs do not always read the DTD, and thus ma' +
        'y not know'
      
        '   what the ID of an element is (though a UA may have namespace-' +
        'specific'
      
        '   knowledge that allows it to determine which attribute is the ' +
        'ID attribute'
      
        '   for that namespace). If a style sheet author knows or suspect' +
        's that a UA'
      
        '   may not know what the ID of an element is, he should use norm' +
        'al attribute'
      
        '   selectors instead: <code>[name=p371]</code> instead of <code>' +
        '#p371</code>.'
      ''
      
        '  <p>If an element has multiple ID attributes, all of them must ' +
        'be treated as'
      
        '   IDs for that element for the purposes of the ID selector. Suc' +
        'h a situation'
      
        '   could be reached using mixtures of xml:id, DOM3 Core, XML DTD' +
        's, and'
      '   namespace-specific knowledge.'
      ''
      
        '  <h3 id=pseudo-classes><span class=secno>6.6. </span>Pseudo-cla' +
        'sses</h3>'
      ''
      
        '  <p>The pseudo-class concept is introduced to permit selection ' +
        'based on'
      
        '   information that lies outside of the document tree or that ca' +
        'nnot be'
      '   expressed using the other simple selectors.'
      ''
      
        '  <p>A pseudo-class always consists of a &quot;colon&quot; (<cod' +
        'e>:</code>)'
      
        '   followed by the name of the pseudo-class and optionally by a ' +
        'value between'
      '   parentheses.'
      ''
      
        '  <p>Pseudo-classes are allowed in all sequences of simple selec' +
        'tors'
      
        '   contained in a selector. Pseudo-classes are allowed anywhere ' +
        'in sequences'
      
        '   of simple selectors, after the leading type selector or unive' +
        'rsal selector'
      
        '   (possibly omitted). Pseudo-class names are case-insensitive. ' +
        'Some'
      
        '   pseudo-classes are mutually exclusive, while others can be ap' +
        'plied'
      
        '   simultaneously to the same element. Pseudo-classes may be dyn' +
        'amic, in the'
      
        '   sense that an element may acquire or lose a pseudo-class whil' +
        'e a user'
      '   interacts with the document.'
      ''
      '  <h4 id=dynamic-pseudos><span class=secno>6.6.1. </span>Dynamic'
      '   pseudo-classes</h4>'
      ''
      
        '  <p>Dynamic pseudo-classes classify elements on characteristics' +
        ' other than'
      
        '   their name, attributes, or content, in principle characterist' +
        'ics that'
      '   cannot be deduced from the document tree.'
      ''
      
        '  <p>Dynamic pseudo-classes do not appear in the document source' +
        ' or document'
      '   tree.'
      ''
      
        '  <h5 id=the-link-pseudo-classes-link-and-visited><span class=se' +
        'cno>6.6.1.1.'
      
        '   </span>The <a name=link>link pseudo-classes: :link and :visit' +
        'ed</a></h5>'
      ''
      
        '  <p>User agents commonly display unvisited links differently fr' +
        'om previously'
      
        '   visited ones. Selectors provides the pseudo-classes <code>:li' +
        'nk</code> and'
      '   <code>:visited</code> to distinguish them:'
      ''
      '  <ul>'
      
        '   <li>The <code>:link</code> pseudo-class applies to links that' +
        ' have not yet'
      '    been visited.'
      ''
      
        '   <li>The <code>:visited</code> pseudo-class applies once the l' +
        'ink has been'
      '    visited by the user.'
      '  </ul>'
      ''
      
        '  <p>After some amount of time, user agents may choose to return' +
        ' a visited'
      
        '   link to the (unvisited) &lsquo;<code class=css>:link</code>&r' +
        'squo; state.'
      ''
      '  <p>The two states are mutually exclusive.'
      ''
      '  <div class=example>'
      '   <p>Example:</p>'
      ''
      '   <p>The following selector represents links carrying class'
      '    <code>external</code> and already visited:</p>'
      ''
      '   <pre>a.external:visited</pre>'
      '  </div>'
      ''
      
        '  <p class=note><strong>Note:</strong> It is possible for style ' +
        'sheet authors'
      
        '   to abuse the :link and :visited pseudo-classes to determine w' +
        'hich sites a'
      '   user has visited without the user'#39's consent.'
      ''
      
        '  <p>UAs may therefore treat all links as unvisited links, or im' +
        'plement other'
      
        '   measures to preserve the user'#39's privacy while rendering visit' +
        'ed and'
      '   unvisited links differently.'
      ''
      
        '  <h5 id=the-user-action-pseudo-classes-hover-act><span class=se' +
        'cno>6.6.1.2.'
      
        '   </span>The <a name=useraction-pseudos>user action pseudo-clas' +
        'ses :hover,'
      '   :active, and :focus</a></h5>'
      ''
      
        '  <p>Interactive user agents sometimes change the rendering in r' +
        'esponse to'
      
        '   user actions. Selectors provides three pseudo-classes for the' +
        ' selection of'
      '   an element the user is acting on.'
      ''
      '  <ul>'
      
        '   <li>The <code>:hover</code> pseudo-class applies while the us' +
        'er designates'
      
        '    an element with a pointing device, but does not necessarily ' +
        'activate it.'
      
        '    For example, a visual user agent could apply this pseudo-cla' +
        'ss when the'
      
        '    cursor (mouse pointer) hovers over a box generated by the el' +
        'ement. User'
      '    agents not that do not support <a'
      
        '    href="http://www.w3.org/TR/REC-CSS2/media.html#interactive-m' +
        'edia-group">interactive'
      
        '    media</a> do not have to support this pseudo-class. Some con' +
        'forming user'
      '    agents that support <a'
      
        '    href="http://www.w3.org/TR/REC-CSS2/media.html#interactive-m' +
        'edia-group">interactive'
      
        '    media</a> may not be able to support this pseudo-class (e.g.' +
        ', a pen'
      '    device that does not detect hovering).'
      ''
      
        '   <li>The <code>:active</code> pseudo-class applies while an el' +
        'ement is'
      
        '    being activated by the user. For example, between the times ' +
        'the user'
      
        '    presses the mouse button and releases it. On systems with mo' +
        're than one'
      
        '    mouse button, <code>:active</code> applies only to the prima' +
        'ry or primary'
      
        '    activation button (typically the "left" mouse button), and a' +
        'ny aliases'
      '    thereof.'
      ''
      
        '   <li>The <code>:focus</code> pseudo-class applies while an ele' +
        'ment has the'
      
        '    focus (accepts keyboard or mouse events, or other forms of i' +
        'nput).'
      '  </ul>'
      ''
      
        '  <p>There may be document language or implementation specific l' +
        'imits on'
      '   which elements can become <code>:active</code> or acquire'
      '   <code>:focus</code>.'
      ''
      
        '  <p>These pseudo-classes are not mutually exclusive. An element' +
        ' may match'
      '   several pseudo-classes at the same time.'
      ''
      
        '  <p>Selectors doesn'#39't define if the parent of an element that i' +
        's'
      '   &lsquo;<code class=css>:active</code>&rsquo; or &lsquo;<code'
      '   class=css>:hover</code>&rsquo; is also in that state.'
      ''
      '  <p class=note><strong>Note:</strong> If the &lsquo;<code'
      
        '   class=css>:hover</code>&rsquo; state applies to an element be' +
        'cause its'
      
        '   child is designated by a pointing device, then it'#39's possible ' +
        'for'
      
        '   &lsquo;<code class=css>:hover</code>&rsquo; to apply to an el' +
        'ement that is'
      '   not underneath the pointing device.'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      '   <pre>a:link    /* unvisited links */'
      'a:visited /* visited links */'
      'a:hover   /* user hovers */'
      'a:active  /* active links */</pre>'
      ''
      '   <p>An example of combining dynamic pseudo-classes:</p>'
      ''
      '   <pre>a:focus'
      'a:focus:hover</pre>'
      ''
      
        '   <p>The last selector matches <code>a</code> elements that are' +
        ' in the'
      '    pseudo-class :focus and in the pseudo-class :hover.</p>'
      '  </div>'
      ''
      
        '  <p class=note><strong>Note:</strong> An element can be both &l' +
        'squo;<code'
      '   class=css>:visited</code>&rsquo; and &lsquo;<code'
      '   class=css>:active</code>&rsquo; (or &lsquo;<code'
      '   class=css>:link</code>&rsquo; and &lsquo;<code'
      '   class=css>:active</code>&rsquo;).'
      ''
      
        '  <h4 id=target-pseudo><span class=secno>6.6.2. </span>The targe' +
        't'
      '   pseudo-class :target</h4>'
      ''
      
        '  <p>Some URIs refer to a location within a resource. This kind ' +
        'of URI ends'
      
        '   with a &quot;number sign&quot; (#) followed by an anchor iden' +
        'tifier'
      '   (called the fragment identifier).'
      ''
      
        '  <p>URIs with fragment identifiers link to a certain element wi' +
        'thin the'
      
        '   document, known as the target element. For instance, here is ' +
        'a URI'
      
        '   pointing to an anchor named <code>section_2</code> in an HTML' +
        ' document:'
      ''
      '  <pre>http://example.com/html/top.html#section_2</pre>'
      ''
      
        '  <p>A target element can be represented by the <code>:target</c' +
        'ode>'
      
        '   pseudo-class. If the document'#39's URI has no fragment identifie' +
        'r, then the'
      '   document has no target element.'
      ''
      '  <div class=example>'
      '   <p>Example:</p>'
      ''
      '   <pre>p.note:target</pre>'
      ''
      '   <p>This selector represents a <code>p</code> element of class'
      
        '    <code>note</code> that is the target element of the referrin' +
        'g URI.</p>'
      '  </div>'
      ''
      '  <div class=example>'
      '   <p>CSS example:</p>'
      ''
      
        '   <p>Here, the <code>:target</code> pseudo-class is used to mak' +
        'e the target'
      
        '    element red and place an image before it, if there is one:</' +
        'p>'
      ''
      '   <pre>*:target { color : red }'
      '*:target::before { content : url(target.png) }</pre>'
      '  </div>'
      ''
      
        '  <h4 id=lang-pseudo><span class=secno>6.6.3. </span>The languag' +
        'e'
      '   pseudo-class :lang</h4>'
      ''
      
        '  <p>If the document language specifies how the human language o' +
        'f an element'
      
        '   is determined, it is possible to write selectors that represe' +
        'nt an element'
      
        '   based on its language. For example, in HTML <a href="#HTML401' +
        '"'
      
        '   rel=biblioentry>[HTML401]<!--{{HTML401}}--></a>, the language' +
        ' is'
      
        '   determined by a combination of the <code>lang</code> attribut' +
        'e and'
      
        '   possibly information from the <code>meta</code> elements or t' +
        'he protocol'
      '   (such as HTTP headers). XML uses an attribute called'
      
        '   <code>xml:lang</code>, and there may be other document langua' +
        'ge-specific'
      '   methods for determining the language.'
      ''
      
        '  <p>The pseudo-class <code>:lang(C)</code> represents an elemen' +
        't that is in'
      
        '   language C. Whether an element is represented by a <code>:lan' +
        'g()</code>'
      
        '   selector is based solely on the element'#39's language value (nor' +
        'malized to'
      
        '   BCP 47 syntax if necessary) being equal to the identifier C, ' +
        'or beginning'
      
        '   with the identifier C immediately followed by "-" (U+002D). T' +
        'he matching'
      
        '   of C against the element'#39's language value is performed case-i' +
        'nsensitively.'
      '   The identifier C does not have to be a valid language name.'
      ''
      '  <p>C must be a valid CSS <a'
      
        '   href="http://www.w3.org/TR/CSS21/syndata.html#value-def-ident' +
        'ifier">identifier</a>'
      
        '   <a href="#CSS21" rel=biblioentry>[CSS21]<!--{{!CSS21}}--></a>' +
        ' and must not'
      '   be empty. (Otherwise, the selector is invalid.)'
      ''
      
        '  <p class=note><strong>Note:</strong> It is recommended that do' +
        'cuments and'
      
        '   protocols indicate language using codes from BCP 47 <a href="' +
        '#BCP47"'
      
        '   rel=biblioentry>[BCP47]<!--{{BCP47}}--></a> or its successor,' +
        ' and by means'
      
        '   of "xml:lang" attributes in the case of XML-based documents <' +
        'a'
      
        '   href="#XML10" rel=biblioentry>[XML10]<!--{{XML10}}--></a>. Se' +
        'e <a'
      
        '   href="http://www.w3.org/International/questions/qa-lang-2or3.' +
        'html"> "FAQ:'
      '   Two-letter or three-letter language codes."</a>'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      
        '   <p>The two following selectors represent an HTML document tha' +
        't is in'
      
        '    Belgian French or German. The two next selectors represent <' +
        'code>q</code>'
      
        '    quotations in an arbitrary element in Belgian French or Germ' +
        'an.</p>'
      ''
      '   <pre>html:lang(fr-be)'
      'html:lang(de)'
      ':lang(fr-be) &gt; q'
      ':lang(de) &gt; q</pre>'
      '  </div>'
      ''
      
        '  <p>The difference between <code>:lang(C)</code> and the &lsquo' +
        ';<code'
      '   class=css>|=</code>&rsquo; operator is that the &lsquo;<code'
      
        '   class=css>|=</code>&rsquo; operator only performs a compariso' +
        'n against a'
      
        '   given attribute on the element, while the <code>:lang(C)</cod' +
        'e>'
      
        '   pseudo-class uses the UAs knowledge of the document'#39's semanti' +
        'cs to perform'
      '   the comparison.'
      ''
      '  <div class=example>'
      
        '   <p>In this HTML example, only the BODY matches <code>[lang|=f' +
        'r]</code>'
      
        '    (because it has a LANG attribute) but both the BODY and the ' +
        'P match'
      
        '    <code>:lang(fr)</code> (because both are in French). The P d' +
        'oes not match'
      
        '    the <code>[lang|=fr]</code> because it does not have a LANG ' +
        'attribute.</p>'
      ''
      '   <pre>&lt;body lang=fr>'
      '  &lt;p>Je suis fran&ccedil;ais.&lt;/p>'
      '&lt;/body></pre>'
      '  </div>'
      ''
      
        '  <h4 id=UIstates><span class=secno>6.6.4. </span>The UI element' +
        ' states'
      '   pseudo-classes</h4>'
      ''
      
        '  <h5 id=enableddisabled><span class=secno>6.6.4.1. </span>The :' +
        'enabled and'
      '   :disabled pseudo-classes</h5>'
      ''
      
        '  <p>The <code>:enabled</code> pseudo-class represents user inte' +
        'rface'
      
        '   elements that are in an enabled state; such elements have a c' +
        'orresponding'
      '   disabled state.'
      ''
      
        '  <p>Conversely, the <code>:disabled</code> pseudo-class represe' +
        'nts user'
      
        '   interface elements that are in a disabled state; such element' +
        's have a'
      '   corresponding enabled state.'
      ''
      
        '  <p>What constitutes an enabled state, a disabled state, and a ' +
        'user'
      
        '   interface element is language-dependent. In a typical documen' +
        't most'
      
        '   elements will be neither <code>:enabled</code> nor <code>:dis' +
        'abled</code>.'
      ''
      
        '  <p class=note><strong>Note:</strong> CSS properties that might' +
        ' affect a'
      
        '   user'#25's ability to interact with a given user interface elemen' +
        't do not'
      
        '   affect whether it matches <code>:enabled</code> or <code>:dis' +
        'abled</code>;'
      
        '   e.g., the <code>display</code> and <code>visibility</code> pr' +
        'operties have'
      '   no effect on the enabled/disabled state of an element.'
      ''
      
        '  <h5 id=checked><span class=secno>6.6.4.2. </span>The :checked ' +
        'pseudo-class</h5>'
      ''
      
        '  <p>Radio and checkbox elements can be toggled by the user. Som' +
        'e menu items'
      
        '   are "checked" when the user selects them. When such elements ' +
        'are toggled'
      
        '   "on" the <code>:checked</code> pseudo-class applies. While th' +
        'e'
      
        '   <code>:checked</code> pseudo-class is dynamic in nature, and ' +
        'can altered'
      
        '   by user action, since it can also be based on the presence of' +
        ' semantic'
      
        '   attributes in the document, it applies to all media. For exam' +
        'ple, the'
      
        '   <code>:checked</code> pseudo-class initially applies to such ' +
        'elements that'
      
        '   have the HTML4 <code>selected</code> and <code>checked</code>' +
        ' attributes'
      '   as described in <a'
      
        '   href="http://www.w3.org/TR/REC-html40/interact/forms.html#h-1' +
        '7.2.1">Section'
      
        '   17.2.1 of HTML4</a>, but of course the user can toggle "off" ' +
        'such elements'
      
        '   in which case the <code>:checked</code> pseudo-class would no' +
        ' longer'
      '   apply.'
      ''
      
        '  <h5 id=indeterminate><span class=secno>6.6.4.3. </span>The :in' +
        'determinate'
      '   pseudo-class</h5>'
      ''
      '  <div class=note>'
      
        '   <p><strong>Note:</strong> Radio and checkbox elements can be ' +
        'toggled by'
      
        '    the user, but are sometimes in an indeterminate state, neith' +
        'er checked'
      
        '    nor unchecked. This can be due to an element attribute, or D' +
        'OM'
      '    manipulation.</p>'
      ''
      '   <p>A future version of this specification may introduce an'
      
        '    <code>:indeterminate</code> pseudo-class that applies to suc' +
        'h elements.'
      
        '    <!--While the <code>:indeterminate</code> pseudo-class is dy' +
        'namic in'
      
        'nature, and is altered by user action, since it can also be base' +
        'd on'
      
        'the presence of an element attribute, it applies to all media.</' +
        'p>'
      ''
      
        '<p>Components of a radio-group initialized with no pre-selected ' +
        'choice'
      'are an example of :indeterminate state.--></p>'
      '  </div>'
      ''
      
        '  <h4 id=structural-pseudos><span class=secno>6.6.5. </span>Stru' +
        'ctural'
      '   pseudo-classes</h4>'
      ''
      '  <p>Selectors introduces the concept of <dfn'
      
        '   id=structural-pseudo-classes>structural pseudo-classes</dfn> ' +
        'to permit'
      
        '   selection based on extra information that lies in the documen' +
        't tree but'
      
        '   cannot be represented by other simple selectors or combinator' +
        's.'
      ''
      
        '  <p>Standalone text and other non-element nodes are not counted' +
        ' when'
      
        '   calculating the position of an element in the list of childre' +
        'n of its'
      
        '   parent. When calculating the position of an element in the li' +
        'st of'
      '   children of its parent, the index numbering starts at 1.'
      ''
      
        '  <h5 id=root-pseudo><span class=secno>6.6.5.1. </span>:root pse' +
        'udo-class</h5>'
      ''
      
        '  <p>The <code>:root</code> pseudo-class represents an element t' +
        'hat is the'
      
        '   root of the document. In HTML 4, this is always the <code>HTM' +
        'L</code>'
      '   element.'
      ''
      
        '  <h5 id=nth-child-pseudo><span class=secno>6.6.5.2. </span>:nth' +
        '-child()'
      '   pseudo-class</h5>'
      ''
      
        '  <p>The <code>:nth-child(<var>a</var><code>n</code>+<var>b</var' +
        '>)</code>'
      '   pseudo-class notation represents an element that has'
      
        '   <var>a</var><code>n</code>+<var>b</var>-1 siblings <strong>be' +
        'fore</strong>'
      
        '   it in the document tree, for any positive integer or zero val' +
        'ue of'
      
        '   <code>n</code>, and has a parent element. For values of <var>' +
        'a</var> and'
      
        '   <var>b</var> greater than zero, this effectively divides the ' +
        'element'#39's'
      
        '   children into groups of <var>a</var> elements (the last group' +
        ' taking the'
      
        '   remainder), and selecting the <var>b</var>th element of each ' +
        'group. For'
      
        '   example, this allows the selectors to address every other row' +
        ' in a table,'
      
        '   and could be used to alternate the color of paragraph text in' +
        ' a cycle of'
      
        '   four. The <var>a</var> and <var>b</var> values must be intege' +
        'rs (positive,'
      
        '   negative, or zero). The index of the first child of an elemen' +
        't is 1.'
      ''
      
        '  <p>In addition to this, <code>:nth-child()</code> can take &ls' +
        'quo;<code'
      '   class=css><code>odd</code></code>&rsquo; and &lsquo;<code'
      
        '   class=css><code>even</code></code>&rsquo; as arguments instea' +
        'd.'
      
        '   &lsquo;<code class=css><code>odd</code></code>&rsquo; has the' +
        ' same'
      '   signification as <code>2n+1</code>, and &lsquo;<code'
      
        '   class=css><code>even</code></code>&rsquo; has the same signif' +
        'ication as'
      '   <code>2n</code>.'
      ''
      
        '  <p>The argument to <code>:nth-child()</code> must match the gr' +
        'ammar below,'
      
        '   where <code>INTEGER</code> matches the token <code>[0-9]+</co' +
        'de> and the'
      
        '   rest of the tokenization is given by the <a href="#lex">Lexic' +
        'al'
      '   scanner</a> in section 10.2:'
      ''
      '  <pre>nth'
      '  : S* [ ['#39'-'#39'|'#39'+'#39']? INTEGER? {N} [ S* ['#39'-'#39'|'#39'+'#39'] S* INTEGER ]? |'
      '         ['#39'-'#39'|'#39'+'#39']? INTEGER | {O}{D}{D} | {E}{V}{E}{N} ] S*'
      '  ;</pre>'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      
        '   <pre>tr:nth-child(2n+1) /* represents every odd row of an HTM' +
        'L table */'
      'tr:nth-child(odd)  /* same */'
      
        'tr:nth-child(2n+0) /* represents every even row of an HTML table' +
        ' */'
      'tr:nth-child(even) /* same */'
      ''
      '/* Alternate paragraph colours in CSS */'
      'p:nth-child(4n+1) { color: navy; }'
      'p:nth-child(4n+2) { color: green; }'
      'p:nth-child(4n+3) { color: maroon; }'
      'p:nth-child(4n+4) { color: purple; }</pre>'
      '  </div>'
      ''
      
        '  <p>When the value <var>b</var> is preceded by a negative sign,' +
        ' the "+"'
      
        '   character in the expression must be removed (it is effectivel' +
        'y replaced by'
      
        '   the "-" character indicating the negative value of <var>b</va' +
        'r>).'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      
        '   <pre>:nth-child(10n-1)  /* represents the 9th, 19th, 29th, et' +
        'c, element */'
      ':nth-child(10n+9)  /* Same */'
      
        ':nth-child(10n+-1) /* Syntactically invalid, and would be ignore' +
        'd */</pre>'
      '  </div>'
      ''
      
        '  <p>When <var>a</var>=0, the <var>a</var><code>n</code> part ne' +
        'ed not be'
      
        '   included (unless the <var>b</var> part is already omitted). W' +
        'hen'
      
        '   <var>a</var><code>n</code> is not included and <var>b</var> i' +
        's'
      
        '   non-negative, the <code>+</code> sign before <var>b</var> (wh' +
        'en allowed)'
      '   may also be omitted. In this case the syntax simplifies to'
      '   <code>:nth-child(<var>b</var>)</code>.'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      
        '   <pre>foo:nth-child(0n+5)   /* represents an element foo that ' +
        'is the 5th child'
      '                         of its parent element */'
      'foo:nth-child(5)      /* same */</pre>'
      '  </div>'
      ''
      
        '  <p>When <var>a</var>=1, or <var>a</var>=-1, the number may be ' +
        'omitted from'
      '   the rule.'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      '   <p>The following selectors are therefore equivalent:</p>'
      ''
      
        '   <pre>bar:nth-child(1n+0)   /* represents all bar elements, sp' +
        'ecificity (0,1,1) */'
      'bar:nth-child(n+0)    /* same */'
      'bar:nth-child(n)      /* same */'
      
        'bar                   /* same but lower specificity (0,0,1) */</' +
        'pre>'
      '  </div>'
      ''
      
        '  <p>If <var>b</var>=0, then every <var>a</var>th element is pic' +
        'ked. In such'
      
        '   a case, the +<var>b</var> (or -<var>b</var>) part may be omit' +
        'ted unless'
      '   the <var>a</var> part is already omitted.'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      
        '   <pre>tr:nth-child(2n+0) /* represents every even row of an HT' +
        'ML table */'
      'tr:nth-child(2n) /* same */</pre>'
      '  </div>'
      ''
      
        '  <p>Whitespace is permitted after the "(", before the ")", and ' +
        'on either'
      
        '   side of the "+" or "-" that separates the <var>a</var><code>n' +
        '</code> and'
      '   <var>b</var> parts when both are present.'
      ''
      '  <div class=example>'
      '   <p>Valid Examples with white space:</p>'
      ''
      '   <pre>'
      ':nth-child( 3n + 1 )'
      ':nth-child( +3n - 2 )'
      ':nth-child( -n+ 6)'
      ':nth-child( +6 )'
      '</pre>'
      ''
      '   <p>Invalid Examples with white space:</p>'
      ''
      '   <pre>'
      ':nth-child(3 n)'
      ':nth-child(+ 2n)'
      ':nth-child(+ 2)'
      '</pre>'
      '  </div>'
      ''
      
        '  <p>If both <var>a</var> and <var>b</var> are equal to zero, th' +
        'e'
      '   pseudo-class represents no element in the document tree.'
      ''
      
        '  <p>The value <var>a</var> can be negative, but only the positi' +
        've values of'
      
        '   <var>a</var><code>n</code>+<var>b</var>, for <code>n</code>&g' +
        'e;0, may'
      '   represent an element in the document tree.'
      ''
      '  <div class=example>'
      '   <p>Example:</p>'
      ''
      
        '   <pre>html|tr:nth-child(-n+6)  /* represents the 6 first rows ' +
        'of XHTML tables */</pre>'
      '  </div>'
      ''
      '  <h5 id=nth-last-child-pseudo><span class=secno>6.6.5.3.'
      '   </span>:nth-last-child() pseudo-class</h5>'
      ''
      
        '  <p>The <code>:nth-last-child(<var>a</var>n+<var>b</var>)</code' +
        '>'
      '   pseudo-class notation represents an element that has'
      
        '   <var>a</var><code>n</code>+<var>b</var>-1 siblings <strong>af' +
        'ter</strong>'
      
        '   it in the document tree, for any positive integer or zero val' +
        'ue of'
      '   <code>n</code>, and has a parent element. See <a'
      
        '   href="#nth-child-pseudo"><code>:nth-child()</code></a> pseudo' +
        '-class for'
      '   the syntax of its argument. It also accepts the &lsquo;<code'
      '   class=css><code>even</code></code>&rsquo; and &lsquo;<code'
      '   class=css><code>odd</code></code>&rsquo; values as arguments.'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      
        '   <pre>tr:nth-last-child(-n+2)    /* represents the two last ro' +
        'ws of an HTML table */'
      ''
      
        'foo:nth-last-child(odd)    /* represents all odd foo elements in' +
        ' their parent element,'
      
        '                              counting from the last one */</pre' +
        '>'
      '  </div>'
      ''
      
        '  <h5 id=nth-of-type-pseudo><span class=secno>6.6.5.4. </span>:n' +
        'th-of-type()'
      '   pseudo-class</h5>'
      ''
      
        '  <p>The <code>:nth-of-type(<var>a</var>n+<var>b</var>)</code> p' +
        'seudo-class'
      '   notation represents an element that has'
      
        '   <var>a</var><code>n</code>+<var>b</var>-1 siblings with the s' +
        'ame expanded'
      
        '   element name <strong>before</strong> it in the document tree,' +
        ' for any zero'
      
        '   or positive integer value of <code>n</code>, and has a parent' +
        ' element. See'
      
        '   <a href="#nth-child-pseudo"><code>:nth-child()</code></a> pse' +
        'udo-class for'
      '   the syntax of its argument. It also accepts the &lsquo;<code'
      '   class=css><code>even</code></code>&rsquo; and &lsquo;<code'
      '   class=css><code>odd</code></code>&rsquo; values.'
      ''
      '  <div class=example>'
      '   <p>CSS example:</p>'
      ''
      
        '   <p>This allows an author to alternate the position of floated' +
        ' images:</p>'
      ''
      '   <pre>img:nth-of-type(2n+1) { float: right; }'
      'img:nth-of-type(2n) { float: left; }</pre>'
      '  </div>'
      ''
      '  <h5 id=nth-last-of-type-pseudo><span class=secno>6.6.5.5.'
      '   </span>:nth-last-of-type() pseudo-class</h5>'
      ''
      
        '  <p>The <code>:nth-last-of-type(<var>a</var>n+<var>b</var>)</co' +
        'de>'
      '   pseudo-class notation represents an element that has'
      
        '   <var>a</var><code>n</code>+<var>b</var>-1 siblings with the s' +
        'ame expanded'
      
        '   element name <strong>after</strong> it in the document tree, ' +
        'for any zero'
      
        '   or positive integer value of <code>n</code>, and has a parent' +
        ' element. See'
      
        '   <a href="#nth-child-pseudo"><code>:nth-child()</code></a> pse' +
        'udo-class for'
      '   the syntax of its argument. It also accepts the &lsquo;<code'
      '   class=css><code>even</code></code>&rsquo; and &lsquo;<code'
      '   class=css><code>odd</code></code>&rsquo; values.'
      ''
      '  <div class=example>'
      '   <p>Example:</p>'
      ''
      
        '   <p>To represent all <code>h2</code> children of an XHTML <cod' +
        'e>body</code>'
      
        '    except the first and last, one could use the following selec' +
        'tor:</p>'
      ''
      
        '   <pre>body &gt; h2:nth-of-type(n+2):nth-last-of-type(n+2)</pre' +
        '>'
      ''
      
        '   <p>In this case, one could also use <code>:not()</code>, alth' +
        'ough the'
      '    selector ends up being just as long:</p>'
      ''
      
        '   <pre>body &gt; h2:not(:first-of-type):not(:last-of-type)</pre' +
        '>'
      '  </div>'
      ''
      
        '  <h5 id=first-child-pseudo><span class=secno>6.6.5.6. </span>:f' +
        'irst-child'
      '   pseudo-class</h5>'
      ''
      
        '  <p>Same as <code>:nth-child(1)</code>. The <code>:first-child<' +
        '/code>'
      
        '   pseudo-class represents an element that is the first child of' +
        ' some other'
      '   element.'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      
        '   <p>The following selector represents a <code>p</code> element' +
        ' that is the'
      '    first child of a <code>div</code> element:</p>'
      ''
      '   <pre>div &gt; p:first-child</pre>'
      ''
      '   <p>This selector can represent the <code>p</code> inside the'
      '    <code>div</code> of the following fragment:</p>'
      ''
      '   <pre>&lt;p&gt; The last P before the note.&lt;/p&gt;'
      '&lt;div class="note"&gt;'
      '   &lt;p&gt; The first P inside the note.&lt;/p&gt;'
      '&lt;/div&gt;</pre>'
      
        '   but cannot represent the second <code>p</code> in the followi' +
        'ng fragment:'
      '   <pre>&lt;p&gt; The last P before the note.&lt;/p&gt;'
      '&lt;div class="note"&gt;'
      '   &lt;h2&gt; Note &lt;/h2&gt;'
      '   &lt;p&gt; The first P inside the note.&lt;/p&gt;'
      '&lt;/div&gt;</pre>'
      ''
      '   <p>The following two selectors are usually equivalent:</p>'
      ''
      
        '   <pre>* &gt; a:first-child /* a is first child of any element ' +
        '*/'
      
        'a:first-child /* Same (assuming a is not the root element) */</p' +
        're>'
      '  </div>'
      ''
      
        '  <h5 id=last-child-pseudo><span class=secno>6.6.5.7. </span>:la' +
        'st-child'
      '   pseudo-class</h5>'
      ''
      
        '  <p>Same as <code>:nth-last-child(1)</code>. The <code>:last-ch' +
        'ild</code>'
      
        '   pseudo-class represents an element that is the last child of ' +
        'some other'
      '   element.'
      ''
      '  <div class=example>'
      '   <p>Example:</p>'
      ''
      
        '   <p>The following selector represents a list item <code>li</co' +
        'de> that is'
      '    the last child of an ordered list <code>ol</code>.'
      ''
      '   <pre>ol &gt; li:last-child</pre>'
      '  </div>'
      ''
      '  <h5 id=first-of-type-pseudo><span class=secno>6.6.5.8.'
      '   </span>:first-of-type pseudo-class</h5>'
      ''
      
        '  <p>Same as <code>:nth-of-type(1)</code>. The <code>:first-of-t' +
        'ype</code>'
      
        '   pseudo-class represents an element that is the first sibling ' +
        'of its type'
      '   in the list of children of its parent element.'
      ''
      '  <div class=example>'
      '   <p>Example:</p>'
      ''
      
        '   <p>The following selector represents a definition title <code' +
        '>dt</code>'
      
        '    inside a definition list <code>dl</code>, this <code>dt</cod' +
        'e> being the'
      
        '    first of its type in the list of children of its parent elem' +
        'ent.</p>'
      ''
      '   <pre>dl dt:first-of-type</pre>'
      ''
      
        '   <p>It is a valid description for the first two <code>dt</code' +
        '> elements in'
      '    the following example but not for the third one:</p>'
      ''
      '   <pre>&lt;dl&gt;'
      ' &lt;dt&gt;gigogne&lt;/dt&gt;'
      ' &lt;dd&gt;'
      '  &lt;dl&gt;'
      '   &lt;dt&gt;fus&eacute;e&lt;/dt&gt;'
      '   &lt;dd&gt;multistage rocket&lt;/dd&gt;'
      '   &lt;dt&gt;table&lt;/dt&gt;'
      '   &lt;dd&gt;nest of tables&lt;/dd&gt;'
      '  &lt;/dl&gt;'
      ' &lt;/dd&gt;'
      '&lt;/dl&gt;</pre>'
      '  </div>'
      ''
      
        '  <h5 id=last-of-type-pseudo><span class=secno>6.6.5.9. </span>:' +
        'last-of-type'
      '   pseudo-class</h5>'
      ''
      '  <p>Same as <code>:nth-last-of-type(1)</code>. The'
      
        '   <code>:last-of-type</code> pseudo-class represents an element' +
        ' that is the'
      
        '   last sibling of its type in the list of children of its paren' +
        't element.'
      ''
      '  <div class=example>'
      '   <p>Example:</p>'
      ''
      
        '   <p>The following selector represents the last data cell <code' +
        '>td</code> of'
      '    a table row <code>tr</code>.</p>'
      ''
      '   <pre>tr &gt; td:last-of-type</pre>'
      '  </div>'
      ''
      
        '  <h5 id=only-child-pseudo><span class=secno>6.6.5.10. </span>:o' +
        'nly-child'
      '   pseudo-class</h5>'
      ''
      
        '  <p>Represents an element that has a parent element and whose p' +
        'arent element'
      '   has no other element children. Same as'
      '   <code>:first-child:last-child</code> or'
      
        '   <code>:nth-child(1):nth-last-child(1)</code>, but with a lowe' +
        'r'
      '   specificity.'
      ''
      
        '  <h5 id=only-of-type-pseudo><span class=secno>6.6.5.11. </span>' +
        ':only-of-type'
      '   pseudo-class</h5>'
      ''
      
        '  <p>Represents an element that has a parent element and whose p' +
        'arent element'
      
        '   has no other element children with the same expanded element ' +
        'name. Same as'
      '   <code>:first-of-type:last-of-type</code> or'
      
        '   <code>:nth-of-type(1):nth-last-of-type(1)</code>, but with a ' +
        'lower'
      '   specificity.'
      ''
      
        '  <h5 id=empty-pseudo><span class=secno>6.6.5.12. </span>:empty ' +
        'pseudo-class</h5>'
      ''
      
        '  <p>The <code>:empty</code> pseudo-class represents an element ' +
        'that has no'
      
        '   children at all. In terms of the document tree, only element ' +
        'nodes and'
      '   content nodes (such as DOM <a href="#DOM-LEVEL-3-CORE"'
      
        '   rel=biblioentry>[DOM-LEVEL-3-CORE]<!--{{DOM-LEVEL-3-CORE}}-->' +
        '</a> text'
      
        '   nodes, CDATA nodes, and entity references) whose data has a n' +
        'on-zero'
      
        '   length must be considered as affecting emptiness; comments, p' +
        'rocessing'
      
        '   instructions, and other nodes must not affect whether an elem' +
        'ent is'
      '   considered empty or not.'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      
        '   <p><code>p:empty</code> is a valid representation of the foll' +
        'owing'
      '    fragment:</p>'
      ''
      '   <pre>&lt;p&gt;&lt;/p&gt;</pre>'
      ''
      
        '   <p><code>foo:empty</code> is not a valid representation for t' +
        'he following'
      '    fragments:</p>'
      ''
      '   <pre>&lt;foo&gt;bar&lt;/foo&gt;</pre>'
      ''
      '   <pre>&lt;foo&gt;&lt;bar&gt;bla&lt;/bar&gt;&lt;/foo&gt;</pre>'
      ''
      
        '   <pre>&lt;foo&gt;this is not &lt;bar&gt;:empty&lt;/bar&gt;&lt;' +
        '/foo&gt;</pre>'
      '  </div>'
      ''
      
        '  <h4 id=content-selectors><span class=secno>6.6.6. </span>Blank' +
        '</h4>'
      '  <!-- It'#39's the Return of Appendix H!!! Run away! -->'
      ''
      
        '  <p>This section intentionally left blank. (This section previo' +
        'usly defined'
      '   a <code>:contains()</code> pseudo-class.)</p>'
      '  <!-- (used to be :contains()) -->'
      ''
      
        '  <h4 id=negation><span class=secno>6.6.7. </span>The negation p' +
        'seudo-class</h4>'
      ''
      
        '  <p>The negation pseudo-class, <code>:not(<var>X</var>)</code>,' +
        ' is a'
      
        '   functional notation taking a <a href="#simple-selectors-dfn">' +
        'simple'
      
        '   selector</a> (excluding the negation pseudo-class itself) as ' +
        'an argument.'
      
        '   It represents an element that is not represented by its argum' +
        'ent.'
      ''
      
        '  <p>Negations may not be nested; <code>:not(:not(...))</code> i' +
        's invalid.'
      
        '   Note also that since pseudo-elements are not simple selectors' +
        ', they are'
      '   not a valid argument to <code>:not()</code>.'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      
        '   <p>The following selector matches all <code>button</code> ele' +
        'ments in an'
      '    HTML document that are not disabled.</p>'
      ''
      '   <pre>button:not([DISABLED])</pre>'
      ''
      
        '   <p>The following selector represents all but <code>FOO</code>' +
        ' elements.</p>'
      ''
      '   <pre>*:not(FOO)</pre>'
      ''
      
        '   <p>The following group of selectors represents all HTML eleme' +
        'nts except'
      '    links.</p>'
      ''
      '   <pre>html|*:not(:link):not(:visited)</pre>'
      '  </div>'
      ''
      
        '  <p>Default namespace declarations do not affect the argument o' +
        'f the'
      
        '   negation pseudo-class unless the argument is a universal sele' +
        'ctor or a'
      '   type selector.'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      
        '   <p>Assuming that the default namespace is bound to "http://ex' +
        'ample.com/",'
      
        '    the following selector represents all elements that are not ' +
        'in that'
      '    namespace:</p>'
      ''
      '   <pre>*|*:not(*)</pre>'
      ''
      
        '   <p>The following selector matches any element that is not bei' +
        'ng hovered,'
      
        '    regardless of its namespace. In particular, it is not limite' +
        'd to only'
      
        '    matching elements in the default namespace that are not bein' +
        'g hovered,'
      
        '    and elements not in the default namespace don'#39't match the ru' +
        'le when they'
      '    <em>are</em> being hovered.</p>'
      ''
      '   <pre>*|*:not(:hover)</pre>'
      '  </div>'
      ''
      
        '  <p class=note><strong>Note</strong>: the :not() pseudo allows ' +
        'useless'
      
        '   selectors to be written. For instance <code>:not(*|*)</code>,' +
        ' which'
      
        '   represents no element at all, or <code>foo:not(bar)</code>, w' +
        'hich is'
      '   equivalent to <code>foo</code> but with a higher specificity.'
      ''
      
        '  <h2 id=pseudo-elements><span class=secno>7. </span>Pseudo-elem' +
        'ents</h2>'
      ''
      
        '  <p>Pseudo-elements create abstractions about the document tree' +
        ' beyond those'
      
        '   specified by the document language. For instance, document la' +
        'nguages do'
      
        '   not offer mechanisms to access the first letter or first line' +
        ' of an'
      
        '   element'#39's content. Pseudo-elements allow authors to refer to ' +
        'this'
      
        '   otherwise inaccessible information. Pseudo-elements may also ' +
        'provide'
      
        '   authors a way to refer to content that does not exist in the ' +
        'source'
      
        '   document (e.g., the <code>::before</code> and <code>::after</' +
        'code>'
      '   pseudo-elements give access to generated content).'
      ''
      
        '  <p>A pseudo-element is made of two colons (<code>::</code>) fo' +
        'llowed by the'
      '   name of the pseudo-element.'
      ''
      
        '  <p>This <code>::</code> notation is introduced by the current ' +
        'document in'
      
        '   order to establish a discrimination between pseudo-classes an' +
        'd'
      
        '   pseudo-elements. For compatibility with existing style sheets' +
        ', user agents'
      
        '   must also accept the previous one-colon notation for pseudo-e' +
        'lements'
      
        '   introduced in CSS levels 1 and 2 (namely, <code>:first-line</' +
        'code>,'
      
        '   <code>:first-letter</code>, <code>:before</code> and <code>:a' +
        'fter</code>).'
      
        '   This compatibility is not allowed for the new pseudo-elements' +
        ' introduced'
      '   in this specification.'
      ''
      
        '  <p>Only one pseudo-element may appear per selector, and if pre' +
        'sent it must'
      
        '   appear after the sequence of simple selectors that represents' +
        ' the <a'
      '   href="#subject">subjects</a> of the selector. <span'
      
        '   class=note><strong>Note:</strong> A future version of this sp' +
        'ecification'
      '   may allow multiple pseudo-elements per selector.</span>'
      ''
      
        '  <h3 id=first-line><span class=secno>7.1. </span>The ::first-li' +
        'ne'
      '   pseudo-element</h3>'
      ''
      
        '  <p>The <code>::first-line</code> pseudo-element describes the ' +
        'contents of'
      '   the first formatted line of an element.'
      ''
      '  <div class=example>'
      '   <p>CSS example:</p>'
      ''
      '   <pre>p::first-line { text-transform: uppercase }</pre>'
      ''
      
        '   <p>The above rule means "change the letters of the first line' +
        ' of every'
      '    <code>p</code> element to uppercase".</p>'
      ''
      
        '   <p>The selector <code>p::first-line</code> does not match any' +
        ' real'
      
        '    document element. It does match a pseudo-element that confor' +
        'ming user'
      
        '    agents will insert at the beginning of every <code>p</code> ' +
        'element.</p>'
      '  </div>'
      ''
      
        '  <p>Note that the length of the first line depends on a number ' +
        'of factors,'
      
        '   including the width of the page, the font size, etc. Thus, an' +
        ' ordinary'
      '   HTML paragraph such as:'
      ''
      '  <pre>'
      '&lt;P&gt;This is a somewhat long HTML'
      'paragraph that will be broken into several'
      'lines. The first line will be identified'
      'by a fictional tag sequence. The other lines'
      'will be treated as ordinary lines in the'
      'paragraph.&lt;/P&gt;'
      '</pre>'
      ''
      '  <p>the lines of which happen to be broken as follows:'
      ''
      '  <pre>'
      'THIS IS A SOMEWHAT LONG HTML PARAGRAPH THAT'
      'will be broken into several lines. The first'
      'line will be identified by a fictional tag'
      'sequence. The other lines will be treated as'
      'ordinary lines in the paragraph.'
      '</pre>'
      ''
      
        '  <p>This paragraph might be "rewritten" by user agents to inclu' +
        'de the'
      
        '   <em>fictional tag sequence</em> for <code>::first-line</code>' +
        '. This'
      
        '   fictional tag sequence helps to show how properties are inher' +
        'ited.'
      ''
      '  <pre>'
      
        '&lt;P&gt;<b>&lt;P::first-line&gt;</b> This is a somewhat long HT' +
        'ML'
      
        'paragraph that <b>&lt;/P::first-line&gt;</b> will be broken into' +
        ' several'
      'lines. The first line will be identified'
      'by a fictional tag sequence. The other lines'
      'will be treated as ordinary lines in the'
      'paragraph.&lt;/P&gt;'
      '</pre>'
      ''
      
        '  <p>If a pseudo-element breaks up a real element, the desired e' +
        'ffect can'
      
        '   often be described by a fictional tag sequence that closes an' +
        'd then'
      
        '   re-opens the element. Thus, if we mark up the previous paragr' +
        'aph with a'
      '   <code>span</code> element:'
      ''
      '  <pre>'
      
        '&lt;P&gt;<b>&lt;SPAN class="test"&gt;</b> This is a somewhat lon' +
        'g HTML'
      'paragraph that will be broken into several'
      'lines.<b>&lt;/SPAN&gt;</b> The first line will be identified'
      'by a fictional tag sequence. The other lines'
      'will be treated as ordinary lines in the'
      'paragraph.&lt;/P&gt;'
      '</pre>'
      ''
      
        '  <p>the user agent could simulate start and end tags for <code>' +
        'span</code>'
      
        '   when inserting the fictional tag sequence for <code>::first-l' +
        'ine</code>.'
      ''
      '  <pre>'
      
        '&lt;P&gt;&lt;P::first-line&gt;<b>&lt;SPAN class="test"&gt;</b> T' +
        'his is a'
      'somewhat long HTML'
      
        'paragraph that will <b>&lt;/SPAN&gt;</b>&lt;/P::first-line&gt;<b' +
        '>&lt;SPAN class="test"&gt;</b> be'
      'broken into several'
      'lines.<b>&lt;/SPAN&gt;</b> The first line will be identified'
      'by a fictional tag sequence. The other lines'
      'will be treated as ordinary lines in the'
      'paragraph.&lt;/P&gt;'
      '</pre>'
      ''
      
        '  <h4 id=first-formatted-line><span class=secno>7.1.1. </span><d' +
        'fn'
      
        '   id=first-formatted-line0>First formatted line</dfn> definitio' +
        'n in CSS</h4>'
      ''
      
        '  <p>In CSS, the <code>::first-line</code> pseudo-element can on' +
        'ly have an'
      
        '   effect when attached to a block-like container such as a bloc' +
        'k box,'
      '   inline-block, table-caption, or table-cell.'
      ''
      
        '  <p>The first formatted line of an element may occur inside a b' +
        'lock-level'
      
        '   descendant in the same flow (i.e., a block-level descendant t' +
        'hat is not'
      
        '   out-of-flow due to floating or positioning). For example, the' +
        ' first line'
      '   of the <code>DIV</code> in <code>&lt;DIV>&lt;P>This'
      
        '   line...&lt;/P>&lt/DIV></code> is the first line of the <code>' +
        'P</code>'
      
        '   (assuming that both <code>P</code> and <code>DIV</code> are b' +
        'lock-level).'
      ''
      
        '  <p>The first line of a table-cell or inline-block cannot be th' +
        'e first'
      
        '   formatted line of an ancestor element. Thus, in <code>&lt;DIV' +
        '&gt;&lt;P'
      
        '   STYLE="display: inline-block">Hello&lt;BR&gt;Goodbye&lt;/P&gt' +
        ';'
      
        '   etcetera&lt;/DIV&gt;</code> the first formatted line of the <' +
        'code>DIV'
      '   </code> is not the line "Hello".'
      ''
      
        '  <p class=note><strong>Note:</strong> Note that the first line ' +
        'of the'
      
        '   <code>p</code> in this fragment: <code>&lt;p&gt&lt;br&gt;Firs' +
        't...</code>'
      '   doesn'#39't contain any letters (assuming the default style for'
      
        '   <code>br</code> in HTML 4). The word "First" is not on the fi' +
        'rst formatted'
      '   line.'
      ''
      '  <p>A UA should act as if the fictional start tags of the'
      
        '   <code>::first-line</code> pseudo-elements were nested just in' +
        'side the'
      
        '   innermost enclosing block-level element. (Since CSS1 and CSS2' +
        ' were silent'
      
        '   on this case, authors should not rely on this behavior.) For ' +
        'example, the'
      '   fictional tag sequence for'
      ''
      '  <pre>'
      '&lt;DIV>'
      '  &lt;P>First paragraph&lt;/P>'
      '  &lt;P>Second paragraph&lt;/P>'
      '&lt;/DIV>'
      '</pre>'
      ''
      '  <p>is'
      ''
      '  <pre>'
      '&lt;DIV>'
      
        '  &lt;P>&lt;DIV::first-line>&lt;P::first-line>First paragraph&lt' +
        ';/P::first-line>&lt;/DIV::first-line>&lt;/P>'
      
        '  &lt;P>&lt;P::first-line>Second paragraph&lt;/P::first-line>&lt' +
        ';/P>'
      '&lt;/DIV>'
      '</pre>'
      ''
      
        '  <p>The <code>::first-line</code> pseudo-element is similar to ' +
        'an'
      
        '   inline-level element, but with certain restrictions. The foll' +
        'owing CSS'
      
        '   properties apply to a <code>::first-line</code> pseudo-elemen' +
        't: font'
      
        '   properties, color property, background properties, &lsquo;<co' +
        'de'
      '   class=property>word-spacing</code>&rsquo;, &lsquo;<code'
      '   class=property>letter-spacing</code>&rsquo;, &lsquo;<code'
      '   class=property>text-decoration</code>&rsquo;, &lsquo;<code'
      '   class=property>vertical-align</code>&rsquo;, &lsquo;<code'
      '   class=property>text-transform</code>&rsquo;, &lsquo;<code'
      
        '   class=property>line-height</code>&rsquo;. UAs may apply other' +
        ' properties'
      '   as well.'
      ''
      
        '  <p>During CSS inheritance, the portion of a child element that' +
        ' occurs on'
      '   the first line only inherits properties applicable to the'
      '   <code>::first-line</code> pseudo-element from the'
      
        '   <code>::first-line</code> pseudo-element. For all other prope' +
        'rties'
      
        '   inheritence is from the non-pseudo-element parent of the firs' +
        't line pseudo'
      
        '   element. (The portion of a child element that does not occur ' +
        'on the first'
      '   line always inherits from the parent of that child.)'
      ''
      
        '  <h3 id=first-letter><span class=secno>7.2. </span>The ::first-' +
        'letter'
      '   pseudo-element</h3>'
      ''
      
        '  <p>The <code>::first-letter</code> pseudo-element represents t' +
        'he first'
      
        '   letter of an element, if it is not preceded by any other cont' +
        'ent (such as'
      
        '   images or inline tables) on its line. The ::first-letter pseu' +
        'do-element'
      
        '   may be used for "initial caps" and "drop caps", which are com' +
        'mon'
      '   typographical effects.'
      ''
      
        '  <p>Punctuation (i.e, characters defined in Unicode in the "ope' +
        'n" (Ps),'
      
        '   "close" (Pe), "initial" (Pi). "final" (Pf) and "other" (Po) p' +
        'unctuation'
      
        '   classes), that precedes or follows the first letter should be' +
        ' included. <a'
      
        '   href="#UNICODE" rel=biblioentry>[UNICODE]<!--{{!UNICODE}}--><' +
        '/a>'
      ''
      '  <div class=figure>'
      
        '   <p><img alt="Quotes that precede the first letter should be i' +
        'ncluded."'
      '    src=first-letter2.png></p>'
      '  </div>'
      ''
      
        '  <p>The <code>::first-letter</code> also applies if the first l' +
        'etter is in'
      
        '   fact a digit, e.g., the "6" in "67 million dollars is a lot o' +
        'f money."'
      ''
      '  <p class=note><strong>Note:</strong> In some cases the'
      
        '   <code>::first-letter</code> pseudo-element should include mor' +
        'e than just'
      
        '   the first non-punctuation character on a line. For example, c' +
        'ombining'
      
        '   characters must be kept with their base character. Additional' +
        'ly, some'
      
        '   languages may have specific rules about how to treat certain ' +
        'letter'
      
        '   combinations. The UA definition of <code>::first-letter</code' +
        '> should'
      
        '   include at least the default grapheme cluster as defined by U' +
        'AX29 and may'
      
        '   include more than that as appropriate. In Dutch, for example,' +
        ' if the'
      
        '   letter combination "ij" appears at the beginning of an elemen' +
        't, both'
      
        '   letters should be considered within the <code>::first-letter<' +
        '/code>'
      '   pseudo-element. <a href="#UAX29"'
      '   rel=biblioentry>[UAX29]<!--{{UAX29}}--></a>'
      ''
      
        '  <p>If the letters that would form the <code>::first-letter</co' +
        'de> are not'
      '   in the same element, such as "&lsquo;<code class=css>T" in'
      '   <code>&lt;p>'#39'&lt;em>T...</code>, the UA may create a'
      
        '   <code>::first-letter</code> pseudo-element from one of the el' +
        'ements, both'
      '   elements, or simply not create a pseudo-element.</code>'
      ''
      
        '  <p>Similarly, if the first letter(s) of the block are not at t' +
        'he start of'
      
        '   the line (for example due to bidirectional reordering), then ' +
        'the UA need'
      '   not create the pseudo-element(s).'
      ''
      '  <div class=example>'
      '   <p>Example:</p>'
      ''
      
        '   <p><a name=overlapping-example>The following CSS and HTML exa' +
        'mple</a>'
      
        '    illustrates how overlapping pseudo-elements may interact. Th' +
        'e first'
      
        '    letter of each P element will be green with a font size of &' +
        'rsquo;24pt'#39'.'
      '    The rest of the first formatted line will be &lsquo;<code'
      
        '    class=property>blue</code>&rsquo; while the rest of the para' +
        'graph will be'
      '    &lsquo;<code class=property>red</code>&rsquo;.</p>'
      ''
      '   <pre>p { color: red; font-size: 12pt }'
      'p::first-letter { color: green; font-size: 200% }'
      'p::first-line { color: blue }'
      ''
      '&lt;P&gt;Some text that ends up on two lines&lt;/P&gt;</pre>'
      ''
      
        '   <p>Assuming that a line break will occur before the word "end' +
        's", the <span'
      
        '    class=index-inst id=fictional-tag-sequence title="fictional ' +
        'tag'
      
        '    sequence">fictional tag sequence</span> for this fragment mi' +
        'ght be:</p>'
      ''
      '   <pre>&lt;P&gt;'
      '&lt;P::first-line&gt;'
      '&lt;P::first-letter&gt;'
      'S'
      '&lt;/P::first-letter&gt;ome text that'
      '&lt;/P::first-line&gt;'
      'ends up on two lines'
      '&lt;/P&gt;</pre>'
      ''
      
        '   <p>Note that the <code>::first-letter</code> element is insid' +
        'e the'
      '    <code>::first-line</code> element. Properties set on'
      
        '    <code>::first-line</code> are inherited by <code>::first-let' +
        'ter</code>,'
      '    but are overridden if the same property is set on'
      '    <code>::first-letter</code>.</p>'
      '  </div>'
      ''
      
        '  <p>The first letter must occur on the <a href="#first-formatte' +
        'd-line">first'
      '   formatted line.</a> For example, in this HTML fragment:'
      
        '   <code>&lt;p&gt&lt;br&gt;First...</code> the first line doesn'#39 +
        't contain any'
      
        '   letters and <code>::first-letter</code> doesn'#39't match anythin' +
        'g (assuming'
      
        '   the default style for <code>br</code> in HTML 4). In particul' +
        'ar, it does'
      '   not match the "F" of "First."'
      ''
      
        '  <h4 id=application-in-css><span class=secno>7.2.1. </span>Appl' +
        'ication in'
      '   CSS</h4>'
      ''
      
        '  <p>In CSS, the <code>::first-letter</code> pseudo-element appl' +
        'ies to'
      
        '   block-like containers such as block, list-item, table-cell, t' +
        'able-caption,'
      
        '   and inline-block elements. <span class=note><strong>Note:</st' +
        'rong> A'
      
        '   future version of this specification may allow this pseudo-el' +
        'ement to'
      '   apply to more display types.</span>'
      ''
      
        '  <p>The <code>::first-letter</code> pseudo-element can be used ' +
        'with all such'
      
        '   elements that contain text, or that have a descendant in the ' +
        'same flow'
      
        '   that contains text. A UA should act as if the fictional start' +
        ' tag of the'
      
        '   ::first-letter pseudo-element is just before the first text o' +
        'f the'
      '   element, even if that first text is in a descendant.'
      ''
      '  <div class=example>'
      '   <p>Example:</p>'
      ''
      '   <p>The fictional tag sequence for this HTML fragment:'
      ''
      '   <pre>&lt;div>'
      '&lt;p>The first text.</pre>'
      ''
      '   <p>is:'
      ''
      '   <pre>&lt;div>'
      
        '&lt;p>&lt;div::first-letter>&lt;p::first-letter>T&lt;/...>&lt;/.' +
        '..>he first text.</pre>'
      '  </div>'
      ''
      
        '  <p>In CSS the first letter of a table-cell or inline-block can' +
        'not be the'
      
        '   first letter of an ancestor element. Thus, in <code>&lt;DIV&g' +
        't;&lt;P'
      
        '   STYLE="display: inline-block">Hello&lt;BR&gt;Goodbye&lt;/P&gt' +
        ';'
      
        '   etcetera&lt;/DIV&gt;</code> the first letter of the <code>DIV' +
        '</code> is'
      
        '   not the letter "H". In fact, the <code>DIV</code> doesn'#39't hav' +
        'e a first'
      '   letter.'
      ''
      
        '  <p>If an element is a list item (&lsquo;<code class=css>displa' +
        'y:'
      
        '   list-item</code>&rsquo;), the <code>::first-letter</code> app' +
        'lies to the'
      
        '   first letter in the principal box after the marker. UAs may i' +
        'gnore'
      '   <code>::first-letter</code> on list items with &lsquo;<code'
      
        '   class=css>list-style-position: inside</code>&rsquo;. If an el' +
        'ement has'
      '   <code>::before</code> or <code>::after</code> content, the'
      
        '   <code>::first-letter</code> applies to the first letter of th' +
        'e element'
      '   <em>including</em> that content.'
      ''
      '  <div class=example>'
      '   <p>Example:</p>'
      ''
      
        '   <p>After the rule <code>p::before {content: "Note: "}</code>,' +
        ' the selector'
      '    <code>p::first-letter</code> matches the "N" of "Note".</p>'
      '  </div>'
      ''
      
        '  <p>In CSS a ::first-line pseudo-element is similar to an inlin' +
        'e-level'
      
        '   element if its &lsquo;<code class=property>float</code>&rsquo' +
        '; property is'
      
        '   &lsquo;<code class=property>none</code>&rsquo;; otherwise, it' +
        ' is similar'
      '   to a floated element. The following properties that apply to'
      
        '   <code>::first-letter</code> pseudo-elements: font properties,' +
        ' &lsquo;<code'
      '   class=property>text-decoration</code>&rsquo;, &lsquo;<code'
      '   class=property>text-transform</code>&rsquo;, &lsquo;<code'
      '   class=property>letter-spacing</code>&rsquo;, &lsquo;<code'
      
        '   class=property>word-spacing</code>&rsquo; (when appropriate),' +
        ' &lsquo;<code'
      '   class=property>line-height</code>&rsquo;, &lsquo;<code'
      '   class=property>float</code>&rsquo;, &lsquo;<code'
      
        '   class=property>vertical-align</code>&rsquo; (only if &lsquo;<' +
        'code'
      '   class=property>float</code>&rsquo; is &lsquo;<code'
      
        '   class=property>none</code>&rsquo;), margin properties, paddin' +
        'g properties,'
      
        '   border properties, color property, background properties. UAs' +
        ' may apply'
      
        '   other properties as well. To allow UAs to render a typographi' +
        'cally correct'
      
        '   drop cap or initial cap, the UA may choose a line-height, wid' +
        'th and height'
      '   based on the shape of the letter, unlike for normal elements.'
      ''
      '  <div class=example>'
      '   <p>Example:</p>'
      ''
      
        '   <p>This CSS and HTML example shows a possible rendering of an' +
        ' initial cap.'
      
        '    Note that the &lsquo;<code class=property>line-height</code>' +
        '&rsquo; that'
      
        '    is inherited by the <code>::first-letter</code> pseudo-eleme' +
        'nt is 1.1,'
      
        '    but the UA in this example has computed the height of the fi' +
        'rst letter'
      
        '    differently, so that it doesn'#39't cause any unnecessary space ' +
        'between the'
      
        '    first two lines. Also note that the fictional start tag of t' +
        'he first'
      
        '    letter is inside the <span>span</span>, and thus the font we' +
        'ight of the'
      '    first letter is normal, not bold as the <span>span</span>:'
      ''
      '   <pre>'
      'p { line-height: 1.1 }'
      'p::first-letter { font-size: 3em; font-weight: normal }'
      'span { font-weight: bold }'
      '...'
      
        '&lt;p>&lt;span>Het hemelsche&lt;/span> gerecht heeft zich ten la' +
        'nge lesten&lt;br>'
      'Erbarremt over my en mijn benaeuwde vesten&lt;br>'
      'En arme burgery, en op mijn volcx gebed&lt;br>'
      'En dagelix geschrey de bange stad ontzet.'
      '</pre>'
      ''
      '   <div class=figure>'
      
        '    <p><img alt="Image illustrating the ::first-letter pseudo-el' +
        'ement"'
      '     src=initial-cap.png>'
      '   </div>'
      '  </div>'
      ''
      '  <div class=example>'
      
        '   <p>The following CSS will make a drop cap initial letter span' +
        ' about two'
      '    lines:</p>'
      ''
      '   <pre>'
      '&lt;!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01//EN"&gt;'
      '&lt;HTML&gt;'
      ' &lt;HEAD&gt;'
      '  &lt;TITLE&gt;Drop cap initial letter&lt;/TITLE&gt;'
      '  &lt;STYLE type="text/css"&gt;'
      '   P               { font-size: 12pt; line-height: 1.2 }'
      
        '   P::first-letter { font-size: 200%; font-weight: bold; float: ' +
        'left }'
      '   SPAN            { text-transform: uppercase }'
      '  &lt;/STYLE&gt;'
      ' &lt;/HEAD&gt;'
      ' &lt;BODY&gt;'
      
        '  &lt;P&gt;&lt;SPAN&gt;The first&lt;/SPAN&gt; few words of an ar' +
        'ticle'
      '    in The Economist.&lt;/P&gt;'
      ' &lt;/BODY&gt;'
      '&lt;/HTML&gt;'
      '</pre>'
      ''
      '   <p>This example might be formatted as follows:</p>'
      ''
      '   <div class=figure>'
      
        '    <p><img alt="Image illustrating the combined effect of the :' +
        ':first-letter'
      '     and ::first-line pseudo-elements" src=first-letter.png></p>'
      '   </div>'
      ''
      
        '   <p>The <span class=index-inst id=fictional-tag-sequence0 titl' +
        'e="fictional'
      '    tag sequence">fictional tag sequence</span> is:</p>'
      ''
      '   <pre>'
      '&lt;P&gt;'
      '&lt;SPAN&gt;'
      '&lt;P::first-letter&gt;'
      'T'
      '&lt;/P::first-letter&gt;he first'
      '&lt;/SPAN&gt;'
      'few words of an article in the Economist.'
      '&lt;/P&gt;'
      '</pre>'
      ''
      
        '   <p>Note that the <code>::first-letter</code> pseudo-element t' +
        'ags abut the'
      
        '    content (i.e., the initial character), while the ::first-lin' +
        'e'
      
        '    pseudo-element start tag is inserted right after the start t' +
        'ag of the'
      '    block element.</p>'
      '  </div>'
      ''
      
        '  <p>In order to achieve traditional drop caps formatting, user ' +
        'agents may'
      
        '   approximate font sizes, for example to align baselines. Also,' +
        ' the glyph'
      '   outline may be taken into account when formatting.'
      ''
      '  <h3 id=selection><span class=secno>7.3. </span>Blank</h3>'
      ''
      
        '  <p>This section intentionally left blank. (This section previo' +
        'usly defined'
      '   a <code>::selection</code> pseudo-element.)'
      ''
      
        '  <h3 id=gen-content><span class=secno>7.4. </span>The ::before ' +
        'and ::after'
      '   pseudo-elements</h3>'
      ''
      
        '  <p>The <code>::before</code> and <code>::after</code> pseudo-e' +
        'lements can'
      
        '   be used to describe generated content before or after an elem' +
        'ent'#39's'
      '   content. They are explained in CSS 2.1 <a href="#CSS21"'
      '   rel=biblioentry>[CSS21]<!--{{!CSS21}}--></a>.'
      ''
      
        '  <p>When the <code>::first-letter</code> and <code>::first-line' +
        '</code>'
      
        '   pseudo-elements are applied to an element having content gene' +
        'rated using'
      
        '   <code>::before</code> or <code>::after</code>, they apply to ' +
        'the first'
      
        '   letter or line of the element including the generated content' +
        '.'
      ''
      
        '  <h2 id=combinators><span class=secno>8. </span>Combinators</h2' +
        '>'
      ''
      
        '  <h3 id=descendant-combinators><span class=secno>8.1. </span>De' +
        'scendant'
      '   combinator</h3>'
      ''
      
        '  <p>At times, authors may want selectors to describe an element' +
        ' that is the'
      '   descendant of another element in the document tree (e.g., "an'
      
        '   <code>EM</code> element that is contained within an <code>H1<' +
        '/code>'
      
        '   element"). Descendant combinators express such a relationship' +
        '. A'
      
        '   descendant combinator is <a href="#whitespace">whitespace</a>' +
        ' that'
      
        '   separates two sequences of simple selectors. A selector of th' +
        'e form'
      
        '   "<code>A B</code>" represents an element <code>B</code> that ' +
        'is an'
      '   arbitrary descendant of some ancestor element <code>A</code>.'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      '   <p>For example, consider the following selector:</p>'
      ''
      '   <pre>h1 em</pre>'
      ''
      
        '   <p>It represents an <code>em</code> element being the descend' +
        'ant of an'
      
        '    <code>h1</code> element. It is a correct and valid, but part' +
        'ial,'
      '    description of the following fragment:</p>'
      ''
      '   <pre>&lt;h1&gt;This &lt;span class="myclass"&gt;headline'
      
        'is &lt;em&gt;very&lt;/em&gt; important&lt;/span&gt;&lt;/h1&gt;</' +
        'pre>'
      ''
      '   <p>The following selector:</p>'
      ''
      '   <pre>div * p</pre>'
      ''
      
        '   <p>represents a <code>p</code> element that is a grandchild o' +
        'r later'
      
        '    descendant of a <code>div</code> element. Note the whitespac' +
        'e on either'
      
        '    side of the "*" is not part of the universal selector; the w' +
        'hitespace is'
      
        '    a combinator indicating that the <code>div</code> must be th' +
        'e ancestor of'
      
        '    some element, and that that element must be an ancestor of t' +
        'he'
      '    <code>p</code>.</p>'
      ''
      
        '   <p>The following selector, which combines descendant combinat' +
        'ors and <a'
      
        '    href="#attribute-selectors">attribute selectors</a>, represe' +
        'nts an'
      
        '    element that (1) has the <code>href</code> attribute set and' +
        ' (2) is'
      
        '    inside a <code>p</code> that is itself inside a <code>div</c' +
        'ode>:</p>'
      ''
      '   <pre>div p *[href]</pre>'
      '  </div>'
      ''
      
        '  <h3 id=child-combinators><span class=secno>8.2. </span>Child c' +
        'ombinators</h3>'
      ''
      
        '  <p>A <dfn id=child-combinator>child combinator</dfn> describes' +
        ' a childhood'
      
        '   relationship between two elements. A child combinator is made' +
        ' of the'
      
        '   &quot;greater-than sign&quot; (U+003E, <code>&gt;</code>) cha' +
        'racter and'
      '   separates two sequences of simple selectors.'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      
        '   <p>The following selector represents a <code>p</code> element' +
        ' that is'
      '    child of <code>body</code>:</p>'
      ''
      '   <pre>body &gt; p</pre>'
      ''
      
        '   <p>The following example combines descendant combinators and ' +
        'child'
      '    combinators.</p>'
      ''
      '   <pre>div ol&gt;li p</pre>'
      '   <!-- LEAVE THOSE SPACES OUT! see below -->'
      
        '   <p>It represents a <code>p</code> element that is a descendan' +
        't of an'
      
        '    <code>li</code> element; the <code>li</code> element must be' +
        ' the child of'
      
        '    an <code>ol</code> element; the <code>ol</code> element must' +
        ' be a'
      
        '    descendant of a <code>div</code>. Notice that the optional w' +
        'hite space'
      '    around the "&gt;" combinator has been left out.</p>'
      '  </div>'
      ''
      
        '  <p>For information on selecting the first child of an element,' +
        ' please see'
      '   the section on the <code><a'
      
        '   href="#structural-pseudos">:first-child</a></code> pseudo-cla' +
        'ss above.'
      ''
      
        '  <h3 id=sibling-combinators><span class=secno>8.3. </span>Sibli' +
        'ng'
      '   combinators</h3>'
      ''
      
        '  <p>There are two different sibling combinators: the adjacent s' +
        'ibling'
      
        '   combinator and the general sibling combinator. In both cases,' +
        ' non-element'
      
        '   nodes (e.g. text between elements) are ignored when consideri' +
        'ng adjacency'
      '   of elements.'
      ''
      '  <h4 id=adjacent-sibling-combinators><span class=secno>8.3.1.'
      '   </span>Adjacent sibling combinator</h4>'
      ''
      
        '  <p>The adjacent sibling combinator is made of the &quot;plus s' +
        'ign&quot;'
      
        '   (U+002B, <code>+</code>) character that separates two sequenc' +
        'es of simple'
      
        '   selectors. The elements represented by the two sequences shar' +
        'e the same'
      
        '   parent in the document tree and the element represented by th' +
        'e first'
      
        '   sequence immediately precedes the element represented by the ' +
        'second one.'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      
        '   <p>The following selector represents a <code>p</code> element' +
        ' immediately'
      '    following a <code>math</code> element:</p>'
      ''
      '   <pre>math + p</pre>'
      ''
      
        '   <p>The following selector is conceptually similar to the one ' +
        'in the'
      
        '    previous example, except that it adds an attribute selector ' +
        '&mdash; it'
      
        '    adds a constraint to the <code>h1</code> element, that it mu' +
        'st have'
      '    <code>class="opener"</code>:</p>'
      ''
      '   <pre>h1.opener + h2</pre>'
      '  </div>'
      ''
      
        '  <h4 id=general-sibling-combinators><span class=secno>8.3.2. </' +
        'span>General'
      '   sibling combinator</h4>'
      ''
      
        '  <p>The general sibling combinator is made of the &quot;tilde&q' +
        'uot; (U+007E,'
      
        '   <code>~</code>) character that separates two sequences of sim' +
        'ple'
      
        '   selectors. The elements represented by the two sequences shar' +
        'e the same'
      
        '   parent in the document tree and the element represented by th' +
        'e first'
      
        '   sequence precedes (not necessarily immediately) the element r' +
        'epresented by'
      '   the second one.'
      ''
      '  <div class=example>'
      '   <p>Example:</p>'
      ''
      '   <pre>h1 ~ pre</pre>'
      ''
      
        '   <p>represents a <code>pre</code> element following an <code>h' +
        '1</code>. It'
      '    is a correct and valid, but partial, description of:</p>'
      ''
      '   <pre>&lt;h1&gt;Definition of the function a&lt;/h1&gt;'
      
        '&lt;p&gt;Function a(x) has to be applied to all figures in the t' +
        'able.&lt;/p&gt;'
      '&lt;pre&gt;function a(x) = 12x/13.5&lt;/pre&gt;</pre>'
      '  </div>'
      ''
      
        '  <h2 id=specificity><span class=secno>9. </span>Calculating a s' +
        'elector'#39's'
      '   specificity</h2>'
      ''
      '  <p>A selector'#39's specificity is calculated as follows:'
      ''
      '  <ul>'
      '   <li>count the number of ID selectors in the selector (= a)'
      ''
      
        '   <li>count the number of class selectors, attributes selectors' +
        ', and'
      '    pseudo-classes in the selector (= b)'
      ''
      
        '   <li>count the number of type selectors and pseudo-elements in' +
        ' the selector'
      '    (= c)'
      ''
      '   <li>ignore the universal selector'
      '  </ul>'
      ''
      
        '  <p>Selectors inside <a href="#negation">the negation pseudo-cl' +
        'ass</a> are'
      
        '   counted like any other, but the negation itself does not coun' +
        't as a'
      '   pseudo-class.'
      ''
      
        '  <p>Concatenating the three numbers a-b-c (in a number system w' +
        'ith a large'
      '   base) gives the specificity.'
      ''
      '  <div class=example>'
      '   <p>Examples:</p>'
      ''
      
        '   <pre>*               /* a=0 b=0 c=0 -&gt; specificity =   0 *' +
        '/'
      'LI              /* a=0 b=0 c=1 -&gt; specificity =   1 */'
      'UL LI           /* a=0 b=0 c=2 -&gt; specificity =   2 */'
      'UL OL+LI        /* a=0 b=0 c=3 -&gt; specificity =   3 */'
      'H1 + *[REL=up]  /* a=0 b=1 c=1 -&gt; specificity =  11 */'
      'UL OL LI.red    /* a=0 b=1 c=3 -&gt; specificity =  13 */'
      'LI.red.level    /* a=0 b=2 c=1 -&gt; specificity =  21 */'
      '#x34y           /* a=1 b=0 c=0 -&gt; specificity = 100 */'
      '#s12:not(FOO)   /* a=1 b=0 c=1 -&gt; specificity = 101 */'
      '</pre>'
      '  </div>'
      ''
      
        '  <p class=note><strong>Note:</strong> Repeated occurrances of t' +
        'he same'
      '   simple selector are allowed and do increase specificity.'
      ''
      
        '  <p class=note><strong>Note:</strong> the specificity of the st' +
        'yles'
      
        '   specified in an HTML <code>style</code> attribute is describe' +
        'd in CSS 2.1.'
      
        '   <a href="#CSS21" rel=biblioentry>[CSS21]<!--{{!CSS21}}--></a>' +
        '.'
      ''
      
        '  <h2 id=w3cselgrammar><span class=secno>10. </span>The grammar ' +
        'of Selectors</h2>'
      ''
      '  <h3 id=grammar><span class=secno>10.1. </span>Grammar</h3>'
      ''
      
        '  <p>The grammar below defines the syntax of Selectors. It is gl' +
        'obally LL(1)'
      
        '   and can be locally LL(2) (but note that most UAs should not u' +
        'se it'
      
        '   directly, since it doesn'#39't express the parsing conventions). ' +
        'The format of'
      
        '   the productions is optimized for human consumption and some s' +
        'horthand'
      '   notations beyond Yacc (see <a href="#YACC"'
      '   rel=biblioentry>[YACC]<!--{{!YACC}}--></a>) are used:'
      ''
      '  <ul>'
      '   <li><b>*</b>: 0 or more'
      ''
      '   <li><b>+</b>: 1 or more'
      ''
      '   <li><b>?</b>: 0 or 1'
      ''
      '   <li><b>|</b>: separates alternatives'
      ''
      '   <li><b>[ ]</b>: grouping'
      '  </ul>'
      ''
      '  <p>The productions are:'
      ''
      '  <pre>selectors_group'
      '  : selector [ COMMA S* selector ]*'
      '  ;'
      ''
      'selector'
      
        '  : simple_selector_sequence [ combinator simple_selector_sequen' +
        'ce ]*'
      '  ;'
      ''
      'combinator'
      '  /* combinators can be surrounded by whitespace */'
      '  : PLUS S* | GREATER S* | TILDE S* | S+'
      '  ;'
      ''
      'simple_selector_sequence'
      '  : [ type_selector | universal ]'
      '    [ HASH | class | attrib | pseudo | negation ]*'
      '  | [ HASH | class | attrib | pseudo | negation ]+'
      '  ;'
      ''
      'type_selector'
      '  : [ namespace_prefix ]? element_name'
      '  ;'
      ''
      'namespace_prefix'
      '  : [ IDENT | '#39'*'#39' ]? '#39'|'#39
      '  ;'
      ''
      'element_name'
      '  : IDENT'
      '  ;'
      ''
      'universal'
      '  : [ namespace_prefix ]? '#39'*'#39
      '  ;'
      ''
      'class'
      '  : '#39'.'#39' IDENT'
      '  ;'
      ''
      'attrib'
      '  : '#39'['#39' S* [ namespace_prefix ]? IDENT S*'
      '        [ [ PREFIXMATCH |'
      '            SUFFIXMATCH |'
      '            SUBSTRINGMATCH |'
      '            '#39'='#39' |'
      '            INCLUDES |'
      '            DASHMATCH ] S* [ IDENT | STRING ] S*'
      '        ]? '#39']'#39
      '  ;'
      ''
      'pseudo'
      '  /* '#39'::'#39' starts a pseudo-element, '#39':'#39' a pseudo-class */'
      
        '  /* Exceptions: :first-line, :first-letter, :before and :after.' +
        ' */'
      
        '  /* Note that pseudo-elements are restricted to one per selecto' +
        'r and */'
      '  /* occur only in the last simple_selector_sequence. */'
      '  : '#39':'#39' '#39':'#39'? [ IDENT | functional_pseudo ]'
      '  ;'
      ''
      'functional_pseudo'
      '  : FUNCTION S* expression '#39')'#39
      '  ;'
      ''
      'expression'
      '  /* In CSS3, the expressions are identifiers, strings, */'
      '  /* or of the form "an+b" */'
      '  : [ [ PLUS | '#39'-'#39' | DIMENSION | NUMBER | STRING | IDENT ] S* ]+'
      '  ;'
      ''
      'negation'
      '  : NOT S* negation_arg S* '#39')'#39
      '  ;'
      ''
      'negation_arg'
      '  : type_selector | universal | HASH | class | attrib | pseudo'
      '  ;</pre>'
      ''
      '  <h3 id=lex><span class=secno>10.2. </span>Lexical scanner</h3>'
      ''
      
        '  <p>The following is the <a name=x3>tokenizer</a>, written in F' +
        'lex (see <a'
      
        '   href="#FLEX" rel=biblioentry>[FLEX]<!--{{!FLEX}}--></a>) nota' +
        'tion. The'
      '   tokenizer is case-insensitive.'
      ''
      
        '  <p>The two occurrences of "\377" represent the highest charact' +
        'er number'
      
        '   that current versions of Flex can deal with (decimal 255). Th' +
        'ey should be'
      
        '   read as "\4177777" (decimal 1114111), which is the highest po' +
        'ssible code'
      '   point in Unicode/ISO-10646. <a href="#UNICODE"'
      '   rel=biblioentry>[UNICODE]<!--{{!UNICODE}}--></a>'
      ''
      '  <pre>%option case-insensitive'
      ''
      'ident     [-]?{nmstart}{nmchar}*'
      'name      {nmchar}+'
      'nmstart   [_a-z]|{nonascii}|{escape}'
      'nonascii  [^\0-\177]'
      'unicode   \\[0-9a-f]{1,6}(\r\n|[ \n\r\t\f])?'
      'escape    {unicode}|\\[^\n\r\f0-9a-f]'
      'nmchar    [_a-z0-9-]|{nonascii}|{escape}'
      'num       [0-9]+|[0-9]*\.[0-9]+'
      'string    {string1}|{string2}'
      'string1   \"([^\n\r\f\\"]|\\{nl}|{nonascii}|{escape})*\"'
      'string2   \'#39'([^\n\r\f\\'#39']|\\{nl}|{nonascii}|{escape})*\'#39
      'invalid   {invalid1}|{invalid2}'
      'invalid1  \"([^\n\r\f\\"]|\\{nl}|{nonascii}|{escape})*'
      'invalid2  \'#39'([^\n\r\f\\'#39']|\\{nl}|{nonascii}|{escape})*'
      'nl        \n|\r\n|\r|\f'
      'w         [ \t\r\n\f]*'
      ''
      'D         d|\\0{0,4}(44|64)(\r\n|[ \t\r\n\f])?'
      'E         e|\\0{0,4}(45|65)(\r\n|[ \t\r\n\f])?'
      'N         n|\\0{0,4}(4e|6e)(\r\n|[ \t\r\n\f])?|\\n'
      'O         o|\\0{0,4}(4f|6f)(\r\n|[ \t\r\n\f])?|\\o'
      'T         t|\\0{0,4}(54|74)(\r\n|[ \t\r\n\f])?|\\t'
      'V         v|\\0{0,4}(58|78)(\r\n|[ \t\r\n\f])?|\\v'
      ''
      '%%'
      ''
      '[ \t\r\n\f]+     return S;'
      ''
      '"~="             return INCLUDES;'
      '"|="             return DASHMATCH;'
      '"^="             return PREFIXMATCH;'
      '"$="             return SUFFIXMATCH;'
      '"*="             return SUBSTRINGMATCH;'
      '{ident}          return IDENT;'
      '{string}         return STRING;'
      '{ident}"("       return FUNCTION;'
      '{num}            return NUMBER;'
      '"#"{name}        return HASH;'
      '{w}"+"           return PLUS;'
      '{w}"&gt;"           return GREATER;'
      '{w}","           return COMMA;'
      '{w}"~"           return TILDE;'
      '":"{N}{O}{T}"("  return NOT;'
      '@{ident}         return ATKEYWORD;'
      '{invalid}        return INVALID;'
      '{num}%           return PERCENTAGE;'
      '{num}{ident}     return DIMENSION;'
      '"&lt;!--"           return CDO;'
      '"--&gt;"            return CDC;'
      ''
      
        '\/\*[^*]*\*+([^/*][^*]*\*+)*\/                    /* ignore comm' +
        'ents */'
      ''
      '.                return *yytext;</pre>'
      ''
      '  <h2 id=profiling><span class=secno>11. </span>Profiles</h2>'
      ''
      
        '  <p>Each specification using Selectors must define the subset o' +
        'f Selectors'
      
        '   it allows and excludes, and describe the local meaning of all' +
        ' the'
      '   components of that subset.'
      ''
      '  <p>Non normative examples:'
      ''
      '  <div class=profile>'
      '   <table class=tprofile>'
      '    <tbody>'
      '     <tr>'
      '      <th class=title colspan=2>Selectors profile'
      ''
      '     <tr>'
      '      <th>Specification'
      ''
      '      <td>CSS level 1'
      ''
      '     <tr>'
      '      <th>Accepts'
      ''
      '      <td>type selectors<br>'
      '       class selectors<br>'
      '       ID selectors<br>'
      '       :link, :visited and :active pseudo-classes<br>'
      '       descendant combinator <br>'
      '       ::first-line and ::first-letter pseudo-elements'
      ''
      '     <tr>'
      '      <th>Excludes'
      ''
      '      <td>'
      '       <p>universal selector<br>'
      '        attribute selectors<br>'
      '        :hover and :focus pseudo-classes<br>'
      '        :target pseudo-class<br>'
      '        :lang() pseudo-class<br>'
      '        all UI element states pseudo-classes<br>'
      '        all structural pseudo-classes<br>'
      '        negation pseudo-class<br>'
      '        ::before and ::after pseudo-elements<br>'
      '        child combinators<br>'
      '        sibling combinators'
      ''
      '       <p>namespaces'
      ''
      '     <tr>'
      '      <th>Extra constraints'
      ''
      
        '      <td>only one class selector allowed per sequence of simple' +
        ' selectors'
      '   </table>'
      '   <br>'
      '   <br>'
      ''
      '   <table class=tprofile>'
      '    <tbody>'
      '     <tr>'
      '      <th class=title colspan=2>Selectors profile'
      ''
      '     <tr>'
      '      <th>Specification'
      ''
      '      <td>CSS level 2'
      ''
      '     <tr>'
      '      <th>Accepts'
      ''
      '      <td>type selectors<br>'
      '       universal selector<br>'
      '       attribute presence and values selectors<br>'
      '       class selectors<br>'
      '       ID selectors<br>'
      
        '       :link, :visited, :active, :hover, :focus, :lang() and :fi' +
        'rst-child'
      '       pseudo-classes <br>'
      '       descendant combinator<br>'
      '       child combinator<br>'
      '       adjacent sibling combinator<br>'
      '       ::first-line and ::first-letter pseudo-elements<br>'
      '       ::before and ::after pseudo-elements'
      ''
      '     <tr>'
      '      <th>Excludes'
      ''
      '      <td>'
      '       <p>substring matching attribute selectors<br>'
      '        :target pseudo-classes<br>'
      '        all UI element states pseudo-classes<br>'
      
        '        all structural pseudo-classes other than :first-child<br' +
        '>'
      '        negation pseudo-class <br>'
      '        general sibling combinators'
      ''
      '       <p>namespaces'
      ''
      '     <tr>'
      '      <th>Extra constraints'
      ''
      
        '      <td>more than one class selector per sequence of simple se' +
        'lectors (CSS1'
      '       constraint) allowed'
      '   </table>'
      ''
      
        '   <p>In CSS, selectors express pattern matching rules that dete' +
        'rmine which'
      '    style rules apply to elements in the document tree.'
      ''
      
        '   <p>The following selector (CSS level 2) will <b>match</b> all' +
        ' anchors'
      
        '    <code>a</code> with attribute <code>name</code> set inside a' +
        ' section 1'
      '    header <code>h1</code>:'
      ''
      '   <pre>h1 a[name]</pre>'
      ''
      
        '   <p>All CSS declarations attached to such a selector are appli' +
        'ed to'
      '    elements matching it.'
      '  </div>'
      ''
      '  <div class=profile>'
      '   <table class=tprofile>'
      '    <tbody>'
      '     <tr>'
      '      <th class=title colspan=2>Selectors profile'
      ''
      '     <tr>'
      '      <th>Specification'
      ''
      '      <td>STTS 3'
      ''
      '     <tr>'
      '      <th>Accepts'
      ''
      '      <td>'
      '       <p>type selectors<br>'
      '        universal selectors<br>'
      '        attribute selectors<br>'
      '        class selectors<br>'
      '        ID selectors<br>'
      '        all structural pseudo-classes<br>'
      '        all combinators'
      ''
      '       <p>namespaces'
      ''
      '     <tr>'
      '      <th>Excludes'
      ''
      '      <td>non-accepted pseudo-classes<br>'
      '       pseudo-elements<br>'
      ''
      '     <tr>'
      '      <th>Extra constraints'
      ''
      
        '      <td>some selectors and combinators are not allowed in frag' +
        'ment'
      '       descriptions on the right side of STTS declarations.'
      '   </table>'
      ''
      '   <p>Selectors can be used in STTS 3 in two different manners:'
      ''
      '   <ol>'
      
        '    <li>a selection mechanism equivalent to CSS selection mechan' +
        'ism:'
      
        '     declarations attached to a given selector are applied to el' +
        'ements'
      '     matching that selector,'
      ''
      
        '    <li>fragment descriptions that appear on the right side of d' +
        'eclarations.'
      '   </ol>'
      '  </div>'
      ''
      
        '  <h2 id=Conformance><span class=secno>12. </span>Conformance an' +
        'd'
      '   requirements</h2>'
      ''
      
        '  <p>This section defines conformance with the present specifica' +
        'tion only.'
      ''
      
        '  <p>The inability of a user agent to implement part of this spe' +
        'cification'
      
        '   due to the limitations of a particular device (e.g., non inte' +
        'ractive user'
      
        '   agents will probably not implement dynamic pseudo-classes bec' +
        'ause they'
      
        '   make no sense without interactivity) does not imply non-confo' +
        'rmance.'
      ''
      '  <p>All specifications reusing Selectors must contain a <a'
      
        '   href="#profiling">Profile</a> listing the subset of Selectors' +
        ' it accepts'
      
        '   or excludes, and describing the constraints it adds to the cu' +
        'rrent'
      '   specification.'
      ''
      
        '  <p>Invalidity is caused by a parsing error, e.g. an unrecogniz' +
        'ed token or a'
      '   token which is not allowed at the current parsing point.'
      ''
      
        '  <p>User agents must observe the rules for handling parsing err' +
        'ors:'
      ''
      '  <ul>'
      
        '   <li>a simple selector containing an <a href="#nsdecl">undecla' +
        'red namespace'
      '    prefix</a> is invalid'
      ''
      
        '   <li>a selector containing an invalid simple selector, an inva' +
        'lid'
      '    combinator or an invalid token is invalid.'
      ''
      
        '   <li>a group of selectors containing an invalid selector is in' +
        'valid.'
      '  </ul>'
      ''
      
        '  <p>Specifications reusing Selectors must define how to handle ' +
        'parsing'
      
        '   errors. (In the case of CSS, the entire rule in which the sel' +
        'ector is used'
      '   is dropped.)'
      ''
      '  <h2 id=Tests><span class=secno>13. </span>Tests</h2>'
      ''
      '  <p>This specification has <a'
      
        '   href="http://www.w3.org/Style/CSS/Test/CSS3/Selectors/current' +
        '/">a test'
      
        '   suite</a> allowing user agents to verify their basic conforma' +
        'nce to the'
      
        '   specification. This test suite does not pretend to be exhaust' +
        'ive and does'
      '   not cover all possible combined cases of Selectors.'
      ''
      '  <h2 id=ACKS><span class=secno>14. </span>Acknowledgements</h2>'
      ''
      
        '  <p>The CSS working group would like to thank everyone who has ' +
        'sent comments'
      '   on this specification over the years.'
      ''
      
        '  <p>In particular, the working group would like to extend speci' +
        'al thanks to'
      
        '   Donna McManus, Justin Baker, Joel Sklar, and Molly Ives Browe' +
        'r who'
      
        '   performed the final editorial review of the last call draft. ' +
        'The working'
      
        '   group would also like to thank Adam Kuehn, Boris Zbarsky, Dav' +
        'id Perrell,'
      
        '   Elliotte Harold, Matthew Raymond, Ruud Steltenpool, Patrick G' +
        'aries, Anton'
      
        '   Prowse, and the W3C Internationalization Working Group for th' +
        'eir last call'
      '   comments and kind words.'
      ''
      '  <h2 id=references><span class=secno>15. </span>References</h2>'
      ''
      
        '  <h3 id=normative-references><span class=secno>15.1. </span>Nor' +
        'mative'
      '   References</h3>'
      '  <!--begin-normative-->'
      '  <!-- Sorted by label -->'
      ''
      '  <dl class=bibliography>'
      
        '   <dt style="display: none"><!-- keeps the doc valid if the DL ' +
        'is empty -->'
      '    <!---->'
      ''
      '   <dt id=CSS21>[CSS21]'
      ''
      '   <dd>Bert Bos; et al. <a'
      
        '    href="http://www.w3.org/TR/2009/CR-CSS2-20090908"><cite>Casc' +
        'ading Style'
      
        '    Sheets Level 2 Revision 1 (CSS 2.1) Specification.</cite></a' +
        '> 07 June 2011. W3C Recommendation.  URL: <a'
      
        '    href="http://www.w3.org/TR/2011/REC-CSS2-20110607/">http://w' +
        'ww.w3.org/TR/2011/REC-CSS2-20110607/</a>'
      '    </dd>'
      '   <!---->'
      ''
      '   <dt id=CSS3NAMESPACE>[CSS3NAMESPACE]'
      ''
      '   <dd>Elika J. Etemad; Anne van Kesteren. <a'
      
        '    href="http://www.w3.org/TR/2011/REC-css3-namespace-20110929/' +
        '"><cite>CSS'
      
        '    Namespaces Module.</cite></a> 29 September 2011. W3C Recomme' +
        'ndation.'
      '    URL: <a'
      
        '    href="http://www.w3.org/TR/2011/REC-css3-namespace-20110929/' +
        '">http://www.w3.org/TR/2011/REC-css3-namespace-20110929/</a>'
      '    </dd>'
      '   <!---->'
      ''
      '   <dt id=FLEX>[FLEX]'
      ''
      
        '   <dd><cite>Flex: The Lexical Scanner Generator.</cite> Version' +
        ' 2.3.7, ISBN'
      '    1882114213</dd>'
      '   <!---->'
      ''
      '   <dt id=UNICODE>[UNICODE]'
      ''
      '<dd>The Unicode Consortium. The'
      'Unicode Standard, Version 6.0.0, (Mountain View, CA: The Unicode'
      'Consortium, 2011. ISBN 978-1-936213-01-6)'
      'and as updated from time to time by the publication'
      
        'of new versions. (See <a href="http://www.unicode.org/unicode/st' +
        'andard/versions/">'
      
        'http://www.unicode.org/unicode/standard/versions/</a> for the la' +
        'test'
      
        'version and additional information on versions of the standard a' +
        'nd of'
      
        'the Unicode Character Database).<br> Available at <a href="http:' +
        '//www.unicode.org/versions/Unicode6.0.0/">'
      'http://www.unicode.org/versions/Unicode6.0.0/</a>'
      '    </dd>'
      '   <!---->'
      ''
      '   <dt id=YACC>[YACC]'
      ''
      
        '   <dd>S. C. Johnson. <cite>YACC - Yet another compiler compiler' +
        '.</cite>'
      '    Murray Hill. 1975. Technical Report.</dd>'
      '   <!---->'
      '  </dl>'
      '  <!--end-normative-->'
      ''
      
        '  <h3 id=informative-references><span class=secno>15.2. </span>I' +
        'nformative'
      '   References</h3>'
      '  <!--begin-informative-->'
      '  <!-- Sorted by label -->'
      ''
      '  <dl class=bibliography>'
      
        '   <dt style="display: none"><!-- keeps the doc valid if the DL ' +
        'is empty -->'
      '    <!---->'
      ''
      '   <dt id=BCP47>[BCP47]'
      ''
      '   <dd>A. Phillips;  M. Davis<a'
      
        '    href="http://www.rfc-editor.org/rfc/bcp/bcp47.txt"><cite>Tag' +
        's for Identifying Languages</cite> and <cite>Matching of Languag' +
        'e Tags</cite>.</a> September 2009. Internet Best'
      '    Current Practice 47. URL: <a'
      
        '    href="http://www.rfc-editor.org/rfc/bcp/bcp47.txt">http://ww' +
        'w.rfc-editor.org/rfc/bcp/bcp47.txt</a>'
      '    </dd>'
      '   <!---->'
      ''
      '   <dt id=CSS1>[CSS1]'
      ''
      '   <dd>H&#229;kon Wium Lie; Bert Bos. <a'
      
        '    href="http://www.w3.org/TR/2008/REC-CSS1-20080411"><cite>Cas' +
        'cading Style'
      
        '    Sheets (CSS1) Level 1 Specification.</cite></a> 11 April 200' +
        '8. W3C'
      '    Recommendation. URL: <a'
      
        '    href="http://www.w3.org/TR/2008/REC-CSS1-20080411">http://ww' +
        'w.w3.org/TR/2008/REC-CSS1-20080411</a>'
      '    </dd>'
      '   <!---->'
      ''
      '   <dt id=DOM-LEVEL-3-CORE>[DOM-LEVEL-3-CORE]'
      ''
      '   <dd>Gavin Nicol; et al. <a'
      
        '    href="http://www.w3.org/TR/2004/REC-DOM-Level-3-Core-2004040' +
        '7"><cite>Document'
      
        '    Object Model (DOM) Level 3 Core Specification.</cite></a> 7 ' +
        'April 2004.'
      '    W3C Recommendation. URL: <a'
      
        '    href="http://www.w3.org/TR/2004/REC-DOM-Level-3-Core-2004040' +
        '7">http://www.w3.org/TR/2004/REC-DOM-Level-3-Core-20040407</a>'
      '    </dd>'
      '   <!---->'
      ''
      '   <dt id=HTML401>[HTML401]'
      ''
      '   <dd>David Raggett; Ian Jacobs; Arnaud Le Hors. <a'
      
        '    href="http://www.w3.org/TR/1999/REC-html401-19991224"><cite>' +
        'HTML 4.01'
      
        '    Specification.</cite></a> 24 December 1999. W3C Recommendati' +
        'on. URL: <a'
      
        '    href="http://www.w3.org/TR/1999/REC-html401-19991224">http:/' +
        '/www.w3.org/TR/1999/REC-html401-19991224</a>'
      '    </dd>'
      '   <!---->'
      ''
      '   <dt id=MATHML>[MATHML]'
      ''
      '   <dd>Patrick Ion; Robert Miner. <a'
      
        '    href="http://www.w3.org/1999/07/REC-MathML-19990707"><cite>M' +
        'athematical'
      
        '    Markup Language (MathML) 1.01 Specification.</cite></a> 7 Ju' +
        'ly 1999. W3C'
      '    Recommendation. URL: <a'
      
        '    href="http://www.w3.org/1999/07/REC-MathML-19990707">http://' +
        'www.w3.org/1999/07/REC-MathML-19990707</a>'
      '    </dd>'
      '   <!---->'
      ''
      '   <dt id=STTS3>[STTS3]'
      ''
      
        '   <dd>Daniel Glazman. <a href="http://www.w3.org/TR/NOTE-STTS3"' +
        '><cite>Simple'
      
        '    Tree Transformation Sheets 3.</cite></a> Electricit&#233; de' +
        ' France. 11'
      '    November 1998. Submission to the W3C. URL: <a'
      
        '    href="http://www.w3.org/TR/NOTE-STTS3">http://www.w3.org/TR/' +
        'NOTE-STTS3</a>'
      '    </dd>'
      '   <!---->'
      ''
      '   <dt id=SVG11>[SVG11]'
      ''
      '   <dd>Erik Dahlstrom et. al. <a'
      
        '    href="http://www.w3.org/TR/2011/REC-SVG11-20110816/"><cite>S' +
        'calable Vector'
      
        '    Graphics (SVG) 1.1 Specification.</cite></a> 16 August 2011.' +
        ' W3C'
      '    Recommendation. URL: <a'
      
        '    href="http://www.w3.org/TR/2011/REC-SVG11-20110816/">http://' +
        'www.w3.org/TR/2011/REC-SVG11-20110816/</a>'
      '    </dd>'
      '   <!---->'
      ''
      '   <dt id=UAX29>[UAX29]'
      ''
      '   <dd>Mark Davis. <a'
      
        '    href="http://www.unicode.org/unicode/reports/tr29/tr29-9.htm' +
        'l"><cite>Text'
      
        '    Boundaries.</cite></a> 25 March 2005. Unicode Standard Annex' +
        ' #29. URL: <a'
      
        '    href="http://www.unicode.org/unicode/reports/tr29/tr29-9.htm' +
        'l">http://www.unicode.org/unicode/reports/tr29/tr29-9.html</a>'
      '    </dd>'
      '   <!---->'
      ''
      '   <dt id=XML-NAMES>[XML-NAMES]'
      ''
      '   <dd>Tim Bray; et al. <a'
      
        '    href="http://www.w3.org/TR/2009/PER-xml-names-20090806"><cit' +
        'e>Namespaces'
      
        '    in XML 1.0 (Third Edition).</cite></a> 6 August 2009. W3C Pr' +
        'oposed Edited'
      '    Recommendation. URL: <a'
      
        '    href="http://www.w3.org/TR/2009/PER-xml-names-20090806">http' +
        '://www.w3.org/TR/2009/PER-xml-names-20090806</a>'
      '    </dd>'
      '   <!---->'
      ''
      '   <dt id=XML10>[XML10]'
      ''
      '   <dd>C. M. Sperberg-McQueen; et al. <a'
      
        '    href="http://www.w3.org/TR/2008/PER-xml-20080205"><cite>Exte' +
        'nsible Markup'
      
        '    Language (XML) 1.0 (Fifth Edition).</cite></a> 10 February 1' +
        '998. W3C'
      
        '    Proposed Edited Recommendation. Revised 5 February 2008 URL:' +
        ' <a'
      
        '    href="http://www.w3.org/TR/2008/PER-xml-20080205">http://www' +
        '.w3.org/TR/2008/PER-xml-20080205</a>'
      '    </dd>'
      '   <!---->'
      '  </dl>'
      '  <!--end-informative-->')
    WebLoading = False
    VerticalScrollBar = hsbAlways
    HighlightTextColor = 0
    ExplicitTop = 353
    ExplicitHeight = 256
  end
  object SaveDialog1: TSaveDialog
    Filter = '*.pdf|*.pdf|*.*|*.*'
    Left = 320
    Top = 409
  end
  object PopupMenu1: TPopupMenu
    Left = 608
    Top = 136
  end
end
