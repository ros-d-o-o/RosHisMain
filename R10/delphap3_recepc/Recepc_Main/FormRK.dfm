inherited frmRK: TfrmRK
  Caption = 'Room keeping'
  ClientHeight = 582
  ClientWidth = 749
  Font.Height = -13
  Font.Name = 'Tahoma'
  ExplicitWidth = 765
  ExplicitHeight = 621
  PixelsPerInch = 96
  TextHeight = 16
  inherited StatusBar: TStatusBar
    Top = 563
    Width = 749
  end
  inherited pnlButtons: TPanel
    Top = 528
    Width = 749
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 749
    Height = 185
    Align = alTop
    Caption = ' Napake '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    ExplicitWidth = 688
    object cxGrid1: TcxGrid
      AlignWithMargins = True
      Left = 22
      Top = 28
      Width = 695
      Height = 145
      Margins.Left = 20
      Margins.Top = 10
      Margins.Right = 30
      Margins.Bottom = 10
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      ExplicitLeft = 104
      ExplicitTop = 24
      ExplicitWidth = 250
      ExplicitHeight = 200
      object cxGrid1DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 185
    Width = 749
    Height = 96
    Align = alTop
    Caption = ' Ne moti '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    ExplicitWidth = 688
    object CheckBox2: TCheckBox
      Left = 24
      Top = 32
      Width = 97
      Height = 17
      Caption = 'CheckBox1'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
  end
  object GroupBox3: TGroupBox
    Left = 0
    Top = 281
    Width = 749
    Height = 247
    Align = alClient
    Caption = ' Sporo'#269'ilo '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
    ExplicitLeft = -8
    ExplicitTop = 287
    ExplicitWidth = 819
    ExplicitHeight = 248
    object Memo1: TMemo
      AlignWithMargins = True
      Left = 22
      Top = 59
      Width = 695
      Height = 176
      Margins.Left = 20
      Margins.Top = 10
      Margins.Right = 30
      Margins.Bottom = 10
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      Lines.Strings = (
        'Memo1')
      ParentFont = False
      TabOrder = 0
      ExplicitLeft = 184
      ExplicitTop = 112
      ExplicitWidth = 185
      ExplicitHeight = 89
    end
    object Panel1: TPanel
      Left = 2
      Top = 18
      Width = 745
      Height = 31
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      object CheckBox1: TCheckBox
        Left = 22
        Top = 8
        Width = 97
        Height = 17
        Caption = 'CheckBox1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
    end
  end
end
