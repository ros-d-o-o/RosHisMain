inherited frmSQL: TfrmSQL
  Left = 146
  Top = 213
  Caption = 'frmSQL'
  ClientHeight = 214
  ClientWidth = 692
  OnDestroy = FormDestroy
  OnKeyPress = FormKeyPress
  ExplicitWidth = 700
  ExplicitHeight = 241
  PixelsPerInch = 96
  TextHeight = 16
  inherited StatusBar: TStatusBar
    Top = 195
    Width = 692
    ExplicitTop = 195
    ExplicitWidth = 692
  end
  inherited pnlEdit: TPanel
    Width = 692
    Height = 28
    ExplicitWidth = 692
    ExplicitHeight = 28
    object lblPrikaz: TLabel
      Left = 40
      Top = 6
      Width = 51
      Height = 16
      Caption = 'lblPrikaz'
    end
    object btnSpremembaPrikaza: TSpeedButton
      Left = 8
      Top = 2
      Width = 24
      Height = 24
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        5000555555555555577755555555555550B0555555555555F7F7555555555550
        00B05555555555577757555555555550B3B05555555555F7F557555555555000
        3B0555555555577755755555555500B3B0555555555577555755555555550B3B
        055555FFFF5F7F5575555700050003B05555577775777557555570BBB00B3B05
        555577555775557555550BBBBBB3B05555557F555555575555550BBBBBBB0555
        55557F55FF557F5555550BB003BB075555557F577F5575F5555577B003BBB055
        555575F7755557F5555550BB33BBB0555555575F555557F555555507BBBB0755
        55555575FFFF7755555555570000755555555557777775555555}
      NumGlyphs = 2
      OnClick = btnSpremembaPrikazaClick
    end
    object edSearch: TMaskEdit
      Left = 120
      Top = 2
      Width = 145
      Height = 24
      TabOrder = 0
      Text = 'edSearch'
      OnKeyPress = grdKeyPress
    end
  end
  inherited grd: TDBGrid
    Top = 28
    Width = 692
    Height = 140
    DataSource = DataSource
    TitleFont.Height = -13
    OnDrawColumnCell = grdDrawColumnCell
    OnKeyPress = grdKeyPress
  end
  inherited pnlIzbira: TPanel
    Top = 168
    Width = 692
    Height = 27
    ExplicitTop = 168
    ExplicitWidth = 692
    ExplicitHeight = 27
    inherited btnOk: TBitBtn
      Left = 268
      Top = 1
      ExplicitLeft = 268
      ExplicitTop = 1
    end
    inherited btnCancel: TBitBtn
      Left = 356
      Top = 1
      ExplicitLeft = 356
      ExplicitTop = 1
    end
  end
  object SQL: TFDQuery
    AfterOpen = SQLAfterOpen
    Left = 378
    Top = 14
  end
  object DataSource: TDataSource
    DataSet = SQL
    Left = 424
    Top = 12
  end
end
