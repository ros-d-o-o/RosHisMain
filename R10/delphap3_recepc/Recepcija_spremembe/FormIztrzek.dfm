object frmIztrzek: TfrmIztrzek
  Left = 21
  Top = 37
  Width = 777
  Height = 594
  Caption = 'frmIztrzek'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 548
    Width = 769
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 769
    Height = 153
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 312
      Top = 8
      Width = 125
      Height = 13
      Caption = 'IZTR}EK RECEPCIJE'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 29
      Top = 32
      Width = 26
      Height = 13
      Caption = 'Obrat'
    end
    object Label3: TLabel
      Left = 8
      Top = 56
      Width = 52
      Height = 13
      Caption = 'Od datuma'
    end
    object Label4: TLabel
      Left = 8
      Top = 80
      Width = 52
      Height = 13
      Caption = 'Do datuma'
    end
    object Label5: TLabel
      Left = 160
      Top = 56
      Width = 32
      Height = 13
      Caption = 'Od ure'
    end
    object Label6: TLabel
      Left = 160
      Top = 80
      Width = 32
      Height = 13
      Caption = 'Do ure'
    end
    object Label8: TLabel
      Left = 32
      Top = 120
      Width = 31
      Height = 13
      Caption = 'Iztr~ek'
    end
    object EditObrat: TEdit
      Left = 64
      Top = 28
      Width = 121
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditObrat'
    end
    object EditDatumDo: TMaskEdit
      Left = 64
      Top = 76
      Width = 81
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 3
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object EditUraOd: TMaskEdit
      Left = 200
      Top = 52
      Width = 41
      Height = 21
      AutoSelect = False
      EditMask = '00:00;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 2
      Text = '  :  '
      OnExit = EditDatumExit
    end
    object EditDatumOd: TMaskEdit
      Left = 64
      Top = 52
      Width = 81
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 1
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditUraDo: TMaskEdit
      Left = 200
      Top = 76
      Width = 41
      Height = 21
      AutoSelect = False
      EditMask = '00:00;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 4
      Text = '  :  '
      OnExit = EditDatumExit
    end
    object rgIztrzek: TRadioGroup
      Left = 64
      Top = 104
      Width = 257
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'RECEPCIJE'
        'RECEPTORJEV')
      TabOrder = 5
      OnExit = rgIztrzekExit
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 504
    Width = 769
    Height = 44
    Align = alBottom
    TabOrder = 2
    object btnCancel: TBitBtn
      Left = 684
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 6
      Kind = bkCancel
    end
    object btnTiskaj: TBitBtn
      Left = 16
      Top = 8
      Width = 110
      Height = 25
      Caption = '&Tiskaj IZTR}EK'
      TabOrder = 0
      OnClick = btnTiskajClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
    object btnTiskZbirnik: TBitBtn
      Left = 456
      Top = 8
      Width = 110
      Height = 25
      Caption = '&Zbirnik - sintet.'
      TabOrder = 4
      OnClick = btnTiskZbirnikClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
    object btnPlacStor: TBitBtn
      Left = 346
      Top = 8
      Width = 110
      Height = 25
      Caption = '&Plaane storitve'
      TabOrder = 3
      OnClick = btnPlacStorClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
    object btnTiskajR: TBitBtn
      Left = 126
      Top = 8
      Width = 110
      Height = 25
      Caption = '&Tiskaj raune'
      TabOrder = 1
      OnClick = btnTiskajRClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
    object btnTiskajD: TBitBtn
      Left = 236
      Top = 8
      Width = 110
      Height = 25
      Caption = '&Tiskaj dobavnice'
      TabOrder = 2
      OnClick = btnTiskajDClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
    object BitBtn1: TBitBtn
      Left = 566
      Top = 8
      Width = 110
      Height = 25
      Caption = '&Zbirnik - analit.'
      TabOrder = 5
      OnClick = BitBtn1Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 153
    Width = 769
    Height = 351
    Align = alClient
    TabOrder = 1
    object Label7: TLabel
      Left = 432
      Top = 316
      Width = 41
      Height = 13
      Caption = 'SKUPAJ'
    end
    object grdPlacila_rec: TDBGrid
      Left = 16
      Top = 16
      Width = 633
      Height = 289
      DataSource = dmObracun.dsSqlIztrzek_rec
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      Visible = False
      Columns = <
        item
          FieldName = 'NAZIV'
          Title.Caption = 'Naziv receptorja'
        end
        item
          FieldName = 'TIP_PLACILO'
          Title.Caption = 'Vrsta plaila'
          Width = 180
        end
        item
          FieldName = 'ZNESEK'
          Title.Caption = 'Znesek'
          Width = 114
        end>
    end
    object SkupniZnesek: TMaskEdit
      Left = 480
      Top = 312
      Width = 105
      Height = 21
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 2
      Text = '0,00'
    end
    object grdPlacila: TDBGrid
      Left = 248
      Top = 16
      Width = 329
      Height = 289
      DataSource = dmObracun.dsSqlIztrzek
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          FieldName = 'TIP_PLACILO'
          Title.Caption = 'Vrsta plaila'
          Width = 180
        end
        item
          FieldName = 'ZNESEK'
          Title.Caption = 'Znesek'
          Width = 114
        end>
    end
  end
end
