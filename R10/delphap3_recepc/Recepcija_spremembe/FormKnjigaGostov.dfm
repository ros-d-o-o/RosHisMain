object frmKnjigaGostov: TfrmKnjigaGostov
  Left = 150
  Top = 165
  Width = 1124
  Height = 589
  Caption = 'frmKnjigaGostov'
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
    Top = 543
    Width = 1116
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1116
    Height = 177
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 308
      Top = 8
      Width = 100
      Height = 13
      Caption = 'KNJIGA GOSTOV'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 24
      Top = 32
      Width = 26
      Height = 13
      Caption = 'Obrat'
    end
    object Label3: TLabel
      Left = 24
      Top = 60
      Width = 59
      Height = 13
      Caption = 'Vrsta gostov'
    end
    object Label7: TLabel
      Left = 24
      Top = 88
      Width = 74
      Height = 13
      Caption = 'Oblika pregleda'
    end
    object Label4: TLabel
      Left = 24
      Top = 113
      Width = 55
      Height = 13
      Caption = 'Prijava med'
    end
    object Label6: TLabel
      Left = 196
      Top = 113
      Width = 9
      Height = 13
      Caption = '---'
      Visible = False
    end
    object Label10: TLabel
      Left = 24
      Top = 135
      Width = 54
      Height = 13
      Caption = 'Od skupine'
    end
    object Label11: TLabel
      Left = 24
      Top = 157
      Width = 54
      Height = 13
      Caption = 'Do skupine'
    end
    object Label12: TLabel
      Left = 396
      Top = 145
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
    end
    object rbOblika: TRadioGroup
      Left = 108
      Top = 74
      Width = 276
      Height = 34
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'Po prijavi gostov'
        'Po obdobju bivanja')
      TabOrder = 9
      OnClick = rbOblikaClick
    end
    object rgTip_gostov: TRadioGroup
      Left = 108
      Top = 46
      Width = 276
      Height = 34
      Columns = 3
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'DOMAI'
        'TUJI')
      TabOrder = 1
    end
    object EditObrat: TEdit
      Left = 108
      Top = 28
      Width = 275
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
      Left = 108
      Top = 109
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
      TabOrder = 2
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 212
      Top = 109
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
    object RETuhelj: TDBRichEdit
      Left = 832
      Top = 16
      Width = 105
      Height = 25
      TabOrder = 4
      Visible = False
    end
    object edOdKred: TEdit
      Left = 108
      Top = 131
      Width = 50
      Height = 21
      ReadOnly = True
      TabOrder = 5
      Text = 'edOdKred'
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 160
      Top = 131
      Width = 223
      Height = 21
      Enabled = False
      TabOrder = 6
      Text = 'NazivOdKred'
    end
    object edDoKred: TEdit
      Left = 108
      Top = 153
      Width = 50
      Height = 21
      ReadOnly = True
      TabOrder = 7
      Text = 'edDoKred'
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 160
      Top = 153
      Width = 223
      Height = 21
      Enabled = False
      TabOrder = 8
      Text = 'NazivDoKred'
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 498
    Width = 1116
    Height = 45
    Align = alBottom
    TabOrder = 3
    object Label5: TLabel
      Left = 228
      Top = 16
      Width = 48
      Height = 13
      Caption = '`t. gostov'
    end
    object Label8: TLabel
      Left = 323
      Top = 16
      Width = 51
      Height = 13
      Caption = 'Otroci - 3.l.'
    end
    object Label9: TLabel
      Left = 421
      Top = 16
      Width = 57
      Height = 13
      Caption = 'Otroci - 12.l.'
    end
    object Label13: TLabel
      Left = 525
      Top = 16
      Width = 51
      Height = 13
      Caption = '`t. noitev'
    end
    object btnCancel: TBitBtn
      Left = 1006
      Top = 10
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkCancel
    end
    object btnTiskaj: TBitBtn
      Left = 626
      Top = 10
      Width = 75
      Height = 25
      Caption = 'Knjiga g.'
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
    object Panel1: TPanel
      Left = 0
      Top = 1
      Width = 223
      Height = 43
      TabOrder = 2
      object Label14: TLabel
        Left = 9
        Top = 15
        Width = 109
        Height = 13
        Caption = 'Iskanje gosta po imenu'
      end
      object edtSearch: TEdit
        Left = 128
        Top = 11
        Width = 85
        Height = 21
        CharCase = ecUpperCase
        Enabled = False
        TabOrder = 0
      end
    end
    object SkupGostov: TEdit
      Left = 278
      Top = 12
      Width = 40
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
      Text = 'SkupGostov'
    end
    object SkupOtrok_0: TEdit
      Left = 376
      Top = 12
      Width = 40
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
      Text = 'SkupGostov'
    end
    object SkupOtrok_2: TEdit
      Left = 481
      Top = 12
      Width = 40
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
      Text = 'SkupGostov'
    end
    object BitBtn1: TBitBtn
      Left = 702
      Top = 10
      Width = 75
      Height = 25
      Caption = 'Lista g.'
      TabOrder = 6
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
    object BitBtn2: TBitBtn
      Left = 778
      Top = 10
      Width = 75
      Height = 25
      Caption = 'Excel'
      TabOrder = 7
      OnClick = BitBtn2Click
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        77777777777777700000000000000006666008888888806EEF0770E6666606EE
        F077770E66606EEF06077770E606EEF000077777006EEF077777777706EEF007
        777777706EEF068077777706EEF0E6680777706EEF070E6680770FFFF07770EE
        EE07000007777700000777777777777777777777777777777777}
    end
    object BitBtn3: TBitBtn
      Left = 854
      Top = 10
      Width = 75
      Height = 25
      Caption = 'Excel'
      TabOrder = 8
      OnClick = BitBtn3Click
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        77777777777777700000000000000006666008888888806EEF0770E6666606EE
        F077770E66606EEF06077770E606EEF000077777006EEF077777777706EEF007
        777777706EEF068077777706EEF0E6680777706EEF070E6680770FFFF07770EE
        EE07000007777700000777777777777777777777777777777777}
    end
    object SkupNoci: TEdit
      Left = 578
      Top = 12
      Width = 44
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
      Text = 'SkupGostov'
    end
    object BitBtn4: TBitBtn
      Left = 930
      Top = 10
      Width = 75
      Height = 25
      Caption = 'Obr. TT'
      TabOrder = 10
      OnClick = BitBtn4Click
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
  object grdKnjiga: TDBGrid
    Left = 0
    Top = 177
    Width = 1116
    Height = 135
    Align = alClient
    DataSource = dsSqlKnjiga
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnEnter = grdKnjigaEnter
    OnKeyPress = grdKnjigaKeyPress
    Columns = <
      item
        FieldName = 'ZAPORED_DT_ID'
        Title.Caption = 'Prijava'
        Width = 45
      end
      item
        FieldName = 'NAZIV'
        Width = 180
      end
      item
        FieldName = 'SPOL'
        Title.Caption = 'Spol'
        Width = 33
      end
      item
        FieldName = 'NAS_ULICA'
        Width = 170
      end
      item
        FieldName = 'NAS_KRAJ'
        Width = 160
      end
      item
        FieldName = 'OZNAKA'
        Width = 40
      end
      item
        FieldName = 'DAT_ROJSTVA'
        Width = 70
      end
      item
        FieldName = 'DAT_PRI'
        Width = 60
      end
      item
        FieldName = 'DAT_ODH'
        Width = 65
      end
      item
        FieldName = 'PROSTOR_ID'
      end
      item
        FieldName = 'STORITEV'
      end
      item
        FieldName = 'PRIJAVLJEN'
        Title.Caption = 'Prijavljen'
      end
      item
        FieldName = 'Tip_dokumenta'
        Title.Caption = 'Dokument'
        Width = 120
      end
      item
        FieldName = 'ID_OS_DOK'
      end
      item
        FieldName = 'IZD_OS_DOK'
        Title.Caption = 'Vstopno mesto tujca'
        Width = 120
      end
      item
        FieldName = 'Tip_vize'
        Title.Caption = 'Vrsta vize'
        Width = 120
      end
      item
        FieldName = 'PODJETJE'
      end
      item
        FieldName = 'DAT_VELJ_OS_DOK'
        Title.Caption = 'Veljavnosti vizuma'
        Width = 100
      end
      item
        FieldName = 'REGIJA'
        Title.Caption = 'Regija'
        Width = 160
      end>
  end
  object pnlTT: TPanel
    Left = 0
    Top = 312
    Width = 1116
    Height = 186
    Align = alBottom
    TabOrder = 2
    object DBGrid1: TDBGrid
      Left = 1
      Top = 31
      Width = 1114
      Height = 124
      Align = alClient
      DataSource = dsTT
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          FieldName = 'Vrsta'
          Width = 80
        end
        item
          FieldName = 'NAZIV'
          Title.Caption = 'Naziv'
        end
        item
          FieldName = 'TARIFA'
          Title.Caption = 'Tarifa'
          Width = 184
        end
        item
          FieldName = 'GOSTOV'
          Title.Caption = 'Gostov'
        end
        item
          FieldName = 'NOCITEV'
          Title.Caption = 'Noitev'
        end
        item
          FieldName = 'KOL'
          Title.Caption = 'Koliina'
        end
        item
          FieldName = 'CENA'
          Title.Caption = 'Cena'
        end
        item
          FieldName = 'Znesek'
        end>
    end
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 1114
      Height = 30
      Align = alTop
      TabOrder = 1
      object Label15: TLabel
        Left = 308
        Top = 8
        Width = 140
        Height = 13
        Caption = 'Obraun turistine takse'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object Panel3: TPanel
      Left = 1
      Top = 155
      Width = 1114
      Height = 30
      Align = alBottom
      TabOrder = 2
      object Label16: TLabel
        Left = 577
        Top = 8
        Width = 37
        Height = 13
        Caption = 'Koliina'
      end
      object Label17: TLabel
        Left = 685
        Top = 8
        Width = 36
        Height = 13
        Caption = 'Znesek'
      end
      object SkupTT_K: TEdit
        Left = 615
        Top = 5
        Width = 45
        Height = 21
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        Text = 'SkupGostov'
      end
      object SkupTT_Z: TEdit
        Left = 725
        Top = 5
        Width = 68
        Height = 21
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
        Text = 'SkupGostov'
      end
    end
  end
  object dsSqlKnjiga: TDataSource
    DataSet = sqlKnjiga
    Left = 568
    Top = 40
  end
  object sqlKnjiga: TFDQuery
    OnCalcFields = sqlKnjigaCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select prijava.obrat_id,prijava.prijava_id,prijava.zapored_dt_id' +
        ',prijava.dat_pri,prijava.dat_odh,'
      
        '       prijava.prijavljen,premestitev.prostor_id, storitev.naziv' +
        ' as storitev,'
      
        '       gost.naziv,gost.tip_gost,gost.nas_ulica,gost.nas_kraj,gos' +
        't.spol,gost.dat_rojstva,gost.kraj_rojstva,'
      '       gost.tip_os_dok,gost.id_os_dok,'
      
        '       gost.podjetje,gost.poklic_id,gost.izd_os_dok,gost.dat_izd' +
        '_os_dok,gost.dat_velj_os_dok,'
      '       regija.naziv regija , drzava.oznaka'
      'from prijava,premestitev,storitev,gost,drzava, posta, regija'
      'where prijava.gost_id=gost.gost_id(+) and'
      '      gost.drzava_id=drzava.drzava_id(+) and'
      '      posta.regija_id = regija.regija_id(+) and'
      '      gost.nas_posta = posta.posta_id(+) and'
      '      prijava.obrat_id=:obrat and'
      '      prijava.prijava_id=premestitev.prijava_id and'
      '      premestitev.storitev_id = storitev.storitev_id(+) and'
      
        '      premestitev.vrsta_storitve = storitev.vrsta_storitve(+) an' +
        'd'
      '      premestitev.vrsta_storitve=3 and'
      '      premestitev.status='#39'A'#39' and'
      '      gost.tip_gost=:dom_tuj and'
      '      prijava.dat_pri>=:dat_od and'
      '      prijava.dat_pri<=:dat_do'
      'order by prijava.prijava_id')
    Params.Data = {
      01000400056F627261740003040000000000000007646F6D5F74756A00010200
      30000001066461745F6F64000B080000002C845D40CB420000066461745F646F
      000B080000002C845D40CB420000}
    Left = 484
    Top = 40
    object sqlKnjigaZAPORED_DT_ID: TFloatField
      DisplayLabel = 'Zaporedna st.'
      FieldName = 'ZAPORED_DT_ID'
    end
    object sqlKnjigaDAT_PRI: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'DAT_PRI'
    end
    object sqlKnjigaPROSTOR_ID: TFloatField
      DisplayLabel = 'Soba'
      FieldName = 'PROSTOR_ID'
    end
    object sqlKnjigaSTORITEV: TStringField
      DisplayLabel = 'Storitev'
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlKnjigaNAZIV: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlKnjigaOZNAKA: TStringField
      DisplayLabel = 'Dr~ava'
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlKnjigaDAT_ROJSTVA: TDateTimeField
      DisplayLabel = 'Datum rojstva'
      FieldName = 'DAT_ROJSTVA'
    end
    object sqlKnjigaKRAJ_ROJSTVA: TStringField
      DisplayLabel = 'Kraj rojstva'
      FieldName = 'KRAJ_ROJSTVA'
      Size = 60
    end
    object sqlKnjigaNAS_ULICA: TStringField
      DisplayLabel = 'Naslov'
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object sqlKnjigaNAS_KRAJ: TStringField
      DisplayLabel = 'Kraj'
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object sqlKnjigaTip_dokumenta: TStringField
      DisplayLabel = 'Tip dokumenta'
      FieldName = 'Tip_dokumenta'
      Calculated = True
    end
    object sqlKnjigaID_OS_DOK: TStringField
      DisplayLabel = '`t. dokumenta'
      FieldName = 'ID_OS_DOK'
      Size = 15
    end
    object sqlKnjigaIZD_OS_DOK: TStringField
      DisplayLabel = 'Izdajatelj'
      FieldName = 'IZD_OS_DOK'
      Size = 25
    end
    object sqlKnjigaTip_vize: TStringField
      DisplayLabel = 'Tip vize'
      FieldName = 'Tip_vize'
      Calculated = True
    end
    object sqlKnjigaPODJETJE: TStringField
      DisplayLabel = '`t. vize'
      DisplayWidth = 20
      FieldName = 'PODJETJE'
      Size = 40
    end
    object sqlKnjigaDAT_VELJ_OS_DOK: TDateTimeField
      DisplayLabel = 'Veljavnost vize'
      FieldName = 'DAT_VELJ_OS_DOK'
    end
    object sqlKnjigaDAT_ODH: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'DAT_ODH'
    end
    object sqlKnjigaStatus: TStringField
      FieldName = 'Status'
      Calculated = True
    end
    object sqlKnjigaDAT_IZD_OS_DOK: TDateTimeField
      FieldName = 'DAT_IZD_OS_DOK'
      Visible = False
    end
    object sqlKnjigaPOKLIC_ID: TStringField
      FieldName = 'POKLIC_ID'
      Visible = False
      Size = 2
    end
    object sqlKnjigaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object sqlKnjigaPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Visible = False
    end
    object sqlKnjigaPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Visible = False
      Size = 1
    end
    object sqlKnjigaTIP_GOST: TStringField
      FieldName = 'TIP_GOST'
      Visible = False
      Size = 1
    end
    object sqlKnjigaTIP_OS_DOK: TStringField
      FieldName = 'TIP_OS_DOK'
      Visible = False
      Size = 2
    end
    object sqlKnjigaSPOL: TStringField
      FieldName = 'SPOL'
      Visible = False
      Size = 1
    end
    object sqlKnjigaREGIJA: TStringField
      FieldName = 'REGIJA'
      Size = 40
    end
    object sqlKnjigaNocitev: TIntegerField
      FieldName = 'Nocitev'
      Calculated = True
    end
  end
  object SDTuhelj: TSaveDialog
    Ctl3D = False
    Filter = 'Tekst|*.txt|Vse|*:*'
    Left = 872
    Top = 56
  end
  object sqlTuhelj: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select prijava.obrat_id,prijava.prijava_id,prijava.zapored_dt_id' +
        ',prijava.dat_pri,prijava.dat_odh,'
      '       prijava.prijavljen,premestitev.prostor_id,'
      
        '       gost.naziv,gost.priimek,gost.ime,gost.tip_gost,gost.nas_u' +
        'lica,gost.nas_kraj,gost.spol,'
      '       gost.dat_rojstva,gost.kraj_rojstva,'
      '       gost.tip_os_dok,gost.id_os_dok,'
      
        '       gost.podjetje,gost.poklic_id,gost.izd_os_dok,gost.dat_izd' +
        '_os_dok,gost.dat_velj_os_dok,'
      
        '       gost.drzava_id,gost.drzavljan_id,gost.dejavnost_id,drzava' +
        '.oznaka'
      'from prijava,premestitev,gost,drzava'
      'where prijava.gost_id=gost.gost_id(+) and'
      '      gost.drzava_id=drzava.drzava_id(+) and'
      '      prijava.obrat_id=:obrat and'
      '      prijava.prijava_id=premestitev.prijava_id and'
      '      premestitev.vrsta_storitve=3 and'
      '      premestitev.status='#39'A'#39' and'
      '      gost.tip_gost='#39'T'#39' and'
      '      prijava.dat_pri>=:dat_od and'
      '      prijava.dat_pri<=:dat_do'
      'order by prijava.prijava_id')
    Params.Data = {
      01000300056F6272617400030400000000000000066461745F6F64000B080000
      002C845D40CB420000066461745F646F000B080000002C845D40CB420000}
    Left = 662
    Top = 40
  end
  object sqlTT: TFDQuery
    OnCalcFields = sqlTTCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select   GOST.TIP_GOST,'
      
        '         PREMESTITEV.STORITEV_ID, STORITEV.NAZIV, TARIFA.NAZIV a' +
        's TARIFA,'
      '         count(distinct PRIJAVA.PRIJAVA_ID) GOSTOV,'
      '         sum(least(:D_Do,PREMESTITEV.DAT_KON)-'
      
        '          greatest(:D_Od,trunc(PREMESTITEV.DAT_ZAC))) as Nocitev' +
        ','
      '         sum(least(:D_Do,PREMESTITEV.DAT_KON)-'
      '          greatest(:D_Od,trunc(PREMESTITEV.DAT_ZAC))) as Kol,'
      
        '         decode(PREMESTITEV.VALUTA_ID,:VodilnaValuta,PREMESTITEV' +
        '.CENA_SIT, PREMESTITEV.CENA_VLT) / nvl(T.TECAJ,1) CENA'
      '    from PRIJAVA, PREMESTITEV, STORITEV, GOST, TARIFA,'
      '     (SELECT TECAJ.VALUTA_ID,'
      '             decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      '     '#9'            2,TECAJ.NAK_TEC_CEK,'
      '     '#9#9'    3,TECAJ.SRE_TEC,'
      '     '#9#9'    4,TECAJ.PRO_TEC_EFE,'
      '     '#9#9'    TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      '      FROM TECAJ, TECAJNICA'
      '      WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '            TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FRO' +
        'M TECAJNICA'
      '                                    WHERE DAT_VELJ_OD <= :Danes)'
      '     ) T'
      '   where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+)'
      '     and PRIJAVA.GOST_ID = GOST.GOST_ID(+)'
      '     and STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '     and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '     and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      '     and PREMESTITEV.VRSTA_STORITVE = 4'
      '     and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '     and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '     and PRIJAVA.OBRAT_ID = :Obrat'
      
        '     and trunc(PREMESTITEV.DAT_KON) <> trunc(PREMESTITEV.DAT_ZAC' +
        ')'
      '     and PREMESTITEV.DAT_KON > :D_Od'
      '     and PREMESTITEV.DAT_ZAC < :D_Do'
      'group by GOST.TIP_GOST,'
      '      PREMESTITEV.STORITEV_ID, STORITEV.NAZIV, TARIFA.NAZIV,'
      
        '      PREMESTITEV.VALUTA_ID,PREMESTITEV.CENA_SIT, PREMESTITEV.CE' +
        'NA_VLT, nvl(T.TECAJ,1)'
      '')
    Params.Data = {
      01000A0004445F446F000904005A950A00000004445F4F64000904005A950A00
      000004445F446F000904005A950A00000004445F4F64000904005A950A000000
      0D566F64696C6E6156616C75746100030400000000000000075465635F70726D
      000304000000000000000544616E6573000904005A950A000000054F62726174
      0000000004445F4F64000904005A950A00000004445F446F000904005A950A00
      0000}
    Left = 488
    Top = 104
    object sqlTTVrsta: TStringField
      FieldName = 'Vrsta'
      Calculated = True
    end
    object sqlTTTIP_GOST: TStringField
      FieldName = 'TIP_GOST'
      Size = 1
    end
    object sqlTTSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlTTTARIFA: TStringField
      FieldName = 'TARIFA'
      Size = 50
    end
    object sqlTTNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlTTGOSTOV: TFloatField
      FieldName = 'GOSTOV'
    end
    object sqlTTNOCITEV: TFloatField
      FieldName = 'NOCITEV'
    end
    object sqlTTKOL: TFloatField
      FieldName = 'KOL'
    end
    object sqlTTCENA: TFloatField
      FieldName = 'CENA'
    end
    object sqlTTZnesek: TFloatField
      FieldName = 'Znesek'
      Calculated = True
    end
  end
  object dsTT: TDataSource
    DataSet = sqlTT
    Left = 568
    Top = 106
  end
end
