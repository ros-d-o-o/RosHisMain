object FontAwesomeFrame: TFontAwesomeFrame
  Left = 0
  Top = 0
  Width = 1208
  Height = 714
  Align = alClient
  TabOrder = 0
  ExplicitWidth = 451
  ExplicitHeight = 304
  object StartPanel: THtPanel
    Left = 0
    Top = 0
    Width = 1208
    Height = 144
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
    TabOrder = 0
    Touch.InteractiveGestures = [igZoom, igPan, igPressAndTap]
    Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
    Touch.ParentTabletOptions = False
    Touch.TabletOptions = [toPressAndHold, toSmoothScrolling]
    AutoHeight = True
    HTML.Strings = (
      '<h3>Font Awesome</h3>'
      'HTML Library has built-in support for <b>Font Awesome</b><br>'
      
        'Just add htfontawesome to uses list and use FA codes <a>http://f' +
        'ontawesome.io/icons/</a> in any HTML-enabled control:'
      ' &lt;i class="fa fa-mobile"&gt;&lt;/i&gt;<br>'
      ''
      
        'Font and CSS stylesheet are included as resouce, so no need for ' +
        'separate files.'#65279
      ''
      ''
      ''
      ''
      '')
    Styles.Strings = (
      'body {font-family: '#39'Segoe UI'#39'; color: white; padding: 10 10}'
      'a {color: yellow !important}'
      
        'pre {background: white; color: black; margin: 10 20; padding: 5 ' +
        '5; border: dashed black 1px}}')
    HighlightTextColor = 0
  end
  object HtPanel1: THtPanel
    Left = 0
    Top = 144
    Width = 1208
    Height = 570
    Align = alClient
    Caption = 'HtPanel1'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = 17
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    Touch.InteractiveGestures = [igZoom, igPan, igPressAndTap]
    Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
    Touch.ParentTabletOptions = False
    Touch.TabletOptions = [toPressAndHold, toSmoothScrolling]
    HTML.Strings = (
      '<style>'
      '  body{font: 10pt Arial,sans-serif; }'
      
        '  .informer {float: left;  width:18%; min-width: 120px; height: ' +
        '120px; color: white; margin: 8px 8px; padding: 0px 0px; box-sizi' +
        'ng: border-box; }'
      
        '  .informer .fa {font-size: 95pt; position: absolute; left: 5px;' +
        ' opacity: 0.5}'
      '  .infovalue {float: right; font-size: 18pt; margin: 15px 15px}'
      
        '  .name {position: absolute; bottom: 0px; left: 0px; background:' +
        ' rgba(0, 0, 0, 0.15); width: 100%; text-align: right; padding: 6' +
        'px 10px 2px 0px; height: 30px; box-sizing: border-box; color: wh' +
        'ite}'
      '  #informers {margin: 0 0; padding 0 0 !important;}'
      ''
      '  .block {margin: 8px 8px; float: left; overflow: hidden}'
      '  .blocktitle {color: white; font-size: 12pt;padding: 3px 3px}'
      '  .blockcontent {padding: 10px 10px}'
      
        '  td, th {border: solid #eee 1px; font-size: 12px; padding: 3 3;' +
        ' }'
      '  tr.odd {background: #ffffef}'
      '  th {color: navy; background: #fafafa; padding: 5px 5px}'
      ''
      '  table {border-collapse: collapse}'
      ''
      '     .land'
      '      {'
      '        fill: #CCCCCC;'
      '        fill-opacity: 1;'
      '        stroke:white;'
      '        stroke-opacity: 1;'
      '        stroke-width:0.5;'
      '      }'
      '     path:hover {stroke: red}'
      ''
      '   text {font-size: 8pt;}'
      '</style>'
      ''
      '<body>'
      ''
      '<ul id="informers sortable" style="padding: 0px 0px">'
      '<li class="informer" style="background: rgb(87,142,190)">'
      ' <i class="fa fa-usd" aria-hidden="true"></i>'
      ' <span class="infovalue" id="1">22 836.32</span>'
      ' <div class="name">Account Balance</div>'
      '</li>'
      ''
      '<li class="informer" style="background: rgb(68,182,174)">'
      ' <i class="fa fa-mobile" aria-hidden="true"></i>'
      ' <span class="infovalue">12</span>'
      ' <div class="name">Active Devices</div>'
      '</li>'
      ''
      '<li class="informer" style="background: rgb(135,117,167)">'
      ' <i class="fa fa-envelope-o" aria-hidden="true"></i>'
      ' <span class="infovalue">0</span>'
      ' <div class="name">Mails</div>'
      '</li>'
      ''
      '<li class="informer" style="background: rgb(227,91,90)">'
      ' <i class="fa fa-calculator" aria-hidden="true"></i>'
      ' <span class="infovalue">2</span>'
      ' <div class="name">Bills</div>'
      '</li>'
      ''
      '<li class="informer" style="background: rgb(255,184,72)">'
      '<i class="fa fa-calendar-o" aria-hidden="true"></i>'
      ''
      ' <span class="infovalue">11 523.30</span>'
      ' <div class="name">Total</div>'
      '</li>'
      '</ul>'
      '</body>')
    Styles.Strings = (
      'body {font-family: "segoe ui"; background: white}')
    HighlightTextColor = 0
    ExplicitTop = 153
    ExplicitWidth = 451
    ExplicitHeight = 151
  end
end
