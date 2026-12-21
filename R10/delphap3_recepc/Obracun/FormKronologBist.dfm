object frmKronologija: TfrmKronologija
  Left = 43
  Top = 161
  Width = 1024
  Height = 516
  Caption = 'frmKronologija'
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
    Top = 469
    Width = 1016
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 426
    Width = 1016
    Height = 43
    Align = alBottom
    TabOrder = 2
    object btnCancel: TBitBtn
      Left = 440
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkCancel
    end
    object btnTiskaj: TBitBtn
      Left = 312
      Top = 8
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      TabOrder = 1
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
  end
  object grdKronolog: TDBGrid
    Left = 0
    Top = 153
    Width = 1016
    Height = 273
    Align = alClient
    DataSource = dsKronolog
    Font.Charset = EASTEUROPE_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Lucida Console'
    Font.Style = [fsBold]
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        FieldName = 'OBRAT_ID'
        Title.Caption = 'Strm'
      end
      item
        FieldName = 'DATUM_URA'
        Title.Caption = 'Datum in ura'
        Width = 110
      end
      item
        FieldName = 'NAZIV'
        Title.Caption = 'Receptor'
        Width = 119
      end
      item
        FieldName = 'OPIS_OPERACIJE'
        Title.Caption = 'Opis operacije'
        Width = 767
      end>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1016
    Height = 153
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 320
      Top = 8
      Width = 88
      Height = 13
      Caption = 'KRONOLOGIJA'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 16
      Top = 32
      Width = 21
      Height = 13
      Caption = 'Strm'
    end
    object Label3: TLabel
      Left = 16
      Top = 64
      Width = 52
      Height = 13
      Caption = 'Od datuma'
    end
    object Label5: TLabel
      Left = 176
      Top = 64
      Width = 32
      Height = 13
      Caption = 'Od ure'
    end
    object Label4: TLabel
      Left = 16
      Top = 88
      Width = 52
      Height = 13
      Caption = 'Do datuma'
    end
    object Label6: TLabel
      Left = 176
      Top = 88
      Width = 32
      Height = 13
      Caption = 'Do ure'
    end
    object Label7: TLabel
      Left = 16
      Top = 112
      Width = 56
      Height = 13
      Caption = 'Iskanje niza'
    end
    object Label8: TLabel
      Left = 192
      Top = 112
      Width = 15
      Height = 13
      Caption = 'Niz'
      Visible = False
    end
    object Label9: TLabel
      Left = 8
      Top = 131
      Width = 66
      Height = 13
      Caption = 'Iskanje osebe'
    end
    object Label10: TLabel
      Left = 184
      Top = 128
      Width = 31
      Height = 13
      Caption = 'Oseba'
      Visible = False
    end
    object Label11: TLabel
      Left = 559
      Top = 14
      Width = 70
      Height = 13
      Caption = 'Velikost fontov'
    end
    object SpeedButton1: TSpeedButton
      Left = 264
      Top = 28
      Width = 25
      Height = 21
      Caption = '<>'
      OnClick = SpeedButton1Click
    end
    object EditObrat: TEdit
      Left = 80
      Top = 28
      Width = 177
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
    object EditDatumOd: TMaskEdit
      Left = 80
      Top = 60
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
      OnExit = EditDatumExit
    end
    object EditUraOd: TMaskEdit
      Left = 216
      Top = 60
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
    object EditDatumDo: TMaskEdit
      Left = 80
      Top = 84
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
      OnExit = EditDatumExit
    end
    object EditUraDo: TMaskEdit
      Left = 216
      Top = 84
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
    object cbIskanjeNiza: TCheckBox
      Left = 80
      Top = 110
      Width = 17
      Height = 17
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnExit = cbIskanjeNizaExit
    end
    object edtIskaniNiz: TEdit
      Left = 216
      Top = 108
      Width = 241
      Height = 21
      CharCase = ecUpperCase
      TabOrder = 6
      Visible = False
      OnExit = PostaviPregled
    end
    object CBIskanjeOsebe: TCheckBox
      Left = 80
      Top = 129
      Width = 17
      Height = 17
      Caption = 'CBIskanjeOsebe'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
      OnExit = CBIskanjeOsebeExit
    end
    object EdtIskanaOseba: TEdit
      Left = 216
      Top = 128
      Width = 241
      Height = 21
      CharCase = ecUpperCase
      TabOrder = 10
      Visible = False
      OnExit = PostaviPregled
    end
    object UpDown1: TUpDown
      Left = 640
      Top = 8
      Width = 16
      Height = 24
      Min = 8
      Max = 16
      Position = 10
      TabOrder = 11
      Wrap = False
      OnClick = UpDown1Click
      OnExit = UpDown1Exit
      OnMouseUp = UpDown1MouseUp
    end
    object edtIskaniNiz2: TEdit
      Left = 560
      Top = 108
      Width = 241
      Height = 21
      CharCase = ecUpperCase
      TabOrder = 8
      Visible = False
      OnExit = PostaviPregled
    end
    object Label12: TComboBox
      Left = 456
      Top = 108
      Width = 105
      Height = 21
      ItemHeight = 13
      Items.Strings = (
        'AND'
        'OR'
        'AND NOT')
      TabOrder = 7
      Text = 'AND'
      OnExit = PostaviPregled
    end
    object CBStrm: TCheckBox
      Left = 80
      Top = 6
      Width = 105
      Height = 17
      Caption = 'Vsa Strm'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 12
      OnExit = cbIskanjeNizaExit
      OnMouseUp = CBStrmMouseUp
    end
  end
  object dsKronolog: TDataSource
    DataSet = sqlKronolog
    Left = 392
    Top = 40
  end
  object sqlKronolog: TFDQuery
    ConnectionName = 'dbKronolog'
    SQL.Strings = (
      
        'select KRONOLOGIJA.OBRAT_ID, KRONOLOGIJA.DATUM_URA, KRONOLOGIJA.' +
        'OPIS_OPERACIJE,KRONOLOGIJA.OSEBA_ID, OSEBJE.NAZIV '
      'from KRONOLOGIJA,OSEBJE ')
    Left = 440
    Top = 40
  end
end
