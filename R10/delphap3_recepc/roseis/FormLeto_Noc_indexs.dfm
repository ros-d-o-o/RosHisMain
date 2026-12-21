object frmStat_gosti: TfrmStat_gosti
  Left = 7
  Top = 39
  Width = 770
  Height = 515
  Caption = 'STATISTIKA GOSTOV'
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
    Width = 762
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 426
    Width = 762
    Height = 43
    Align = alBottom
    TabOrder = 3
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
  object grdGosti: TDBGrid
    Left = 0
    Top = 185
    Width = 762
    Height = 211
    Align = alClient
    DataSource = dsGosti
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnEnter = grdGostiEnter
    OnKeyPress = grdGostiKeyPress
    OnTitleClick = grdGostiTitleClick
    Columns = <
      item
        FieldName = 'NAZIV'
        Title.Caption = 'Ime gosta'
        Width = 209
      end
      item
        FieldName = 'NAS_ULICA'
        Title.Caption = 'Naslov'
        Width = 176
      end
      item
        FieldName = 'NAS_POSTA'
        Title.Caption = 'Poata'
        Width = 46
      end
      item
        FieldName = 'NAS_KRAJ'
        Title.Caption = 'Naziv poate'
        Width = 131
      end
      item
        FieldName = 'OZNAKA'
        Title.Caption = 'Dr~ava'
      end
      item
        FieldName = 'SPOL'
        Title.Caption = 'Spol'
        Width = 31
      end
      item
        FieldName = 'DAT_ROJSTVA'
        Title.Caption = 'Datum rojstva'
        Width = 75
      end
      item
        FieldName = 'NAZIV_1'
        Title.Caption = 'Status gosta'
        Width = 89
      end
      item
        FieldName = 'SPOROCILA'
        Title.Caption = 'Sporoila'
      end
      item
        Alignment = taLeftJustify
        FieldName = 'BIVANJA'
        Title.Caption = '`tevilo bivanj'
        Width = 68
      end
      item
        FieldName = 'DATUM_PRI'
      end
      item
        FieldName = 'DATUM_ODH'
      end>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 762
    Height = 185
    Align = alTop
    TabOrder = 0
    object Label3: TLabel
      Left = 25
      Top = 20
      Width = 53
      Height = 13
      Caption = 'Vrsta gosta'
    end
    object Label4: TLabel
      Left = 25
      Top = 101
      Width = 92
      Height = 13
      Caption = 'Izbira rojstnega dne'
    end
    object Label2: TLabel
      Left = 25
      Top = 47
      Width = 91
      Height = 13
      Caption = 'Izbira statusa gosta'
    end
    object Label5: TLabel
      Left = 25
      Top = 74
      Width = 83
      Height = 13
      Caption = 'Poailjanje sporoil'
    end
    object Label6: TLabel
      Left = 463
      Top = 101
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label8: TLabel
      Left = 25
      Top = 128
      Width = 70
      Height = 13
      Caption = 'Zadnje bivanje'
    end
    object Label9: TLabel
      Left = 25
      Top = 152
      Width = 93
      Height = 13
      Caption = 'Prikaz atevila bivanj'
    end
    object Label1: TLabel
      Left = 317
      Top = 47
      Width = 59
      Height = 13
      Caption = 'Status gosta'
      Visible = False
    end
    object Label10: TLabel
      Left = 317
      Top = 101
      Width = 76
      Height = 13
      Caption = 'Rojstni dan med'
      Visible = False
    end
    object Label11: TLabel
      Left = 317
      Top = 128
      Width = 94
      Height = 13
      Caption = 'Zadnje bivanje pred'
    end
    object Label12: TLabel
      Left = 317
      Top = 152
      Width = 86
      Height = 13
      Caption = '`tevilo bivanj med'
      Visible = False
    end
    object Label13: TLabel
      Left = 463
      Top = 152
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label15: TLabel
      Left = 686
      Top = 155
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label18: TLabel
      Left = 687
      Top = 128
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object rgBivanja: TRadioGroup
      Left = 132
      Top = 139
      Width = 173
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'NE'
        'DA')
      TabOrder = 15
      OnExit = rgBivanjaExit
    end
    object rgZadnjeBivanje: TRadioGroup
      Left = 132
      Top = 112
      Width = 173
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'OMEJITEV')
      TabOrder = 7
      OnExit = rgZadnjeBivanjeExit
    end
    object rgRojstniDan: TRadioGroup
      Left = 132
      Top = 85
      Width = 173
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      TabOrder = 4
      OnExit = rgRojstniDanExit
    end
    object EditDatumOd: TMaskEdit
      Left = 420
      Top = 97
      Width = 40
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 6
      ParentFont = False
      TabOrder = 5
      Text = '  .  .'
      Visible = False
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 476
      Top = 97
      Width = 40
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 6
      ParentFont = False
      TabOrder = 6
      Text = '  .  .'
      Visible = False
      OnExit = EditDatumDoExit
    end
    object cmbStatusGosta: TwwDBLookupCombo
      Left = 420
      Top = 43
      Width = 173
      Height = 21
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'30'#9'NAZIV'#9'F')
      LookupTable = sqlStatus_gosta
      LookupField = 'NAZIV'
      TabOrder = 2
      Visible = False
      AutoDropDown = False
      ShowButton = True
      AllowClearKey = False
      OnChange = cmbStatusGostaChange
      OnExit = cmbStatusGostaExit
    end
    object edLeta: TEdit
      Left = 420
      Top = 124
      Width = 55
      Height = 21
      TabOrder = 8
      Text = '3'
      OnChange = edLetaChange
    end
    object rgSporocila: TRadioGroup
      Left = 132
      Top = 58
      Width = 173
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'DA')
      TabOrder = 3
    end
    object Edit1: TEdit
      Left = 476
      Top = 124
      Width = 40
      Height = 21
      Enabled = False
      TabOrder = 14
      Text = 'leta'
    end
    object rgStatus: TRadioGroup
      Left = 132
      Top = 31
      Width = 173
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'IZBRANI')
      TabOrder = 1
      OnExit = rgStatusExit
    end
    object rgVrsta: TRadioGroup
      Left = 132
      Top = 4
      Width = 257
      Height = 33
      Columns = 3
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'DOMAI'
        'TUJI')
      TabOrder = 0
    end
    object edBivaOd: TEdit
      Left = 420
      Top = 148
      Width = 40
      Height = 21
      TabOrder = 16
      Text = '0'
      Visible = False
      OnChange = edBivaOdChange
    end
    object edBivaDo: TEdit
      Left = 476
      Top = 148
      Width = 40
      Height = 21
      TabOrder = 17
      Text = '0'
      Visible = False
      OnChange = edBivaDoChange
    end
    object edDatumBivaOd: TwwDBDateTimePicker
      Left = 604
      Top = 151
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 12
      Visible = False
      OnExit = edDatumBivaOdExit
    end
    object edDatumBivaDo: TwwDBDateTimePicker
      Left = 698
      Top = 151
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 13
      Visible = False
      OnExit = edDatumBivaDoExit
    end
    object cbDatum: TCheckBox
      Left = 525
      Top = 126
      Width = 110
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Datumsko obdobje'
      TabOrder = 9
      OnClick = cbDatumClick
    end
    object EditDatumBivaOd: TMaskEdit
      Left = 644
      Top = 124
      Width = 40
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 6
      ParentFont = False
      TabOrder = 10
      Text = '  .  .'
      Visible = False
      OnExit = EditDatumBivaOdExit
    end
    object EditDatumBivaDo: TMaskEdit
      Left = 700
      Top = 124
      Width = 40
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 6
      ParentFont = False
      TabOrder = 11
      Text = '  .  .'
      Visible = False
      OnExit = EditDatumBivaDoExit
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 396
    Width = 762
    Height = 30
    Align = alBottom
    TabOrder = 2
    object Label7: TLabel
      Left = 284
      Top = 9
      Width = 93
      Height = 13
      Caption = '`TEVILO GOSTOV'
    end
    object SteviloGostov: TMaskEdit
      Left = 392
      Top = 5
      Width = 57
      Height = 21
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 0
      Text = '0'
    end
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 261
      Height = 30
      TabOrder = 1
      object Label14: TLabel
        Left = 9
        Top = 9
        Width = 109
        Height = 13
        Caption = 'Iskanje gosta po imenu'
      end
      object edtSearch: TEdit
        Left = 128
        Top = 5
        Width = 121
        Height = 21
        CharCase = ecUpperCase
        Enabled = False
        TabOrder = 0
      end
    end
  end
  object sqlStatus_gosta: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from STATUS_GOSTA')
    ValidateWithMask = True
    Left = 612
    Top = 8
    object sqlStatus_gostaSTATUS_GOSTA_ID: TStringField
      FieldName = 'STATUS_GOSTA_ID'

      Size = 1
    end
    object sqlStatus_gostaNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 30
    end
  end
  object dsStatus_gosta: TwwDataSource
    DataSet = sqlStatus_gosta
    Left = 692
    Top = 8
  end
  object sqlGosti: TFDQuery
    Filtered = True
    OnFilterRecord = sqlGostiFilterRecord
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select GOST.GOST_ID, GOST.NAZIV, GOST.NAS_ULICA, GOST.NAS_POSTA,' +
        ' GOST.NAS_KRAJ,'
      '       GOST.SPOL, GOST.DAT_ROJSTVA, GOST.SPOROCILA,'
      '       DRZAVA.OZNAKA, STATUS_GOSTA.NAZIV,'
      '       trunc(MAX(PRIJAVA.DAT_PRI)) as DATUM_PRI,'
      '       MAX(PRIJAVA.DAT_ODH) as DATUM_ODH,'
      '       COUNT(PRIJAVA.PRIJAVA_ID) as BIVANJA'
      'from GOST,DRZAVA,STATUS_GOSTA,PRIJAVA'
      'where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID(+) and'
      '      GOST.GOST_ID = PRIJAVA.GOST_ID(+) and'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      
        'group by GOST.GOST_ID, GOST.NAZIV, GOST.NAS_ULICA, GOST.NAS_POST' +
        'A, GOST.NAS_KRAJ,'
      '         GOST.SPOL, GOST.DAT_ROJSTVA, GOST.SPOROCILA,'
      '         DRZAVA.OZNAKA, STATUS_GOSTA.NAZIV'
      'order by GOST.NAZIV')
    Left = 612
    Top = 60
    object sqlGostiGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlGostiNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 50
    end
    object sqlGostiNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'

      Size = 30
    end
    object sqlGostiNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'

      Size = 9
    end
    object sqlGostiNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'

      Size = 30
    end
    object sqlGostiSPOL: TStringField
      FieldName = 'SPOL'

      Size = 1
    end
    object sqlGostiDAT_ROJSTVA: TDateTimeField
      FieldName = 'DAT_ROJSTVA'

    end
    object sqlGostiSPOROCILA: TStringField
      FieldName = 'SPOROCILA'

      Size = 1
    end
    object sqlGostiOZNAKA: TStringField
      FieldName = 'OZNAKA'

      Size = 5
    end
    object sqlGostiNAZIV_1: TStringField
      FieldName = 'NAZIV_1'

      Size = 30
    end
    object sqlGostiBIVANJA: TFloatField
      FieldName = 'BIVANJA'
    end
    object sqlGostiDATUM_PRI: TDateTimeField
      FieldName = 'DATUM_PRI'
    end
    object sqlGostiDATUM_ODH: TDateTimeField
      FieldName = 'DATUM_ODH'
    end
  end
  object dsGosti: TDataSource
    DataSet = sqlGosti
    Left = 692
    Top = 56
  end
end
