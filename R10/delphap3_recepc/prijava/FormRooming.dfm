inherited frmRooming: TfrmRooming
  Caption = 'Rooming'
  ClientHeight = 623
  ClientWidth = 801
  Font.Height = -13
  Font.Name = 'Tahoma'
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  ExplicitWidth = 813
  ExplicitHeight = 661
  TextHeight = 16
  inherited StatusBar: TStatusBar
    Top = 604
    Width = 801
    ExplicitTop = 603
    ExplicitWidth = 797
  end
  inherited pnlButtons: TPanel
    Top = 569
    Width = 801
    TabOrder = 2
    ExplicitTop = 568
    ExplicitWidth = 797
    inherited btnOk: TButton
      Left = 626
      Top = 6
      Anchors = [akRight, akBottom]
      Visible = False
      ExplicitLeft = 622
      ExplicitTop = 6
    end
    inherited btnCancel: TButton
      Left = 709
      Top = 6
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      ExplicitLeft = 705
      ExplicitTop = 6
    end
    object pnlKljuc: TPanel
      Left = 383
      Top = 1
      Width = 160
      Height = 40
      TabOrder = 2
      object Label10: TLabel
        Left = 66
        Top = 10
        Width = 61
        Height = 16
        Caption = '&Klju'#269'i sobe'
      end
      object btnKljuc: TSpeedButton
        Left = 20
        Top = 2
        Width = 30
        Height = 31
        Hint = 'Izdelana klju'#269'ev sob'
        ImageIndex = 401
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnKljucClick
      end
    end
    object Panel2: TPanel
      Left = 222
      Top = 1
      Width = 163
      Height = 40
      TabOrder = 3
      object Label9: TLabel
        Left = 66
        Top = 10
        Width = 74
        Height = 16
        Caption = '&Prijava gosta'
      end
      object btnNovi: TSpeedButton
        Left = 20
        Top = -3
        Width = 30
        Height = 31
        Hint = 'Prijava novega gosta'
        ImageIndex = 371
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNoviClick
      end
    end
    object Panel3: TPanel
      Left = 0
      Top = 1
      Width = 222
      Height = 40
      TabOrder = 4
      object Label8: TLabel
        Left = 12
        Top = 10
        Width = 46
        Height = 16
        Caption = 'Iskanje:'
      end
      object edtSearch: TEdit
        Left = 64
        Top = 6
        Width = 149
        Height = 24
        CharCase = ecUpperCase
        Enabled = False
        TabOrder = 0
        Text = 'EDTSEARCH'
      end
    end
    object btnTiskaj: TBitBtn
      Left = 553
      Top = 6
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 5
      OnClick = btnTiskajClick
    end
  end
  object grd: TDBGrid
    Left = 0
    Top = 249
    Width = 801
    Height = 320
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsSobeRezervacije
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgTitleClick]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnDrawColumnCell = grdDrawColumnCell
    OnDblClick = grdDblClick
    OnKeyDown = grdKeyDown
    OnKeyPress = grdKeyPress
    OnTitleClick = grdTitleClick
    Columns = <
      item
        Expanded = False
        FieldName = 'PROSTOR_ID'
        Title.Caption = 'Soba'
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Naziv prostora'
        Title.Caption = 'Tip prostora'
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLIKO_OSEB'
        Title.Caption = #352't. oseb'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KORISTI_OSEB'
        Title.Caption = 'Kori'#353#269'eno'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV_OSEBA'
        Title.Caption = 'Ime gosta'
        Width = 350
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'Kljuci'
        Title.Caption = 'Klju'#269'i'
        Width = 50
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 801
    Height = 249
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 797
    object Label1: TLabel
      Left = 16
      Top = 46
      Width = 71
      Height = 16
      Alignment = taRightJustify
      Caption = 'Rezervacija:'
      FocusControl = DBEdit1
    end
    object Label2: TLabel
      Left = 46
      Top = 76
      Width = 41
      Height = 16
      Alignment = taRightJustify
      Caption = 'Oseba:'
      FocusControl = DBEdit3
    end
    object Label3: TLabel
      Left = 37
      Top = 106
      Width = 50
      Height = 16
      Alignment = taRightJustify
      Caption = 'Skupina:'
      FocusControl = DBEdit4
    end
    object Label4: TLabel
      Left = 34
      Top = 136
      Width = 53
      Height = 16
      Alignment = taRightJustify
      Caption = 'Obdobje:'
      FocusControl = DBEdit5
    end
    object Label5: TLabel
      Left = 12
      Top = 166
      Width = 75
      Height = 16
      Alignment = taRightJustify
      Caption = 'Tip prostora:'
      FocusControl = DBEdit7
    end
    object Label6: TLabel
      Left = 39
      Top = 194
      Width = 48
      Height = 16
      Alignment = taRightJustify
      Caption = 'Koli'#269'ina:'
      FocusControl = DBEdit8
    end
    object Label7: TLabel
      Left = 34
      Top = 226
      Width = 53
      Height = 16
      Alignment = taRightJustify
      Caption = 'Opomba:'
      FocusControl = DBEdit9
    end
    object DBEdit1: TDBEdit
      Left = 93
      Top = 41
      Width = 85
      Height = 24
      DataField = 'REZERVACIJA_ID'
      DataSource = frmSeznamRez.dsRezerv_doloc
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object DBEdit2: TDBEdit
      Left = 182
      Top = 41
      Width = 85
      Height = 24
      DataField = 'DOLOCILO_ID'
      DataSource = frmSeznamRez.dsRezerv_doloc
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object DBEdit3: TDBEdit
      Left = 93
      Top = 71
      Width = 400
      Height = 24
      DataField = 'NAZIV_OSEBA'
      DataSource = frmSeznamRez.dsRezerv_doloc
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object DBEdit4: TDBEdit
      Left = 93
      Top = 101
      Width = 400
      Height = 24
      DataField = 'IMESKUPINE'
      DataSource = frmSeznamRez.dsRezerv_doloc
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object DBEdit5: TDBEdit
      Left = 93
      Top = 131
      Width = 85
      Height = 24
      DataField = 'DATUM_ZAC'
      DataSource = frmSeznamRez.dsRezerv_doloc
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object DBEdit6: TDBEdit
      Left = 182
      Top = 131
      Width = 85
      Height = 24
      DataField = 'DATUM_KON'
      DataSource = frmSeznamRez.dsRezerv_doloc
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object DBEdit7: TDBEdit
      Left = 93
      Top = 161
      Width = 400
      Height = 24
      DataField = 'NAZIVTIPPROSTOR'
      DataSource = frmSeznamRez.dsRezerv_doloc
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
    object DBEdit8: TDBEdit
      Left = 93
      Top = 191
      Width = 85
      Height = 24
      DataField = 'KOLIKO_SOB'
      DataSource = frmSeznamRez.dsRezerv_doloc
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object DBEdit9: TDBEdit
      Left = 93
      Top = 221
      Width = 703
      Height = 24
      DataField = 'OPOMBA'
      DataSource = frmSeznamRez.dsRezerv_doloc
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 799
      Height = 34
      Align = alTop
      Caption = 'ROOMING LISTA'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 9
      ExplicitWidth = 795
    end
    object cbVsaDolocila: TCheckBox
      Left = 298
      Top = 45
      Width = 217
      Height = 17
      TabStop = False
      Caption = 'Prikaz vseh dolo'#269'il rezervacije'
      TabOrder = 10
      OnClick = cbVsaDolocilaClick
    end
  end
  object sqlOsn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT REZERV_PROSTORI.*'
      'FROM REZERV_PROSTORI'
      
        '     inner join REZERV_DOLOCILA on REZERV_DOLOCILA.REZERVACIJA_I' +
        'D = REZERV_PROSTORI.REZERVACIJA_ID'
      
        '                               and REZERV_DOLOCILA.DOLOCILO_ID =' +
        ' REZERV_PROSTORI.DOLOCILO_ID'
      
        '                               and coalesce(REZERV_DOLOCILA.STAT' +
        'US,'#39' '#39') <> '#39'S'#39
      'WHERE REZERV_PROSTORI.REZERVACIJA_ID = :REZERVACIJA_ID'
      
        '    AND (REZERV_PROSTORI.DOLOCILO_ID = :DOLOCILO_ID OR 0=:DOLOCI' +
        'LO_ID)')
    Left = 714
    Top = 104
    ParamData = <
      item
        Name = 'REZERVACIJA_ID'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'DOLOCILO_ID'
        DataType = ftFloat
        ParamType = ptInput
      end>
  end
  object dsSobeRezervacije: TDataSource
    DataSet = sqlSobeRezervacije
    Left = 628
    Top = 104
  end
  object sqlSobeRezervacije: TFDQuery
    OnCalcFields = sqlSobeRezervacijeCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM REZERV_PROSTORI'
      'WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND '
      '               DOLOCILO_ID = :DOLOCILO_ID')
    Left = 528
    Top = 104
    ParamData = <
      item
        Name = 'REZERVACIJA_ID'
        DataType = ftFloat
      end
      item
        Name = 'DOLOCILO_ID'
        DataType = ftFloat
      end>
    object sqlSobeRezervacijePROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PROSTOR_ID'
    end
    object sqlSobeRezervacijeKOLIKO_OSEB: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KOLIKO_OSEB'
    end
    object sqlSobeRezervacijeVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
    end
    object sqlSobeRezervacijeREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlSobeRezervacijeDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
    end
    object sqlSobeRezervacijeTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlSobeRezervacijeKORISTI_OSEB: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KORISTI_OSEB'
    end
    object sqlSobeRezervacijeDATUM_UPDATE: TDateTimeField
      FieldName = 'DATUM_UPDATE'
    end
    object sqlSobeRezervacijeNazivprostora: TStringField
      FieldKind = fkCalculated
      FieldName = 'Naziv prostora'
      Size = 30
      Calculated = True
    end
    object sqlSobeRezervacijeGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlSobeRezervacijeNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlSobeRezervacijeKljuci: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Kljuci'
      Calculated = True
    end
    object sqlSobeRezervacijeStatusSoba: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'StatusSoba'
      Calculated = True
    end
  end
end
