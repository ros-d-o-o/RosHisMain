object frmIzbiraCenikaZaKopiranje: TfrmIzbiraCenikaZaKopiranje
  Left = 280
  Top = 172
  Width = 372
  Height = 308
  Caption = 'Izbira cenika za kopiranje'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 364
    Height = 65
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 12
      Width = 24
      Height = 13
      Caption = 'Vrsta'
    end
    object lblPogodba: TLabel
      Left = 208
      Top = 12
      Width = 43
      Height = 13
      Caption = 'Pogodba'
    end
    object Label3: TLabel
      Left = 16
      Top = 36
      Width = 26
      Height = 13
      Caption = 'Obrat'
    end
    object btnIzbiraPogodbe: TSpeedButton
      Left = 328
      Top = 8
      Width = 21
      Height = 21
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333FF33333333333330003FF3FFFFF3333777003000003333
        300077F777773F333777E00BFBFB033333337773333F7F33333FE0BFBF000333
        330077F3337773F33377E0FBFBFBF033330077F3333FF7FFF377E0BFBF000000
        333377F3337777773F3FE0FBFBFBFBFB039977F33FFFFFFF7377E0BF00000000
        339977FF777777773377000BFB03333333337773FF733333333F333000333333
        3300333777333333337733333333333333003333333333333377333333333333
        333333333333333333FF33333333333330003333333333333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
    end
    object cbObrat: TComboBox
      Left = 48
      Top = 32
      Width = 150
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 1
      OnChange = cbObratChange
    end
    object edPogodba: TMaskEdit
      Left = 264
      Top = 8
      Width = 65
      Height = 21
      EditMask = '!99999;1; '
      MaxLength = 5
      TabOrder = 2
      Text = '     '
      OnExit = edPogodbaExit
    end
    object cbVrstaC: TwwDBLookupCombo
      Left = 48
      Top = 8
      Width = 150
      Height = 21
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'20'#9'NAZIV'#9'F')
      LookupTable = sqlCeniki
      LookupField = 'NAZIV'
      Style = csDropDownList
      TabOrder = 0
      AutoDropDown = True
      ShowButton = True
      SeqSearchOptions = [ssoEnabled, ssoCaseSensitive]
      AllowClearKey = False
      OnChange = cbVrstaCChange
    end
  end
  object lbCeniki: TListBox
    Left = 48
    Top = 72
    Width = 150
    Height = 193
    ExtendedSelect = False
    ItemHeight = 13
    TabOrder = 1
    OnClick = lbCenikiClick
    OnDblClick = lbCenikiDblClick
  end
  object btnKopiranje: TBitBtn
    Left = 224
    Top = 100
    Width = 75
    Height = 25
    Caption = 'Kopiraj'
    TabOrder = 2
    OnClick = btnKopiranjeClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      0400000000000001000000000000000000001000000010000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF003333330B7FFF
      FFB0333333777F3333773333330B7FFFFFB0333333777F3333773333330B7FFF
      FFB0333333777F3333773333330B7FFFFFB03FFFFF777FFFFF77000000000077
      007077777777777777770FFFFFFFF00077B07F33333337FFFF770FFFFFFFF000
      7BB07F3FF3FFF77FF7770F00F000F00090077F77377737777F770FFFFFFFF039
      99337F3FFFF3F7F777FF0F0000F0F09999937F7777373777777F0FFFFFFFF999
      99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
      99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
      93337FFFF7737777733300000033333333337777773333333333}
    NumGlyphs = 2
  end
  object BitBtn2: TBitBtn
    Left = 224
    Top = 148
    Width = 75
    Height = 25
    TabOrder = 3
    Kind = bkCancel
  end
  object btnOK: TBitBtn
    Left = 224
    Top = 196
    Width = 75
    Height = 25
    TabOrder = 4
    OnClick = btnOKClick
    Kind = bkOK
  end
  object sqlCeniki: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select NAZIV,CENIK_ID '
      'from VRSTA_CENIKA'
      'where VRSTA=0'
      'order by NAZIV')
    ValidateWithMask = True
    Left = 12
    Top = 147
    object sqlCenikiNAZIV: TStringField
      DisplayWidth = 20
      FieldName = 'NAZIV'

      Size = 30
    end
    object sqlCenikiCENIK_ID: TFloatField
      FieldName = 'CENIK_ID'

      Visible = False
    end
  end
end
