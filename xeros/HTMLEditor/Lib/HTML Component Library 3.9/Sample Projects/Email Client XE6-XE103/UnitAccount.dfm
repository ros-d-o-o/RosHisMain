object AccountForm: TAccountForm
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'AccountForm'
  ClientHeight = 422
  ClientWidth = 661
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 383
    Width = 661
    Height = 39
    Align = alBottom
    TabOrder = 0
    DesignSize = (
      661
      39)
    object Button1: TButton
      Left = 468
      Top = 8
      Width = 77
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
    end
    object Button2: TButton
      Left = 564
      Top = 8
      Width = 77
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object HtPanel1: THtPanel
    Left = 0
    Top = 0
    Width = 661
    Height = 383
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
    Styles.Strings = (
      
        'body { font-family: Verdana; padding: 10px 10px; font-size: 10pt' +
        '}'
      
        'h3 {border-bottom: solid lightblue 1px; max-width: 500px; font-s' +
        'ize: 12pt; color: #9ab; margin-bottom: 0px; z-index: 100}'
      '.form-element {margin: 5px 3px}'
      '.form-element-title {font-size: 11pt; color: #888}'
      '.required {color: red}'
      'input:after { content: "!"; color: red}'
      '.error {color: red}'
      '.fa {font-size: 300pt; }')
    HighlightTextColor = 0
    ExplicitTop = 2
  end
end
