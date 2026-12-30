object AccountForm: TAccountForm
  Left = 0
  Top = 0
  Caption = 'AccountForm'
  ClientHeight = 412
  ClientWidth = 685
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
  object Panel1: TPanel
    Left = 0
    Top = 376
    Width = 685
    Height = 36
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitWidth = 852
    DesignSize = (
      685
      36)
    object Button1: TButton
      Left = 495
      Top = 6
      Width = 77
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      ExplicitLeft = 496
    end
    object Button2: TButton
      Left = 589
      Top = 6
      Width = 77
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
      ExplicitLeft = 590
    end
  end
  object HtPanel1: THtPanel
    Left = 0
    Top = 0
    Width = 685
    Height = 376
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
    HighlightTextColor = 0
    ExplicitLeft = 232
    ExplicitTop = 136
    ExplicitWidth = 17
    ExplicitHeight = 1
  end
end
