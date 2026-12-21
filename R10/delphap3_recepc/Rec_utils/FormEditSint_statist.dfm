object frmEditSint_statist: TfrmEditSint_statist
  Left = 200
  Top = 106
  Width = 544
  Height = 271
  Caption = 'frmEditSint_statist'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 225
    Width = 536
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 184
    Width = 536
    Height = 41
    Align = alBottom
    TabOrder = 2
    object BitBtn1: TBitBtn
      Left = 224
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 320
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 536
    Height = 30
    Align = alTop
    Caption = 'Dodajanje / spreminjanje podatkov statistike'
    TabOrder = 0
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 30
    Width = 536
    Height = 154
    Align = alClient
    TabOrder = 1
    object Label4: TLabel
      Left = 124
      Top = 22
      Width = 77
      Height = 16
      Caption = '`tevilo prijav'
    end
    object Label2: TLabel
      Left = 24
      Top = 60
      Width = 87
      Height = 16
      Caption = 'Stara vrednost'
    end
    object Label5: TLabel
      Left = 284
      Top = 22
      Width = 87
      Height = 16
      Caption = '`tevilo noitev'
    end
    object Label6: TLabel
      Left = 24
      Top = 96
      Width = 88
      Height = 16
      Caption = 'Nova vrednost'
    end
    object dbeB_Znesek: TDBEdit
      Left = 124
      Top = 92
      Width = 122
      Height = 24
      CharCase = ecUpperCase
      DataField = 'STEV_PRIJAV'
      DataSource = dmRec_utils.dsSint_statist
      TabOrder = 0
    end
    object dbeN_Znesek: TDBEdit
      Left = 284
      Top = 92
      Width = 122
      Height = 24
      CharCase = ecUpperCase
      DataField = 'STEV_NOCITEV'
      DataSource = dmRec_utils.dsSint_statist
      TabOrder = 1
    end
    object EdtSaldo_B: TMaskEdit
      Left = 124
      Top = 55
      Width = 122
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 2
      Text = '0'
    end
    object EdtSaldo_N: TMaskEdit
      Left = 284
      Top = 55
      Width = 122
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 3
      Text = '0'
    end
  end
end
