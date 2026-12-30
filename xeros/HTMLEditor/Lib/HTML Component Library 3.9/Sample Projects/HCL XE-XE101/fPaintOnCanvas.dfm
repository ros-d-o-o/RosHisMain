object PaintFrame: TPaintFrame
  Left = 0
  Top = 0
  Width = 831
  Height = 674
  Color = clGray
  ParentBackground = False
  ParentColor = False
  TabOrder = 0
  object PaintBox1: TPaintBox
    Left = 20
    Top = 424
    Width = 350
    Height = 169
    Color = clWhite
    ParentColor = False
    OnPaint = PaintBox1Paint
  end
  object Button1: TButton
    Left = 392
    Top = 424
    Width = 75
    Height = 25
    Caption = 'Paint'
    TabOrder = 0
    OnClick = Button1Click
  end
  object StartPanel: THtPanel
    Left = 0
    Top = 0
    Width = 831
    Height = 418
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
    TabOrder = 1
    Touch.InteractiveGestures = [igZoom, igPan, igPressAndTap]
    Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
    Touch.ParentTabletOptions = False
    Touch.TabletOptions = [toPressAndHold, toSmoothScrolling]
    Styles.Strings = (
      'body {font-family: '#39'Segoe UI'#39'; color: white; padding: 10 10}'
      'a {color: yellow !important}'
      
        'pre {background: white; color: black; margin: 10 20; padding: 5 ' +
        '5; border: dotted black 1px}}')
    HTML.Strings = (
      '<h3>Direct painting on Canvas</h3>'
      'This page shows how to paint HTML text on any Canvas.<br>'
      'The frame contains PaintBox and Button with following code:'
      ''
      
        '<pre><span color="navy"><b>procedure</b></span><span color="navy' +
        '"><b> </b></span>TPaintFrame.Button1Click(Sender: <span color="n' +
        'avy">tobject</span>);'
      
        '<span color="navy"><b>var</b></span><span color="navy"><b> </b><' +
        '/span>D: THtDocument;'
      '<span color="navy"><b>begin</b></span><span color="navy"><b>'
      '  </b></span>D:=THtDocument.Create;'
      '  <span color="navy"><b>try</b></span><span color="navy"><b>'
      
        '    </b></span>D.Parse(<span color="blue">'#39'This is &lt;b&gt;HTML' +
        '&lt;/b&gt; &lt;span color=&quot;green&quot;&gt;text&lt;span/&gt;' +
        '</span>'#39');'
      '    D.Draw(PaintBox1.Canvas, PaintBox1.ClientRect);'
      '  <span color="navy"><b>finally</b></span><span color="navy"><b>'
      '    </b></span>D.Free'
      '  <span color="navy"><b>end</b></span>;'
      '<span color="navy"><b>end</b></span>; </pre>')
    AutoHeight = False
    Transparent = False
    VerticalScrollBar = hsbNone
    HorizontalScrollBar = hsbNone
    TouchScroll = True
    LazyImageLoading = False
    BackgroundImageLoading = False
    Scale = 100
    CleartypeText = True
    SelectHandleStyle = shPlatform
    WebLoading = True
  end
end
