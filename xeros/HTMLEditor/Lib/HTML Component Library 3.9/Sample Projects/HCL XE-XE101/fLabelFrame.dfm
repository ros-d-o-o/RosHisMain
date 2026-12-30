object LabelFrame: TLabelFrame
  Left = 0
  Top = 0
  Width = 883
  Height = 544
  TabOrder = 0
  object HtLabel1: THtLabel
    Left = 0
    Top = 122
    Width = 553
    Height = 422
    Align = alLeft
    AutoSize = False
    Caption = 
      '<style>'#13#10'body {font-size: 14px; padding: 5px 5px}'#13#10' a {transitio' +
      'n: color 0.3s}'#13#10' a:hover {color: lime}'#13#10' .textshadow {text-shado' +
      'w: white 1 1; font-size: 16px; }'#13#10'</style>'#13#10#13#10'<body>'#13#10'<b>bold</b' +
      '>, <i>italic</i>, <u>underline</u> and <s>stroked</s> text. <a t' +
      'itle="Link description" href="1"> link with hint and color trans' +
      'ition</a><br>'#13#10'Subscript/superscript: C<sub>2</sub>H<sub>5</sub>' +
      'OH'#13#10'<label><input type="checkbox" id="chk"/>checkbox</label>'#13#10'<b' +
      'r><span style="border: solid red 1px">Text border</span>,'#13#10' <spa' +
      'n style="text background:#aaf">background</span>'#13#10'<span style="f' +
      'ont-size:22px">Different fonts</span>'#13#10'<span class="textshadow">' +
      'text-shadow</span>'#13#10'<br/><img src="/form/image1"> Animated image' +
      's'#13#10'<p style="text-align: center">center alignment</p>'#13#10'<p style=' +
      '"text-align: right">right alignment</p>'#13#10'<hr/>'#13#10'This is only sma' +
      'll subset of supported HTML/CSS features.'#13#10'<br>'#13#10'<p><a href="src' +
      '">View source HTML </a>'#13#10'</body>'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    Transparent = True
    OnUrlClick = HtLabel1UrlClick
    Styles.Strings = (
      'body {font-family: Arial; font-size: 16px}')
  end
  object Image1: TImage
    Left = 439
    Top = 216
    Width = 41
    Height = 41
    Picture.Data = {
      0954474946496D61676547494638396125002500910200BDCBD8062B4EFFFFFF
      00000021FF0B4E45545343415045322E30030100000021F904050A0002002C00
      0000002500250081BDCBD8062B4EFFFFFF000000028B948FA9CBED0F2198205A
      45EBDD22F31530DEA241C1495269D99C2EA626190BBA28321E335DDB786CD859
      6CB70E507821868C93E0ECA3645690509F2CF711BC56D9C452D40D3B76D415B9
      E93CA345EA757B6D3E8BE798311D78E56D9E79F8FEE95166813422F8409563C8
      86C5C837E69846A3F883170953C975A9870966D6298645D727BAA8477A8A7A50
      000021F904050A0002002C1000020004000B0081BDCBD8062B4EFFFFFF000000
      02058C8FA9CB5C0021F904050A0002002C150005000A000B0081BDCBD8062B4E
      FFFFFF0000000215942F8118BDD9DC897152652E86D4762F31E1B221050021F9
      04050A0002002C170011000C00030081BDCBD8062B4EFFFFFF00000002058C8F
      A9CB050021F904050A0002002C150015000A000B0081BDCBD8062B4EFFFFFF00
      00000213946299C16A0C1D8C6AB66A65C65353EE2C46010021F904050A000200
      2C1000180004000B0081BDCBD8062B4EFFFFFF00000002058C8FA9CB5C0021F9
      04050A0002002C050015000A000B0081BDCBD8062B4EFFFFFF0000000215942F
      8118BDD9DC897152652E86D4762F31E1B221050021F904050A0002002C010011
      000C00030081BDCBD8062B4EFFFFFF00000002058C8FA9CB050021F904050A00
      02002C050005000A000B0081BDCBD8062B4EFFFFFF0000000213946099C06A0C
      1D8C6AB66A65C65353EE2C46010021F904050A0002002C1000020004000B0081
      BDCBD8062B4EFFFFFF0000000205848FA9CB5C0021F904050A0002002C150005
      000A000B0081BDCBD8062B4EFFFFFF0000000215942F8008BDD9DC897152652E
      86D4762F31E1B221050021F904050A0002002C170011000C00030081BDCBD806
      2B4EFFFFFF0000000205848FA9CB050021F904050A0002002C150015000A000B
      0081BDCBD8062B4EFFFFFF0000000213946099C06A0C1D8C6AB66A65C65353EE
      2C46010021F904050A0002002C1000180004000B0081BDCBD8062B4EFFFFFF00
      00000205848FA9CB5C0021F904050A0002002C050015000A000B0081BDCBD806
      2B4EFFFFFF0000000215942F8008BDD9DC897152652E86D4762F31E1B2210500
      21F904050A0002002C010011000C00030081BDCBD8062B4EFFFFFF0000000205
      848FA9CB05003B}
    Visible = False
  end
  object StartPanel: THtPanel
    Left = 0
    Top = 0
    Width = 883
    Height = 122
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
      '<h3>HTML Label Component</h3>'
      
        'This page contains HTML-enabled TLabel descendant: <span color="' +
        'yellow">THtLabel</span><br>'
      
        'Use <b>Caption</b> property to set label text and <b>Styles</b> ' +
        'for additional CSS styles.'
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
  object Memo1: TMemo
    Left = 553
    Top = 122
    Width = 330
    Height = 422
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Courier New'
    Font.Style = []
    Lines.Strings = (
      'Memo1')
    ParentFont = False
    ScrollBars = ssBoth
    TabOrder = 1
    Visible = False
    ExplicitLeft = 146
    ExplicitWidth = 737
  end
end
