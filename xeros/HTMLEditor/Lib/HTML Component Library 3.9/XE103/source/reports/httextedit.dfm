object HtTextEditForm: THtTextEditForm
  Left = 0
  Top = 0
  Caption = 'Text Editor'
  ClientHeight = 239
  ClientWidth = 788
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object Memo1: TMemo
    Left = 0
    Top = 25
    Width = 788
    Height = 175
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Lines.Strings = (
      'Memo1')
    ParentFont = False
    TabOrder = 0
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 788
    Height = 25
    ButtonHeight = 19
    ButtonWidth = 25
    Caption = 'ToolBar1'
    List = True
    ParentShowHint = False
    ShowCaptions = True
    ShowHint = True
    TabOrder = 1
    object BoldBtn: TToolButton
      Left = 0
      Top = 0
      Hint = 'Bold'
      AllowAllUp = True
      Caption = ' B '
      ImageIndex = 0
      Style = tbsCheck
      OnClick = BoldBtnClick
    end
    object ItalicBtn: TToolButton
      Left = 25
      Top = 0
      Hint = 'Italic'
      AllowAllUp = True
      Caption = ' I '
      ImageIndex = 1
      Style = tbsCheck
      OnClick = BoldBtnClick
    end
    object UnderlineBtn: TToolButton
      Left = 50
      Top = 0
      Hint = 'Underline'
      AllowAllUp = True
      Caption = ' U '
      ImageIndex = 2
      Style = tbsCheck
      OnClick = BoldBtnClick
    end
    object FontSizeCombo: TComboBox
      Left = 75
      Top = 0
      Width = 58
      Height = 21
      TabOrder = 0
      OnChange = BoldBtnClick
      Items.Strings = (
        '4'
        '5'
        '6'
        '7'
        '8'
        '9'
        '10'
        '11'
        '12'
        '13'
        '14'
        '15'
        '16'
        '17'
        '18'
        '19'
        '20'
        '21'
        '22'
        '23'
        '24'
        '25'
        '26'
        '27'
        '28')
    end
    object FontNameCombo: TComboBox
      Left = 133
      Top = 0
      Width = 145
      Height = 19
      DropDownCount = 25
      TabOrder = 1
      Text = 'FontNameCombo'
      OnChange = BoldBtnClick
    end
    object ColorBtn: TSpeedButton
      Left = 278
      Top = 0
      Width = 23
      Height = 19
      Glyph.Data = {
        42020000424D4202000000000000420000002800000010000000100000000100
        10000300000000020000120B0000120B00000000000000000000007C0000E003
        00001F000000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
        FF7FFF7FFF7FFF7FFF7FFF7FFF7F7A7B2F7226698064806426692F727A7BFF7F
        FF7FFF7FFF7FFF7FFF7FFF7FB376E468E3702579467D467D2579E370E468B376
        FF7FFF7FFF7FFF7FFF7FB376C26C2579677D677D667D667D677D677D2579C26C
        B376FF7FFF7FFF7F7A7B056D4679677D667946794679467946796679677D4679
        056D7A7BFF7FFF7F507625716779467946794679467946794679467946796779
        25715076FF7FFF7F887188794679257525752575257525752575257525754679
        88798871FF7FFF7F047187792575047504750475047504750475047504752575
        87790471FF7FFF7F2471887967798879C979EB7D0C7E0C7EEB7DC97988796779
        88792471FF7FFF7FCA75EB7D2D7E2D7E2D7E2D7E2D7E2D7E2D7E2D7E2D7E2D7E
        EB7DCA75FF7FFF7F927ACA794E7E4E7E4E7E4E7E4E7E4E7E4E7E4E7E4E7E4E7E
        CA79927AFF7FFF7F9B7FAA792D7E6F7E6F7E6F7E6F7E6F7E6F7E6F7E6F7E2D7E
        AA799B7FFF7FFF7FFF7FF67EA9794E7E907E907E907E907E907E907E4E7EA979
        F67EFF7FFF7FFF7FFF7FFF7FF67ECB7D0C7E6E7EB17EB17E6E7E0C7ECB7DF67E
        FF7FFF7FFF7FFF7FFF7FFF7FFF7F9B7FD37E0D7E887D887D0D7ED37E9B7FFF7F
        FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
        FF7FFF7FFF7F}
      OnClick = ColorBtnClick
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 200
    Width = 788
    Height = 39
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    object Panel2: TPanel
      Left = 504
      Top = 0
      Width = 284
      Height = 39
      Align = alRight
      BevelOuter = bvNone
      TabOrder = 0
      object Button1: TButton
        Left = 111
        Top = 8
        Width = 75
        Height = 25
        Caption = 'OK'
        ModalResult = 1
        TabOrder = 0
      end
      object Button2: TButton
        Left = 192
        Top = 8
        Width = 75
        Height = 25
        Caption = 'Cancel'
        ModalResult = 2
        TabOrder = 1
      end
    end
  end
  object ColorDialog1: TColorDialog
    Left = 272
    Top = 32
  end
end
