object MainForm: TMainForm
  Left = 152
  Top = 180
  Caption = 'Html2Pdf'
  ClientHeight = 593
  ClientWidth = 887
  Color = clWindow
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  DesignSize = (
    887
    593)
  TextHeight = 13
  object lbHTML: TLabel
    Left = 89
    Top = 12
    Width = 709
    Height = 15
    Alignment = taCenter
    Anchors = [akLeft, akTop, akRight]
    AutoSize = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object lbPDF: TLabel
    Left = 170
    Top = 565
    Width = 493
    Height = 15
    Alignment = taCenter
    Anchors = [akLeft, akRight, akBottom]
    AutoSize = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object lbMargins: TLabel
    Left = 503
    Top = 539
    Width = 161
    Height = 13
    Alignment = taRightJustify
    Anchors = [akRight, akBottom]
    Caption = 'Margins Left, Top, Right, Bottom:'
  end
  object btnOpen: TButton
    Left = 8
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Open'
    TabOrder = 0
    OnClick = btnOpenClick
  end
  object Viewer: THtmlViewer
    Left = 8
    Top = 39
    Width = 871
    Height = 491
    Cursor = crDefault
    Margins.Left = 10
    Margins.Top = 10
    Margins.Right = 10
    Margins.Bottom = 10
    BorderStyle = htSingle
    DefBackground = clWindow
    DefFontName = 'Times New Roman'
    DefPreFontName = 'Courier New'
    HistoryMaxCount = 0
    NoSelect = True
    PrintMarginBottom = 2.000000000000000000
    PrintMarginLeft = 2.000000000000000000
    PrintMarginRight = 2.000000000000000000
    PrintMarginTop = 2.000000000000000000
    PrintScale = 1.000000000000000000
    Text = ''
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 1
    Touch.InteractiveGestures = [igPan]
    Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
    ExplicitWidth = 867
    ExplicitHeight = 490
  end
  object btnSave: TButton
    Left = 89
    Top = 561
    Width = 75
    Height = 25
    Anchors = [akLeft, akBottom]
    Caption = 'Save'
    TabOrder = 2
    OnClick = btnSaveClick
    ExplicitTop = 560
  end
  object btnSaveAs: TButton
    Left = 8
    Top = 561
    Width = 75
    Height = 25
    Anchors = [akLeft, akBottom]
    Caption = 'Save As'
    TabOrder = 3
    OnClick = btnSaveAsClick
    ExplicitTop = 560
  end
  object cxOpenAfterSave: TCheckBox
    Left = 8
    Top = 538
    Width = 156
    Height = 17
    Anchors = [akLeft, akBottom]
    Caption = 'Open after save'
    TabOrder = 4
    ExplicitTop = 537
  end
  object edMarginLeft: TEdit
    Left = 669
    Top = 536
    Width = 48
    Height = 21
    Anchors = [akRight, akBottom]
    TabOrder = 5
    ExplicitLeft = 665
    ExplicitTop = 535
  end
  object edMarginTop: TEdit
    Left = 723
    Top = 536
    Width = 48
    Height = 21
    Anchors = [akRight, akBottom]
    TabOrder = 6
    ExplicitLeft = 719
    ExplicitTop = 535
  end
  object edMarginRight: TEdit
    Left = 777
    Top = 536
    Width = 48
    Height = 21
    Anchors = [akRight, akBottom]
    TabOrder = 7
    ExplicitLeft = 773
    ExplicitTop = 535
  end
  object edMarginBottom: TEdit
    Left = 831
    Top = 536
    Width = 48
    Height = 21
    Anchors = [akRight, akBottom]
    TabOrder = 8
    ExplicitLeft = 827
    ExplicitTop = 535
  end
  object cxScaleToFit: TCheckBox
    Left = 384
    Top = 538
    Width = 97
    Height = 17
    Anchors = [akRight, akBottom]
    Caption = 'Scale to fit'
    TabOrder = 9
    ExplicitLeft = 380
    ExplicitTop = 537
  end
  object cbOrientation: TComboBox
    Left = 264
    Top = 536
    Width = 85
    Height = 21
    Style = csDropDownList
    Anchors = [akRight, akBottom]
    ItemIndex = 0
    TabOrder = 10
    Text = 'Portrait'
    Items.Strings = (
      'Portrait'
      'Landscape')
    ExplicitLeft = 260
    ExplicitTop = 535
  end
  object cbPaperSize: TComboBox
    Left = 195
    Top = 536
    Width = 63
    Height = 21
    Style = csDropDownList
    Anchors = [akRight, akBottom]
    ItemIndex = 0
    TabOrder = 11
    Text = 'A4'
    Items.Strings = (
      'A4'
      'A5'
      'A3'
      'Letter'
      'Legal')
    ExplicitLeft = 191
    ExplicitTop = 535
  end
  object btnSynopse: TButton
    Left = 760
    Top = 561
    Width = 121
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'http://synopse.info'
    TabOrder = 12
    OnClick = btnSynopseClick
    ExplicitLeft = 756
    ExplicitTop = 560
  end
  object cxPrintPage: TCheckBox
    Left = 673
    Top = 565
    Width = 83
    Height = 17
    Anchors = [akRight, akBottom]
    Caption = 'with Page #'
    TabOrder = 13
    ExplicitLeft = 669
    ExplicitTop = 564
  end
  object OpenDialog: TOpenDialog
    Filter = 'HTML Files|*.htm?'
    Left = 24
    Top = 48
  end
  object SaveDialog: TSaveDialog
    DefaultExt = '.pdf'
    Filter = 'PDF Files|*.pdf'
    Left = 90
    Top = 48
  end
end
