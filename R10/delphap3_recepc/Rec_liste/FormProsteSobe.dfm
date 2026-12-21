object frmProsteSobe: TfrmProsteSobe
  Left = 72
  Top = 92
  Caption = 'Seznam Sob'
  ClientHeight = 593
  ClientWidth = 1098
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 574
    Width = 1098
    Height = 19
    Panels = <>
    ExplicitTop = 573
    ExplicitWidth = 1094
  end
  object grdSobe: TDBGrid
    Left = 0
    Top = 174
    Width = 1098
    Height = 328
    Align = alClient
    BorderStyle = bsNone
    DataSource = dmListe.dsProstor_L
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnEnter = PostaviPregled
    Columns = <
      item
        Expanded = False
        FieldName = 'RAJON'
        Title.Caption = 'Rajon'
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'PROSTOR_ID'
        Title.Caption = 'Soba'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NazivTipa'
        Title.Caption = 'Tip prostora'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Status'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ImeGosta'
        Title.Caption = 'Ime gosta'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DatumRojstva'
        Title.Caption = 'Rojen'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Oznaka'
        Title.Caption = 'Zasedenost'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZasedenaDo'
        Title.Caption = 'Zasedena do'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RezerviranaOd'
        Title.Caption = 'Rezervirana od'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RezerviranaDo'
        Title.Caption = '-- do'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RezerviranaIme'
        Title.Caption = 'Ime gosta'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OPIS_LEGE'
        Title.Caption = 'Opis lege'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Opomba'
        Title.Caption = 'Opomba prijave'
        Width = 400
        Visible = True
      end>
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 537
    Width = 1098
    Height = 37
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 536
    ExplicitWidth = 1094
    DesignSize = (
      1098
      37)
    object btnCancel: TBitBtn
      Left = 1016
      Top = 4
      Width = 75
      Height = 29
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 2
    end
    object btnTiskaj: TBitBtn
      AlignWithMargins = True
      Left = 4
      Top = 4
      Width = 150
      Height = 29
      Align = alLeft
      Caption = '&Tiskaj seznam sob'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 0
      OnClick = btnTiskajClick
    end
    object btnTiskajPregled: TBitBtn
      AlignWithMargins = True
      Left = 160
      Top = 4
      Width = 150
      Height = 29
      Align = alLeft
      Caption = 'Tiskaj &pregled'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnTiskajPregledClick
    end
    object btnTiskajSeznam: TBitBtn
      AlignWithMargins = True
      Left = 316
      Top = 4
      Width = 150
      Height = 29
      Align = alLeft
      Caption = 'Sobe - po statusu'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 3
      OnClick = btnTiskajSeznamClick
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1098
    Height = 174
    Align = alTop
    TabOrder = 2
    object Label9: TLabel
      Left = 63
      Top = 147
      Width = 42
      Height = 16
      Caption = 'Prika'#382'i:'
    end
    object Label7: TLabel
      Left = 11
      Top = 121
      Width = 94
      Height = 16
      Caption = 'Oblika pregleda:'
    end
    object Label3: TLabel
      Left = 66
      Top = 93
      Width = 39
      Height = 16
      Caption = 'Prikaz:'
    end
    object Label2: TLabel
      Left = 68
      Top = 40
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label4: TLabel
      Left = 63
      Top = 64
      Width = 42
      Height = 16
      Caption = 'Datum:'
    end
    object rgPrikazK_N: TRadioGroup
      Left = 111
      Top = 143
      Width = 378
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
        'Skupni podatki'
        'Komerciala'
        'Najem')
      TabOrder = 4
    end
    object rgOblika: TRadioGroup
      Left = 111
      Top = 115
      Width = 378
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
        'Po sobah'
        'Po tipih'
        'Po rajonih')
      TabOrder = 3
    end
    object rgSeznam: TRadioGroup
      Left = 111
      Top = 87
      Width = 378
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
        'Vse sobe'
        'Proste sobe'
        'Brez rezerviranih')
      TabOrder = 2
    end
    object EditObrat: TEdit
      Left = 111
      Top = 36
      Width = 258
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
    object EditDatumOd: TMaskEdit
      Left = 111
      Top = 62
      Width = 122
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
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object pnlNaslov: TPanel
      Left = 1
      Top = 1
      Width = 1096
      Height = 30
      Align = alTop
      Caption = 'Seznam Sob'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 5
      ExplicitWidth = 1092
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 502
    Width = 1098
    Height = 35
    Align = alBottom
    TabOrder = 4
    ExplicitTop = 501
    ExplicitWidth = 1094
    object Label5: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 7
      Width = 97
      Height = 24
      Margins.Top = 6
      Align = alLeft
      Caption = #352'tevilo vseh sob:'
      ExplicitHeight = 16
    end
    object Label6: TLabel
      AlignWithMargins = True
      Left = 413
      Top = 7
      Width = 110
      Height = 24
      Margins.Top = 6
      Align = alLeft
      Caption = #352'tevilo prostih sob:'
      ExplicitHeight = 16
    end
    object Label15: TLabel
      AlignWithMargins = True
      Left = 193
      Top = 7
      Width = 128
      Height = 24
      Margins.Top = 6
      Align = alLeft
      Caption = #352'tevilo zasedenih sob:'
      ExplicitHeight = 16
    end
    object Label8: TLabel
      AlignWithMargins = True
      Left = 615
      Top = 7
      Width = 108
      Height = 24
      Margins.Top = 6
      Align = alLeft
      Caption = #352'tevilo sam v sobi:'
      ExplicitHeight = 16
    end
    object S_VseSobe: TEdit
      AlignWithMargins = True
      Left = 107
      Top = 4
      Width = 80
      Height = 27
      TabStop = False
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      Text = '0'
      ExplicitLeft = 111
      ExplicitHeight = 24
    end
    object S_ZasSobe: TEdit
      AlignWithMargins = True
      Left = 327
      Top = 4
      Width = 80
      Height = 27
      TabStop = False
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
      Text = '0'
      ExplicitLeft = 335
      ExplicitHeight = 24
    end
    object S_ProstSobe: TEdit
      AlignWithMargins = True
      Left = 529
      Top = 4
      Width = 80
      Height = 27
      TabStop = False
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
      Text = '0'
      ExplicitLeft = 541
      ExplicitHeight = 24
    end
    object StSingle: TEdit
      AlignWithMargins = True
      Left = 729
      Top = 4
      Width = 80
      Height = 27
      TabStop = False
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
      Text = '0'
      ExplicitLeft = 745
      ExplicitHeight = 24
    end
  end
  object tblProstor_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from'
      '('
      
        'select OBRAT_ID, PROSTOR_ID, TIP_PROSTOR_ID, RAJON, STATUS_PROST' +
        'OR, OPIS_LEGE,'
      
        '       STATUS_N, DAT_NEUPORAB_OD, DAT_NEUPORAB_DO, OPOMBA as OPO' +
        'MBA_N,'
      
        '       Max(ZASEDENA) as Zasedena, Max(REZERV) as Rezervirana, 0.' +
        '0 as K_N'
      'from ('
      
        'select OBRAT_ID, PROSTOR_ID, TIP_PROSTOR_ID, RAJON, STATUS_PROST' +
        'OR, OPIS_LEGE,'
      '       STATUS_N, DAT_NEUPORAB_OD, DAT_NEUPORAB_DO, OPOMBA,'
      '       Decode(Min(ALI_ZASEDA_LEZ),'#39'N'#39',1.0,'
      
        '              Decode(Sign(ST_LEZISC-count(PRIJAVA_ID)),1,0.0,1.0' +
        ')) as Zasedena, 0.0 as Rezerv'
      'from ('
      
        'select PREMESTITEV.OBRAT_ID,PREMESTITEV.PROSTOR_ID,PREMESTITEV.T' +
        'IP_PROSTOR_ID,'
      
        '       PREMESTITEV.PRIJAVA_ID,PRIJAVA.ALI_ZASEDA_LEZ,TIP_PROSTOR' +
        '.ST_LEZISC,'
      '       PROSTOR.RAJON,PROSTOR.STATUS_PROSTOR,PROSTOR.OPIS_LEGE,'
      
        '       PROSTOR.STATUS_N, PROSTOR.DAT_NEUPORAB_OD, PROSTOR.DAT_NE' +
        'UPORAB_DO, PROSTOR.OPOMBA'
      'from PREMESTITEV,PRIJAVA,TIP_PROSTOR,PROSTOR'
      'where PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = PROSTOR.VRSTA_PROSTORA'
      '  and PREMESTITEV.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.STATUS = '#39'A'#39
      '  and PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID'
      '  and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and PRIJAVA.DAT_ODH > :Datum'
      '  and PRIJAVA.PRIJAVLJEN = '#39'D'#39
      '  and PRIJAVA.OBRAT_ID = :Obrat'
      ') A'
      
        'group by OBRAT_ID,PROSTOR_ID,TIP_PROSTOR_ID,RAJON,STATUS_PROSTOR' +
        ',OPIS_LEGE,ST_LEZISC,'
      '         STATUS_N, DAT_NEUPORAB_OD, DAT_NEUPORAB_DO, OPOMBA'
      'UNION all'
      
        'select PROSTOR.OBRAT_ID,PROSTOR.PROSTOR_ID,PROSTOR.TIP_PROSTOR_I' +
        'D,PROSTOR.RAJON,'
      '       PROSTOR.STATUS_PROSTOR,PROSTOR.OPIS_LEGE,'
      
        '       PROSTOR.STATUS_N, PROSTOR.DAT_NEUPORAB_OD, PROSTOR.DAT_NE' +
        'UPORAB_DO, PROSTOR.OPOMBA,'
      '       0.0 as Zasedena, 0.0 as Rezerv'
      'from PROSTOR'
      'where PROSTOR.OBRAT_ID = :Obrat'
      '  and PROSTOR.VRSTA_PROSTORA=0'
      'UNION ALL'
      
        'select REZERV_DOLOCILA.OBRAT_ID,REZERV_PROSTORI.PROSTOR_ID,REZER' +
        'V_PROSTORI.TIP_PROSTOR_ID,PROSTOR.RAJON,'
      '       PROSTOR.STATUS_PROSTOR,PROSTOR.OPIS_LEGE,'
      
        '       PROSTOR.STATUS_N, PROSTOR.DAT_NEUPORAB_OD, PROSTOR.DAT_NE' +
        'UPORAB_DO, PROSTOR.OPOMBA,'
      '       0.0 as Zasedena, 1.0 as Rezerv'
      'from REZERV_PROSTORI,REZERV_DOLOCILA,PROSTOR'
      
        'where REZERV_PROSTORI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACI' +
        'JA_ID'
      '  and REZERV_PROSTORI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID'
      '  and REZERV_PROSTORI.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '  and REZERV_PROSTORI.TIP_PROSTOR_ID = PROSTOR.TIP_PROSTOR_ID'
      '  and PROSTOR.VRSTA_PROSTORA = 0'
      '  and REZERV_DOLOCILA.OBRAT_ID = PROSTOR.OBRAT_ID'
      '  and REZERV_PROSTORI.KOLIKO_OSEB>REZERV_PROSTORI.KORISTI_OSEB'
      '  and nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39
      '  and REZERV_DOLOCILA.DATUM_ZAC =  :Datum'
      '  and REZERV_DOLOCILA.OBRAT_ID = :Obrat'
      ') B'
      
        'group by OBRAT_ID,PROSTOR_ID,TIP_PROSTOR_ID,RAJON,STATUS_PROSTOR' +
        ',OPIS_LEGE,'
      '         STATUS_N, DAT_NEUPORAB_OD, DAT_NEUPORAB_DO, OPOMBA'
      ') C')
    Left = 392
    Top = 28
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object tblProstorMSSQL_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT DISTINCT PROSTOR.OBRAT_ID,PROSTOR.PROSTOR_ID,PROSTOR.TIP_' +
        'PROSTOR_ID,PROSTOR.RAJON,'
      '       PROSTOR.STATUS_PROSTOR, PROSTOR.OPIS_LEGE,'
      
        '       PROSTOR.STATUS_N, PROSTOR.DAT_NEUPORAB_OD, PROSTOR.DAT_NE' +
        'UPORAB_DO, PROSTOR.OPOMBA as OPOMBA_N,'
      
        '       CAST(CASE ISNULL(PREMESTITEV.DAT_KON,99.9) WHEN 99.9 THEN' +
        ' 0.0 ELSE 1.0 END AS FLOAT)  as Zasedena, 0.0 as Rezervirana'
      'FROM PROSTOR LEFT OUTER JOIN PREMESTITEV'
      '  ON (PROSTOR.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      '  AND PROSTOR.VRSTA_PROSTORA=PREMESTITEV.VRSTA_PROSTORA'
      '  AND PROSTOR.PROSTOR_ID=PREMESTITEV.PROSTOR_ID)'
      '  AND PROSTOR.OBRAT_ID=:OBRAT'
      'WHERE  ISNULL(PREMESTITEV.STATUS,'#39'A'#39')='#39'A'#39
      
        '      AND ISNULL(PREMESTITEV.DAT_KON,GETDATE())> CAST(ROUND(CAST' +
        '(GETDATE() AS DECIMAL),0,1) AS DATETIME)'
      '      AND ISNULL(PREMESTITEV.VRSTA_STORITVE,3)=3'
      '')
    Left = 492
    Top = 26
    ParamData = <
      item
        Name = 'OBRAT'
      end>
  end
  object tblProstor_osn_KN: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from'
      '('
      
        'select OBRAT_ID, PROSTOR_ID, TIP_PROSTOR_ID, RAJON, STATUS_PROST' +
        'OR, OPIS_LEGE,'
      
        '       Max(ZASEDENA) as Zasedena, 0.0 as Rezervirana, Max(K_N) a' +
        's K_N'
      'from ('
      
        'select OBRAT_ID, PROSTOR_ID, TIP_PROSTOR_ID, RAJON, STATUS_PROST' +
        'OR, OPIS_LEGE,'
      #9'   Decode(Min(ALI_ZASEDA_LEZ),'#39'N'#39',1.0,'
      
        #9'   Decode(Sign(ST_LEZISC-count(PRIJAVA_ID)),1,0.0,1.0)) as Zase' +
        'dena,'
      #9'   0 as K_N'
      'from ('
      
        'select PREMESTITEV.OBRAT_ID,PREMESTITEV.PROSTOR_ID,PREMESTITEV.T' +
        'IP_PROSTOR_ID,'
      
        '       PREMESTITEV.PRIJAVA_ID,PRIJAVA.ALI_ZASEDA_LEZ,TIP_PROSTOR' +
        '.ST_LEZISC,'
      '       PROSTOR.RAJON,PROSTOR.STATUS_PROSTOR,PROSTOR.OPIS_LEGE'
      'from PREMESTITEV,PRIJAVA,TIP_PROSTOR,PROSTOR'
      'where PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = PROSTOR.VRSTA_PROSTORA'
      '  and PREMESTITEV.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '  and PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID'
      '  and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.STATUS = '#39'A'#39
      '  and PREMESTITEV.PRIJAVLJEN = '#39'D'#39
      '  and PREMESTITEV.DAT_KON > :Datum'
      '  and PREMESTITEV.OBRAT_ID = :Obrat'
      ') A'
      
        'group by OBRAT_ID,PROSTOR_ID,TIP_PROSTOR_ID,RAJON,STATUS_PROSTOR' +
        ',OPIS_LEGE,ST_LEZISC'
      'UNION all'
      'select P.*, nvl(Z.K_N,0) K_N'
      'from ('
      
        'select PROSTOR.OBRAT_ID,PROSTOR.PROSTOR_ID,PROSTOR.TIP_PROSTOR_I' +
        'D,PROSTOR.RAJON,'
      '       PROSTOR.STATUS_PROSTOR,PROSTOR.OPIS_LEGE, 0 as Zasedena'
      'from PROSTOR'
      'where PROSTOR.OBRAT_ID = :Obrat'
      '  and PROSTOR.VRSTA_PROSTORA=0'
      ') P,'
      '('
      'select TIP_PROSTOR_ID, PROSTOR_ID, 1 as K_N'
      'from ZAKUP'
      'where STEVILO = 1'
      '  and nvl(PROSTOR_ID,0) <> 0'
      '  and DATUM_DO > :Datum'
      '  and DATUM_OD <= :Datum'
      '  and OBRAT_ID = :Obrat'
      ') Z'
      'where P.TIP_PROSTOR_ID=Z.TIP_PROSTOR_ID(+)'
      '  and P.PROSTOR_ID=Z.PROSTOR_ID(+)'
      ') B'
      
        'group by OBRAT_ID,PROSTOR_ID,TIP_PROSTOR_ID,RAJON,STATUS_PROSTOR' +
        ',OPIS_LEGE'
      ') C'
      '')
    Left = 612
    Top = 24
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
end
