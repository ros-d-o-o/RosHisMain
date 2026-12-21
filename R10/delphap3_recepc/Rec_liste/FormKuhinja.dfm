object frmKuhinja: TfrmKuhinja
  Left = 143
  Top = 231
  Caption = 'Poro'#269'ilo za kuhinjo'
  ClientHeight = 620
  ClientWidth = 1010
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
    Top = 601
    Width = 1010
    Height = 19
    Panels = <>
    ExplicitTop = 600
    ExplicitWidth = 1006
  end
  object grdKuhinja: TDBGrid
    Left = 0
    Top = 137
    Width = 1010
    Height = 258
    Align = alClient
    BorderStyle = bsNone
    DataSource = dmListe.dsPrijave_obr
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
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnEnter = grdKuhinjaEnter
    Columns = <
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'PROSTOR_ID'
        Title.Caption = 'Soba'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ImeGosta'
        Title.Caption = 'Ime gosta'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'StatusG'
        Title.Caption = 'Status g.'
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Drzava'
        Title.Caption = 'Dr'#382'ava'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Skupina'
        Width = 180
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DatumPrih'
        Title.Caption = 'Prihod'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DatumOdh'
        Title.Caption = 'Odhod'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RojstniDan'
        Title.Caption = 'Rojstni dan'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'JeOtrokOpis'
        Title.Caption = 'Otrok'
        Width = 64
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'KOLICINA_Z'
        Title.Caption = 'Zajtrk'
        Width = 64
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'KOLICINA_K'
        Title.Caption = 'Kosilo'
        Width = 64
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'KOLICINA_V'
        Title.Caption = 'Ve'#269'erja'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Restavracija'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DietaOpis'
        Title.Caption = 'Dieta'
        Width = 160
        Visible = True
      end>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1010
    Height = 137
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1006
    object Label2: TLabel
      Left = 35
      Top = 42
      Width = 37
      Height = 16
      Alignment = taRightJustify
      Caption = 'Obrat:'
    end
    object Label3: TLabel
      Left = 30
      Top = 104
      Width = 42
      Height = 16
      Alignment = taRightJustify
      Caption = 'Datum:'
    end
    object Label17: TLabel
      Left = 9
      Top = 74
      Width = 63
      Height = 16
      Alignment = taRightJustify
      Caption = 'Kategorija:'
    end
    object Label20: TLabel
      Left = 318
      Top = 42
      Width = 61
      Height = 16
      Caption = 'Do obrata:'
    end
    object EditDatum: TMaskEdit
      Left = 76
      Top = 101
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
      TabOrder = 3
      Text = '  .  .    '
      OnExit = EditDatumExit
    end
    object cbKategorija: TComboBox
      Left = 76
      Top = 71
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
      OnChange = cbKategorijaChange
    end
    object cbObratOd: TComboBox
      Left = 76
      Top = 39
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
      OnChange = cbObratOdChange
    end
    object cbObratDo: TComboBox
      Left = 380
      Top = 39
      Width = 229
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
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 1008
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
      TabOrder = 4
      ExplicitWidth = 1004
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 564
    Width = 1010
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 563
    ExplicitWidth = 1006
    DesignSize = (
      1010
      37)
    object btnCancel: TBitBtn
      Left = 927
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 6
      ExplicitLeft = 923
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
      TabOrder = 0
      OnClick = btnTiskajClick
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
      TabOrder = 1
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
      TabOrder = 3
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
      TabOrder = 4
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
      TabOrder = 5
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
      TabOrder = 2
      OnClick = BitBtn4Click
    end
  end
  object pnlObroki: TPanel
    Left = 0
    Top = 453
    Width = 1010
    Height = 111
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 452
    ExplicitWidth = 1006
    object Label4: TLabel
      Left = 16
      Top = 4
      Width = 115
      Height = 16
      Caption = 'PREGLED ZAJTRKOV'
    end
    object Label5: TLabel
      Left = 280
      Top = 4
      Width = 89
      Height = 16
      Caption = 'PREGLED KOSIL'
    end
    object Label6: TLabel
      Left = 610
      Top = 4
      Width = 102
      Height = 16
      Caption = 'PREGLED VE'#268'ERIJ'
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
    Top = 395
    Width = 1010
    Height = 58
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    ExplicitTop = 394
    ExplicitWidth = 1006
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
  object sql_obr_V_osn: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT coalesce(DS.STORITEV_ID, PRIJAVA_OBROKI.STORITEV_ID_V) ST' +
        'ORITEV_ID_V,'
      '       coalesce(DS.NAZIV, STORITEV.NAZIV) as NAZIV,'
      
        '       sum(PRIJAVA_OBROKI.KOLICINA_V) + coalesce(count(DS.PRIJAV' +
        'A_ID),0) as Kolicina,'
      
        '       case when DS.STORITEV_ID is not null then DS.CENA_SIT end' +
        ' as CENA'
      'FROM PRIJAVA_OBROKI'
      
        '     inner join STORITEV on PRIJAVA_OBROKI.STORITEV_ID_V = STORI' +
        'TEV.STORITEV_ID'
      '                        and STORITEV.VRSTA_STORITVE = 2'
      
        '     left outer join (select PR.PRIJAVA_ID, S.STORITEV_ID, S.NAZ' +
        'IV, PR.CENA_SIT'
      '                      from PREMESTITEV PR'
      
        '                           inner join STORITEV S on S.VRSTA_STOR' +
        'ITVE = PR.VRSTA_STORITVE'
      
        '                                                and S.STORITEV_I' +
        'D = PR.STORITEV_ID'
      
        '                                                and substr(S.OBR' +
        'OKI,3,1) = '#39'1'#39
      '                      where PR.VRSTA_STORITVE = 5'
      '                        and PR.OBLIKA_STORITVE = 1'
      '                        and Trunc(PR.DAT_ZAC) <= :DATUM'
      '                        and PR.DAT_KON > :DATUM'
      
        '                     ) DS on DS.PRIJAVA_ID = PRIJAVA_OBROKI.PRIJ' +
        'AVA_ID'
      
        '     inner join PROSTOR on PRIJAVA_OBROKI.PROSTOR_ID = PROSTOR.P' +
        'ROSTOR_ID'
      
        '                       and PRIJAVA_OBROKI.OBRAT_ID = PROSTOR.OBR' +
        'AT_ID'
      
        '     inner join TIP_PROSTOR on PROSTOR.TIP_PROSTOR_ID = TIP_PROS' +
        'TOR.TIP_PROSTOR_ID'
      
        '                           and PROSTOR.VRSTA_PROSTORA = TIP_PROS' +
        'TOR.VRSTA_PROSTORA'
      'WHERE (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      
        '      (PRIJAVA_OBROKI.KOLICINA_V <> 0 OR DS.STORITEV_ID is not n' +
        'ull) AND'
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat AND'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat AND'
      '      PRIJAVA_OBROKI.DATUM = :Datum AND'
      '      nvl(PRIJAVA_OBROKI.REZERVACIJA_ID,0) = 0'
      'GROUP BY coalesce(DS.STORITEV_ID, PRIJAVA_OBROKI.STORITEV_ID_V),'
      '       coalesce(DS.NAZIV, STORITEV.NAZIV),'
      '       case when DS.STORITEV_ID is not null then DS.CENA_SIT end'
      'union all'
      'select PREMESTITEV.STORITEV_ID as STORITEV_ID_V, STORITEV.NAZIV,'
      '       SUM(PREMESTITEV.KOLICINA) as Kolicina,'
      #9'   PREMESTITEV.CENA_SIT as CENA'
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
      #9'    substr(STORITEV.OBROKI,3,1) = '#39'1'#39' AND'
      '      PREMESTITEV.VRSTA_STORITVE = 5 AND'
      '      PREMESTITEV.OBLIKA_STORITVE = 0 AND'
      '      PREMESTITEV.OBRAT_ID >= :OdObrat AND'
      '      PREMESTITEV.OBRAT_ID <= :DoObrat AND'
      '      PREMESTITEV.DAT_ZAC >= :DATUM AND'
      '      PREMESTITEV.DAT_ZAC < :DATUM + 1'
      
        'group by PREMESTITEV.STORITEV_ID, STORITEV.NAZIV,PREMESTITEV.CEN' +
        'A_SIT'
      'order by STORITEV_ID_V'
      '')
    Left = 878
    Top = 34
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35815d
      end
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
      
        'SELECT coalesce(DS.STORITEV_ID, PRIJAVA_OBROKI.STORITEV_ID_K) ST' +
        'ORITEV_ID_K,'
      '       coalesce(DS.NAZIV, STORITEV.NAZIV) as NAZIV,'
      
        '       sum(PRIJAVA_OBROKI.KOLICINA_K) + coalesce(count(DS.PRIJAV' +
        'A_ID),0) as Kolicina,'
      
        '       case when DS.STORITEV_ID is not null then DS.CENA_SIT end' +
        ' as CENA'
      'FROM PRIJAVA_OBROKI'
      
        '     inner join STORITEV on PRIJAVA_OBROKI.STORITEV_ID_K = STORI' +
        'TEV.STORITEV_ID'
      '                        and STORITEV.VRSTA_STORITVE = 2'
      
        '     left outer join (select PR.PRIJAVA_ID, S.STORITEV_ID, S.NAZ' +
        'IV, PR.CENA_SIT'
      '                      from PREMESTITEV PR'
      
        '                           inner join STORITEV S on S.VRSTA_STOR' +
        'ITVE = PR.VRSTA_STORITVE'
      
        '                                                and S.STORITEV_I' +
        'D = PR.STORITEV_ID'
      
        '                                                and substr(S.OBR' +
        'OKI,2,1) = '#39'1'#39
      '                      where PR.VRSTA_STORITVE = 5'
      '                        and PR.OBLIKA_STORITVE = 1'
      '                        and Trunc(PR.DAT_ZAC) <= :DATUM'
      '                        and PR.DAT_KON > :DATUM'
      
        '                     ) DS on DS.PRIJAVA_ID = PRIJAVA_OBROKI.PRIJ' +
        'AVA_ID'
      
        '     inner join PROSTOR on PRIJAVA_OBROKI.PROSTOR_ID = PROSTOR.P' +
        'ROSTOR_ID'
      
        '                       and PRIJAVA_OBROKI.OBRAT_ID = PROSTOR.OBR' +
        'AT_ID'
      
        '     inner join TIP_PROSTOR on PROSTOR.TIP_PROSTOR_ID = TIP_PROS' +
        'TOR.TIP_PROSTOR_ID'
      
        '                           and PROSTOR.VRSTA_PROSTORA = TIP_PROS' +
        'TOR.VRSTA_PROSTORA'
      'WHERE (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      
        '      (PRIJAVA_OBROKI.KOLICINA_K <> 0 OR DS.STORITEV_ID is not n' +
        'ull) AND'
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat AND'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat AND'
      '      PRIJAVA_OBROKI.DATUM = :Datum AND'
      '      nvl(PRIJAVA_OBROKI.REZERVACIJA_ID,0) = 0'
      'GROUP BY coalesce(DS.STORITEV_ID, PRIJAVA_OBROKI.STORITEV_ID_K),'
      '       coalesce(DS.NAZIV, STORITEV.NAZIV),'
      '       case when DS.STORITEV_ID is not null then DS.CENA_SIT end'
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
      '      substr(STORITEV.OBROKI,2,1) = '#39'1'#39' AND'
      '      PREMESTITEV.VRSTA_STORITVE = 5 AND'
      '      PREMESTITEV.OBLIKA_STORITVE = 0 AND'
      '      PREMESTITEV.OBRAT_ID >= :OdObrat AND'
      '      PREMESTITEV.OBRAT_ID <= :DoObrat AND'
      '      PREMESTITEV.DAT_ZAC >= :DATUM AND'
      '      PREMESTITEV.DAT_ZAC < :DATUM + 1'
      
        'group by PREMESTITEV.STORITEV_ID, STORITEV.NAZIV,PREMESTITEV.CEN' +
        'A_SIT'
      'order by STORITEV_ID_K')
    Left = 800
    Top = 34
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35815d
      end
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
end
