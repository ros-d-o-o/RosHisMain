object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'HTML Component Library - CSS Transforms Demo'
  ClientHeight = 699
  ClientWidth = 1109
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object HtPanel1: THtPanel
    Left = 0
    Top = 0
    Width = 1109
    Height = 699
    Align = alClient
    Caption = 'HtPanel1'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = 17
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    Touch.InteractiveGestures = [igZoom, igPan, igPressAndTap]
    Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
    Touch.ParentTabletOptions = False
    Touch.TabletOptions = [toPressAndHold, toSmoothScrolling]
    BackgroundImageLoading = True
    HorizontalScrollBar = hsbAlways
    HTML.Strings = (
      '<html><head><style>'
      '.imgs {'
      'width: 50%;'
      'display: block;'
      'margin: auto;'
      'margin-left: auto;'
      'margin-right: auto;'
      'text-align: center;'
      '}'
      '}'
      '</style></head>'
      '<body>'
      
        '<img class="imgs" src="http://random-ize.com/lorem-ipsum-generat' +
        'ors/lorem-ipsum/lorem-ipsum.jpg" alt="image" title="lore ipsum" ' +
        '/>'
      '</body></html>')
    OnUrlClick = HtPanel1UrlClick
    Styles.Strings = (
      'body {margin: 10px 10px}')
    VerticalScrollBar = hsbAlways
    HighlightTextColor = 0
  end
end
