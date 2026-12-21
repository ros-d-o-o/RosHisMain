object frmKuhinjaDan: TfrmKuhinjaDan
  Left = 143
  Top = 231
  Caption = 'Kuhinja'
  ClientHeight = 700
  ClientWidth = 1237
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
    Top = 681
    Width = 1237
    Height = 19
    Panels = <>
    ExplicitTop = 680
    ExplicitWidth = 1233
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1237
    Height = 160
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1233
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 1235
      Height = 32
      Align = alTop
      Caption = 'Poro'#269'ilo za kuhinjo'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
      ExplicitWidth = 1231
    end
    object Panel2: TPanel
      Left = 1
      Top = 33
      Width = 1235
      Height = 30
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      ExplicitWidth = 1231
      object Label1: TLabel
        Left = 14
        Top = 8
        Width = 75
        Height = 16
        Alignment = taRightJustify
        Caption = 'Restavracija:'
      end
      object cbRestavracija: TComboBox
        Left = 96
        Top = 5
        Width = 232
        Height = 24
        Style = csDropDownList
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnChange = cbRestavracijaChange
        OnExit = cbRestavracijaExit
      end
    end
    object Panel3: TPanel
      Left = 1
      Top = 63
      Width = 1235
      Height = 56
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 2
      Visible = False
      ExplicitWidth = 1231
      object Label17: TLabel
        Left = 27
        Top = 34
        Width = 63
        Height = 16
        Alignment = taRightJustify
        Caption = 'Kategorija:'
      end
      object Label2: TLabel
        Left = 52
        Top = 7
        Width = 37
        Height = 16
        Alignment = taRightJustify
        Caption = 'Obrat:'
      end
      object Label20: TLabel
        Left = 338
        Top = 7
        Width = 61
        Height = 16
        Caption = 'Do obrata:'
      end
      object cbKategorija: TComboBox
        Left = 96
        Top = 31
        Width = 232
        Height = 24
        Style = csDropDownList
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnChange = cbKategorijaChange
      end
      object cbObratDo: TComboBox
        Left = 400
        Top = 4
        Width = 232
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
        Left = 96
        Top = 4
        Width = 232
        Height = 24
        Style = csDropDownList
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnChange = cbObratOdChange
      end
    end
    object Panel5: TPanel
      Left = 1
      Top = 119
      Width = 1235
      Height = 30
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 3
      ExplicitWidth = 1231
      object Label3: TLabel
        Left = 47
        Top = 7
        Width = 42
        Height = 16
        Alignment = taRightJustify
        Caption = 'Datum:'
      end
      object EditDatum: TMaskEdit
        Left = 96
        Top = 4
        Width = 117
        Height = 24
        AutoSelect = False
        EditMask = '!99/99/0000;1; '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        MaxLength = 10
        ParentFont = False
        TabOrder = 0
        Text = '  .  .    '
        OnExit = EditDatumExit
      end
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 644
    Width = 1237
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 643
    ExplicitWidth = 1233
    DesignSize = (
      1237
      37)
    object btnCancel: TBitBtn
      Left = 1151
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 5
      ExplicitLeft = 1147
    end
    object btnTiskajObr: TBitBtn
      Left = 127
      Top = 6
      Width = 114
      Height = 25
      Caption = '&Tiskaj obroke'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 0
      Visible = False
      OnClick = btnTiskajObrClick
    end
    object BitBtn1: TBitBtn
      Left = 372
      Top = 6
      Width = 117
      Height = 25
      Caption = 'Tiskaj - &Zajtrki'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 2
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 495
      Top = 6
      Width = 114
      Height = 25
      Caption = 'Tiskaj - &Kosila'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 3
      OnClick = BitBtn2Click
    end
    object BitBtn3: TBitBtn
      Left = 615
      Top = 6
      Width = 122
      Height = 25
      Caption = 'Tiskaj - &Ve'#269'erje'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 4
      OnClick = BitBtn3Click
    end
    object BitBtn4: TBitBtn
      Left = 247
      Top = 6
      Width = 119
      Height = 25
      Caption = 'Tiskaj &pregled'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = BitBtn4Click
    end
    object btnTiskaj: TBitBtn
      Left = 8
      Top = 6
      Width = 113
      Height = 25
      Caption = '&Tiskaj poro'#269'ilo'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 6
      OnClick = btnTiskajClick
    end
  end
  object pnlObroki: TPanel
    Left = 0
    Top = 533
    Width = 1237
    Height = 111
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    Visible = False
    ExplicitTop = 532
    ExplicitWidth = 1233
    object Label4: TLabel
      Left = 16
      Top = 4
      Width = 120
      Height = 16
      Caption = 'PREGLED ZAJTRKOV:'
    end
    object Label5: TLabel
      Left = 280
      Top = 4
      Width = 94
      Height = 16
      Caption = 'PREGLED KOSIL:'
    end
    object Label6: TLabel
      Left = 610
      Top = 4
      Width = 107
      Height = 16
      Caption = 'PREGLED VE'#268'ERIJ:'
    end
    object grdZajtrki: TDBGrid
      Left = 8
      Top = 21
      Width = 254
      Height = 84
      BorderStyle = bsNone
      DataSource = dmListe.dsSqlPrijave_obr_Z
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
          FieldName = 'NAZIV'
          Title.Caption = 'Naziv'
          Width = 175
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'KOLICINA'
          Title.Caption = 'Koli'#269'ina'
          Width = 45
          Visible = True
        end>
    end
    object grdKosila: TDBGrid
      Left = 272
      Top = 21
      Width = 319
      Height = 84
      BorderStyle = bsNone
      DataSource = dmListe.dsSqlPrijave_obr_K
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'NAZIV'
          Title.Caption = 'Naziv'
          Width = 175
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'KOLICINA'
          Title.Caption = 'Koli'#269'ina'
          Width = 45
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CENA'
          Title.Caption = 'Cena'
          Visible = True
        end>
    end
    object grdVecerje: TDBGrid
      Left = 602
      Top = 21
      Width = 319
      Height = 84
      BorderStyle = bsNone
      DataSource = dmListe.dsSqlPrijave_obr_V
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'NAZIV'
          Title.Caption = 'Naziv'
          Width = 175
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'KOLICINA'
          Title.Caption = 'Koli'#269'ina'
          Width = 45
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CENA'
          Title.Caption = 'Cena'
          Visible = True
        end>
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 475
    Width = 1237
    Height = 58
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    ExplicitTop = 474
    ExplicitWidth = 1233
    object Label7: TLabel
      Left = 8
      Top = 28
      Width = 109
      Height = 16
      Caption = #352'TEVILO GOSTOV:'
    end
    object Label8: TLabel
      Left = 186
      Top = 28
      Width = 41
      Height = 16
      Caption = 'Zajtrki:'
    end
    object Label9: TLabel
      Left = 341
      Top = 28
      Width = 38
      Height = 16
      Caption = 'Kosila:'
    end
    object Label10: TLabel
      Left = 494
      Top = 28
      Width = 49
      Height = 16
      Caption = 'Ve'#269'erje:'
    end
    object Label11: TLabel
      Left = 228
      Top = 6
      Width = 40
      Height = 16
      Caption = 'Odrasli'
    end
    object Label12: TLabel
      Left = 274
      Top = 6
      Width = 34
      Height = 16
      Caption = 'Otroci'
    end
    object Label13: TLabel
      Left = 380
      Top = 6
      Width = 40
      Height = 16
      Caption = 'Odrasli'
    end
    object Label14: TLabel
      Left = 426
      Top = 6
      Width = 34
      Height = 16
      Caption = 'Otroci'
    end
    object Label15: TLabel
      Left = 544
      Top = 6
      Width = 40
      Height = 16
      Caption = 'Odrasli'
    end
    object Label16: TLabel
      Left = 590
      Top = 6
      Width = 34
      Height = 16
      Caption = 'Otroci'
    end
    object Label18: TLabel
      Left = 720
      Top = 6
      Width = 42
      Height = 16
      Caption = 'Flambe'
    end
    object Label19: TLabel
      Left = 805
      Top = 6
      Width = 29
      Height = 16
      Caption = 'Dieta'
    end
    object SkupajGosti: TEdit
      Left = 118
      Top = 24
      Width = 45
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
      Text = '0'
    end
    object SkupajZ_V: TEdit
      Left = 228
      Top = 24
      Width = 45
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
      Text = '0'
    end
    object SkupajZ_M: TEdit
      Left = 274
      Top = 24
      Width = 45
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
      Text = '0'
    end
    object SkupajK_V: TEdit
      Left = 380
      Top = 24
      Width = 45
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
      Text = '0'
    end
    object SkupajK_M: TEdit
      Left = 426
      Top = 24
      Width = 45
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
      Text = '0'
    end
    object SkupajV_V: TEdit
      Left = 544
      Top = 24
      Width = 45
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
      Text = '0'
    end
    object SkupajV_M: TEdit
      Left = 590
      Top = 24
      Width = 45
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
      Text = '0'
    end
    object SkupFF: TEdit
      Left = 720
      Top = 24
      Width = 45
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
      Text = '0'
    end
    object SkupD: TEdit
      Left = 805
      Top = 24
      Width = 45
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 8
      Text = '0'
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 160
    Width = 1237
    Height = 315
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    OnEnter = cxGrid1Enter
    ExplicitWidth = 1233
    ExplicitHeight = 314
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsKuhinja
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnGrouping = False
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsView.GroupByBox = False
      object cxGrid1DBTableView1OBRAT_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_ID'
        Visible = False
      end
      object cxGrid1DBTableView1OBRAT: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT'
        Width = 215
      end
      object cxGrid1DBTableView1PRIJAVA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PRIJAVA_ID'
        Visible = False
      end
      object cxGrid1DBTableView1PROSTOR_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PROSTOR_ID'
        Width = 60
      end
      object cxGrid1DBTableView1IMEGOSTA: TcxGridDBColumn
        DataBinding.FieldName = 'IMEGOSTA'
        Width = 200
      end
      object cxGrid1DBTableView1STATUS_G: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS_G'
        Width = 80
      end
      object cxGrid1DBTableView1DRZAVA: TcxGridDBColumn
        DataBinding.FieldName = 'DRZAVA'
        Width = 45
      end
      object cxGrid1DBTableView1SKUPINA: TcxGridDBColumn
        DataBinding.FieldName = 'SKUPINA'
        Width = 200
      end
      object cxGrid1DBTableView1DATUMPRIH: TcxGridDBColumn
        DataBinding.FieldName = 'DATUMPRIH'
        Width = 100
      end
      object cxGrid1DBTableView1DATUMODH: TcxGridDBColumn
        DataBinding.FieldName = 'DATUMODH'
        Width = 100
      end
      object cxGrid1DBTableView1DAT_ROJSTVA: TcxGridDBColumn
        DataBinding.FieldName = 'DAT_ROJSTVA'
        Visible = False
      end
      object cxGrid1DBTableView1RojstniDan: TcxGridDBColumn
        DataBinding.FieldName = 'RojstniDan'
        Width = 75
      end
      object cxGrid1DBTableView1Otrok: TcxGridDBColumn
        DataBinding.FieldName = 'Otrok'
        Width = 44
      end
      object cxGrid1DBTableView1TIP_OBROK_P: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_OBROK_P'
        Width = 70
      end
      object cxGrid1DBTableView1TIP_OBROK_O: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_OBROK_O'
        Width = 70
      end
      object cxGrid1DBTableView1Z: TcxGridDBColumn
        DataBinding.FieldName = 'Z'
        Width = 55
      end
      object cxGrid1DBTableView1URA_Z: TcxGridDBColumn
        DataBinding.FieldName = 'URA_Z'
        Width = 50
      end
      object cxGrid1DBTableView1TIP_OBROKA_Z: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_OBROKA_Z'
        Width = 80
      end
      object cxGrid1DBTableView1K: TcxGridDBColumn
        DataBinding.FieldName = 'K'
        Width = 55
      end
      object cxGrid1DBTableView1URA_K: TcxGridDBColumn
        DataBinding.FieldName = 'URA_K'
        Width = 50
      end
      object cxGrid1DBTableView1TIP_OBROKA_K: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_OBROKA_K'
        Width = 80
      end
      object cxGrid1DBTableView1V: TcxGridDBColumn
        DataBinding.FieldName = 'V'
        Width = 55
      end
      object cxGrid1DBTableView1URA_V: TcxGridDBColumn
        DataBinding.FieldName = 'URA_V'
        Width = 50
      end
      object cxGrid1DBTableView1TIP_OBROKA_V: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_OBROKA_V'
        Width = 80
      end
      object cxGrid1DBTableView1KUHINJA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'KUHINJA_ID'
        Visible = False
      end
      object cxGrid1DBTableView1OBRAT_Z: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_Z'
        Width = 160
      end
      object cxGrid1DBTableView1KUHINJA_ID_K: TcxGridDBColumn
        DataBinding.FieldName = 'KUHINJA_ID_K'
        Visible = False
      end
      object cxGrid1DBTableView1OBRAT_K: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_K'
        Width = 160
      end
      object cxGrid1DBTableView1KUHINJA_ID_V: TcxGridDBColumn
        DataBinding.FieldName = 'KUHINJA_ID_V'
        Visible = False
      end
      object cxGrid1DBTableView1OBRAT_V: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_V'
        Width = 160
      end
      object cxGrid1DBTableView1TIP_PROSTOR_ID: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_PROSTOR_ID'
        Visible = False
      end
      object cxGrid1DBTableView1DIETAOPIS: TcxGridDBColumn
        DataBinding.FieldName = 'DIETAOPIS'
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object sql_obr_V_osn: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT PRIJAVA_OBROKI.STORITEV_ID_V, STORITEV.NAZIV,'
      '       SUM(PRIJAVA_OBROKI.KOLICINA_V) as Kolicina,'
      '       null as CENA'
      'FROM PRIJAVA_OBROKI, PROSTOR, TIP_PROSTOR, STORITEV'
      'WHERE (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA and'
      '      PRIJAVA_OBROKI.PROSTOR_ID = PROSTOR.PROSTOR_ID and'
      '      PRIJAVA_OBROKI.OBRAT_ID = PROSTOR.OBRAT_ID and'
      '      PRIJAVA_OBROKI.STORITEV_ID_V = STORITEV.STORITEV_ID(+) AND'
      '      STORITEV.VRSTA_STORITVE = 2 AND'
      '      PRIJAVA_OBROKI.KOLICINA_V <> 0 AND'
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat AND'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat AND'
      '      PRIJAVA_OBROKI.DATUM = :Datum AND'
      '      nvl(PRIJAVA_OBROKI.REZERVACIJA_ID,0) = 0'
      'GROUP BY PRIJAVA_OBROKI.STORITEV_ID_V, STORITEV.NAZIV'
      'union all'
      'select PREMESTITEV.STORITEV_ID as STORITEV_ID_V, STORITEV.NAZIV,'
      '       SUM(PREMESTITEV.KOLICINA) as Kolicina, '
      #9'   PREMESTITEV.CENA_SIT as CENA'
      'from PREMESTITEV, STORITEV, PROSTOR, TIP_PROSTOR,'
      '     (select PRIJAVA_ID, PROSTOR_ID '
      #9'    from PREMESTITEV'
      '       where VRSTA_STORITVE=3'
      #9'     and STATUS='#39'A'#39') P'
      'where (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA and'
      '      P.PROSTOR_ID = PROSTOR.PROSTOR_ID and'
      '      PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID and'
      '      PREMESTITEV.PRIJAVA_ID = P.PRIJAVA_ID AND'
      '      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID AND'
      '      PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE AND'
      #9'    STORITEV.TIP_OBROK = '#39'V'#39' AND'
      '      PREMESTITEV.VRSTA_STORITVE = 5 AND'
      '      PREMESTITEV.OBRAT_ID >= :OdObrat AND'
      '      PREMESTITEV.OBRAT_ID <= :DoObrat AND'
      '      PREMESTITEV.DAT_ZAC >= :DATUM AND'
      '      PREMESTITEV.DAT_ZAC < :DATUM + 1'
      
        'group by PREMESTITEV.STORITEV_ID, STORITEV.NAZIV,PREMESTITEV.CEN' +
        'A_SIT'
      '')
    Left = 878
    Top = 34
    ParamData = <
      item
        Name = 'Kat'
        DataType = ftInteger
        FDDataType = dtInt32
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35815d
      end>
    object sql_obr_V_osnSTORITEV_ID_V: TFloatField
      FieldName = 'STORITEV_ID_V'
    end
    object sql_obr_V_osnNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sql_obr_V_osnKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sql_obr_V_osnCENA: TFloatField
      FieldName = 'CENA'
    end
  end
  object sql_obr_K_osn: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT PRIJAVA_OBROKI.STORITEV_ID_K, STORITEV.NAZIV,'
      '       SUM(PRIJAVA_OBROKI.KOLICINA_K) as Kolicina,'
      '       null as CENA'
      'FROM PRIJAVA_OBROKI, PROSTOR, TIP_PROSTOR, STORITEV'
      'WHERE (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA and'
      '      PRIJAVA_OBROKI.PROSTOR_ID = PROSTOR.PROSTOR_ID and'
      '      PRIJAVA_OBROKI.OBRAT_ID = PROSTOR.OBRAT_ID and'
      '      PRIJAVA_OBROKI.STORITEV_ID_K = STORITEV.STORITEV_ID(+) AND'
      '      STORITEV.VRSTA_STORITVE = 2 AND'
      '      PRIJAVA_OBROKI.KOLICINA_K <> 0 AND'
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat AND'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat AND'
      '      PRIJAVA_OBROKI.DATUM = :Datum AND'
      '      nvl(PRIJAVA_OBROKI.REZERVACIJA_ID,0) = 0'
      'GROUP BY PRIJAVA_OBROKI.STORITEV_ID_K, STORITEV.NAZIV'
      'union all'
      'select PREMESTITEV.STORITEV_ID as STORITEV_ID_K, STORITEV.NAZIV,'
      '       SUM(PREMESTITEV.KOLICINA) as Kolicina,'
      '       PREMESTITEV.CENA_SIT as CENA'
      'from PREMESTITEV, STORITEV, PROSTOR, TIP_PROSTOR,'
      '     (select PRIJAVA_ID, PROSTOR_ID'
      #9'    from PREMESTITEV'
      '       where VRSTA_STORITVE=3'
      #9'     and STATUS='#39'A'#39') P'
      'where (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA and'
      '      P.PROSTOR_ID = PROSTOR.PROSTOR_ID and'
      '      PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID and'
      '      PREMESTITEV.PRIJAVA_ID = P.PRIJAVA_ID AND'
      '      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID AND'
      '      PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE AND'
      '      STORITEV.TIP_OBROK = '#39'K'#39' AND'
      '      PREMESTITEV.VRSTA_STORITVE = 5 AND'
      '      PREMESTITEV.OBRAT_ID >= :OdObrat AND'
      '      PREMESTITEV.OBRAT_ID <= :DoObrat AND'
      '      PREMESTITEV.DAT_ZAC >= :DATUM AND'
      '      PREMESTITEV.DAT_ZAC < :DATUM + 1'
      
        'group by PREMESTITEV.STORITEV_ID, STORITEV.NAZIV,PREMESTITEV.CEN' +
        'A_SIT'
      '')
    Left = 800
    Top = 34
    ParamData = <
      item
        Name = 'Kat'
        DataType = ftInteger
        FDDataType = dtInt32
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35815d
      end>
    object FloatField1: TFloatField
      FieldName = 'STORITEV_ID_V'
    end
    object StringField1: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object FloatField2: TFloatField
      FieldName = 'KOLICINA'
    end
    object FloatField3: TFloatField
      FieldName = 'CENA'
    end
  end
  object sqlKuhinja: TFDQuery
    OnCalcFields = sqlKuhinjaCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select OBRAT_ID,'
      '       OBRAT,'
      '       PRIJAVA_ID,'
      '       PROSTOR_ID,'
      '       ImeGosta,'
      '       DatumPrih,'
      '       DatumOdh,'
      '       DAT_ROJSTVA,'
      '       Drzava,'
      '       STATUS_G,'
      '       Skupina,'
      '       TIP_OBROK_P, TIP_OBROK_O,'
      
        '       case when Z<>0 AND coalesce(URA_Z,0)>0 then '#39'Zaj.'#39'||URA_Z' +
        ' end as Ura_Z,'
      
        '       case when K<>0 AND coalesce(URA_K,0)>0 then '#39'Kos.'#39'||URA_K' +
        ' end as Ura_K,'
      
        '       case when V<>0 AND coalesce(URA_V,0)>0 then '#39'Ve'#269'.'#39'||URA_V' +
        ' end as Ura_V,'
      '       Z,'
      '       K,'
      '       V,'
      '       case when Z=0 then null else KUHINJA_ID end KUHINJA_ID,'
      
        '       case when K=0 then null else KUHINJA_ID_K end KUHINJA_ID_' +
        'K,'
      
        '       case when V=0 then null else KUHINJA_ID_V end KUHINJA_ID_' +
        'V,'
      '       case when Z=0 then null else OBRAT_Z end OBRAT_Z,'
      '       case when K=0 then null else OBRAT_K end OBRAT_K,'
      '       case when V=0 then null else OBRAT_V end OBRAT_V,'
      
        '       case when Z=0 then null else TIP_OBROKA_Z end TIP_OBROKA_' +
        'Z,'
      
        '       case when K=0 then null else TIP_OBROKA_K end TIP_OBROKA_' +
        'K,'
      
        '       case when V=0 then null else TIP_OBROKA_V end TIP_OBROKA_' +
        'V,'
      '  '#9'   cast(null as char(30)) DietaOpis,'
      '       TIP_PROSTOR_ID'
      'from ('
      'with PRIJ as ('
      'select distinct'
      '       OBRAT_ID,'
      '       DATUM,'
      '       PRIJAVA_ID,'
      '       PROSTOR_ID,'
      '       OBROKI,'
      '       KUHINJA_ID,'
      '       KUHINJA_ID_K,'
      '       KUHINJA_ID_V,'
      '       CENIK_AI'
      'from ('
      'select PR.OBRAT_ID,'
      '       PR.DAT_ZAC as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      'union all'
      'select PR.OBRAT_ID,'
      '       PR.DAT_KON as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      '     inner join PRIJAVA P on P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and P.DAT_ODH = PR.DAT_KON'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      ') P'
      ')'
      'select PR.OBRAT_ID,'
      '       HOTEL.NAZIV OBRAT,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       GOST.NAZIV as ImeGosta,'
      '       PRIJAVA.DAT_PRI as DatumPrih,'
      '       PRIJAVA.DAT_ODH as DatumOdh,'
      '       GOST.DAT_ROJSTVA,'
      '       DRZAVA.OZNAKA as Drzava,'
      
        '       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' t' +
        'hen null else STATUS_GOSTA.NAZIV end as STATUS_G,'
      '       PARTNER.NAZIV as Skupina,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.URA_Z, PRIJAVA.URA_K, PRIJAVA.URA_V,'
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39
      '                 then cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'K'#39' or PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '            end'
      '            + coalesce(DS.KOLICINA_Z,0) Z,'
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39
      '                 then cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'K'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '            end'
      '            + coalesce(DS.KOLICINA_K,0) K,'
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39' or PRIJAVA.TIP_OBROK_P='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      '            then case when PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '            end'
      '            + coalesce(DS.KOLICINA_V,0) V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else co' +
        'alesce(PR.KUHINJA_ID,   SK_Z.STR_MESTO_ID) end as KUHINJA_ID,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else co' +
        'alesce(PR.KUHINJA_ID_K, SK_K.STR_MESTO_ID) end as KUHINJA_ID_K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else co' +
        'alesce(PR.KUHINJA_ID_V, SK_V.STR_MESTO_ID) end as KUHINJA_ID_V,'
      '       SM_Z.NAZIV OBRAT_Z,'
      '       SM_K.NAZIV OBRAT_K,'
      '       SM_V.NAZIV OBRAT_V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end as TIP_OBROKA_Z,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'V,'
      '       TIP_PROSTOR.TIP_PROSTOR_ID'
      'from PRIJ PR'
      '       inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '       left outer join (select PR.PRIJAVA_ID,'
      '                               S.TIP_OBROKA as TIP_OBROKA,'
      
        '                               sum(case when PR.OBLIKA_STORITVE=' +
        '1 and (SUBSTR(PR.OBROKI,1,1)) > 0 then 1 else 0 end) as DODATNI_' +
        'Z,'
      
        '                               sum(case when PR.OBLIKA_STORITVE=' +
        '1 and (SUBSTR(PR.OBROKI,2,1)) > 0 then 1 else 0 end) as DODATNI_' +
        'K,'
      
        '                               sum(case when PR.OBLIKA_STORITVE=' +
        '1 and (SUBSTR(PR.OBROKI,3,1)) > 0 then 1 else 0 end) as DODATNI_' +
        'V,'
      
        '                               sum(case when PR.OBLIKA_STORITVE=' +
        '0 and (SUBSTR(PR.OBROKI,1,1)) > 0 then PR.KOLICINA else 0 end) a' +
        's KOLICINA_Z,'
      
        '                               sum(case when PR.OBLIKA_STORITVE=' +
        '0 and (SUBSTR(PR.OBROKI,2,1)) > 0 then PR.KOLICINA else 0 end) a' +
        's KOLICINA_K,'
      
        '                               sum(case when PR.OBLIKA_STORITVE=' +
        '0 and (SUBSTR(PR.OBROKI,3,1)) > 0 then PR.KOLICINA else 0 end) a' +
        's KOLICINA_V,'
      
        '                               --sum(case when (SUBSTR(PR.OBROKI' +
        ',1,1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.KO' +
        'LICINA end else 0 end) as KOLICINA_Z,'
      
        '                               --sum(case when (SUBSTR(PR.OBROKI' +
        ',2,1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.KO' +
        'LICINA end else 0 end) as KOLICINA_K,'
      
        '                               --sum(case when (SUBSTR(PR.OBROKI' +
        ',3,1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.KO' +
        'LICINA end else 0 end) as KOLICINA_V,'
      
        '                               max(PR.KUHINJA_ID) KUHINJA_ID, ma' +
        'x(PR.KUHINJA_ID_K) KUHINJA_ID_K, max(PR.KUHINJA_ID_V) KUHINJA_ID' +
        '_V'
      '                        from PREMESTITEV PR'
      
        '                             left outer join STORITEV S on S.STO' +
        'RITEV_ID = PR.STORITEV_ID'
      
        '                                                     AND S.VRSTA' +
        '_STORITVE = PR.VRSTA_STORITVE'
      '                        where PR.VRSTA_STORITVE = 5'
      '                          and coalesce(PR.OBROKI,'#39' '#39') <> '#39' '#39
      
        '                          and :Datum between Trunc(PR.DAT_ZAC) a' +
        'nd trunc(PR.DAT_KON)'
      
        '                          --and ((PR.OBLIKA_STORITVE=1 and S.TIP' +
        '_OBROK='#39'Z'#39'  and :Datum between Trunc(PR.DAT_ZAC)+1 and trunc(PR.' +
        'DAT_KON)) or'
      
        '                          --     (PR.OBLIKA_STORITVE=1 and S.TIP' +
        '_OBROK<>'#39'Z'#39' and :Datum between Trunc(PR.DAT_ZAC) and trunc(PR.DA' +
        'T_KON)-1) or'
      
        '                          --     (PR.OBLIKA_STORITVE=0 and :Datu' +
        'm between Trunc(PR.DAT_ZAC) and trunc(PR.DAT_KON)) )'
      
        '                        group by PR.PRIJAVA_ID,S.TIP_OBROKA) DS ' +
        'on DS.PRIJAVA_ID = PR.PRIJAVA_ID'
      '       left outer join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        '       left outer join DRZAVA on DRZAVA.DRZAVA_ID = GOST.DRZAVA_' +
        'ID'
      
        '       left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA' +
        '_ID = GOST.STALNOST'
      
        '       left outer join PARTNER on PARTNER.PARTNER_ID = PRIJAVA.S' +
        'KUPINA_ID'
      '       inner join PROSTOR on PROSTOR.PROSTOR_ID = PR.PROSTOR_ID'
      '                         and PROSTOR.OBRAT_ID = PR.OBRAT_ID'
      
        '       inner join TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = PR' +
        'OSTOR.TIP_PROSTOR_ID'
      
        '                             and TIP_PROSTOR.VRSTA_PROSTORA = PR' +
        'OSTOR.VRSTA_PROSTORA'
      
        '                             and (TIP_PROSTOR.KATEGORIJA_ID=:Kat' +
        ' OR 0=:Kat )'
      
        '     left outer join (select C.CENIK_AI, MIN(CS.STORITEV_ID) OBR' +
        'OK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_Z,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_K,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_V'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      '                     ) OBROKI on OBROKI.CENIK_AI = PR.CENIK_AI'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else coalesce(PR.KU' +
        'HINJA_ID,   SK_Z.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else coalesce(PR.KU' +
        'HINJA_ID_K, SK_K.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else coalesce(PR.KU' +
        'HINJA_ID_V, SK_V.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO HOTEL on HOTEL.STR_MESTO_ID = PR.' +
        'OBRAT_ID'
      'where PR.OBRAT_ID >= :OdObrat'
      '  and PR.OBRAT_ID <= :DoObrat'
      '  and PR.DATUM >= :Datum'
      '  and PR.DATUM <= :Datum'
      ')')
    Left = 624
    Top = 80
    ParamData = <
      item
        Name = 'DATUM'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'KAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ODOBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOOBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlKuhinjaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      Visible = False
    end
    object sqlKuhinjaOBRAT: TStringField
      DisplayLabel = 'Obrat'
      FieldName = 'OBRAT'
      Origin = 'OBRAT'
      Size = 30
    end
    object sqlKuhinjaPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
      Visible = False
    end
    object sqlKuhinjaPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
    end
    object sqlKuhinjaIMEGOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'IMEGOSTA'
      Origin = 'IMEGOSTA'
      Size = 50
    end
    object sqlKuhinjaSTATUS_G: TStringField
      DisplayLabel = 'Status g.'
      FieldName = 'STATUS_G'
      Origin = 'STATUS_G'
      Size = 30
    end
    object sqlKuhinjaDRZAVA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      FieldName = 'DRZAVA'
      Origin = 'DRZAVA'
      Size = 5
    end
    object sqlKuhinjaSKUPINA: TStringField
      DisplayLabel = 'Skupina'
      FieldName = 'SKUPINA'
      Origin = 'SKUPINA'
      Size = 80
    end
    object sqlKuhinjaDATUMPRIH: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'DATUMPRIH'
      Origin = 'DATUMPRIH'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlKuhinjaDATUMODH: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'DATUMODH'
      Origin = 'DATUMODH'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlKuhinjaDAT_ROJSTVA: TDateTimeField
      FieldName = 'DAT_ROJSTVA'
      Origin = 'DAT_ROJSTVA'
      Visible = False
    end
    object sqlKuhinjaRojstniDan: TStringField
      DisplayLabel = 'Rojstni dan'
      FieldKind = fkCalculated
      FieldName = 'RojstniDan'
      Calculated = True
    end
    object sqlKuhinjaOtrok: TStringField
      FieldKind = fkCalculated
      FieldName = 'Otrok'
      Calculated = True
    end
    object sqlKuhinjaTIP_OBROK_P: TStringField
      DisplayLabel = 'Za'#269'.Obrok'
      FieldName = 'TIP_OBROK_P'
      Origin = 'TIP_OBROK_P'
      Size = 1
    end
    object sqlKuhinjaTIP_OBROK_O: TStringField
      DisplayLabel = 'Kon'#269'.obrok'
      FieldName = 'TIP_OBROK_O'
      Origin = 'TIP_OBROK_O'
      Size = 1
    end
    object sqlKuhinjaZ: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Zajtrk'
      FieldName = 'Z'
      Origin = 'Z'
    end
    object sqlKuhinjaURA_Z: TStringField
      DisplayLabel = 'Termin'
      FieldName = 'URA_Z'
      Origin = 'URA_Z'
      Size = 44
    end
    object sqlKuhinjaTIP_OBROKA_Z: TStringField
      DisplayLabel = 'Tip - zajtrk'
      FieldName = 'TIP_OBROKA_Z'
      Origin = 'TIP_OBROKA_Z'
    end
    object sqlKuhinjaK: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Kosilo'
      FieldName = 'K'
      Origin = 'K'
    end
    object sqlKuhinjaURA_K: TStringField
      DisplayLabel = 'Termin'
      FieldName = 'URA_K'
      Origin = 'URA_K'
      Size = 44
    end
    object sqlKuhinjaTIP_OBROKA_K: TStringField
      DisplayLabel = 'Tip - kosilo'
      FieldName = 'TIP_OBROKA_K'
      Origin = 'TIP_OBROKA_K'
    end
    object sqlKuhinjaV: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Ve'#269'erja'
      FieldName = 'V'
      Origin = 'V'
    end
    object sqlKuhinjaURA_V: TStringField
      DisplayLabel = 'Termin'
      FieldName = 'URA_V'
      Origin = 'URA_V'
      Size = 44
    end
    object sqlKuhinjaTIP_OBROKA_V: TStringField
      DisplayLabel = 'Tip - ve'#269'erja'
      FieldName = 'TIP_OBROKA_V'
      Origin = 'TIP_OBROKA_V'
    end
    object sqlKuhinjaKUHINJA_ID: TFloatField
      FieldName = 'KUHINJA_ID'
      Origin = 'KUHINJA_ID'
      Visible = False
    end
    object sqlKuhinjaOBRAT_Z: TStringField
      DisplayLabel = 'SM - Zajtrk'
      FieldName = 'OBRAT_Z'
      Origin = 'OBRAT_Z'
      Size = 30
    end
    object sqlKuhinjaKUHINJA_ID_K: TFloatField
      FieldName = 'KUHINJA_ID_K'
      Origin = 'KUHINJA_ID_K'
      Visible = False
    end
    object sqlKuhinjaOBRAT_K: TStringField
      DisplayLabel = 'SM - Kosilo'
      FieldName = 'OBRAT_K'
      Origin = 'OBRAT_K'
      Size = 30
    end
    object sqlKuhinjaKUHINJA_ID_V: TFloatField
      FieldName = 'KUHINJA_ID_V'
      Origin = 'KUHINJA_ID_V'
      Visible = False
    end
    object sqlKuhinjaOBRAT_V: TStringField
      DisplayLabel = 'SM - Ve'#269'erja'
      FieldName = 'OBRAT_V'
      Origin = 'OBRAT_V'
      Size = 30
    end
    object sqlKuhinjaTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      Origin = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object sqlKuhinjaDIETAOPIS: TStringField
      DisplayLabel = 'Dieta'
      FieldName = 'DIETAOPIS'
      Origin = 'DIETAOPIS'
      FixedChar = True
      Size = 30
    end
  end
  object dsKuhinja: TDataSource
    DataSet = sqlKuhinja
    Left = 696
    Top = 80
  end
  object sqlKuhinja_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select OBRAT_ID,'
      '       OBRAT,'
      '       PRIJAVA_ID,'
      '       PROSTOR_ID,'
      '       ImeGosta,'
      '       DatumPrih,'
      '       DatumOdh,'
      '       DAT_ROJSTVA,'
      '       Drzava,'
      '       STATUS_G,'
      '       Skupina,'
      '       TIP_OBROK_P, TIP_OBROK_O,'
      
        '       case when Z<>0 AND coalesce(URA_Z,0)>0 then '#39'Zaj.'#39'||URA_Z' +
        ' end as Ura_Z,'
      
        '       case when K<>0 AND coalesce(URA_K,0)>0 then '#39'Kos.'#39'||URA_K' +
        ' end as Ura_K,'
      
        '       case when V<>0 AND coalesce(URA_V,0)>0 then '#39'Ve'#269'.'#39'||URA_V' +
        ' end as Ura_V,'
      '       Z,'
      '       K,'
      '       V,'
      '       case when Z=0 then null else KUHINJA_ID end KUHINJA_ID,'
      
        '       case when K=0 then null else KUHINJA_ID_K end KUHINJA_ID_' +
        'K,'
      
        '       case when V=0 then null else KUHINJA_ID_V end KUHINJA_ID_' +
        'V,'
      '       case when Z=0 then null else OBRAT_Z end OBRAT_Z,'
      '       case when K=0 then null else OBRAT_K end OBRAT_K,'
      '       case when V=0 then null else OBRAT_V end OBRAT_V,'
      
        '       case when Z=0 then null else TIP_OBROKA_Z end TIP_OBROKA_' +
        'Z,'
      
        '       case when K=0 then null else TIP_OBROKA_K end TIP_OBROKA_' +
        'K,'
      
        '       case when V=0 then null else TIP_OBROKA_V end TIP_OBROKA_' +
        'V,'
      '  '#9'   cast(null as char(30)) DietaOpis,'
      '       TIP_PROSTOR_ID'
      'from ('
      'with PRIJ as ('
      'select distinct'
      '       OBRAT_ID,'
      '       DATUM,'
      '       PRIJAVA_ID,'
      '       PROSTOR_ID,'
      '       OBROKI,'
      '       KUHINJA_ID,'
      '       KUHINJA_ID_K,'
      '       KUHINJA_ID_V,'
      '       CENIK_AI'
      'from ('
      'select PR.OBRAT_ID,'
      '       PR.DAT_ZAC as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      '  and PR.PRIJAVLJEN <> '#39'S'#39
      'union all'
      'select PR.OBRAT_ID,'
      '       PR.DAT_KON as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      '     inner join PRIJAVA P on P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and P.DAT_ODH = PR.DAT_KON'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      '  and PR.PRIJAVLJEN <> '#39'S'#39
      ') P'
      ')'
      'select PR.OBRAT_ID,'
      '       HOTEL.NAZIV OBRAT,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       GOST.NAZIV as ImeGosta,'
      '       PRIJAVA.DAT_PRI as DatumPrih,'
      '       PRIJAVA.DAT_ODH as DatumOdh,'
      '       GOST.DAT_ROJSTVA,'
      '       DRZAVA.OZNAKA as Drzava,'
      
        '       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' t' +
        'hen null else STATUS_GOSTA.NAZIV end as STATUS_G,'
      '       PARTNER.NAZIV as Skupina,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.URA_Z, PRIJAVA.URA_K, PRIJAVA.URA_V,'
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,1,1) as number) --+ ' +
        'coalesce(DS.DODATNI_Z,0)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'K'#39' or PRIJAVA.TIP_OBROK_O='#39'V'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,1,1) as number) --+ ' +
        'coalesce(DS.DODATNI_Z,0)'
      '                 else 0'
      '                 end'
      
        '            else cast(SUBSTR(PR.OBROKI,1,1) as number) --+ coale' +
        'sce(DS.DODATNI_Z,0)'
      '            end'
      
        '            + coalesce(DS.DODATNI_Z,0) + coalesce(DS.KOLICINA_Z,' +
        '0) Z,'
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,2,1) as number) --+ ' +
        'coalesce(DS.DODATNI_K,0)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'K'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'V'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,2,1) as number) --+ ' +
        'coalesce(DS.DODATNI_K,0)'
      '                 else 0'
      '                 end'
      
        '            else cast(SUBSTR(PR.OBROKI,2,1) as number) --+ coale' +
        'sce(DS.DODATNI_K,0)'
      '            end'
      
        '            + coalesce(DS.DODATNI_K,0) + coalesce(DS.KOLICINA_K,' +
        '0) K,'
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39' or PRIJAVA.TIP_OBROK_P='#39'V'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,3,1) as number) --+ ' +
        'coalesce(DS.DODATNI_V,0)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      '            then case when PRIJAVA.TIP_OBROK_O='#39'V'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,3,1) as number) --+ ' +
        'coalesce(DS.DODATNI_V,0)'
      '                 else 0'
      '                 end'
      
        '            else cast(SUBSTR(PR.OBROKI,3,1) as number) --+ coale' +
        'sce(DS.DODATNI_V,0)'
      '            end'
      
        '            + coalesce(DS.DODATNI_V,0) + coalesce(DS.KOLICINA_V,' +
        '0) V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else co' +
        'alesce(PR.KUHINJA_ID,   SK_Z.STR_MESTO_ID) end as KUHINJA_ID,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else co' +
        'alesce(PR.KUHINJA_ID_K, SK_K.STR_MESTO_ID) end as KUHINJA_ID_K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else co' +
        'alesce(PR.KUHINJA_ID_V, SK_V.STR_MESTO_ID) end as KUHINJA_ID_V,'
      '       SM_Z.NAZIV OBRAT_Z,'
      '       SM_K.NAZIV OBRAT_K,'
      '       SM_V.NAZIV OBRAT_V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end as TIP_OBROKA_Z,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'V,'
      '       TIP_PROSTOR.TIP_PROSTOR_ID'
      'from PRIJ PR'
      '       inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '       left outer join ('
      '                        select PR.PRIJAVA_ID,'
      '                               S.TIP_OBROKA as TIP_OBROKA,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,1' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=0 then PR.KOLICINA wh' +
        'en DATUM.Datum between Trunc(PR.DAT_ZAC)+1 and trunc(PR.DAT_KON)' +
        ' then 1 else 0 end else 0 end) as KOLICINA_Z,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,2' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=0 then PR.KOLICINA wh' +
        'en DATUM.Datum between Trunc(PR.DAT_ZAC) and trunc(PR.DAT_KON)-1' +
        ' then 1 else 0 end else 0 end) as KOLICINA_K,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,3' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=0 then PR.KOLICINA wh' +
        'en DATUM.Datum between Trunc(PR.DAT_ZAC) and trunc(PR.DAT_KON)-1' +
        ' then 1 else 0 end else 0 end) as KOLICINA_V,'
      
        '                               0.0 DODATNI_Z, 0.0 DODATNI_K, 0.0' +
        ' DODATNI_V,'
      
        '                               max(case when (SUBSTR(PR.OBROKI,1' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=0 then PR.KUHINJA_ID ' +
        'when DATUM.Datum between Trunc(PR.DAT_ZAC)+1 and trunc(PR.DAT_KO' +
        'N) then PR.KUHINJA_ID else 0 end else 0 end) as KUHINJA_ID,'
      
        '                               max(case when (SUBSTR(PR.OBROKI,2' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=0 then PR.KUHINJA_ID_' +
        'K when DATUM.Datum between Trunc(PR.DAT_ZAC) and trunc(PR.DAT_KO' +
        'N)-1 then PR.KUHINJA_ID_K else 0 end else 0 end) as KUHINJA_ID_K' +
        ','
      
        '                               max(case when (SUBSTR(PR.OBROKI,3' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=0 then PR.KUHINJA_ID_' +
        'V when DATUM.Datum between Trunc(PR.DAT_ZAC) and trunc(PR.DAT_KO' +
        'N)-1 then PR.KUHINJA_ID_V else 0 end else 0 end) as KUHINJA_ID_V'
      '                        from DATUM, PREMESTITEV PR'
      
        '                             left outer join STORITEV S on S.STO' +
        'RITEV_ID = PR.STORITEV_ID'
      
        '                                                     AND S.VRSTA' +
        '_STORITVE = PR.VRSTA_STORITVE'
      '                        where PR.VRSTA_STORITVE = 5'
      '                          and coalesce(PR.OBROKI,'#39' '#39') <> '#39' '#39
      
        '                          and DATUM.Datum between Trunc(PR.DAT_Z' +
        'AC) and trunc(PR.DAT_KON)'
      '                          and DATUM.DATUM = :Datum'
      '                        group by PR.PRIJAVA_ID,S.TIP_OBROKA'
      '                        ) DS on DS.PRIJAVA_ID = PR.PRIJAVA_ID'
      '       left outer join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        '       left outer join DRZAVA on DRZAVA.DRZAVA_ID = GOST.DRZAVA_' +
        'ID'
      
        '       left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA' +
        '_ID = GOST.STALNOST'
      
        '       left outer join PARTNER on PARTNER.PARTNER_ID = PRIJAVA.S' +
        'KUPINA_ID'
      '       inner join PROSTOR on PROSTOR.PROSTOR_ID = PR.PROSTOR_ID'
      '                         and PROSTOR.OBRAT_ID = PR.OBRAT_ID'
      
        '       inner join TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = PR' +
        'OSTOR.TIP_PROSTOR_ID'
      
        '                             and TIP_PROSTOR.VRSTA_PROSTORA = PR' +
        'OSTOR.VRSTA_PROSTORA'
      
        '                             and (TIP_PROSTOR.KATEGORIJA_ID=:Kat' +
        ' OR 0=:Kat )'
      
        '     left outer join (select C.CENIK_AI, MIN(CS.STORITEV_ID) OBR' +
        'OK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_Z,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_K,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_V'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE in (2,5)'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      
        '                                              and (CS.VRSTA_STOR' +
        'ITVE =2 or STORITEV.OBROKI is not null)'
      '                      group by C.CENIK_AI'
      '                     ) OBROKI on OBROKI.CENIK_AI = PR.CENIK_AI'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else coalesce(PR.KU' +
        'HINJA_ID,   SK_Z.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else coalesce(PR.KU' +
        'HINJA_ID_K, SK_K.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else coalesce(PR.KU' +
        'HINJA_ID_V, SK_V.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO HOTEL on HOTEL.STR_MESTO_ID = PR.' +
        'OBRAT_ID'
      'where PR.OBRAT_ID >= :OdObrat'
      '  and PR.OBRAT_ID <= :DoObrat'
      '  and PR.DATUM >= :Datum'
      '  and PR.DATUM <= :Datum'
      ')')
    Left = 768
    Top = 88
    ParamData = <
      item
        Name = 'DATUM'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'KAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ODOBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOOBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlK_osn_old: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select OBRAT_ID,'
      '       OBRAT,'
      '       PRIJAVA_ID,'
      '       PROSTOR_ID,'
      '       ImeGosta,'
      '       DatumPrih,'
      '       DatumOdh,'
      '       DAT_ROJSTVA,'
      '       Drzava,'
      '       STATUS_G,'
      '       Skupina,'
      '       TIP_OBROK_P, TIP_OBROK_O,'
      
        '       case when Z<>0 AND coalesce(URA_Z,0)>0 then '#39'Zaj.'#39'||URA_Z' +
        ' end as Ura_Z,'
      
        '       case when K<>0 AND coalesce(URA_K,0)>0 then '#39'Kos.'#39'||URA_K' +
        ' end as Ura_K,'
      
        '       case when V<>0 AND coalesce(URA_V,0)>0 then '#39'Ve'#269'.'#39'||URA_V' +
        ' end as Ura_V,'
      '       Z,'
      '       K,'
      '       V,'
      '       case when Z=0 then null else KUHINJA_ID end KUHINJA_ID,'
      
        '       case when K=0 then null else KUHINJA_ID_K end KUHINJA_ID_' +
        'K,'
      
        '       case when V=0 then null else KUHINJA_ID_V end KUHINJA_ID_' +
        'V,'
      '       case when Z=0 then null else OBRAT_Z end OBRAT_Z,'
      '       case when K=0 then null else OBRAT_K end OBRAT_K,'
      '       case when V=0 then null else OBRAT_V end OBRAT_V,'
      
        '       case when Z=0 then null else TIP_OBROKA_Z end TIP_OBROKA_' +
        'Z,'
      
        '       case when K=0 then null else TIP_OBROKA_K end TIP_OBROKA_' +
        'K,'
      
        '       case when V=0 then null else TIP_OBROKA_V end TIP_OBROKA_' +
        'V,'
      '  '#9'   cast(null as char(30)) DietaOpis,'
      '       TIP_PROSTOR_ID'
      'from ('
      'with PRIJ as ('
      'select distinct'
      '       OBRAT_ID,'
      '       DATUM,'
      '       PRIJAVA_ID,'
      '       PROSTOR_ID,'
      '       OBROKI,'
      '       KUHINJA_ID,'
      '       KUHINJA_ID_K,'
      '       KUHINJA_ID_V,'
      '       CENIK_AI'
      'from ('
      'select PR.OBRAT_ID,'
      '       PR.DAT_ZAC as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      '  and PR.PRIJAVLJEN <> '#39'S'#39
      'union all'
      'select PR.OBRAT_ID,'
      '       PR.DAT_KON as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      '     inner join PRIJAVA P on P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and P.DAT_ODH = PR.DAT_KON'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      '  and PR.PRIJAVLJEN <> '#39'S'#39
      ') P'
      ')'
      'select PR.OBRAT_ID,'
      '       HOTEL.NAZIV OBRAT,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       GOST.NAZIV as ImeGosta,'
      '       PRIJAVA.DAT_PRI as DatumPrih,'
      '       PRIJAVA.DAT_ODH as DatumOdh,'
      '       GOST.DAT_ROJSTVA,'
      '       DRZAVA.OZNAKA as Drzava,'
      
        '       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' t' +
        'hen null else STATUS_GOSTA.NAZIV end as STATUS_G,'
      '       PARTNER.NAZIV as Skupina,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.URA_Z, PRIJAVA.URA_K, PRIJAVA.URA_V,'
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,1,1) as number) --+ ' +
        'coalesce(DS.DODATNI_Z,0)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'K'#39' or PRIJAVA.TIP_OBROK_O='#39'V'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,1,1) as number) --+ ' +
        'coalesce(DS.DODATNI_Z,0)'
      '                 else 0'
      '                 end'
      
        '            else cast(SUBSTR(PR.OBROKI,1,1) as number) --+ coale' +
        'sce(DS.DODATNI_Z,0)'
      '            end'
      
        '            + coalesce(DS.DODATNI_Z,0) + coalesce(DS.KOLICINA_Z,' +
        '0) Z,'
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,2,1) as number) --+ ' +
        'coalesce(DS.DODATNI_K,0)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'K'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'V'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,2,1) as number) --+ ' +
        'coalesce(DS.DODATNI_K,0)'
      '                 else 0'
      '                 end'
      
        '            else cast(SUBSTR(PR.OBROKI,2,1) as number) --+ coale' +
        'sce(DS.DODATNI_K,0)'
      '            end'
      
        '            + coalesce(DS.DODATNI_K,0) + coalesce(DS.KOLICINA_K,' +
        '0) K,'
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39' or PRIJAVA.TIP_OBROK_P='#39'V'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,3,1) as number) --+ ' +
        'coalesce(DS.DODATNI_V,0)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      '            then case when PRIJAVA.TIP_OBROK_O='#39'V'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,3,1) as number) --+ ' +
        'coalesce(DS.DODATNI_V,0)'
      '                 else 0'
      '                 end'
      
        '            else cast(SUBSTR(PR.OBROKI,3,1) as number) --+ coale' +
        'sce(DS.DODATNI_V,0)'
      '            end'
      
        '            + coalesce(DS.DODATNI_V,0) + coalesce(DS.KOLICINA_V,' +
        '0) V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else co' +
        'alesce(PR.KUHINJA_ID,   SK_Z.STR_MESTO_ID) end as KUHINJA_ID,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else co' +
        'alesce(PR.KUHINJA_ID_K, SK_K.STR_MESTO_ID) end as KUHINJA_ID_K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else co' +
        'alesce(PR.KUHINJA_ID_V, SK_V.STR_MESTO_ID) end as KUHINJA_ID_V,'
      '       SM_Z.NAZIV OBRAT_Z,'
      '       SM_K.NAZIV OBRAT_K,'
      '       SM_V.NAZIV OBRAT_V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end as TIP_OBROKA_Z,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'V,'
      '       TIP_PROSTOR.TIP_PROSTOR_ID'
      'from PRIJ PR'
      '       inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '       left outer join (select PR.PRIJAVA_ID,'
      '                               S.TIP_OBROKA as TIP_OBROKA,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,1' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.KOLI' +
        'CINA end else 0 end) as KOLICINA_Z,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,2' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.KOLI' +
        'CINA end else 0 end) as KOLICINA_K,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,3' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.KOLI' +
        'CINA end else 0 end) as KOLICINA_V,'
      
        '                               0.0 DODATNI_Z, 0.0 DODATNI_K, 0.0' +
        ' DODATNI_V,'
      
        '                               --sum(case when PR.OBLIKA_STORITV' +
        'E=1 and (SUBSTR(PR.OBROKI,1,1)) > 0 then 1 else 0 end) as DODATN' +
        'I_Z,'
      
        '                               --sum(case when PR.OBLIKA_STORITV' +
        'E=1 and (SUBSTR(PR.OBROKI,2,1)) > 0 then 1 else 0 end) as DODATN' +
        'I_K,'
      
        '                               --sum(case when PR.OBLIKA_STORITV' +
        'E=1 and (SUBSTR(PR.OBROKI,3,1)) > 0 then 1 else 0 end) as DODATN' +
        'I_V,'
      
        '                               --sum(case when PR.OBLIKA_STORITV' +
        'E=0 and (SUBSTR(PR.OBROKI,1,1)) > 0 then PR.KOLICINA else 0 end)' +
        ' as KOLICINA_Z,'
      
        '                               --sum(case when PR.OBLIKA_STORITV' +
        'E=0 and (SUBSTR(PR.OBROKI,2,1)) > 0 then PR.KOLICINA else 0 end)' +
        ' as KOLICINA_K,'
      
        '                               --sum(case when PR.OBLIKA_STORITV' +
        'E=0 and (SUBSTR(PR.OBROKI,3,1)) > 0 then PR.KOLICINA else 0 end)' +
        ' as KOLICINA_V,'
      
        '                               max(PR.KUHINJA_ID) KUHINJA_ID, ma' +
        'x(PR.KUHINJA_ID_K) KUHINJA_ID_K, max(PR.KUHINJA_ID_V) KUHINJA_ID' +
        '_V'
      '                        from PREMESTITEV PR'
      
        '                             left outer join STORITEV S on S.STO' +
        'RITEV_ID = PR.STORITEV_ID'
      
        '                                                     AND S.VRSTA' +
        '_STORITVE = PR.VRSTA_STORITVE'
      '                        where PR.VRSTA_STORITVE = 5'
      '                          and coalesce(PR.OBROKI,'#39' '#39') <> '#39' '#39
      
        '                          --and :Datum between Trunc(PR.DAT_ZAC)' +
        ' and trunc(PR.DAT_KON)'
      
        '                          and ((PR.OBLIKA_STORITVE=1 and S.TIP_O' +
        'BROK='#39'Z'#39'  and :Datum between Trunc(PR.DAT_ZAC)+1 and trunc(PR.DA' +
        'T_KON)) or'
      
        '                               (PR.OBLIKA_STORITVE=1 and S.TIP_O' +
        'BROK<>'#39'Z'#39' and :Datum between Trunc(PR.DAT_ZAC) and trunc(PR.DAT_' +
        'KON)-1) or'
      
        '                               (PR.OBLIKA_STORITVE=0 and :Datum ' +
        'between Trunc(PR.DAT_ZAC) and trunc(PR.DAT_KON)) )'
      
        '                        group by PR.PRIJAVA_ID,S.TIP_OBROKA) DS ' +
        'on DS.PRIJAVA_ID = PR.PRIJAVA_ID'
      '       left outer join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        '       left outer join DRZAVA on DRZAVA.DRZAVA_ID = GOST.DRZAVA_' +
        'ID'
      
        '       left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA' +
        '_ID = GOST.STALNOST'
      
        '       left outer join PARTNER on PARTNER.PARTNER_ID = PRIJAVA.S' +
        'KUPINA_ID'
      '       inner join PROSTOR on PROSTOR.PROSTOR_ID = PR.PROSTOR_ID'
      '                         and PROSTOR.OBRAT_ID = PR.OBRAT_ID'
      
        '       inner join TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = PR' +
        'OSTOR.TIP_PROSTOR_ID'
      
        '                             and TIP_PROSTOR.VRSTA_PROSTORA = PR' +
        'OSTOR.VRSTA_PROSTORA'
      
        '                             and (TIP_PROSTOR.KATEGORIJA_ID=:Kat' +
        ' OR 0=:Kat )'
      
        '     left outer join (select C.CENIK_AI, MIN(CS.STORITEV_ID) OBR' +
        'OK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_Z,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_K,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_V'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      '                     ) OBROKI on OBROKI.CENIK_AI = PR.CENIK_AI'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else coalesce(PR.KU' +
        'HINJA_ID,   SK_Z.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else coalesce(PR.KU' +
        'HINJA_ID_K, SK_K.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else coalesce(PR.KU' +
        'HINJA_ID_V, SK_V.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO HOTEL on HOTEL.STR_MESTO_ID = PR.' +
        'OBRAT_ID'
      'where PR.OBRAT_ID >= :OdObrat'
      '  and PR.OBRAT_ID <= :DoObrat'
      '  and PR.DATUM >= :Datum'
      '  and PR.DATUM <= :Datum'
      ')')
    Left = 960
    Top = 120
    ParamData = <
      item
        Name = 'DATUM'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'KAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ODOBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOOBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlKuhOpombe: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select distinct'
      '       pr.PROSTOR_ID,'
      '       to_char(o.opomba) as opomba --, o.DATUM_VPISA, s.naziv'
      'from    prijava p'
      
        '        inner join premestitev pr on pr.PRIJAVA_ID = p.PRIJAVA_I' +
        'D'
      '                                 and pr.VRSTA_STORITVE = 3'
      '                                 and pr.STATUS = '#39'A'#39
      '        inner join his_opombe o on o.V_UPORABI = 1 and'
      '                    ((o.IZVOR_ID = 1 AND o.id = p.pogodba_id) OR'
      '                     (o.IZVOR_ID = 2 AND o.id = p.pogodba_id) OR'
      
        '                     (o.IZVOR_ID = 3 AND o.id = p.rezervacija_id' +
        ' AND nvl(o.id_d, 0) = 0) OR'
      
        '                     (o.IZVOR_ID = 4 AND o.id = p.rezervacija_id' +
        ' AND o.ID_D = p.postavka_id) OR'
      '                     (o.IZVOR_ID = 5 AND o.iD = p.PRIJAVA_ID) OR'
      '                     (o.IZVOR_ID = 6 AND o.ID = p.gost_id))'
      '        inner join his_opombe_tip_vr v on v.ai = o.ai'
      
        '                                      and v.tip_id = 5 /*in_prej' +
        'emnik_id*/'
      'where p.PRIJAVLJEN = '#39'D'#39
      '')
    Left = 768
    Top = 128
    object sqlKuhOpombePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
    end
    object sqlKuhOpombeOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      Size = 4000
    end
  end
  object sqlKuhinja_osn_MsSQL: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'with PRIJ as ('
      'select distinct'
      '       OBRAT_ID,'
      '       DATUM,'
      '       PRIJAVA_ID,'
      '       PROSTOR_ID,'
      '       OBROKI,'
      '       KUHINJA_ID,'
      '       KUHINJA_ID_K,'
      '       KUHINJA_ID_V,'
      #9'     DIETA_ID,'
      '       CENIK_AI'
      'from ('
      'select PR.OBRAT_ID,'
      '       PR.DAT_ZAC as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '  '#9'   PR.DIETA_ID,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      '  and PR.PRIJAVLJEN <> '#39'S'#39
      'union all'
      'select PR.OBRAT_ID,'
      '       PR.DAT_KON as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '  '#9'   PR.DIETA_ID,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      '     inner join PRIJAVA P on P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and P.DAT_ODH = PR.DAT_KON'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      '  and PR.PRIJAVLJEN <> '#39'S'#39
      ') P'
      ')'
      ','
      'PROM as ('
      'select OBRAT_ID,'
      '       OBRAT,'
      '       PRIJAVA_ID,'
      '       PROSTOR_ID,'
      '       ImeGosta,'
      '       DatumPrih,'
      '       DatumOdh,'
      '       DAT_ROJSTVA,'
      '       Drzava,'
      '       STATUS_G,'
      '       Skupina,'
      '       TIP_OBROK_P, TIP_OBROK_O,'
      
        '       cast(case when Z<>0 AND coalesce(URA_Z,0)>0 then '#39'Zaj.'#39'+U' +
        'RA_Z end as char) as Ura_Z,'
      
        '       cast(case when K<>0 AND coalesce(URA_K,0)>0 then '#39'Kos.'#39'+U' +
        'RA_K end as char) as Ura_K,'
      
        '       cast(case when V<>0 AND coalesce(URA_V,0)>0 then '#39'Ve'#269'.'#39'+U' +
        'RA_V end as char) as Ura_V,'
      '       Z,'
      '       K,'
      '       V,'
      '       case when Z=0 then null else KUHINJA_ID end KUHINJA_ID,'
      
        '       case when K=0 then null else KUHINJA_ID_K end KUHINJA_ID_' +
        'K,'
      
        '       case when V=0 then null else KUHINJA_ID_V end KUHINJA_ID_' +
        'V,'
      '       case when Z=0 then null else OBRAT_Z end OBRAT_Z,'
      '       case when K=0 then null else OBRAT_K end OBRAT_K,'
      '       case when V=0 then null else OBRAT_V end OBRAT_V,'
      
        '       case when Z=0 then null else TIP_OBROKA_Z end TIP_OBROKA_' +
        'Z,'
      
        '       case when K=0 then null else TIP_OBROKA_K end TIP_OBROKA_' +
        'K,'
      
        '       case when V=0 then null else TIP_OBROKA_V end TIP_OBROKA_' +
        'V,'
      '  '#9'   NAZIV DietaOpis,'
      '       TIP_PROSTOR_ID'
      'from ('
      'select PR.OBRAT_ID,'
      '       HOTEL.NAZIV OBRAT,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       GOST.NAZIV as ImeGosta,'
      '       PRIJAVA.DAT_PRI as DatumPrih,'
      '       PRIJAVA.DAT_ODH as DatumOdh,'
      '       GOST.DAT_ROJSTVA,'
      '       DRZAVA.OZNAKA as Drzava,'
      
        '--       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39 +
        ' then null else STATUS_GOSTA.NAZIV end as STATUS_G,'
      '       TIP_STALNOSTI.NAZIV as STATUS_G,'
      '       PARTNER.NAZIV as Skupina,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.URA_Z, PRIJAVA.URA_K, PRIJAVA.URA_V,'
      
        '       case when PR.DATUM = CAST(CAST(PRIJAVA.DAT_PRI AS DATE) A' +
        'S DATETIME)'
      '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39
      '                 then cast(SUBSTRING(PR.OBROKI,1,1) as float)'
      '                 else 0'
      '                 end'
      
        '            when PR.DATUM = CAST(CAST(PRIJAVA.DAT_ODH AS DATE) A' +
        'S DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'K'#39' or PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,1,1) as float)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTRING(PR.OBROKI,1,1) as float)'
      '            end'
      '            + coalesce(DS.KOLICINA_Z,0) Z,'
      
        '       case when PR.DATUM = CAST(CAST(PRIJAVA.DAT_PRI AS DATE) A' +
        'S DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39
      '                 then cast(SUBSTRING(PR.OBROKI,2,1) as float)'
      '                 else 0'
      '                 end'
      
        '            when PR.DATUM = CAST(CAST(PRIJAVA.DAT_ODH AS DATE) A' +
        'S DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'K'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,2,1) as float)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTRING(PR.OBROKI,2,1) as float)'
      '            end'
      '            + coalesce(DS.KOLICINA_K,0) K,'
      
        '       case when PR.DATUM = CAST(CAST(PRIJAVA.DAT_PRI AS DATE) A' +
        'S DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39' or PRIJAVA.TIP_OBROK_P='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,3,1) as float)'
      '                 else 0'
      '                 end'
      
        '            when PR.DATUM = CAST(CAST(PRIJAVA.DAT_ODH AS DATE) A' +
        'S DATETIME)'
      '            then case when PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,3,1) as float)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTRING(PR.OBROKI,3,1) as float)'
      '            end'
      '            + coalesce(DS.KOLICINA_V,0) V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else co' +
        'alesce(PR.KUHINJA_ID,   SK_Z.STR_MESTO_ID) end as KUHINJA_ID,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else co' +
        'alesce(PR.KUHINJA_ID_K, SK_K.STR_MESTO_ID) end as KUHINJA_ID_K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else co' +
        'alesce(PR.KUHINJA_ID_V, SK_V.STR_MESTO_ID) end as KUHINJA_ID_V,'
      '       SM_Z.NAZIV OBRAT_Z,'
      '       SM_K.NAZIV OBRAT_K,'
      '       SM_V.NAZIV OBRAT_V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end as TIP_OBROKA_Z,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'V,'
      '  '#9'   PR.DIETA_ID, D.NAZIV,'
      '       TIP_PROSTOR.TIP_PROSTOR_ID'
      'from PRIJ PR'
      '       inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '       left outer join (select PR.PRIJAVA_ID,'
      '                               S.TIP_OBROKA as TIP_OBROKA,'
      
        '                               sum(case when (SUBSTRING(PR.OBROK' +
        'I,1,1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.K' +
        'OLICINA end else 0 end) as KOLICINA_Z,'
      
        '                               sum(case when (SUBSTRING(PR.OBROK' +
        'I,2,1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.K' +
        'OLICINA end else 0 end) as KOLICINA_K,'
      
        '                               sum(case when (SUBSTRING(PR.OBROK' +
        'I,3,1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.K' +
        'OLICINA end else 0 end) as KOLICINA_V,'
      
        '                               max(PR.KUHINJA_ID) KUHINJA_ID, ma' +
        'x(PR.KUHINJA_ID_K) KUHINJA_ID_K, max(PR.KUHINJA_ID_V) KUHINJA_ID' +
        '_V'
      '                        from PREMESTITEV PR'
      
        '                             left outer join STORITEV S on S.STO' +
        'RITEV_ID = PR.STORITEV_ID'
      
        '                                                     AND S.VRSTA' +
        '_STORITVE = PR.VRSTA_STORITVE'
      '                        where PR.VRSTA_STORITVE = 5'
      '                          and coalesce(PR.OBROKI,'#39' '#39') <> '#39' '#39
      
        '                          and ((PR.OBLIKA_STORITVE=1 and S.TIP_O' +
        'BROK='#39'Z'#39'  and :Datum between CAST(CAST(PR.DAT_ZAC AS DATE) AS DA' +
        'TETIME)+1 and CAST(CAST(PR.DAT_KON AS DATE) AS DATETIME)) or'
      
        '                               (PR.OBLIKA_STORITVE=1 and S.TIP_O' +
        'BROK<>'#39'Z'#39' and :Datum between CAST(CAST(PR.DAT_ZAC AS DATE) AS DA' +
        'TETIME) and CAST(CAST(PR.DAT_KON AS DATE) AS DATETIME)-1) or'
      
        '                               (PR.OBLIKA_STORITVE=0 and :Datum ' +
        'between CAST(CAST(PR.DAT_ZAC AS DATE) AS DATETIME) and CAST(CAST' +
        '(PR.DAT_KON AS DATE) AS DATETIME)) )'
      
        '                        group by PR.PRIJAVA_ID,S.TIP_OBROKA) DS ' +
        'on DS.PRIJAVA_ID = PR.PRIJAVA_ID'
      '       left outer join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        '       left outer join DRZAVA on DRZAVA.DRZAVA_ID = GOST.DRZAVA_' +
        'ID'
      
        '       left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA' +
        '_ID = GOST.STALNOST'
      
        '       left outer join TIP_STALNOSTI on TIP_STALNOSTI.TIP_STALNO' +
        'STI_ID = GOST.TIP_STALNOSTI_ID'
      
        '                                    and GOST.TIP_STALNOSTI_ID >=' +
        ' 1'
      
        '       left outer join PARTNER on PARTNER.PARTNER_ID = PRIJAVA.S' +
        'KUPINA_ID'
      '       inner join PROSTOR on PROSTOR.PROSTOR_ID = PR.PROSTOR_ID'
      '                         and PROSTOR.OBRAT_ID = PR.OBRAT_ID'
      
        '       inner join TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = PR' +
        'OSTOR.TIP_PROSTOR_ID'
      
        '                             and TIP_PROSTOR.VRSTA_PROSTORA = PR' +
        'OSTOR.VRSTA_PROSTORA'
      
        '                             and (TIP_PROSTOR.KATEGORIJA_ID=:Kat' +
        ' OR 0=:Kat )'
      
        '     left outer join (select C.CENIK_AI, MIN(CS.STORITEV_ID) OBR' +
        'OK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_Z,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_K,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_V'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE in (2,5)'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      
        '                                              and (CS.VRSTA_STOR' +
        'ITVE =2 or STORITEV.OBROKI is not null)'
      '                      group by C.CENIK_AI'
      '                     ) OBROKI on OBROKI.CENIK_AI = PR.CENIK_AI'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else coalesce(PR.KU' +
        'HINJA_ID,   SK_Z.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else coalesce(PR.KU' +
        'HINJA_ID_K, SK_K.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else coalesce(PR.KU' +
        'HINJA_ID_V, SK_V.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO HOTEL on HOTEL.STR_MESTO_ID = PR.' +
        'OBRAT_ID'
      '  '#9' left outer join DIETA D on D.DIETA_ID = PR.DIETA_ID'
      'where PR.OBRAT_ID >= :OdObrat'
      '  and PR.OBRAT_ID <= :DoObrat'
      '  and PR.DATUM >= :Datum'
      '  and PR.DATUM <= :Datum'
      ') K'
      ')')
    Left = 896
    Top = 96
    ParamData = <
      item
        Name = 'DATUM'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'KAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ODOBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOOBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlKuhinja_osn_MsSQL_old: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'with PRIJ as ('
      'select distinct'
      '       OBRAT_ID,'
      '       DATUM,'
      '       PRIJAVA_ID,'
      '       PROSTOR_ID,'
      '       OBROKI,'
      '       KUHINJA_ID,'
      '       KUHINJA_ID_K,'
      '       KUHINJA_ID_V,'
      #9'     DIETA_ID,'
      '       CENIK_AI'
      'from ('
      'select PR.OBRAT_ID,'
      '       PR.DAT_ZAC as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '  '#9'   PR.DIETA_ID,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      '  and PR.PRIJAVLJEN <> '#39'S'#39
      'union all'
      'select PR.OBRAT_ID,'
      '       PR.DAT_KON as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '  '#9'   PR.DIETA_ID,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      '     inner join PRIJAVA P on P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and P.DAT_ODH = PR.DAT_KON'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      '  and PR.PRIJAVLJEN <> '#39'S'#39
      ') P'
      ')'
      'select OBRAT_ID,'
      '       OBRAT,'
      '       PRIJAVA_ID,'
      '       PROSTOR_ID,'
      '       ImeGosta,'
      '       DatumPrih,'
      '       DatumOdh,'
      '       DAT_ROJSTVA,'
      '       Drzava,'
      '       STATUS_G,'
      '       Skupina,'
      '       TIP_OBROK_P, TIP_OBROK_O,'
      
        '       cast(case when Z<>0 AND coalesce(URA_Z,0)>0 then '#39'Zaj.'#39'+U' +
        'RA_Z end as char) as Ura_Z,'
      
        '       cast(case when K<>0 AND coalesce(URA_K,0)>0 then '#39'Kos.'#39'+U' +
        'RA_K end as char) as Ura_K,'
      
        '       cast(case when V<>0 AND coalesce(URA_V,0)>0 then '#39'Ve'#269'.'#39'+U' +
        'RA_V end as char) as Ura_V,'
      '       Z,'
      '       K,'
      '       V,'
      '       case when Z=0 then null else KUHINJA_ID end KUHINJA_ID,'
      
        '       case when K=0 then null else KUHINJA_ID_K end KUHINJA_ID_' +
        'K,'
      
        '       case when V=0 then null else KUHINJA_ID_V end KUHINJA_ID_' +
        'V,'
      '       case when Z=0 then null else OBRAT_Z end OBRAT_Z,'
      '       case when K=0 then null else OBRAT_K end OBRAT_K,'
      '       case when V=0 then null else OBRAT_V end OBRAT_V,'
      
        '       case when Z=0 then null else TIP_OBROKA_Z end TIP_OBROKA_' +
        'Z,'
      
        '       case when K=0 then null else TIP_OBROKA_K end TIP_OBROKA_' +
        'K,'
      
        '       case when V=0 then null else TIP_OBROKA_V end TIP_OBROKA_' +
        'V,'
      '  '#9'   NAZIV DietaOpis,'
      '       TIP_PROSTOR_ID'
      'from ('
      'select PR.OBRAT_ID,'
      '       HOTEL.NAZIV OBRAT,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       GOST.NAZIV as ImeGosta,'
      '       PRIJAVA.DAT_PRI as DatumPrih,'
      '       PRIJAVA.DAT_ODH as DatumOdh,'
      '       GOST.DAT_ROJSTVA,'
      '       DRZAVA.OZNAKA as Drzava,'
      
        '--       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39 +
        ' then null else STATUS_GOSTA.NAZIV end as STATUS_G,'
      '       TIP_STALNOSTI.NAZIV as STATUS_G,'
      '       PARTNER.NAZIV as Skupina,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.URA_Z, PRIJAVA.URA_K, PRIJAVA.URA_V,'
      
        '       case when PR.DATUM = CAST(CAST(PRIJAVA.DAT_PRI AS DATE) A' +
        'S DATETIME)'
      '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39
      '                 then cast(SUBSTRING(PR.OBROKI,1,1) as float)'
      '                 else 0'
      '                 end'
      
        '            when PR.DATUM = CAST(CAST(PRIJAVA.DAT_ODH AS DATE) A' +
        'S DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'K'#39' or PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,1,1) as float)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTRING(PR.OBROKI,1,1) as float)'
      '            end'
      '            + coalesce(DS.KOLICINA_Z,0) Z,'
      
        '       case when PR.DATUM = CAST(CAST(PRIJAVA.DAT_PRI AS DATE) A' +
        'S DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39
      '                 then cast(SUBSTRING(PR.OBROKI,2,1) as float)'
      '                 else 0'
      '                 end'
      
        '            when PR.DATUM = CAST(CAST(PRIJAVA.DAT_ODH AS DATE) A' +
        'S DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'K'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,2,1) as float)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTRING(PR.OBROKI,2,1) as float)'
      '            end'
      '            + coalesce(DS.KOLICINA_K,0) K,'
      
        '       case when PR.DATUM = CAST(CAST(PRIJAVA.DAT_PRI AS DATE) A' +
        'S DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39' or PRIJAVA.TIP_OBROK_P='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,3,1) as float)'
      '                 else 0'
      '                 end'
      
        '            when PR.DATUM = CAST(CAST(PRIJAVA.DAT_ODH AS DATE) A' +
        'S DATETIME)'
      '            then case when PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,3,1) as float)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTRING(PR.OBROKI,3,1) as float)'
      '            end'
      '            + coalesce(DS.KOLICINA_V,0) V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else co' +
        'alesce(PR.KUHINJA_ID,   SK_Z.STR_MESTO_ID) end as KUHINJA_ID,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else co' +
        'alesce(PR.KUHINJA_ID_K, SK_K.STR_MESTO_ID) end as KUHINJA_ID_K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else co' +
        'alesce(PR.KUHINJA_ID_V, SK_V.STR_MESTO_ID) end as KUHINJA_ID_V,'
      '       SM_Z.NAZIV OBRAT_Z,'
      '       SM_K.NAZIV OBRAT_K,'
      '       SM_V.NAZIV OBRAT_V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end as TIP_OBROKA_Z,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'V,'
      '  '#9'   PR.DIETA_ID, D.NAZIV,'
      '       TIP_PROSTOR.TIP_PROSTOR_ID'
      'from PRIJ PR'
      '       inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '       left outer join (select PR.PRIJAVA_ID,'
      '                               S.TIP_OBROKA as TIP_OBROKA,'
      
        '                               sum(case when (SUBSTRING(PR.OBROK' +
        'I,1,1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.K' +
        'OLICINA end else 0 end) as KOLICINA_Z,'
      
        '                               sum(case when (SUBSTRING(PR.OBROK' +
        'I,2,1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.K' +
        'OLICINA end else 0 end) as KOLICINA_K,'
      
        '                               sum(case when (SUBSTRING(PR.OBROK' +
        'I,3,1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.K' +
        'OLICINA end else 0 end) as KOLICINA_V,'
      
        '                               max(PR.KUHINJA_ID) KUHINJA_ID, ma' +
        'x(PR.KUHINJA_ID_K) KUHINJA_ID_K, max(PR.KUHINJA_ID_V) KUHINJA_ID' +
        '_V'
      '                        from PREMESTITEV PR'
      
        '                             left outer join STORITEV S on S.STO' +
        'RITEV_ID = PR.STORITEV_ID'
      
        '                                                     AND S.VRSTA' +
        '_STORITVE = PR.VRSTA_STORITVE'
      '                        where PR.VRSTA_STORITVE = 5'
      '                          and coalesce(PR.OBROKI,'#39' '#39') <> '#39' '#39
      
        '                          and ((PR.OBLIKA_STORITVE=1 and S.TIP_O' +
        'BROK='#39'Z'#39'  and :Datum between CAST(CAST(PR.DAT_ZAC AS DATE) AS DA' +
        'TETIME)+1 and CAST(CAST(PR.DAT_KON AS DATE) AS DATETIME)) or'
      
        '                               (PR.OBLIKA_STORITVE=1 and S.TIP_O' +
        'BROK<>'#39'Z'#39' and :Datum between CAST(CAST(PR.DAT_ZAC AS DATE) AS DA' +
        'TETIME) and CAST(CAST(PR.DAT_KON AS DATE) AS DATETIME)-1) or'
      
        '                               (PR.OBLIKA_STORITVE=0 and :Datum ' +
        'between CAST(CAST(PR.DAT_ZAC AS DATE) AS DATETIME) and CAST(CAST' +
        '(PR.DAT_KON AS DATE) AS DATETIME)) )'
      
        '                        group by PR.PRIJAVA_ID,S.TIP_OBROKA) DS ' +
        'on DS.PRIJAVA_ID = PR.PRIJAVA_ID'
      '       left outer join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        '       left outer join DRZAVA on DRZAVA.DRZAVA_ID = GOST.DRZAVA_' +
        'ID'
      
        '       left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA' +
        '_ID = GOST.STALNOST'
      
        '       left outer join TIP_STALNOSTI on TIP_STALNOSTI.TIP_STALNO' +
        'STI_ID = GOST.TIP_STALNOSTI_ID'
      
        '                                    and GOST.TIP_STALNOSTI_ID >=' +
        ' 1'
      
        '       left outer join PARTNER on PARTNER.PARTNER_ID = PRIJAVA.S' +
        'KUPINA_ID'
      '       inner join PROSTOR on PROSTOR.PROSTOR_ID = PR.PROSTOR_ID'
      '                         and PROSTOR.OBRAT_ID = PR.OBRAT_ID'
      
        '       inner join TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = PR' +
        'OSTOR.TIP_PROSTOR_ID'
      
        '                             and TIP_PROSTOR.VRSTA_PROSTORA = PR' +
        'OSTOR.VRSTA_PROSTORA'
      
        '                             and (TIP_PROSTOR.KATEGORIJA_ID=:Kat' +
        ' OR 0=:Kat )'
      
        '     left outer join (select C.CENIK_AI, MIN(CS.STORITEV_ID) OBR' +
        'OK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_Z,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_K,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_V'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      '                     ) OBROKI on OBROKI.CENIK_AI = PR.CENIK_AI'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else coalesce(PR.KU' +
        'HINJA_ID,   SK_Z.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else coalesce(PR.KU' +
        'HINJA_ID_K, SK_K.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else coalesce(PR.KU' +
        'HINJA_ID_V, SK_V.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO HOTEL on HOTEL.STR_MESTO_ID = PR.' +
        'OBRAT_ID'
      '  '#9' left outer join DIETA D on D.DIETA_ID = PR.DIETA_ID'
      'where PR.OBRAT_ID >= :OdObrat'
      '  and PR.OBRAT_ID <= :DoObrat'
      '  and PR.DATUM >= :Datum'
      '  and PR.DATUM <= :Datum'
      ') K')
    Left = 936
    Top = 200
    ParamData = <
      item
        Name = 'DATUM'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'KAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ODOBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOOBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlKuhPosebnosti: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select 1 ID,'
      '       '#39'tip obroka'#39' Opis,'
      '       '#39'obrok'#39' Tip_obroka,'
      '       1.0 gostov'
      'from dual')
    Left = 776
    Top = 192
    object sqlKuhPosebnostiID: TFloatField
      FieldName = 'ID'
      Origin = 'ID'
    end
    object sqlKuhPosebnostiOPIS: TStringField
      FieldName = 'OPIS'
      Origin = 'OPIS'
      FixedChar = True
      Size = 50
    end
    object sqlKuhPosebnostiTIP_OBROKA: TStringField
      FieldName = 'TIP_OBROKA'
      Origin = 'TIP_OBROKA'
      FixedChar = True
      Size = 50
    end
    object sqlKuhPosebnostiGOSTOV: TFloatField
      FieldName = 'GOSTOV'
      Origin = 'GOSTOV'
    end
  end
end
