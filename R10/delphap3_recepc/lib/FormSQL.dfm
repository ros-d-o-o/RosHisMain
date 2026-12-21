inherited frmSQL: TfrmSQL
  Left = 146
  Top = 213
  Caption = 'Iskanje'
  ClientHeight = 214
  ClientWidth = 826
  OnDestroy = FormDestroy
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  ExplicitWidth = 838
  ExplicitHeight = 252
  TextHeight = 16
  inherited StatusBar: TStatusBar
    Top = 195
    Width = 826
    ExplicitTop = 194
    ExplicitWidth = 822
  end
  inherited pnlEdit: TPanel
    Width = 826
    Height = 32
    ExplicitWidth = 822
    ExplicitHeight = 32
    object gp1: TGridPanel
      Left = 1
      Top = 1
      Width = 824
      Height = 30
      Align = alClient
      BevelOuter = bvNone
      ColumnCollection = <
        item
          SizeStyle = ssAbsolute
          Value = 37.000000000000000000
        end
        item
          SizeStyle = ssAbsolute
          Value = 120.000000000000000000
        end
        item
          SizeStyle = ssAbsolute
          Value = 240.000000000000000000
        end
        item
          SizeStyle = ssAbsolute
          Value = 120.000000000000000000
        end
        item
          SizeStyle = ssAbsolute
          Value = 100.000000000000000000
        end>
      ControlCollection = <
        item
          Column = 0
          Control = btnSpremembaPrikaza
          Row = 0
        end
        item
          Column = 1
          Control = lblPrikaz
          Row = 0
        end
        item
          Column = 2
          Control = edSearch
          Row = 0
        end
        item
          Column = 4
          Control = dtOd
          Row = 0
        end
        item
          Column = 3
          Control = Label1
          Row = 0
        end>
      RowCollection = <
        item
          Value = 100.000000000000000000
        end>
      TabOrder = 0
      ExplicitWidth = 820
      object btnSpremembaPrikaza: TButton
        Left = 0
        Top = 0
        Width = 35
        Height = 30
        Align = alLeft
        ImageAlignment = iaCenter
        ImageIndex = 360
        ImageMargins.Left = 2
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 2
        OnClick = btnSpremembaPrikazaClick
      end
      object lblPrikaz: TLabel
        AlignWithMargins = True
        Left = 40
        Top = 3
        Width = 114
        Height = 24
        Align = alClient
        Caption = 'lblPrikaz'
        Layout = tlCenter
        ExplicitWidth = 51
        ExplicitHeight = 16
      end
      object edSearch: TMaskEdit
        AlignWithMargins = True
        Left = 160
        Top = 3
        Width = 200
        Height = 24
        Align = alLeft
        TabOrder = 0
        Text = 'edSearch'
        OnKeyPress = grdKeyPress
      end
      object dtOd: TDateTimePicker
        AlignWithMargins = True
        Left = 520
        Top = 3
        Width = 110
        Height = 24
        Align = alLeft
        Date = 43150.000000000000000000
        Time = 0.757938553237181600
        TabOrder = 1
      end
      object Label1: TLabel
        AlignWithMargins = True
        Left = 400
        Top = 3
        Width = 114
        Height = 24
        Align = alClient
        Alignment = taRightJustify
        Anchors = []
        Caption = 'Prikaz od  '
        Layout = tlCenter
        ExplicitLeft = 452
        ExplicitWidth = 62
        ExplicitHeight = 16
      end
    end
  end
  inherited grd: TDBGrid
    Top = 32
    Width = 826
    Height = 128
    Ctl3D = False
    DataSource = DataSource
    DrawingStyle = gdsClassic
    ParentCtl3D = False
    TitleFont.Height = -13
    OnDrawColumnCell = grdDrawColumnCell
    OnKeyPress = grdKeyPress
  end
  inherited pnlIzbira: TPanel
    Top = 160
    Width = 826
    Height = 35
    BevelOuter = bvNone
    ExplicitTop = 159
    ExplicitWidth = 822
    ExplicitHeight = 35
    DesignSize = (
      826
      35)
    inherited btnOk: TButton
      Left = 268
      ModalResult = 1
      ExplicitLeft = 268
    end
    inherited btnCancel: TButton
      Left = 349
      Top = 6
      ModalResult = 2
      ExplicitLeft = 349
      ExplicitTop = 6
    end
    object btnTiskaj: TButton
      Left = 731
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Tiskaj'
      ImageIndex = 271
      ImageMargins.Left = 2
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      OnClick = btnTiskajClick
      ExplicitLeft = 727
    end
  end
  object SQL: TFDQuery
    BeforeOpen = SQLBeforeOpen
    AfterOpen = SQLAfterOpen
    Left = 410
    Top = 38
  end
  object DataSource: TDataSource
    DataSet = SQL
    Left = 480
    Top = 36
  end
end
