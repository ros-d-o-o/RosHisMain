object frmPrijavaTipi: TfrmPrijavaTipi
  Left = 306
  Top = 132
  Caption = 'Prijava Tipov'
  ClientHeight = 243
  ClientWidth = 412
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 412
    Height = 41
    Align = alTop
    Caption = 'TIP GOSTA'
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 376
  end
  object Panel2: TPanel
    Left = 0
    Top = 195
    Width = 412
    Height = 29
    Align = alBottom
    TabOrder = 1
    ExplicitWidth = 376
    object BitBtn2: TBitBtn
      Left = 236
      Top = 2
      Width = 75
      Height = 25
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
    object BitBtn1: TBitBtn
      Left = 124
      Top = 2
      Width = 75
      Height = 25
      Caption = 'OK'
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
      ModalResult = 1
      NumGlyphs = 2
      TabOrder = 0
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 224
    Width = 412
    Height = 19
    Panels = <>
    ExplicitWidth = 376
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 41
    Width = 412
    Height = 154
    Align = alClient
    TabOrder = 3
    ExplicitWidth = 376
    object clbTipi: TCheckListBox
      Left = 20
      Top = 20
      Width = 340
      Height = 100
      BorderStyle = bsNone
      Color = clBtnFace
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemHeight = 20
      Items.Strings = (
        'TIP 1'
        'TIP 2'
        'TIP 3'
        'TIP 4'
        'MMMMMMMMMMOOOOOOOOOONNNNNNNNNN')
      ParentCtl3D = False
      ParentFont = False
      Style = lbOwnerDrawFixed
      TabOrder = 0
    end
  end
  object sqlTG_TG: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select TIP_GOST_TIP_GOST.PTIP_GOST_ID, TIP_GOST.NAZIV'
      'from TIP_GOST_TIP_GOST, TIP_GOST'
      'where TIP_GOST_TIP_GOST.PTIP_GOST_ID = TIP_GOST.TIP_GOST_ID'
      '  and TIP_GOST_TIP_GOST.TIP_GOST_ID = :Tip'
      'order by TIP_GOST_TIP_GOST.PTIP_GOST_ID')
    Left = 288
    Top = 4
    ParamData = <
      item
        Name = 'Tip'
        DataType = ftInteger
      end>
    object sqlTG_TGPTIP_GOST_ID: TFloatField
      FieldName = 'PTIP_GOST_ID'
    end
    object sqlTG_TGNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
  end
end
