object frmKnjigaGostov: TfrmKnjigaGostov
  Left = 150
  Top = 165
  Caption = 'Knjiga gostov'
  ClientHeight = 630
  ClientWidth = 1617
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnShow = FormShow
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 611
    Width = 1617
    Height = 19
    Panels = <>
    ExplicitWidth = 1290
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1617
    Height = 229
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1290
    object Label2: TLabel
      Left = 12
      Top = 43
      Width = 90
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Obrat:'
    end
    object Label3: TLabel
      Left = 11
      Top = 95
      Width = 90
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Vrsta gostov:'
    end
    object Label7: TLabel
      Left = 2
      Top = 124
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Oblika pregleda:'
    end
    object Label4: TLabel
      Left = 12
      Top = 150
      Width = 90
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Prijava med:'
    end
    object Label6: TLabel
      Left = 256
      Top = 153
      Width = 15
      Height = 16
      Caption = '---'
      Visible = False
    end
    object Label10: TLabel
      Left = 12
      Top = 177
      Width = 90
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Od skupine:'
    end
    object Label11: TLabel
      Left = 12
      Top = 204
      Width = 90
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Do skupine:'
    end
    object Label12: TLabel
      Left = 434
      Top = 177
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
    end
    object Label20: TLabel
      Left = 444
      Top = 42
      Width = 61
      Height = 16
      Caption = 'Do obrata:'
    end
    object Label1: TLabel
      Left = 39
      Top = 69
      Width = 63
      Height = 16
      Alignment = taRightJustify
      Caption = 'Kategorija:'
    end
    object rbOblika: TRadioGroup
      Left = 108
      Top = 118
      Width = 320
      Height = 26
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Po prijavi gostov'
        'Po obdobju bivanja')
      TabOrder = 4
      OnClick = rbOblikaClick
    end
    object rgTip_gostov: TRadioGroup
      Left = 108
      Top = 90
      Width = 320
      Height = 26
      Columns = 3
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'VSI'
        'DOMA'#268'I'
        'TUJI')
      TabOrder = 3
    end
    object EditDatumOd: TMaskEdit
      Left = 108
      Top = 147
      Width = 120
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
      TabOrder = 5
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 309
      Top = 147
      Width = 120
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
      TabOrder = 6
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object RETuhelj: TDBRichEdit
      Left = 840
      Top = 39
      Width = 105
      Height = 25
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      TabOrder = 7
      Visible = False
    end
    object edOdKred: TEdit
      Left = 108
      Top = 174
      Width = 49
      Height = 24
      ReadOnly = True
      TabOrder = 8
      Text = 'edOdKred'
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 160
      Top = 174
      Width = 269
      Height = 24
      Enabled = False
      TabOrder = 9
      Text = 'NazivOdKred'
    end
    object edDoKred: TEdit
      Left = 108
      Top = 201
      Width = 49
      Height = 24
      ReadOnly = True
      TabOrder = 10
      Text = 'edDoKred'
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 160
      Top = 201
      Width = 269
      Height = 24
      Enabled = False
      TabOrder = 11
      Text = 'NazivDoKred'
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 1615
      Height = 32
      Align = alTop
      Caption = 'Knjiga gostov'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 12
      ExplicitWidth = 1288
    end
    object cbObratDo: TComboBox
      Left = 513
      Top = 39
      Width = 320
      Height = 24
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnChange = cbObratDoChange
    end
    object cbObratOd: TComboBox
      Left = 108
      Top = 39
      Width = 320
      Height = 24
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnChange = cbObratOdChange
    end
    object cbKategorija: TComboBox
      Left = 108
      Top = 65
      Width = 320
      Height = 24
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnChange = cbKategorijaChange
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 553
    Width = 1617
    Height = 58
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitLeft = 1
    DesignSize = (
      1617
      58)
    object Label5: TLabel
      Left = 302
      Top = 9
      Width = 62
      Height = 16
      Caption = #352't. gostov:'
    end
    object Label8: TLabel
      Left = 444
      Top = 10
      Width = 70
      Height = 16
      Caption = 'Otroci - 3.l.:'
    end
    object Label9: TLabel
      Left = 598
      Top = 10
      Width = 77
      Height = 16
      Caption = 'Otroci - 12.l.:'
    end
    object Label13: TLabel
      Left = 755
      Top = 10
      Width = 65
      Height = 16
      Caption = #352't. no'#269'itev:'
    end
    object btnCancel: TBitBtn
      Left = 1531
      Top = 5
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 1204
    end
    object btnTiskaj: TBitBtn
      Left = 1045
      Top = 6
      Width = 84
      Height = 25
      Caption = 'Knjiga g.'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnTiskajClick
    end
    object Panel1: TPanel
      Left = 0
      Top = 1
      Width = 201
      Height = 57
      TabOrder = 2
      object Label14: TLabel
        Left = 9
        Top = 5
        Width = 133
        Height = 16
        Caption = 'Iskanje gosta po imenu'
      end
      object edtSearch: TEdit
        Left = 9
        Top = 27
        Width = 184
        Height = 24
        CharCase = ecUpperCase
        Enabled = False
        TabOrder = 0
      end
    end
    object SkupGostov: TEdit
      Left = 370
      Top = 5
      Width = 58
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
      Text = 'SkupGostov'
    end
    object SkupOtrok_0: TEdit
      Left = 520
      Top = 5
      Width = 58
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
      Text = 'SkupGostov'
    end
    object SkupOtrok_2: TEdit
      Left = 679
      Top = 5
      Width = 58
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
      Text = 'SkupGostov'
    end
    object BitBtn1: TBitBtn
      Left = 1135
      Top = 6
      Width = 82
      Height = 25
      Caption = 'Lista g.'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 6
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 1223
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 7
      OnClick = BitBtn2Click
    end
    object BitBtn3: TBitBtn
      Left = 1304
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 8
      OnClick = BitBtn3Click
    end
    object SkupNoci: TEdit
      Left = 826
      Top = 5
      Width = 58
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
      Text = 'SkupGostov'
    end
    object BitBtn4: TBitBtn
      Left = 1385
      Top = 5
      Width = 104
      Height = 25
      Caption = 'Obra'#269'un TT'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 10
      OnClick = BitBtn4Click
    end
    object BitBtn5: TBitBtn
      Left = 1495
      Top = 5
      Width = 75
      Height = 25
      Caption = 'eVisitor'
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FFEFDE00DEC6B500DEBDA500E7B59400E7B59400E7B58C00EFAD
        8400EFAD7B00EFA57300F7A56B00F79C6B00F79C6300FF00FF00FF00FF00FF00
        FF00FF00FF00FFEFE700FFEFE700FFEFE700FFEFE700FFEFDE00FFEFDE00FFE7
        DE00FFE7DE00FFE7D600FFE7D600FFDECE00F79C6300FF00FF00FF00FF00FF00
        FF00FF00FF00FFF7EF00E7C6AD00E7C6AD00E7BDA500E7BDA500DEBD9C00DEB5
        9C00DEB59C00DEB59400D6AD9400FFE7D600F7A56B00FF00FF00FF00FF00FF00
        FF00FF00FF00FFF7EF00E7C6AD00E7C6AD00E7C6AD00E7BDA500E7BDA500DEBD
        9C00DEB59C00DEB59C00DEB59400FFE7DE00EFA57300FF00FF00FF00FF00FF00
        FF00FF00FF00FFFFF700EFCEB500E7C6AD00E7C6AD00E7C6AD00E7BDA500E7BD
        A500DEBD9C00DEB59C00DEB59C00FFEFDE00EFA57B00FF00FF00FF00FF00FF00
        FF00FF00FF00FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFF7
        F700FFF7EF00FFF7EF00FFEFE700FFEFE700EFAD8400FF00FF00BD6B4200E7AD
        9400E7AD9400DEA58C00DE9C8400DE947B00CE947300CE94730052633900BD63
        3900B58C7300FFF7EF00FFF7EF00FFEFE700E7AD8C00FF00FF00C66B4A00FFF7
        F700FFF7F700FFF7F700FFEFEF00FFEFEF00F7EFE700CE947300319C18006B6B
        310084633900ADB5A500FFF7EF00FFF7EF00E7B59400FF00FF00C6735200FFFF
        FF00DE734200EFEFE700CE6B390052391000FFEFEF00DE947B0094A53900D67B
        520031842100428C2900FFF7F700FFF7EF00E7B59C00FF00FF00D67B5200FFFF
        FF00B57B6300DE734200C66B4A00B5633900EFDED600DE9C8400B59C6B00E78C
        630042A5210073B55A00FFFFF700FFF7F700E7BD9C00FF00FF00DE8C6300FFFF
        FF00B57B6300DEA58C008C4A2100DEBDAD0052391000DEA58C00EFF7D6008494
        6300AD8C3100F7F7EF00DEC6AD00DEBDA500DEBDA500FF00FF00E78C6B00DE94
        7B00D68C7300DEBDAD009C5A3900CE735200CE7B5A00EFA58C009CE7A50063CE
        8400FFF7F700BDAD9C00EFCEBD00E7C6AD00634A3100FF00FF00EF947300FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF7F700E7AD9400FFFFFF00FFFF
        FF00FFFFFF00C6B5A500FFEFDE00634A310018FF1000FF00FF00EF947300EF94
        7300E7946B00DE8C6300D6845A00CE735200C66B4A00BD6B4200FFFFFF00FFFF
        FF00FFFFFF00C6B5A500846B5A0018FF1000FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00D6BDB500D6BDB500CEBDAD00CEBDAD00CEBDAD00CEBDAD00CEB5
        FD00CEB5A500CEB5A50010FF1000FF00FF00FF00FF00FF00FF00}
      TabOrder = 11
      OnClick = BitBtn5Click
    end
  end
  object grdKnjiga: TDBGrid
    Left = 0
    Top = 229
    Width = 1617
    Height = 138
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsSqlKnjiga
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnEnter = grdKnjigaEnter
    OnKeyPress = grdKnjigaKeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'ZAPORED_DT_ID'
        Title.Caption = 'Prijava'
        Width = 45
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV'
        Width = 180
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SPOL'
        Width = 33
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAS_ULICA'
        Width = 170
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAS_KRAJ'
        Width = 160
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OZNAKA'
        Width = 40
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DAT_ROJSTVA'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRIHOD'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VPIS'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ODHOD'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ODJAVA'
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'Nocitev'
        Width = 45
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'PROSTOR_ID'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'STORITEV'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV_TT'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Kolicina'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Vrednost_TT'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRIJAVLJEN'
        Title.Caption = 'Prijavljen'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Tip_dokumenta'
        Title.Caption = 'Dokument'
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ID_OS_DOK'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IZD_OS_DOK'
        Title.Caption = 'Vstopno mesto tujca'
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Tip_vize'
        Title.Caption = 'Vrsta vize'
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PODJETJE'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DAT_VELJ_OS_DOK'
        Title.Caption = 'Veljavnosti vizuma'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Regija'
        Width = 160
        Visible = True
      end>
  end
  object pnlTT: TPanel
    Left = 0
    Top = 367
    Width = 1617
    Height = 186
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitWidth = 1290
    object DBGrid1: TDBGrid
      Left = 1
      Top = 31
      Width = 1615
      Height = 124
      Align = alClient
      BorderStyle = bsNone
      DataSource = dsTT
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'IDNO'
          Width = 200
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NAZIV'
          Title.Caption = 'Naziv'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TARIFA'
          Title.Caption = 'Tarifa'
          Width = 220
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'GOSTOV'
          Title.Caption = 'Gostov'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NOCITEV'
          Title.Caption = 'No'#269'itev'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'KOL'
          Title.Caption = 'Koli'#269'ina'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CENA'
          Title.Caption = 'Cena'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Znesek'
          Visible = True
        end>
    end
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 1615
      Height = 30
      Align = alTop
      TabOrder = 1
      ExplicitWidth = 1288
      object Label15: TLabel
        Left = 9
        Top = 5
        Width = 165
        Height = 16
        Caption = 'Obra'#269'un turisti'#269'ne takse:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object Panel3: TPanel
      Left = 1
      Top = 155
      Width = 1615
      Height = 30
      Align = alBottom
      TabOrder = 2
      ExplicitWidth = 1288
      object Label16: TLabel
        Left = 771
        Top = 9
        Width = 48
        Height = 16
        Caption = 'Koli'#269'ina:'
      end
      object Label17: TLabel
        Left = 892
        Top = 9
        Width = 45
        Height = 16
        Caption = 'Znesek:'
      end
      object SkupTT_K: TEdit
        Left = 825
        Top = 5
        Width = 58
        Height = 24
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        Text = 'SkupGostov'
      end
      object SkupTT_Z: TEdit
        Left = 943
        Top = 4
        Width = 92
        Height = 24
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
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
    Left = 648
    Top = 88
  end
  object sqlKnjiga: TFDQuery
    OnCalcFields = sqlKnjigaCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select prijava.obrat_id,prijava.prijava_id,prijava.zapored_dt_id' +
        ','
      '       PRIJAVA.DAT_PRI as PRIHOD,PRIJAVA.DAT_ODH as ODHOD,'
      
        '       PRIJAVA.DATUM_PRIHODA as VPIS, PRIJAVA.DATUM_ODHODA as OD' +
        'JAVA,'
      
        '       prijava.prijavljen,premestitev.prostor_id, storitev.naziv' +
        ' as storitev, TT.NAZIV NAZIV_TT, TT.CENA_SIT CENA_TT,'
      
        '       gost.naziv,gost.tip_gost,gost.nas_ulica,gost.nas_kraj,gos' +
        't.spol,gost.dat_rojstva,gost.kraj_rojstva,'
      '       gost.tip_os_dok,gost.id_os_dok,'
      
        '       gost.podjetje,gost.poklic_id,gost.izd_os_dok,gost.dat_izd' +
        '_os_dok,gost.dat_velj_os_dok,'
      '       regija.naziv regija , drzava.oznaka,'
      '       cast(null as number) ZST'
      'from prijava,premestitev,storitev,gost,drzava, posta, regija,'
      
        '    (select PREMESTITEV.PRIJAVA_ID, STORITEV.NAZIV, PREMESTITEV.' +
        'CENA_SIT'
      '         from PREMESTITEV, STORITEV'
      '         where PREMESTITEV.status='#39'A'#39
      '          and PREMESTITEV.vrsta_storitve=4'
      '          and PREMESTITEV.vrsta_storitve=STORITEV.VRSTA_STORITVE'
      '          and PREMESTITEV.storitev_id=STORITEV.STORITEV_ID) TT'
      'where prijava.prijava_id=TT.prijava_id(+) and'
      '      prijava.gost_id=gost.gost_id(+) and'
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
    Left = 572
    Top = 88
    ParamData = <
      item
        Name = 'obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'dom_tuj'
        DataType = ftString
        ParamType = ptInput
        Value = '0'
      end
      item
        Name = 'dat_od'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'dat_do'
        DataType = ftDateTime
        ParamType = ptInput
      end>
    object sqlKnjigaZAPORED_DT_ID: TFloatField
      DisplayLabel = 'Zaporedna st.'
      FieldName = 'ZAPORED_DT_ID'
    end
    object sqlKnjigaNAZIV: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlKnjigaSPOL: TStringField
      DisplayLabel = 'Spol'
      FieldName = 'SPOL'
      Size = 1
    end
    object sqlKnjigaNAS_ULICA: TStringField
      DisplayLabel = 'Naslov'
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object sqlKnjigaNAS_KRAJ: TStringField
      DisplayLabel = 'Kraj'
      DisplayWidth = 40
      FieldName = 'NAS_KRAJ'
      Size = 40
    end
    object sqlKnjigaKRAJ_ROJSTVA: TStringField
      DisplayLabel = 'Kraj rojstva'
      FieldName = 'KRAJ_ROJSTVA'
      Size = 60
    end
    object sqlKnjigaOZNAKA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlKnjigaDAT_ROJSTVA: TDateTimeField
      DisplayLabel = 'Datum rojstva'
      FieldName = 'DAT_ROJSTVA'
    end
    object sqlKnjigaPRIHOD: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'PRIHOD'
      Origin = 'PRIHOD'
      Required = True
    end
    object sqlKnjigaVPIS: TDateTimeField
      DisplayLabel = 'Vpis'
      FieldName = 'VPIS'
      Origin = 'VPIS'
    end
    object sqlKnjigaODHOD: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'ODHOD'
      Origin = 'ODHOD'
    end
    object sqlKnjigaODJAVA: TDateTimeField
      DisplayLabel = 'Odjava'
      FieldName = 'ODJAVA'
      Origin = 'ODJAVA'
    end
    object sqlKnjigaNocitev: TIntegerField
      DisplayLabel = 'No'#269'itev'
      FieldKind = fkCalculated
      FieldName = 'Nocitev'
      Calculated = True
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
    object sqlKnjigaNAZIV_TT: TStringField
      DisplayLabel = 'Turisti'#269'na taksa'
      FieldName = 'NAZIV_TT'
      Size = 30
    end
    object sqlKnjigaKolicina: TIntegerField
      DisplayLabel = 'Koli'#269'ina'
      FieldKind = fkCalculated
      FieldName = 'Kolicina'
      Calculated = True
    end
    object sqlKnjigaCENA_TT: TFloatField
      DisplayLabel = 'Cena TT'
      FieldName = 'CENA_TT'
    end
    object sqlKnjigaVrednost_TT: TFloatField
      DisplayLabel = 'Tur. taksa'
      FieldKind = fkCalculated
      FieldName = 'Vrednost_TT'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlKnjigaTip_dokumenta: TStringField
      DisplayLabel = 'Tip dokumenta'
      FieldKind = fkCalculated
      FieldName = 'Tip_dokumenta'
      Calculated = True
    end
    object sqlKnjigaID_OS_DOK: TStringField
      DisplayLabel = #352't. dokumenta'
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
      FieldKind = fkCalculated
      FieldName = 'Tip_vize'
      Calculated = True
    end
    object sqlKnjigaPODJETJE: TStringField
      DisplayLabel = #352't. vize'
      DisplayWidth = 20
      FieldName = 'PODJETJE'
      Size = 40
    end
    object sqlKnjigaDAT_VELJ_OS_DOK: TDateTimeField
      DisplayLabel = 'Veljavnost vize'
      FieldName = 'DAT_VELJ_OS_DOK'
    end
    object sqlKnjigaStatus: TStringField
      FieldKind = fkCalculated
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
      DisplayLabel = 'Prijava'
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
    object sqlKnjigaREGIJA: TStringField
      FieldName = 'Regija'
      Size = 40
    end
    object sqlKnjigaZST: TFloatField
      FieldName = 'ZST'
      Origin = 'ZST'
    end
  end
  object SDTuhelj: TSaveDialog
    Ctl3D = False
    Filter = 'Tekst|*.txt|Vse|*:*'
    Left = 912
    Top = 64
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
    Left = 910
    Top = 112
    ParamData = <
      item
        Name = 'obrat'
        DataType = ftInteger
      end
      item
        Name = 'dat_od'
        DataType = ftDateTime
      end
      item
        Name = 'dat_do'
        DataType = ftDateTime
      end>
  end
  object sqlTT: TFDQuery
    OnCalcFields = sqlTTCalcFields
    Connection = dmBazeRos.Conn
    SQL.Strings = (
      'select   --GOST.TIP_GOST,'
      '         cast('#39' '#39' as varchar(50)) as IDNO,'
      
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
      '     and PRIJAVA.OBRAT_ID >= :OdObrata'
      '     and PRIJAVA.OBRAT_ID <= :DoObrata'
      
        '     and trunc(PREMESTITEV.DAT_KON) <> trunc(PREMESTITEV.DAT_ZAC' +
        ')'
      '     and PREMESTITEV.DAT_KON > :D_Od'
      '     and PREMESTITEV.DAT_ZAC < :D_Do'
      'group by --GOST.TIP_GOST,'
      '      PREMESTITEV.STORITEV_ID, STORITEV.NAZIV, TARIFA.NAZIV,'
      
        '      PREMESTITEV.VALUTA_ID,PREMESTITEV.CENA_SIT, PREMESTITEV.CE' +
        'NA_VLT, nvl(T.TECAJ,1)'
      'order by --GOST.TIP_GOST,'
      '         PREMESTITEV.STORITEV_ID')
    Left = 568
    Top = 136
    ParamData = <
      item
        Name = 'D_Do'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'D_Od'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'VodilnaValuta'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Danes'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'ODOBRATA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DOOBRATA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlTTIDNO: TStringField
      FieldName = 'IDNO'
      Origin = 'IDNO'
      Size = 50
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
      DisplayFormat = '##,###,##0.00'
    end
    object sqlTTZnesek: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlTTCenaTT: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CenaTT'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlTTZnesekTT: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ZnesekTT'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlTTCenaPT: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CenaPT'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlTTZnesekPT: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ZnesekPT'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object dsTT: TDataSource
    DataSet = sqlTT
    Left = 624
    Top = 138
  end
  object sqlTT_osn: TFDQuery
    OnCalcFields = sqlTTCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select cast('#39' '#39' as varchar(50)) as IDNO,'
      
        '       PREMESTITEV.STORITEV_ID, STORITEV.NAZIV, TARIFA.NAZIV as ' +
        'TARIFA,'
      '       count(distinct PRIJAVA.PRIJAVA_ID) as GOSTOV,'
      
        '       sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,0,1)) as ' +
        'P_oseb,'
      
        '       sum(case when DATUM.DATUM >= trunc(PRIJAVA.DAT_ODH) then ' +
        '0.0 else 1.0 end) as Nocitev,'
      
        '       sum(case when DATUM.DATUM >= trunc(PRIJAVA.DATUM_ODHODA) ' +
        'then 0.0 else 1.0 end) as Kol,'
      
        '       case when PREMESTITEV.VALUTA_ID = :VodilnaValuta then PRE' +
        'MESTITEV.CENA_SIT else PREMESTITEV.CENA_VLT end / coalesce(T.TEC' +
        'AJ,1) CENA'
      'from DATUM,'
      '     PREMESTITEV'
      
        '     inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJ' +
        'AVA_ID'
      '     inner join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        '     inner join STORITEV on PREMESTITEV.VRSTA_STORITVE = STORITE' +
        'V.VRSTA_STORITVE'
      
        '                        and PREMESTITEV.STORITEV_ID = STORITEV.S' +
        'TORITEV_ID'
      '     inner join TARIFA on STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '     left outer join (SELECT TECAJ.VALUTA_ID,'
      '                              case :Tec_prm'
      '                              when 1 then TECAJ.NAK_TEC_EFE'
      '                              when 2 then TECAJ.NAK_TEC_CEK'
      '                              when 3 then TECAJ.SRE_TEC'
      '                              when 4 then TECAJ.PRO_TEC_EFE'
      
        '                              else TECAJ.PRO_TEC_CEK end / TECAJ' +
        '.EM as Tecaj'
      '                         FROM TECAJ'
      
        '                         WHERE TECAJ.TECAJNICA_ID=(SELECT MAX(TE' +
        'CAJNICA_ID)'
      
        '                                                     FROM TECAJN' +
        'ICA'
      
        '                                                    WHERE DAT_VE' +
        'LJ_OD <= :Danes)'
      
        '                         ) T on PREMESTITEV.VALUTA_ID = T.VALUTA' +
        '_ID'
      'where (GOST.TIP_GOST = :Dom_tuj or '#39'X'#39' = :Dom_tuj)'
      '  and PREMESTITEV.VRSTA_STORITVE = 4'
      '  and PREMESTITEV.VRSTA_PROSTORA = 0'
      
        '  and (STORITEV.KRITERIJ_ID_1 in (:KRITERIJ_replace) or 0 in (:K' +
        'RITERIJ_replace) )'
      
        '  and ( (PREMESTITEV.STATUS = '#39'N'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'B'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'A'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) )'
      '  and trunc(PREMESTITEV.DAT_KON) <> trunc(PREMESTITEV.DAT_ZAC)'
      '  and PREMESTITEV.DAT_KON >= :D_Od'
      '  and Trunc(PREMESTITEV.DAT_ZAC) <= :D_Do'
      '  and PREMESTITEV.PRIJAVLJEN <> '#39'S'#39
      '  and PRIJAVA.OBRAT_ID >= :OdObrata'
      '  and PRIJAVA.OBRAT_ID <= :DoObrata'
      '  and DATUM.DATUM >= :D_Od'
      '  and DATUM.DATUM <= :D_Do'
      'group by'
      '      PREMESTITEV.STORITEV_ID, STORITEV.NAZIV, TARIFA.NAZIV,'
      
        '      PREMESTITEV.VALUTA_ID,PREMESTITEV.CENA_SIT, PREMESTITEV.CE' +
        'NA_VLT, coalesce(T.TECAJ,1)'
      'order by PREMESTITEV.STORITEV_ID')
    Left = 682
    Top = 144
    ParamData = <
      item
        Name = 'VodilnaValuta'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Danes'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DOM_TUJ'
        ParamType = ptInput
      end
      item
        Name = 'KRITERIJ_replace'
        ParamType = ptInput
      end
      item
        Name = 'D_Od'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'D_Do'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'ODOBRATA'
        ParamType = ptInput
      end
      item
        Name = 'DOOBRATA'
        ParamType = ptInput
      end>
  end
  object sql_eTurCheckIn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select '#39'0007345'#39' as "Facility",'
      '       to_char(PRIJAVA.DATUM_PRIHODA,'#39'YYYYMMDD'#39') as "StayFrom",'
      
        '       to_char(PRIJAVA.DATUM_PRIHODA,'#39'HH24:MI'#39') as "TimeStayFrom' +
        '",'
      
        '       to_char(PRIJAVA.DAT_ODH,'#39'YYYYMMDD'#39') as "ForeseenStayUntil' +
        '",'
      '       '#39'12:00'#39' as "TimeEstimatedStayUntil",'
      '       LPAD(GOST.TIP_OS_DOK, 3, '#39'0'#39') as "DocumentType",'
      '       GOST.ID_OS_DOK as "DocumentNumber",'
      '       GOST.IME as "TouristName",'
      '       '#39#39' as "TouristMiddleName",'
      '       GOST.PRIIMEK as "TouristSurname",'
      
        '       case when GOST.SPOL='#39'Z'#39' then '#39#382'enski'#39' else '#39'mu'#353'ki'#39' end as' +
        ' "Gender",'
      '       DA.NARODNOST as "CountryOfBirth",'
      '       GOST.KRAJ_ROJSTVA as "CityOfBirth",'
      '       to_char(GOST.DAT_ROJSTVA,'#39'YYYYMMDD'#39') as "DateOfBirth",'
      '       DB.NARODNOST as "Citizenship",'
      
        '       to_char(case when GOST.DAT_VELJ_OS_DOK=to_date('#39'30.12.189' +
        '9'#39','#39'dd.mm.yyyy'#39') then null else GOST.DAT_VELJ_OS_DOK end,'#39'YYYYMM' +
        'DD'#39') "VisaValidityDate",'
      
        '       case when GOST.PODJETJE<>null then '#39'Putna viza'#39' else '#39#39' e' +
        'nd as "VisaType",'
      '       GOST.PODJETJE as "VisaNumber",'
      '       DA.NARODNOST as "CountryOfResidence",'
      '       Trim(GOST.NAS_KRAJ) as "CityOfResidence",'
      '       GOST.NAS_ULICA as "ResidenceAddress",'
      '       '#39#39' as "PassageDate",'
      '       LPAD(GOST.DEJAVNOST_ID, 3, '#39'0'#39') as "BorderCrossing",'
      
        '       case when (trunc(SysDate) - GOST.DAT_ROJSTVA) / 365 < 12 ' +
        'then '#39'1'#39
      
        '            when (trunc(SysDate) - GOST.DAT_ROJSTVA) / 365 < 18 ' +
        'then '#39'2'#39
      '            else '#39'14'#39' end as "TTPaymentCategory",'
      
        '       case when PRIJAVA.TIP_GOST_ID = 20 then '#39'I'#39' else '#39'A'#39' end ' +
        'as "ArrivalOrganisation",'
      '       '#39'no'#263'enje'#39' as "OfferedServiceType"'
      'from PRIJAVA,PREMESTITEV,GOST,DRZAVA DA,DRZAVA DB'
      'where PRIJAVA.GOST_ID=GOST.GOST_ID(+) and'
      '     GOST.DRZAVA_ID=DA.DRZAVA_ID(+) and'
      '     GOST.DRZAVLJAN_ID=DB.DRZAVA_ID(+) and'
      '     PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID and'
      '     PREMESTITEV.VRSTA_PROSTORA=0 and'
      '     PREMESTITEV.VRSTA_STORITVE=3 and'
      '     PREMESTITEV.STATUS='#39'A'#39' and'
      '     PRIJAVA.PRIJAVLJEN<>'#39'S'#39' and'
      '     PRIJAVA.OBRAT_ID=:Obrat and'
      '     PRIJAVA.DAT_PRI>=:DatumOd and'
      '     PRIJAVA.DAT_PRI< :DatumDo'
      '')
    Left = 986
    Top = 64
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'DatumOd'
        DataType = ftDate
      end
      item
        Name = 'DatumDo'
      end>
    object sql_eTurCheckInFacility: TStringField
      FieldName = 'Facility'
      FixedChar = True
      Size = 4
    end
    object sql_eTurCheckInStayFrom: TStringField
      FieldName = 'StayFrom'
      Size = 8
    end
    object sql_eTurCheckInTimeStayFrom: TStringField
      FieldName = 'TimeStayFrom'
      Size = 5
    end
    object sql_eTurCheckInForeseenStayUntil: TStringField
      FieldName = 'ForeseenStayUntil'
      Size = 8
    end
    object sql_eTurCheckInTimeEstimatedStayUntil: TStringField
      FieldName = 'TimeEstimatedStayUntil'
      FixedChar = True
      Size = 5
    end
    object sql_eTurCheckInDocumentType: TStringField
      FieldName = 'DocumentType'
      Size = 2
    end
    object sql_eTurCheckInDocumentNumber: TStringField
      FieldName = 'DocumentNumber'
      Size = 15
    end
    object sql_eTurCheckInTouristName: TStringField
      FieldName = 'TouristName'
      Size = 40
    end
    object sql_eTurCheckInTouristSurname: TStringField
      FieldName = 'TouristSurname'
      Size = 40
    end
    object sql_eTurCheckInGender: TStringField
      FieldName = 'Gender'
      Size = 1
    end
    object sql_eTurCheckInCountryOfBirth: TStringField
      FieldName = 'CountryOfBirth'
      Size = 30
    end
    object sql_eTurCheckInCityOfBirth: TStringField
      FieldName = 'CityOfBirth'
      Size = 60
    end
    object sql_eTurCheckInDateOfBirth: TStringField
      FieldName = 'DateOfBirth'
      Size = 8
    end
    object sql_eTurCheckInCitizenship: TStringField
      FieldName = 'Citizenship'
      Size = 30
    end
    object sql_eTurCheckInVisaValidityDate: TStringField
      FieldName = 'VisaValidityDate'
      Size = 8
    end
    object sql_eTurCheckInVisaNumber: TStringField
      FieldName = 'VisaNumber'
      Size = 40
    end
    object sql_eTurCheckInCountryOfResidence: TStringField
      FieldName = 'CountryOfResidence'
      Size = 30
    end
    object sql_eTurCheckInCityOfResidence: TStringField
      FieldName = 'CityOfResidence'
      Size = 40
    end
    object sql_eTurCheckInResidenceAddress: TStringField
      FieldName = 'ResidenceAddress'
      Size = 30
    end
    object sql_eTurCheckInBorderCrossing: TStringField
      FieldName = 'BorderCrossing'
      Size = 10
    end
    object sql_eTurCheckInTTPaymentCategory: TStringField
      FieldName = 'TTPaymentCategory'
      FixedChar = True
      Size = 1
    end
    object sql_eTurCheckInArrivalOrganisation: TStringField
      FieldName = 'ArrivalOrganisation'
      FixedChar = True
      Size = 1
    end
    object sql_eTurCheckInOfferedServiceType: TStringField
      FieldName = 'OfferedServiceType'
      FixedChar = True
      Size = 7
    end
  end
  object sql_eTurCheckOut: TFDQuery
    OnCalcFields = sqlTTCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select '#39'0007345'#39' as "Facility",'
      
        '       to_char(PRIJAVA.DATUM_ODHODA,'#39'YYYYMMDD'#39') as "CheckOutDate' +
        '",'
      
        '       to_char(PRIJAVA.DATUM_ODHODA,'#39'HH24:MI'#39') as "CheckOutTime"' +
        ','
      '       LPAD(GOST.TIP_OS_DOK, 3, '#39'0'#39') as "DocumentType",'
      '       GOST.ID_OS_DOK as "DocumentNumber"'
      'from PRIJAVA,PREMESTITEV,GOST,DRZAVA DA,DRZAVA DB'
      'where PRIJAVA.GOST_ID=GOST.GOST_ID(+) and'
      '     GOST.DRZAVA_ID=DA.DRZAVA_ID(+) and'
      '     GOST.DRZAVLJAN_ID=DB.DRZAVA_ID(+) and'
      '     PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID and'
      '     PREMESTITEV.VRSTA_PROSTORA=0 and'
      '     PREMESTITEV.VRSTA_STORITVE=3 and'
      '     PREMESTITEV.STATUS='#39'A'#39' and'
      '     PRIJAVA.PRIJAVLJEN='#39'N'#39' and'
      '     PRIJAVA.OBRAT_ID=:Obrat and'
      '     PRIJAVA.DAT_ODH>=:DatumOd and'
      '     PRIJAVA.DAT_ODH< :DatumDo'
      '')
    Left = 994
    Top = 110
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'DatumOd'
        DataType = ftDate
      end
      item
        Name = 'DatumDo'
        DataType = ftDate
      end>
    object sql_eTurCheckOutFacility: TStringField
      FieldName = 'Facility'
      FixedChar = True
      Size = 4
    end
    object sql_eTurCheckOutCheckOutDate: TStringField
      FieldName = 'CheckOutDate'
      Size = 8
    end
    object sql_eTurCheckOutCheckOutTime: TStringField
      FieldName = 'CheckOutTime'
      Size = 5
    end
    object sql_eTurCheckOutDocumentType: TStringField
      FieldName = 'DocumentType'
      Size = 2
    end
    object sql_eTurCheckOutDocumentNumber: TStringField
      FieldName = 'DocumentNumber'
      Size = 15
    end
  end
  object sqlTT_osn_MS: TFDQuery
    OnCalcFields = sqlTTCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select cast('#39' '#39' as varchar(50)) as IDNO,'
      
        '       PREMESTITEV.STORITEV_ID, STORITEV.NAZIV, TARIFA.NAZIV as ' +
        'TARIFA,'
      
        '       cast(count(distinct PRIJAVA.PRIJAVA_ID) as float) as GOST' +
        'OV,'
      
        '       cast(count(distinct PRIJAVA.PRIJAVA_ID) as float) as GOST' +
        'OV,'
      
        '       sum(case when cast(DATUM.DATUM as float) >= ROUND(cast(PR' +
        'IJAVA.DAT_ODH AS FLOAT),0,1) then 0.0 else 1.0 end) as Nocitev,'
      
        '       sum(case when cast(DATUM.DATUM as float) >= ROUND(cast(PR' +
        'IJAVA.DATUM_ODHODA AS FLOAT),0,1) then 0.0 else 1.0 end) as Kol,'
      
        '       case when PREMESTITEV.VALUTA_ID = :VodilnaValuta then PRE' +
        'MESTITEV.CENA_SIT else PREMESTITEV.CENA_VLT end / coalesce(T.TEC' +
        'AJ,1) CENA'
      'from DATUM,'
      '     PREMESTITEV'
      
        '     inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJ' +
        'AVA_ID'
      '     inner join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        '     inner join STORITEV on PREMESTITEV.VRSTA_STORITVE = STORITE' +
        'V.VRSTA_STORITVE'
      
        '                        and PREMESTITEV.STORITEV_ID = STORITEV.S' +
        'TORITEV_ID'
      '     inner join TARIFA on STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '     left outer join (SELECT TECAJ.VALUTA_ID,'
      '                              case :Tec_prm'
      '                              when 1 then TECAJ.NAK_TEC_EFE'
      '                              when 2 then TECAJ.NAK_TEC_CEK'
      '                              when 3 then TECAJ.SRE_TEC'
      '                              when 4 then TECAJ.PRO_TEC_EFE'
      
        '                              else TECAJ.PRO_TEC_CEK end / TECAJ' +
        '.EM as Tecaj'
      '                         FROM TECAJ, TECAJNICA'
      
        '                         WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECA' +
        'JNICA_ID AND'
      
        '                               TECAJNICA.TECAJNICA_ID=(SELECT MA' +
        'X(TECAJNICA_ID)'
      
        '                                                       FROM TECA' +
        'JNICA'
      
        '                                                       WHERE DAT' +
        '_VELJ_OD <= :Danes)'
      
        '                         ) T on PREMESTITEV.VALUTA_ID = T.VALUTA' +
        '_ID'
      'where (GOST.TIP_GOST = :Dom_tuj or '#39'X'#39' = :Dom_tuj)'
      '  and PREMESTITEV.VRSTA_STORITVE = 4'
      '  and PREMESTITEV.VRSTA_PROSTORA = 0'
      
        '  and (STORITEV.KRITERIJ_ID_1 in (:KRITERIJ_replace) or 0 in (:K' +
        'RITERIJ_replace) )'
      
        '  and ( (PREMESTITEV.STATUS = '#39'N'#39' AND (DATUM.DATUM BETWEEN CAST(' +
        'ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND P' +
        'REMESTITEV.DAT_KON-1)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'B'#39' AND (DATUM.DATUM BETWEEN CAST(' +
        'ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME)+1 AND' +
        ' PREMESTITEV.DAT_KON)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'A'#39' AND (DATUM.DATUM BETWEEN CAST(' +
        'ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND P' +
        'REMESTITEV.DAT_KON)) )'
      
        '  and CAST(ROUND(CAST(DAT_ZAC AS FLOAT),0,1) AS DATETIME) <> CAS' +
        'T(ROUND(CAST(DAT_KON AS FLOAT),0,1) AS DATETIME)'
      '  and PREMESTITEV.DAT_KON >= :D_Od'
      
        '  and CAST(ROUND(CAST(DAT_ZAC AS FLOAT),0,1) AS DATETIME) <= :D_' +
        'Do'
      '  and PREMESTITEV.PRIJAVLJEN <> '#39'S'#39
      '  and PRIJAVA.OBRAT_ID >= :OdObrata'
      '  and PRIJAVA.OBRAT_ID <= :DoObrata'
      '  and DATUM.DATUM >= :D_Od'
      '  and DATUM.DATUM <= :D_Do'
      'group by'
      '      PREMESTITEV.STORITEV_ID, STORITEV.NAZIV, TARIFA.NAZIV,'
      
        '      PREMESTITEV.VALUTA_ID,PREMESTITEV.CENA_SIT, PREMESTITEV.CE' +
        'NA_VLT, coalesce(T.TECAJ,1)'
      'order by PREMESTITEV.STORITEV_ID')
    Left = 746
    Top = 144
    ParamData = <
      item
        Name = 'VODILNAVALUTA'
        ParamType = ptInput
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
        Size = 3
        Value = Null
      end
      item
        Name = 'Danes'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DOM_TUJ'
        ParamType = ptInput
      end
      item
        Name = 'KRITERIJ_REPLACE'
        ParamType = ptInput
      end
      item
        Name = 'D_Od'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'D_Do'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'ODOBRATA'
        ParamType = ptInput
      end
      item
        Name = 'DOOBRATA'
        ParamType = ptInput
      end>
  end
  object sqlTT_osn_kat: TFDQuery
    OnCalcFields = sqlTTCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PREMESTITEV.STORITEV_ID, STORITEV.NAZIV, TARIFA.NAZIV as ' +
        'TARIFA,'
      '       count(distinct PRIJAVA.PRIJAVA_ID) as GOSTOV,'
      
        '       sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,0,1)) as ' +
        'P_oseb,'
      
        '       sum(case when DATUM.DATUM >= trunc(PRIJAVA.DAT_ODH) then ' +
        '0.0 else 1.0 end) as Nocitev,'
      
        '       sum(case when DATUM.DATUM >= trunc(PRIJAVA.DATUM_ODHODA) ' +
        'then 0.0 else 1.0 end) as Kol,'
      
        '       case when PREMESTITEV.VALUTA_ID = :VodilnaValuta then PRE' +
        'MESTITEV.CENA_SIT else PREMESTITEV.CENA_VLT end / coalesce(T.TEC' +
        'AJ,1) CENA'
      'from DATUM,'
      '     PREMESTITEV'
      
        '     inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJ' +
        'AVA_ID'
      '     inner join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        '     inner join STORITEV on PREMESTITEV.VRSTA_STORITVE = STORITE' +
        'V.VRSTA_STORITVE'
      
        '                        and PREMESTITEV.STORITEV_ID = STORITEV.S' +
        'TORITEV_ID'
      '     inner join TARIFA on STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '     left outer join (SELECT TECAJ.VALUTA_ID,'
      '                              case :Tec_prm'
      '                              when 1 then TECAJ.NAK_TEC_EFE'
      '                              when 2 then TECAJ.NAK_TEC_CEK'
      '                              when 3 then TECAJ.SRE_TEC'
      '                              when 4 then TECAJ.PRO_TEC_EFE'
      
        '                              else TECAJ.PRO_TEC_CEK end / TECAJ' +
        '.EM as Tecaj'
      '                         FROM TECAJ'
      
        '                         WHERE TECAJ.TECAJNICA_ID=(SELECT MAX(TE' +
        'CAJNICA_ID)'
      
        '                                                     FROM TECAJN' +
        'ICA'
      
        '                                                    WHERE DAT_VE' +
        'LJ_OD <= :Danes)'
      
        '                         ) T on PREMESTITEV.VALUTA_ID = T.VALUTA' +
        '_ID'
      
        '     inner join PREMESTITEV P on PRIJAVA.PRIJAVA_ID = P.PRIJAVA_' +
        'ID'
      '                             and P.VRSTA_STORITVE = 3'
      '                             and P.STATUS ='#39'A'#39
      
        '     inner join TIP_PROSTOR on P.TIP_PROSTOR_ID = TIP_PROSTOR.TI' +
        'P_PROSTOR_ID'
      
        '                           and P.VRSTA_PROSTORA = TIP_PROSTOR.VR' +
        'STA_PROSTORA'
      'where (GOST.TIP_GOST = :Dom_tuj or '#39'X'#39' = :Dom_tuj)'
      '  and PREMESTITEV.VRSTA_STORITVE = 4'
      '  and PREMESTITEV.VRSTA_PROSTORA = 0'
      
        '  and (STORITEV.KRITERIJ_ID_1 in (:KRITERIJ_replace) or 0 in (:K' +
        'RITERIJ_replace) )'
      
        '  and ( (PREMESTITEV.STATUS = '#39'N'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'B'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'A'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) )'
      '  and trunc(PREMESTITEV.DAT_KON) <> trunc(PREMESTITEV.DAT_ZAC)'
      '  and PREMESTITEV.DAT_KON >= :D_Od'
      '  and Trunc(PREMESTITEV.DAT_ZAC) <= :D_Do'
      '  and PREMESTITEV.PRIJAVLJEN <> '#39'S'#39
      '  and (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat)'
      '  and PRIJAVA.OBRAT_ID >= :OdObrata'
      '  and PRIJAVA.OBRAT_ID <= :DoObrata'
      '  and DATUM.DATUM >= :D_Od'
      '  and DATUM.DATUM <= :D_Do'
      'group by'
      '      PREMESTITEV.STORITEV_ID, STORITEV.NAZIV, TARIFA.NAZIV,'
      
        '      PREMESTITEV.VALUTA_ID,PREMESTITEV.CENA_SIT, PREMESTITEV.CE' +
        'NA_VLT, coalesce(T.TECAJ,1)'
      'order by PREMESTITEV.STORITEV_ID')
    Left = 818
    Top = 144
    ParamData = <
      item
        Name = 'VodilnaValuta'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Danes'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DOM_TUJ'
        ParamType = ptInput
      end
      item
        Name = 'KRITERIJ_replace'
        ParamType = ptInput
      end
      item
        Name = 'D_Od'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'D_Do'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'KAT'
        ParamType = ptInput
      end
      item
        Name = 'ODOBRATA'
        ParamType = ptInput
      end
      item
        Name = 'DOOBRATA'
        ParamType = ptInput
      end>
  end
  object sqlTT_osn_IDNO: TFDQuery
    OnCalcFields = sqlTTCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select cast(KG.IDNO as varchar(50)) as IDNO,'
      
        '--       coalesce(PROSTOR.IDNO_AJPES, H.IDNO_AJPES) || case when' +
        ' PROSTOR.IDNO_AJPES is not null then '#39' '#39' || PROSTOR.OPIS_LEGE en' +
        'd  IDNO,'
      
        '       PREMESTITEV.STORITEV_ID, STORITEV.NAZIV, TARIFA.NAZIV as ' +
        'TARIFA,'
      '       count(distinct PRIJAVA.PRIJAVA_ID) as GOSTOV,'
      
        '       sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,0,1)) as ' +
        'P_oseb,'
      
        '       sum(case when DATUM.DATUM >= trunc(PRIJAVA.DAT_ODH) then ' +
        '0.0 else 1.0 end) as Nocitev,'
      
        '       sum(case when DATUM.DATUM >= trunc(PRIJAVA.DATUM_ODHODA) ' +
        'then 0.0 else 1.0 end) as Kol,'
      
        '       case when PREMESTITEV.VALUTA_ID = :VodilnaValuta then PRE' +
        'MESTITEV.CENA_SIT else PREMESTITEV.CENA_VLT end / coalesce(T.TEC' +
        'AJ,1) CENA'
      'from DATUM,'
      '     PREMESTITEV'
      
        '     inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJ' +
        'AVA_ID'
      '     inner join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        '     inner join STORITEV on PREMESTITEV.VRSTA_STORITVE = STORITE' +
        'V.VRSTA_STORITVE'
      
        '                        and PREMESTITEV.STORITEV_ID = STORITEV.S' +
        'TORITEV_ID'
      '     inner join TARIFA on STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '     left outer join (SELECT TECAJ.VALUTA_ID,'
      '                              case :Tec_prm'
      '                              when 1 then TECAJ.NAK_TEC_EFE'
      '                              when 2 then TECAJ.NAK_TEC_CEK'
      '                              when 3 then TECAJ.SRE_TEC'
      '                              when 4 then TECAJ.PRO_TEC_EFE'
      
        '                              else TECAJ.PRO_TEC_CEK end / TECAJ' +
        '.EM as Tecaj'
      '                         FROM TECAJ'
      
        '                         WHERE TECAJ.TECAJNICA_ID=(SELECT MAX(TE' +
        'CAJNICA_ID)'
      
        '                                                     FROM TECAJN' +
        'ICA'
      
        '                                                    WHERE DAT_VE' +
        'LJ_OD <= :Danes)'
      
        '                         ) T on PREMESTITEV.VALUTA_ID = T.VALUTA' +
        '_ID'
      
        '     inner join PREMESTITEV P on PRIJAVA.PRIJAVA_ID = P.PRIJAVA_' +
        'ID'
      '                             and P.VRSTA_STORITVE = 3'
      '                             and P.STATUS ='#39'A'#39
      
        '     inner join TIP_PROSTOR on P.TIP_PROSTOR_ID = TIP_PROSTOR.TI' +
        'P_PROSTOR_ID'
      
        '                           and P.VRSTA_PROSTORA = TIP_PROSTOR.VR' +
        'STA_PROSTORA'
      
        '--     inner join PROSTOR on P.VRSTA_PROSTORA = PROSTOR.VRSTA_PR' +
        'OSTORA'
      '--                       and P.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '--                       and P.OBRAT_ID = PROSTOR.OBRAT_ID'
      
        '--     inner join HOTEL_STRM_KAT HSK on HSK.KATEGORIJA_ID = TIP_' +
        'PROSTOR.KATEGORIJA_ID'
      
        '--                                  and HSK.STR_MESTO_ID = P.OBR' +
        'AT_ID'
      '--     inner join HOTELI H on H.HOTEL_ID = HSK.HOTEL_ID'
      
        '     inner join (select KNJIGA_GOSTOV.PRIJAVA_ID, KNJIGA_GOSTOV.' +
        'OBRAT_ID, KNJIGA_GOSTOV.IDNO'
      '                   from KNJIGA_GOSTOV'
      
        '                        inner join (select prijava_id, max(KG_AI' +
        ') KG_AI from KNJIGA_GOSTOV'
      
        '                                    group by PRIJAVA_ID) KG on K' +
        'G.PRIJAVA_ID = KNJIGA_GOSTOV.PRIJAVA_ID'
      
        '                                                           and K' +
        'G.KG_AI = KNJIGA_GOSTOV.KG_AI'
      '                 )  KG on KG.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '                      and KG.OBRAT_ID = PRIJAVA.OBRAT_ID'
      'where (GOST.TIP_GOST = :Dom_tuj or '#39'X'#39' = :Dom_tuj)'
      '  and PREMESTITEV.VRSTA_STORITVE = 4'
      '  and PREMESTITEV.VRSTA_PROSTORA = 0'
      
        '  and (STORITEV.KRITERIJ_ID_1 in (:KRITERIJ_replace) or 0 in (:K' +
        'RITERIJ_replace) )'
      
        '  and ( (PREMESTITEV.STATUS = '#39'N'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'B'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'A'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) )'
      '  and trunc(PREMESTITEV.DAT_KON) <> trunc(PREMESTITEV.DAT_ZAC)'
      '  and PREMESTITEV.DAT_KON >= :D_Od'
      '  and Trunc(PREMESTITEV.DAT_ZAC) <= :D_Do'
      '  and PREMESTITEV.PRIJAVLJEN <> '#39'S'#39
      '  and (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat)'
      '  and PREMESTITEV.OBRAT_ID >= :OdObrata'
      '  and PREMESTITEV.OBRAT_ID <= :DoObrata'
      '  and DATUM.DATUM >= :D_Od'
      '  and DATUM.DATUM <= :D_Do'
      'group by cast(KG.IDNO as varchar(50)),'
      
        '--      coalesce(PROSTOR.IDNO_AJPES, H.IDNO_AJPES) || case when ' +
        'PROSTOR.IDNO_AJPES is not null then '#39' '#39' || PROSTOR.OPIS_LEGE end' +
        ','
      '      PREMESTITEV.STORITEV_ID, STORITEV.NAZIV, TARIFA.NAZIV,'
      
        '      PREMESTITEV.VALUTA_ID,PREMESTITEV.CENA_SIT, PREMESTITEV.CE' +
        'NA_VLT, coalesce(T.TECAJ,1)'
      'order by IDNO, PREMESTITEV.STORITEV_ID')
    Left = 882
    Top = 160
    ParamData = <
      item
        Name = 'VodilnaValuta'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Danes'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DOM_TUJ'
        ParamType = ptInput
      end
      item
        Name = 'KRITERIJ_replace'
        ParamType = ptInput
      end
      item
        Name = 'D_Od'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'D_Do'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'KAT'
        ParamType = ptInput
      end
      item
        Name = 'ODOBRATA'
        ParamType = ptInput
      end
      item
        Name = 'DOOBRATA'
        ParamType = ptInput
      end>
  end
end
