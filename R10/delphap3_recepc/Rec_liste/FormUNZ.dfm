object frmUNZ: TfrmUNZ
  Left = 480
  Top = 225
  Caption = 'Poro'#269'ila za U N Z'
  ClientHeight = 620
  ClientWidth = 1047
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 601
    Width = 1047
    Height = 19
    Panels = <>
  end
  object grdUNZ: TwwDBGrid
    Left = 0
    Top = 131
    Width = 1047
    Height = 427
    Selected.Strings = (
      'Priimek_G'#9'23'#9'Priimek'
      'Ime_G'#9'23'#9'Ime'
      'SOBAGOSTA'#9'9'#9'Soba'
      'DATUMROJSTVA'#9'10'#9'Datum rojstva'
      'KrajRojstva'#9'30'#9'Kraj rojstva'
      'DRZAVAGOSTA'#9'5'#9'Dr'#382'ava'
      'DatumPrihoda'#9'10'#9'Prihod'
      'DAT_ODH'#9'10'#9'Odhod'
      'OBRAT_ID'#9'10'#9'Obrat')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clWindow
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dmListe.dsPrijave
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    RowHeightPercent = 110
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnCalcCellColors = grdUNZCalcCellColors
    OnCalcTitleAttributes = grdUNZCalcTitleAttributes
    OnEnter = grdUNZEnter
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1047
    Height = 131
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 34
      Top = 43
      Width = 32
      Height = 16
      Caption = 'Obrat'
    end
    object Label3: TLabel
      Left = 3
      Top = 72
      Width = 63
      Height = 16
      Caption = 'Od datuma'
    end
    object Label4: TLabel
      Left = 4
      Top = 102
      Width = 62
      Height = 16
      Caption = 'Do datuma'
    end
    object Label5: TLabel
      Left = 215
      Top = 72
      Width = 39
      Height = 16
      Caption = 'Od ure'
    end
    object Label6: TLabel
      Left = 216
      Top = 102
      Width = 38
      Height = 16
      Caption = 'Do ure'
    end
    object EditObrat: TEdit
      Left = 72
      Top = 39
      Width = 249
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditObrat'
    end
    object EditDatumDo: TMaskEdit
      Left = 72
      Top = 99
      Width = 121
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 3
      Text = '  /  /    '
      OnExit = EditDatumExit
    end
    object EditUraOd: TMaskEdit
      Left = 260
      Top = 69
      Width = 61
      Height = 24
      AutoSelect = False
      EditMask = '00:00;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 2
      Text = '  :  '
      OnExit = EditDatumExit
    end
    object EditDatumOd: TMaskEdit
      Left = 72
      Top = 69
      Width = 121
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 1
      Text = '  /  /    '
      OnExit = EditDatumExit
    end
    object EditUraDo: TMaskEdit
      Left = 260
      Top = 99
      Width = 61
      Height = 24
      AutoSelect = False
      EditMask = '00:00;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 4
      Text = '  :  '
      OnExit = EditDatumExit
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 1045
      Height = 32
      Align = alTop
      Caption = 'Poro'#269'ilo za U N Z'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 5
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 558
    Width = 1047
    Height = 43
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object btnPodatGosta: TSpeedButton
      Left = 633
      Top = 6
      Width = 104
      Height = 25
      Caption = 'Podatki gosta'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33033333333333333F7F3333333333333000333333333333F777333333333333
        000333333333333F777333333333333000333333333333F77733333333333300
        033333333FFF3F777333333700073B703333333F7773F77733333307777700B3
        33333377333777733333307F8F8F7033333337F333F337F3333377F8F9F8F773
        3333373337F3373F3333078F898F870333337F33F7FFF37F333307F99999F703
        33337F377777337F3333078F898F8703333373F337F33373333377F8F9F8F773
        333337F3373337F33333307F8F8F70333333373FF333F7333333330777770333
        333333773FF77333333333370007333333333333777333333333}
      NumGlyphs = 2
      OnClick = btnPodatGostaClick
    end
    object lbNapaka: TLabel
      Left = 547
      Top = 14
      Width = 80
      Height = 16
      Caption = 'NAPAKA >>'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
    end
    object btnCancel: TBitBtn
      Left = 440
      Top = 6
      Width = 75
      Height = 25
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnTiskaj: TBitBtn
      Left = 294
      Top = 6
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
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
      TabOrder = 1
      OnClick = btnTiskajClick
    end
    object btnIzvoz: TBitBtn
      Left = 213
      Top = 6
      Width = 75
      Height = 25
      Caption = '&Izvoz'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333FFFFFFFFFFFFF33000077777770033377777777777773F000007888888
        00037F3337F3FF37F37F00000780088800037F3337F77F37F37F000007800888
        00037F3337F77FF7F37F00000788888800037F3337777777337F000000000000
        00037F3FFFFFFFFFFF7F00000000000000037F77777777777F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF07037F7F33333333777F000FFFFFFFFF
        0003737FFFFFFFFF7F7330099999999900333777777777777733}
      NumGlyphs = 2
      TabOrder = 2
      OnClick = btnIzvozClick
    end
    object BitBtn1: TBitBtn
      Left = 132
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Excel'
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        77777777777777700000000000000006666008888888806EEF0770E6666606EE
        F077770E66606EEF06077770E606EEF000077777006EEF077777777706EEF007
        777777706EEF068077777706EEF0E6680777706EEF070E6680770FFFF07770EE
        EE07000007777700000777777777777777777777777777777777}
      TabOrder = 3
      OnClick = BitBtn1Click
    end
  end
  object tblStrMesta: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select NAS_ULICA, POD_NAZIV, NAS_KRAJ'
      'from STR_MESTO'
      'where STR_MESTO_ID=:ID')
    Left = 502
    Top = 36
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
      end>
    object tblStrMestaNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblStrMestaPOD_NAZIV: TStringField
      FieldName = 'POD_NAZIV'
      Size = 30
    end
    object tblStrMestaNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
  end
end
