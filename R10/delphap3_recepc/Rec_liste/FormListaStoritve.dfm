object frmListaStoritve: TfrmListaStoritve
  Left = 49
  Top = 86
  Caption = 'Seznam storitev'
  ClientHeight = 602
  ClientWidth = 1038
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 583
    Width = 1038
    Height = 19
    Panels = <>
    ExplicitTop = 582
    ExplicitWidth = 1034
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1038
    Height = 281
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 1034
    object Label1: TLabel
      Left = 756
      Top = 126
      Width = 91
      Height = 13
      Caption = 'Seznam storitev'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
    end
    object Label2: TLabel
      Left = 65
      Top = 32
      Width = 29
      Height = 13
      Caption = 'Obrat:'
    end
    object Label3: TLabel
      Left = 39
      Top = 82
      Width = 54
      Height = 13
      Caption = 'Od storitve:'
    end
    object Label4: TLabel
      Left = 39
      Top = 157
      Width = 55
      Height = 13
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 39
      Top = 180
      Width = 55
      Height = 13
      Caption = 'Do datuma:'
    end
    object btnGastro: TSpeedButton
      Left = 477
      Top = 51
      Width = 75
      Height = 25
      Caption = '&Gastronomija'
      OnClick = btnGastroClick
    end
    object Label8: TLabel
      Left = 196
      Top = 156
      Width = 32
      Height = 13
      Caption = 'Od ure'
    end
    object Label9: TLabel
      Left = 196
      Top = 180
      Width = 32
      Height = 13
      Caption = 'Do ure'
    end
    object Label10: TLabel
      Left = 29
      Top = 57
      Width = 65
      Height = 13
      Caption = 'Izbira storitev:'
    end
    object Label11: TLabel
      Left = 17
      Top = 205
      Width = 77
      Height = 13
      Caption = 'Oblika pregleda:'
    end
    object Label12: TLabel
      Left = 32
      Top = 231
      Width = 62
      Height = 13
      Caption = 'Oblika izpisa:'
    end
    object Label13: TLabel
      Left = 16
      Top = 258
      Width = 78
      Height = 13
      Caption = 'Vklop rezervacij:'
    end
    object btnZdrastvo: TSpeedButton
      Left = 401
      Top = 51
      Width = 75
      Height = 25
      Caption = '&Zdravstvo'
      OnClick = btnZdrastvoClick
    end
    object Label14: TLabel
      Left = 31
      Top = 130
      Width = 63
      Height = 13
      Caption = 'Izbira gostov:'
    end
    object Label15: TLabel
      Left = 41
      Top = 105
      Width = 54
      Height = 13
      Caption = 'Do storitve:'
    end
    object Label16: TLabel
      Left = 444
      Top = 32
      Width = 43
      Height = 13
      Caption = 'Vsi obrati'
    end
    object rgPrijavljeni: TRadioGroup
      Left = 100
      Top = 124
      Width = 300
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
        'Vsi gosti'
        'Samo prijavljeni')
      TabOrder = 8
      OnClick = rgPrijavljeniClick
    end
    object rgPrij_Rez: TRadioGroup
      Left = 100
      Top = 253
      Width = 204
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
        'Samo prijave'
        'Rezervacije')
      TabOrder = 16
    end
    object rgIzpis: TRadioGroup
      Left = 100
      Top = 226
      Width = 300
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
        'Analiti'#269'ni'
        'Sinteti'#269'ni'
        'Storno operacije')
      TabOrder = 15
    end
    object rgOblika: TRadioGroup
      Left = 100
      Top = 199
      Width = 300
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
        'Po sobi'
        'Po storitvah'
        'Po receptorju')
      TabOrder = 14
    end
    object rgIzbira: TRadioGroup
      Left = 100
      Top = 51
      Width = 300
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
        'VSE STORITVE'
        'IZBRANA')
      TabOrder = 2
      OnClick = rgIzbiraClick
      OnExit = rgIzbiraExit
    end
    object EditObrat: TEdit
      Left = 100
      Top = 28
      Width = 300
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
    object edtSifStorOd: TEdit
      Left = 100
      Top = 79
      Width = 44
      Height = 21
      TabOrder = 3
      Text = 'edtSifStorOd'
      OnExit = edtSifStorOdExit
      OnKeyDown = edtSifStorOdKeyDown
    end
    object edtStoritevOd: TEdit
      Left = 150
      Top = 79
      Width = 250
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      Text = 'edtStoritevOd'
    end
    object EditDatumOd: TMaskEdit
      Left = 100
      Top = 152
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
      TabOrder = 10
      Text = '  .  .    '
      OnExit = EditDatumExit
    end
    object EditDatumDo: TMaskEdit
      Left = 100
      Top = 176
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
      TabOrder = 12
      Text = '  .  .    '
      OnExit = EditDatumExit
    end
    object EditUraOd: TMaskEdit
      Left = 236
      Top = 152
      Width = 41
      Height = 21
      AutoSelect = False
      EditMask = '00:00;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 11
      Text = '  :  '
      OnExit = EditDatumExit
    end
    object EditUraDo: TMaskEdit
      Left = 236
      Top = 176
      Width = 41
      Height = 21
      AutoSelect = False
      EditMask = '00:00;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 13
      Text = '  :  '
      OnExit = EditDatumExit
    end
    object cbIzbiraDatum: TCheckBox
      Left = 414
      Top = 129
      Width = 102
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Datumska izbira'
      TabOrder = 9
      OnClick = cbIzbiraDatumClick
    end
    object cbIzloci: TCheckBox
      Left = 426
      Top = 81
      Width = 89
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Izlo'#269'i storitev'
      TabOrder = 7
    end
    object edtSifStorDo: TEdit
      Left = 100
      Top = 102
      Width = 44
      Height = 21
      TabOrder = 5
      Text = 'edtSifStor'
      OnExit = edtSifStorDoExit
      OnKeyDown = edtSifStorDoKeyDown
    end
    object edtStoritevDo: TEdit
      Left = 150
      Top = 102
      Width = 250
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      Text = 'edtStoritev'
    end
    object cbVsiObrati: TCheckBox
      Left = 496
      Top = 28
      Width = 20
      Height = 17
      TabStop = False
      TabOrder = 1
      OnClick = cbVsiObratiClick
    end
    object cbPopravki: TCheckBox
      Left = 408
      Top = 258
      Width = 107
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Prika'#382'i popravke'
      TabOrder = 17
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 1036
      Height = 25
      Align = alTop
      Caption = 'Seznam storitev'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 18
      ExplicitWidth = 1032
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 546
    Width = 1038
    Height = 37
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 545
    ExplicitWidth = 1034
    DesignSize = (
      1038
      37)
    object Label6: TLabel
      Left = 24
      Top = 10
      Width = 40
      Height = 13
      Caption = 'Koli'#269'ina:'
    end
    object Label7: TLabel
      Left = 181
      Top = 10
      Width = 45
      Height = 13
      Caption = 'Vrednost:'
    end
    object btnCancel: TBitBtn
      Left = 956
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 952
    end
    object EditKol: TEdit
      Left = 70
      Top = 6
      Width = 74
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
      Text = 'EditKol'
    end
    object EditVred: TEdit
      Left = 232
      Top = 6
      Width = 89
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
      Text = 'EditVred'
    end
    object btnTiskaj: TBitBtn
      Left = 493
      Top = 6
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 3
      OnClick = btnTiskajClick
    end
    object BitBtn1: TBitBtn
      Left = 412
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 4
      OnClick = BitBtn1Click
    end
  end
  object grdListaStor: TcxGrid
    Left = 0
    Top = 281
    Width = 1038
    Height = 265
    Align = alClient
    TabOrder = 3
    OnEnter = PostaviPregled
    ExplicitWidth = 1034
    ExplicitHeight = 264
    object grdListaStorDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCustomDrawCell = grdListaStorDBTableView1CustomDrawCell
      DataController.DataSource = dsListaStor
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      object grdListaStorDBTableView1Prij_Rez: TcxGridDBColumn
        DataBinding.FieldName = 'Prij_Rez'
        Visible = False
      end
      object grdListaStorDBTableView1ImeGosta: TcxGridDBColumn
        DataBinding.FieldName = 'ImeGosta'
        Width = 180
      end
      object grdListaStorDBTableView1Drzava: TcxGridDBColumn
        DataBinding.FieldName = 'Drzava'
        Width = 50
      end
      object grdListaStorDBTableView1SOBAGOSTA: TcxGridDBColumn
        DataBinding.FieldName = 'SOBAGOSTA'
      end
      object grdListaStorDBTableView1NazivStor: TcxGridDBColumn
        DataBinding.FieldName = 'NazivStor'
      end
      object grdListaStorDBTableView1Koliko: TcxGridDBColumn
        DataBinding.FieldName = 'Koliko'
      end
      object grdListaStorDBTableView1Cena: TcxGridDBColumn
        DataBinding.FieldName = 'Cena'
      end
      object grdListaStorDBTableView1Znesek: TcxGridDBColumn
        DataBinding.FieldName = 'Znesek'
      end
      object grdListaStorDBTableView1DatumOd: TcxGridDBColumn
        DataBinding.FieldName = 'DatumOd'
      end
      object grdListaStorDBTableView1DatumDo: TcxGridDBColumn
        DataBinding.FieldName = 'DatumDo'
      end
      object grdListaStorDBTableView1OPOMBA: TcxGridDBColumn
        DataBinding.FieldName = 'OPOMBA'
        OnGetCellHint = grdListaStorDBTableView1OPOMBAGetCellHint
        Width = 20
        IsCaptionAssigned = True
      end
      object grdListaStorDBTableView1Receptor: TcxGridDBColumn
        DataBinding.FieldName = 'Receptor'
      end
      object grdListaStorDBTableView1NazivStrMesto: TcxGridDBColumn
        DataBinding.FieldName = 'NazivStrMesto'
      end
      object grdListaStorDBTableView1GastRac: TcxGridDBColumn
        DataBinding.FieldName = 'GastRac'
      end
      object grdListaStorDBTableView1PRIJAVA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PRIJAVA_ID'
      end
      object grdListaStorDBTableView1RACUN_ID_PLACILO: TcxGridDBColumn
        DataBinding.FieldName = 'RACUN_ID_PLACILO'
      end
      object grdListaStorDBTableView1DATUM_RACUNA: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM_RACUNA'
      end
      object grdListaStorDBTableView1VRSTA_STORITVE: TcxGridDBColumn
        DataBinding.FieldName = 'VRSTA_STORITVE'
      end
      object grdListaStorDBTableView1STORITEV_ID: TcxGridDBColumn
        DataBinding.FieldName = 'STORITEV_ID'
      end
      object grdListaStorDBTableView1CENA_SIT: TcxGridDBColumn
        DataBinding.FieldName = 'CENA_SIT'
        Visible = False
      end
      object grdListaStorDBTableView1KOLICINA: TcxGridDBColumn
        DataBinding.FieldName = 'KOLICINA'
        Visible = False
      end
      object grdListaStorDBTableView1DAT_ZAC: TcxGridDBColumn
        DataBinding.FieldName = 'DAT_ZAC'
        Visible = False
      end
      object grdListaStorDBTableView1DAT_KON: TcxGridDBColumn
        DataBinding.FieldName = 'DAT_KON'
        Visible = False
      end
      object grdListaStorDBTableView1OSEBA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OSEBA_ID'
        Visible = False
      end
      object grdListaStorDBTableView1POGODBA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'POGODBA_ID'
        Visible = False
      end
      object grdListaStorDBTableView1OBLIKA_STORITVE: TcxGridDBColumn
        DataBinding.FieldName = 'OBLIKA_STORITVE'
        Visible = False
      end
      object grdListaStorDBTableView1NAZIV_OSEBA: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV_OSEBA'
        Visible = False
      end
      object grdListaStorDBTableView1CENA_VLT: TcxGridDBColumn
        DataBinding.FieldName = 'CENA_VLT'
        Visible = False
      end
      object grdListaStorDBTableView1VALUTA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'VALUTA_ID'
        Visible = False
      end
      object grdListaStorDBTableView1OBRAT: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT'
        Visible = False
      end
    end
    object grdListaStorLevel1: TcxGridLevel
      GridView = grdListaStorDBTableView1
    end
  end
  object dsListaStor: TDataSource
    DataSet = sqlListaStor
    Left = 608
    Top = 4
  end
  object sqlListaStor: TFDQuery
    OnCalcFields = sqlListaStorCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select PREMESTITEV.PRIJAVA_ID,RPAD('#39'P'#39',50) as NAZIV_OSEBA,'
      '       PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,'
      
        '       PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VAL' +
        'UTA_ID,PREMESTITEV.KOLICINA,'
      '       PREMESTITEV.DAT_ZAC,PREMESTITEV.DAT_KON,'
      
        '       PREMESTITEV.RACUN_ID_PLACILO, RACUNI.DATUM_RACUNA, PREMES' +
        'TITEV.OSEBA_ID as OBRAT,PREMESTITEV.POGODBA_ID,PREMESTITEV.RECEP' +
        'TOR_ID as OSEBA_ID,'
      
        '       PREMESTITEV.OBLIKA_STORITVE,PREMEST.PROSTOR_ID as SobaGos' +
        'ta, PREMESTITEV.OPOMBA'
      'from PREMESTITEV'
      
        '     left outer join PREMESTITEV PREMEST on PREMESTITEV.PRIJAVA_' +
        'ID = PREMEST.PRIJAVA_ID'
      
        '                                        and PREMEST.VRSTA_STORIT' +
        'VE = 3'
      '                                        and PREMEST.STATUS = '#39'A'#39
      
        '     left outer join RACUNI on PREMESTITEV.RACUN_ID_PLACILO = RA' +
        'CUNI.RACUN_ID'
      
        '                           and PREMESTITEV.RACUN_ZAP_PLACILO = R' +
        'ACUNI.RACUN_ZAP'
      'where PREMESTITEV.OBRAT_ID=:Obrat'
      '  and PREMESTITEV.PRIJAVLJEN<>'#39'S'#39
      '  and PREMESTITEV.VRSTA_STORITVE>=:Vrsta'
      '  and PREMESTITEV.STORITEV_ID>=:OdStor'
      '  and PREMESTITEV.STORITEV_ID<=:DoStor'
      '  and PREMESTITEV.DAT_ZAC>=:OdDat'
      '  and PREMESTITEV.DAT_ZAC<=:DoDat'
      
        'order by PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,PREM' +
        'ESTITEV.DAT_ZAC')
    Left = 666
    Top = 4
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'Vrsta'
        DataType = ftInteger
        ParamType = ptInput
        Value = 5
      end
      item
        Name = 'OdStor'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'DoStor'
        DataType = ftInteger
        ParamType = ptInput
        Value = 99999
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35796d
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35797d
      end>
    object sqlListaStorImeGosta: TStringField
      DisplayLabel = 'Ime gosta'
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Calculated = True
    end
    object sqlListaStorDrzava: TStringField
      DisplayLabel = 'Dr'#382'ava'
      FieldKind = fkCalculated
      FieldName = 'Drzava'
      Calculated = True
    end
    object sqlListaStorSOBAGOSTA: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      FieldName = 'SOBAGOSTA'
    end
    object sqlListaStorNazivStor: TStringField
      DisplayLabel = 'Naziv storitve'
      FieldKind = fkCalculated
      FieldName = 'NazivStor'
      Size = 30
      Calculated = True
    end
    object sqlListaStorKoliko: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      FieldKind = fkCalculated
      FieldName = 'Koliko'
      Calculated = True
    end
    object sqlListaStorCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlListaStorZnesek: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlListaStorDatumOd: TStringField
      DisplayLabel = 'Datum'
      FieldKind = fkCalculated
      FieldName = 'DatumOd'
      Calculated = True
    end
    object sqlListaStorDatumDo: TStringField
      DisplayLabel = 'Datum do'
      FieldKind = fkCalculated
      FieldName = 'DatumDo'
      Calculated = True
    end
    object sqlListaStorReceptor: TStringField
      FieldKind = fkCalculated
      FieldName = 'Receptor'
      Calculated = True
    end
    object sqlListaStorNazivStrMesto: TStringField
      DisplayLabel = 'Str. mesto'
      FieldKind = fkCalculated
      FieldName = 'NazivStrMesto'
      Calculated = True
    end
    object sqlListaStorGastRac: TFloatField
      DisplayLabel = 'Gastro ra'#269'un'
      FieldKind = fkCalculated
      FieldName = 'GastRac'
      Calculated = True
    end
    object sqlListaStorPRIJAVA_ID: TFloatField
      DisplayLabel = 'Prijava / rez.'
      FieldName = 'PRIJAVA_ID'
    end
    object sqlListaStorRACUN_ID_PLACILO: TFloatField
      DisplayLabel = 'Ra'#269'un'
      FieldName = 'RACUN_ID_PLACILO'
    end
    object sqlListaStorDATUM_RACUNA: TDateTimeField
      DisplayLabel = 'Datum pla'#269'ila'
      FieldName = 'DATUM_RACUNA'
      Origin = 'DATUM_RACUNA'
    end
    object sqlListaStorVRSTA_STORITVE: TFloatField
      DisplayLabel = 'Vrsta storitve'
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlListaStorSTORITEV_ID: TFloatField
      DisplayLabel = 'Storitev'
      FieldName = 'STORITEV_ID'
    end
    object sqlListaStorCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      Visible = False
      DisplayFormat = '##,###,##0.00'
    end
    object sqlListaStorKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      Visible = False
    end
    object sqlListaStorDAT_ZAC: TDateTimeField
      FieldName = 'DAT_ZAC'
      Visible = False
    end
    object sqlListaStorDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'
      Visible = False
    end
    object sqlListaStorOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Visible = False
    end
    object sqlListaStorPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Visible = False
    end
    object sqlListaStorOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
      Visible = False
    end
    object sqlListaStorPrij_Rez: TStringField
      FieldKind = fkCalculated
      FieldName = 'Prij_Rez'
      Visible = False
      Calculated = True
    end
    object sqlListaStorNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      Visible = False
      Size = 50
    end
    object sqlListaStorCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
      Visible = False
    end
    object sqlListaStorVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Visible = False
    end
    object sqlListaStorOBRAT: TFloatField
      FieldName = 'OBRAT'
      Visible = False
    end
    object sqlListaStorOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      Size = 255
    end
  end
end
