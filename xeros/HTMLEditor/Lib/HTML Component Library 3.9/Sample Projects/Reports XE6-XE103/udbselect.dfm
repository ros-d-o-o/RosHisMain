object DBSelectForm: TDBSelectForm
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'HTML Report Library Demo'
  ClientHeight = 442
  ClientWidth = 714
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
  object HtPanel1: THtPanel
    Left = 0
    Top = 0
    Width = 714
    Height = 442
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    Touch.InteractiveGestures = [igZoom, igPan, igPressAndTap]
    Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
    Touch.ParentTabletOptions = False
    Touch.TabletOptions = [toPressAndHold, toSmoothScrolling]
    HTML.Strings = (
      '<style>'
      
        ' body { width: 100%; font-size: 20px;font-family: "Segoe UI"; pa' +
        'dding: 20 20; color: white; background: #555}'
      ' li {padding: 0 10 10 10; }'
      
        ' h {display: block; color: #eee; margin: 10px 0px 10px 10px; fon' +
        't-size: 26px;}'
      ' ul {border: solid #aaa 1px;'
      '     border-radius: 10px;'
      '     padding: 10 20;'
      '     margin: 0 40 0 10;'
      '     background: #777 blur(5);'
      '     box-shadow: 5 5 5 #222;'
      '     transition: blur 0.5s linear;'
      '     transition: background-color 0.5s linear;'
      '    }'
      '   a {text-decoration: none;'
      '     display: block;'
      '     color: #fff;'
      '     border: solid #00000000 1px;'
      '     border-radius: 5px;'
      '     padding: 5px 5px;'
      '   }'
      '  ul:hover {'
      '   background: #787 blur(0);'
      '  }'
      '  a:hover {border-color: #ee5; background-color: #555;  }'
      '</style>'
      ''
      '<h>Please select database type</h>'
      '<ul>'
      '<li><a id="local">Local Demo Database</a></li>'
      '<li><a id="FB">Firebird</a></li>'
      '<li><a id="IB">Interbase</a></li>'
      '<li><a id="Ora">Oracle</a></li>'
      '<li><a id="MSSQL">MS SQL</a></li>'
      '<li><a id="MySQL">MySQL</a></li>'
      '</ul>'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    OnUrlClick = HtPanel1UrlClick
  end
end
