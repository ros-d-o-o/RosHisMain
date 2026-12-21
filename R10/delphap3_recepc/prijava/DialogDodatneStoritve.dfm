object DlgDodatneStoritve: TDlgDodatneStoritve
  Left = 0
  Top = 159
  Caption = 'Dodatne Storitve Gosta'
  ClientHeight = 423
  ClientWidth = 788
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 788
    Height = 33
    Align = alTop
    BevelOuter = bvNone
    Color = 12477460
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 784
    object Label1: TLabel
      Left = 78
      Top = 7
      Width = 92
      Height = 16
      Caption = #352'tevilka prijave:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object edPrijava_id: TEdit
      Left = 176
      Top = 4
      Width = 108
      Height = 24
      Enabled = False
      TabOrder = 0
      Text = '0'
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 33
    Width = 788
    Height = 335
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 784
    ExplicitHeight = 334
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 784
      Height = 145
      Align = alTop
      BevelOuter = bvNone
      Enabled = False
      TabOrder = 0
      ExplicitWidth = 780
      object Panel3: TPanel
        Left = 289
        Top = 0
        Width = 495
        Height = 145
        Align = alClient
        BevelKind = bkFlat
        BevelOuter = bvNone
        TabOrder = 0
        ExplicitWidth = 491
        object Label3: TLabel
          Left = 15
          Top = 12
          Width = 113
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Priimek in ime:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label4: TLabel
          Left = 15
          Top = 38
          Width = 113
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Naslov:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label5: TLabel
          Left = 15
          Top = 61
          Width = 113
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Kraj:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label6: TLabel
          Left = 15
          Top = 86
          Width = 113
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Rojen:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label7: TLabel
          Left = 15
          Top = 112
          Width = 113
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Opomba:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object podatki1: TEdit
          Left = 134
          Top = 8
          Width = 363
          Height = 24
          CharCase = ecUpperCase
          TabOrder = 0
          Text = 'PODATKI1'
        end
        object podatki2: TEdit
          Left = 134
          Top = 34
          Width = 363
          Height = 24
          Enabled = False
          TabOrder = 1
          Text = 'podatki2'
        end
        object podatki3: TEdit
          Left = 134
          Top = 59
          Width = 363
          Height = 24
          Enabled = False
          TabOrder = 2
          Text = 'podatki3'
        end
        object podatki4: TEdit
          Left = 134
          Top = 84
          Width = 363
          Height = 24
          Enabled = False
          TabOrder = 3
          Text = 'podatki4'
        end
        object podatki5: TEdit
          Left = 134
          Top = 110
          Width = 363
          Height = 24
          Enabled = False
          TabOrder = 4
          Text = 'podatki5'
        end
      end
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 289
        Height = 145
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 1
        object Label2: TLabel
          Left = 84
          Top = 9
          Width = 84
          Height = 16
          Caption = #352'tevilka gosta:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object VHotelu: TPanel
          Left = 0
          Top = 52
          Width = 289
          Height = 93
          Align = alBottom
          BevelKind = bkFlat
          BevelOuter = bvNone
          Enabled = False
          TabOrder = 0
          object Label42: TLabel
            Left = 137
            Top = 6
            Width = 65
            Height = 16
            Caption = 'biva v sobi:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label8: TLabel
            Left = 12
            Top = 63
            Width = 46
            Height = 16
            Caption = 'biva od:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label9: TLabel
            Left = 155
            Top = 63
            Width = 46
            Height = 16
            Caption = 'biva do:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object stsobe: TEdit
            Left = 208
            Top = 2
            Width = 74
            Height = 24
            Enabled = False
            TabOrder = 0
          end
          object nazivbivanja: TEdit
            Left = 8
            Top = 32
            Width = 274
            Height = 24
            Enabled = False
            TabOrder = 1
          end
          object Edit1: TEdit
            Left = 64
            Top = 62
            Width = 74
            Height = 24
            Enabled = False
            TabOrder = 2
          end
          object Edit2: TEdit
            Left = 208
            Top = 61
            Width = 74
            Height = 24
            Enabled = False
            TabOrder = 3
          end
        end
        object edGost_id: TEdit
          Left = 174
          Top = 6
          Width = 108
          Height = 24
          Enabled = False
          TabOrder = 1
          Text = '0'
          OnChange = GOST_IDChange
        end
      end
    end
    object mreza: TwwDBGrid
      Left = 0
      Top = 145
      Width = 784
      Height = 186
      Selected.Strings = (
        'STORITEV'#9'6'#9'Storitev'
        'NAZIV'#9'30'#9'Naziv'
        'DATUM'#9'9'#9'Datum'
        'DatumDo'#9'9'#9'Datum do'
        'Kolicina'#9'7'#9'Kolicina'
        'Cena'#9'10'#9'Cena'
        'Znesek'#9'11'#9'Znesek'
        'OZNAKA'#9'5'#9'Valuta'
        'OBRACUN'#9'14'#9'Na'#269'in obra'#269'una'
        'Oblika_stor'#9'10'#9'Oblika'
        'Aktivna'#9'5'#9'Aktivna'
        'VRSTA'#9'14'#9'Vrsta'
        'Cenik'#9'20'#9'Cenik'
        'OBRAT'#9'25'#9'Obrat'
        'SOBA'#9'10'#9'Soba'
        'GastRac'#9'10'#9'GastRac'
        'Placilo'#9'20'#9'Pla'#269'ano'
        'NAZIV_OSEBJE'#9'25'#9'Receptor')
      IniAttributes.Delimiter = ';;'
      IniAttributes.UnicodeIniFile = False
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      Align = alClient
      BorderStyle = bsNone
      DataSource = dsDodstor
      Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
      TabOrder = 1
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      TitleLines = 1
      TitleButtons = False
      OnCalcCellColors = mrezaCalcCellColors
      OnDblClick = mrezaDblClick
      OnKeyDown = mrezaKeyDown
      ExplicitWidth = 780
      ExplicitHeight = 185
    end
  end
  object StatusBar: TStatusBar
    Left = 0
    Top = 404
    Width = 788
    Height = 19
    Panels = <
      item
        Text = 'Obrat :'
        Width = 250
      end
      item
        Text = 'Receptor :'
        Width = 250
      end
      item
        Width = 50
      end>
    SizeGrip = False
    ExplicitTop = 403
    ExplicitWidth = 784
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 368
    Width = 788
    Height = 36
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 3
    ExplicitTop = 367
    ExplicitWidth = 784
    DesignSize = (
      788
      36)
    object btnOk: TButton
      Left = 220
      Top = 4
      Width = 100
      Height = 25
      Hint = 'Izbira novega gosta preko seznama gostov'
      Caption = 'Novi - &Gost'
      ImageIndex = 371
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = btnOkClick
    end
    object btnCancel: TButton
      Left = 708
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Cancel = True
      Caption = 'Zapri'
      ImageIndex = 4
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      OnClick = btnCancelClick
      ExplicitLeft = 704
    end
    object BitBtn1: TButton
      Left = 326
      Top = 4
      Width = 100
      Height = 25
      Hint = 'Izbira novega gosta preko seznama sob'
      Caption = 'Nova - &Soba'
      ImageIndex = 372
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtn1Click
    end
    object BitBtn2: TButton
      Left = 10
      Top = 4
      Width = 95
      Height = 25
      Hint = 'Prenos izbrane storitve drugemu gostu'
      Caption = '&Prenos'
      ImageIndex = 365
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = BitBtn2Click
    end
    object btnPTT: TButton
      Left = 111
      Top = 4
      Width = 97
      Height = 25
      Hint = 'Seznam telefonskih impulzov'
      Caption = '&Telefon'
      ImageIndex = 370
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = btnPTTClick
    end
    object Button1: TButton
      Left = 438
      Top = 4
      Width = 90
      Height = 25
      Caption = 'Prijavnica'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 271
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 5
      OnClick = Button1Click
    end
  end
  object sqlDodStor: TFDQuery
    OnCalcFields = sqlDodStorCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID STORI' +
        'TEV, STORITEV.NAZIV NAZIV,'
      '       PREMESTITEV.PRIJAVLJEN, PREMESTITEV.KOLICINA KOLIKO,'
      
        '       PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VAL' +
        'UTA_ID,VALUTA.OZNAKA,'
      '       PREMESTITEV.DAT_ZAC DATUM, VRSTA_STORITVE.NAZIV VRSTA,'
      
        '       decode(PREMESTITEV.NAC_OBR_STORITEV,0,'#39'hotelski ra'#269'un'#39',1,' +
        #39'prosti ra'#269'un'#39','#39'---'#39') OBRACUN,'
      
        '       decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'#39'koli'#269'inska'#39',' +
        '1,'#39'trajajo'#269'a'#39','#39'---'#39') OBLIKA,'
      
        '       PREMESTITEV.NAC_OBR_STORITEV NAC_OBR,PREMESTITEV.OBLIKA_S' +
        'TORITVE,PREMESTITEV.DAT_KON KONEC,'
      
        '       PREMESTITEV.VRSTA_STORITVE VR_STOR, PREMESTITEV.PREMESTIT' +
        'EV_ID,'
      
        '       PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID,PREMESTITEV.' +
        'IZPIS_DANE,PREMESTITEV.POGODBA_ID,PREMESTITEV.STATUS,'
      
        '       PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREM' +
        'ESTITEV.RACUN_ZAP_PLACILO,'
      
        '       decode(PREMESTITEV.VRSTA_STORITVE,3,PREMESTITEV.PROSTOR_I' +
        'D,null) SOBA, STR_MESTO.NAZIV OBRAT,'
      '       OSEBJE.NAZIV NAZIV_OSEBJE, PREMESTITEV.CENIK_AI'
      
        'from PREMESTITEV, VALUTA, STR_MESTO, VRSTA_STORITVE, STORITEV, O' +
        'SEBJE'
      'where PREMESTITEV.PRIJAVA_ID=1'
      '      and PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'
      '      and PREMESTITEV.OBRAT_ID=STR_MESTO.STR_MESTO_ID'
      
        '      and PREMESTITEV.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORIT' +
        'VE(+)'
      '      and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+)'
      '      and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID(+)'
      '      and PREMESTITEV.RECEPTOR_ID=OSEBJE.OSEBA_ID(+)'
      'order by PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID')
    Left = 592
    Top = 232
    object sqlDodStorSTORITEV: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Storitev'
      DisplayWidth = 6
      FieldName = 'STORITEV'
    end
    object sqlDodStorNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlDodStorDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 9
      FieldName = 'DATUM'
    end
    object sqlDodStorDatumDo: TStringField
      DisplayLabel = 'Datum do'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'DatumDo'
      Calculated = True
    end
    object sqlDodStorKolicina: TFloatField
      DisplayWidth = 7
      FieldKind = fkCalculated
      FieldName = 'Kolicina'
      Calculated = True
    end
    object sqlDodStorCena: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlDodStorZnesek: TFloatField
      DisplayWidth = 11
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlDodStorOZNAKA: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlDodStorOBRACUN: TStringField
      DisplayLabel = 'Na'#269'in obra'#269'una'
      DisplayWidth = 14
      FieldName = 'OBRACUN'
      Size = 14
    end
    object sqlDodStorOblika_stor: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Oblika_stor'
      Calculated = True
    end
    object sqlDodStorAktivna: TStringField
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'Aktivna'
      Calculated = True
    end
    object sqlDodStorVRSTA: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 14
      FieldName = 'VRSTA'
      Size = 30
    end
    object sqlDodStorCenik: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Cenik'
      Size = 30
      Calculated = True
    end
    object sqlDodStorOBRAT: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 25
      FieldName = 'OBRAT'
      Size = 30
    end
    object sqlDodStorSOBA: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      DisplayWidth = 10
      FieldName = 'SOBA'
    end
    object sqlDodStorGastRac: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'GastRac'
      Calculated = True
    end
    object sqlDodStorPlacilo: TStringField
      DisplayLabel = 'Pla'#269'ano'
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Placilo'
      Calculated = True
    end
    object sqlDodStorNAZIV_OSEBJE: TStringField
      DisplayLabel = 'Receptor'
      DisplayWidth = 25
      FieldName = 'NAZIV_OSEBJE'
      Size = 50
    end
    object sqlDodStorNazivStrMesto: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'NazivStrMesto'
      Visible = False
      Calculated = True
    end
    object sqlDodStorOBLIKA: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldName = 'OBLIKA'
      Visible = False
      Size = 10
    end
    object sqlDodStorKONEC: TDateTimeField
      DisplayLabel = 'Datum do'
      DisplayWidth = 9
      FieldName = 'KONEC'
      Visible = False
    end
    object sqlDodStorNAC_OBR: TFloatField
      DisplayWidth = 10
      FieldName = 'NAC_OBR'
      Visible = False
    end
    object sqlDodStorVR_STOR: TFloatField
      DisplayWidth = 10
      FieldName = 'VR_STOR'
      Visible = False
    end
    object sqlDodStorPREMESTITEV_ID: TFloatField
      DisplayWidth = 16
      FieldName = 'PREMESTITEV_ID'
      Visible = False
    end
    object sqlDodStorOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Visible = False
    end
    object sqlDodStorPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Visible = False
    end
    object sqlDodStorDAT_PLACILO: TDateTimeField
      FieldName = 'DAT_PLACILO'
      Visible = False
    end
    object sqlDodStorRACUN_ZAP_PLACILO: TFloatField
      FieldName = 'RACUN_ZAP_PLACILO'
      Visible = False
    end
    object sqlDodStorRACUN_ID_PLACILO: TFloatField
      FieldName = 'RACUN_ID_PLACILO'
      Visible = False
    end
    object sqlDodStorVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Visible = False
    end
    object sqlDodStorPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Visible = False
      Size = 1
    end
    object sqlDodStorCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      Visible = False
    end
    object sqlDodStorCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
      Visible = False
    end
    object sqlDodStorVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Visible = False
    end
    object sqlDodStorKOLIKO: TFloatField
      FieldName = 'KOLIKO'
      Visible = False
    end
    object sqlDodStorSTATUS: TStringField
      DisplayLabel = 'Oblika'
      FieldName = 'STATUS'
      Visible = False
      Size = 1
    end
    object sqlDodStorOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
      Visible = False
    end
    object sqlDodStorIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'
      Visible = False
    end
    object sqlDodStorRECEPTOR_ID: TFloatField
      FieldName = 'RECEPTOR_ID'
      Visible = False
    end
    object sqlDodStorCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      Origin = 'CENIK_AI'
    end
  end
  object dsDodstor: TwwDataSource
    DataSet = sqlDodStor
    Left = 656
    Top = 232
  end
end
