object frmAnaliticniRacuni: TfrmAnaliticniRacuni
  Left = 65
  Top = 106
  Caption = 'Analiti'#269'ni pregled ra'#269'unov'
  ClientHeight = 476
  ClientWidth = 1039
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 457
    Width = 1039
    Height = 19
    Panels = <>
    ExplicitTop = 456
    ExplicitWidth = 1035
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1039
    Height = 189
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1035
    object Label2: TLabel
      Left = 44
      Top = 37
      Width = 37
      Height = 16
      Alignment = taRightJustify
      Caption = 'Obrat:'
    end
    object Label3: TLabel
      Left = 14
      Top = 129
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label4: TLabel
      Left = 199
      Top = 129
      Width = 66
      Height = 16
      Caption = 'do datuma:'
    end
    object Label8: TLabel
      Left = 45
      Top = 70
      Width = 37
      Height = 16
      Alignment = taRightJustify
      Caption = 'Izbira:'
    end
    object Label5: TLabel
      Left = 15
      Top = 99
      Width = 67
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od '#353'tevilke:'
    end
    object Label6: TLabel
      Left = 200
      Top = 99
      Width = 65
      Height = 16
      Alignment = taRightJustify
      Caption = 'do '#353'tevilke:'
    end
    object Label10: TLabel
      Left = 39
      Top = 160
      Width = 42
      Height = 16
      Alignment = taRightJustify
      Caption = 'Prika'#382'i:'
    end
    object EditObrat: TEdit
      Left = 87
      Top = 34
      Width = 286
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
      Left = 271
      Top = 126
      Width = 102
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
      OnExit = EditDatumDoExit
    end
    object EditDatumOd: TMaskEdit
      Left = 88
      Top = 126
      Width = 96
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
      TabOrder = 4
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object rgIzbira: TRadioGroup
      Left = 88
      Top = 64
      Width = 285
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
        'Po '#353'evilki'
        'Po datumu')
      TabOrder = 1
      OnExit = rgIzbiraExit
    end
    object EditSifraOd: TEdit
      Left = 88
      Top = 96
      Width = 96
      Height = 24
      TabOrder = 2
      OnExit = EditSifraOdExit
    end
    object EditSifraDo: TEdit
      Left = 271
      Top = 96
      Width = 102
      Height = 24
      TabOrder = 3
      OnExit = EditSifraDoExit
    end
    object rgOblika: TRadioGroup
      Left = 87
      Top = 156
      Width = 285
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
        'Vsi'
        'Ra'#269'uni'
        'Dobavnice')
      TabOrder = 6
    end
    object cbNewPage: TCheckBox
      Left = 392
      Top = 161
      Width = 201
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Vsak dokument na svojo stran'
      TabOrder = 7
    end
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 1037
      Height = 30
      Align = alTop
      Caption = 'Analiti'#269'ni pregled ra'#269'unov'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 8
      ExplicitWidth = 1033
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 417
    Width = 1039
    Height = 40
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 416
    ExplicitWidth = 1035
    DesignSize = (
      1039
      40)
    object btnCancel: TBitBtn
      Left = 956
      Top = 9
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
      ExplicitLeft = 952
    end
    object btnTiskaj: TBitBtn
      Left = 232
      Top = 9
      Width = 75
      Height = 25
      Caption = 'Tiskaj'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 0
      OnClick = btnTiskajClick
    end
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 226
      Height = 40
      TabOrder = 2
      object Label14: TLabel
        Left = 11
        Top = 12
        Width = 46
        Height = 16
        Caption = 'Iskanje:'
      end
      object edtSearch: TEdit
        Left = 63
        Top = 8
        Width = 154
        Height = 24
        CharCase = ecUpperCase
        Enabled = False
        TabOrder = 0
      end
    end
  end
  object grdRacuni: TDBGrid
    Left = 0
    Top = 189
    Width = 1039
    Height = 228
    Align = alClient
    DataSource = dmObracun.dsAnalitRacuni
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnEnter = grdRacuniEnter
    OnKeyPress = grdRacuniKeyPress
    OnTitleClick = grdRacuniTitleClick
    Columns = <
      item
        Expanded = False
        FieldName = 'RACUN_ID'
        Title.Caption = 'Ra'#269'un'
        Title.Color = clHighlightText
        Width = 51
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Opis_zapored'
        Title.Caption = 'Zaporedni'
        Width = 69
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Opis_status'
        Title.Caption = 'Status'
        Width = 58
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IMEGOSTA'
        Title.Caption = 'Ime gosta'
        Width = 250
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'STEVILKASOBE'
        Title.Caption = 'Soba'
        Width = 56
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZNESEK_RACUNA'
        Title.Caption = 'Znesek ra'#269'una'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV'
        Title.Caption = 'Skupina'
        Width = 250
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'REZERVACIJA_ID'
        Title.Caption = 'Rezervacija'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_RACUNA'
        Title.Caption = 'Datum ra'#269'una'
        Width = 115
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_OD'
        Title.Caption = 'Od datuma'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_DO'
        Title.Caption = 'Do datuma'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Opis_vrsta'
        Title.Caption = 'Vrsta'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RECEPTOR'
        Title.Caption = 'Receptor'
        Width = 244
        Visible = True
      end>
  end
  object sqlAR_osn: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT RACUNI.RACUN_ID,RACUNI.RACUN_ZAP,RACUNI.ZNESEK_RACUNA,RAC' +
        'UNI.DOLG_RACUNA,'
      '       RACUNI.DATUM_RACUNA,RACUNI.DATUM_OD,RACUNI.DATUM_DO,'
      
        '       RACUNI.PRIJAVA_ID,RACUNI.STATUS,RACUNI.HOTEL_PROST, RACUN' +
        'I.GOST_ID,'
      
        '       substr(decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,decode(n' +
        'vl(RACUNI.NAZIV_GOST,'#39#39#39#39'),'#39#39#39#39',GOST.NAZIV,RACUNI.NAZIV_GOST||'#39' ' +
        '/ '#39'||GOST.NAZIV)),1,50) as ImeGosta,'
      '       RACUNI.PROSTOR_ID as StevilkaSobe,'
      '       PRIJAVA.REZERVACIJA_ID,PRIJAVA.SKUPINA_ID, PARTNER.NAZIV,'
      '       PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH,'
      '       RACUNI.VR_PROC_POPUST_1,RACUNI.VR_PROC_POPUST_2,'
      '       RACUNI.VR_PROC_POPUST_3,RACUNI.VR_PROC_POPUST_4,'
      '       RACUNI.ZNESEK_POPUST_1,RACUNI.ZNESEK_POPUST_2,'
      '       RACUNI.ZNESEK_POPUST_3,RACUNI.ZNESEK_POPUST_4,'
      '       OSEBJE.NAZIV as RECEPTOR'
      'FROM RACUNI, GOST, OSEBJE, PRIJAVA, PARTNER'
      'WHERE RACUNI.GOST_ID  = GOST.GOST_ID(+)  AND'
      '      RACUNI.OSEBA_ID = OSEBJE.OSEBA_ID(+) AND'
      '      RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+) AND'
      '      RACUNI.OBRAT_ID = PRIJAVA.OBRAT_ID(+) AND'
      '      PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) AND'
      '      RACUNI.OBRAT_ID = :Obrat AND'
      '      RACUNI.RACUN_ID >= :OdRac AND'
      '      RACUNI.RACUN_ID <= :DoRac')
    Left = 650
    Top = 80
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'OdRac'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'DoRac'
        DataType = ftInteger
        Value = 10
      end>
  end
end
