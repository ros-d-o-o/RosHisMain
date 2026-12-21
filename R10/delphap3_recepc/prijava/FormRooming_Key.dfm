inherited frmRooming_Key: TfrmRooming_Key
  Caption = 'Rooming lista'
  ClientHeight = 618
  ClientWidth = 1013
  Font.Height = -13
  Font.Name = 'Tahoma'
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnResize = FormResize
  OnShow = FormShow
  ExplicitWidth = 1025
  ExplicitHeight = 656
  TextHeight = 16
  inherited StatusBar: TStatusBar
    Top = 599
    Width = 1013
    ExplicitTop = 598
    ExplicitWidth = 1009
  end
  inherited pnlButtons: TPanel
    Top = 564
    Width = 1013
    TabOrder = 3
    ExplicitTop = 563
    ExplicitWidth = 1009
    inherited btnOk: TButton
      Left = 848
      Top = 6
      Anchors = [akTop, akRight]
      Visible = False
      ExplicitLeft = 844
      ExplicitTop = 6
    end
    inherited btnCancel: TButton
      Left = 931
      Top = 6
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      ExplicitLeft = 927
      ExplicitTop = 6
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1013
    Height = 137
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1009
    object Label2: TLabel
      Left = 60
      Top = 43
      Width = 37
      Height = 16
      Alignment = taRightJustify
      Caption = 'Obrat:'
    end
    object lblVezaniObrati: TLabel
      Left = 578
      Top = 43
      Width = 86
      Height = 16
      Caption = 'Vezani obrati'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 28
      Top = 72
      Width = 68
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od datuma:'
    end
    object Label4: TLabel
      Left = 235
      Top = 72
      Width = 67
      Height = 16
      Alignment = taRightJustify
      Caption = 'Do datuma:'
    end
    object Label1: TLabel
      Left = 537
      Top = 72
      Width = 91
      Height = 16
      Alignment = taRightJustify
      Caption = 'I'#353#269'i rezervacijo:'
      Visible = False
    end
    object cbObrat: TComboBox
      Left = 102
      Top = 39
      Width = 295
      Height = 24
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnChange = cbObratChange
    end
    object cbVsiVezaniObrati: TCheckBox
      Left = 432
      Top = 44
      Width = 121
      Height = 17
      TabStop = False
      Caption = 'Vsi vezani obrati'
      Checked = True
      State = cbChecked
      TabOrder = 2
      OnClick = cbVsiVezaniObratiClick
    end
    object EditDatumOd: TMaskEdit
      Left = 102
      Top = 69
      Width = 89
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
      TabOrder = 3
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 308
      Top = 69
      Width = 90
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
      OnExit = EditDatumDoExit
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 1011
      Height = 34
      Align = alTop
      Caption = 'ROOMING LISTA  &&  KLJU'#268'I SOBE'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
      ExplicitWidth = 1007
    end
    object Panel2: TPanel
      Left = 1
      Top = 98
      Width = 1011
      Height = 38
      Align = alBottom
      TabOrder = 6
      ExplicitWidth = 1007
      object Label5: TLabel
        Left = 5
        Top = 9
        Width = 123
        Height = 16
        Caption = 'Ozna'#269'ena rezervacija'
      end
      object cxCheckBox1: TcxCheckBox
        Left = 261
        Top = 6
        Caption = 'Prika'#382'i samo ozna'#269'eno rezervacijo'
        TabOrder = 1
        OnClick = cxCheckBox1Click
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 139
        Top = 6
        TabStop = False
        DataBinding.DataField = 'REZERVACIJA_ID'
        DataBinding.DataSource = dsRooming
        Properties.ReadOnly = True
        TabOrder = 0
        Width = 94
      end
    end
    object Edit1: TEdit
      Left = 629
      Top = 69
      Width = 296
      Height = 24
      TabOrder = 5
      Text = 'Edit1'
      Visible = False
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 178
    Width = 1013
    Height = 386
    Align = alClient
    TabOrder = 2
    OnEnter = cxGrid1Enter
    ExplicitWidth = 1009
    ExplicitHeight = 385
    object cxGrid1DBTableView1: TcxGridDBTableView
      PopupMenu = pmZapisMenu
      OnDblClick = cxGrid1DBTableView1DblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCustomDrawCell = cxGrid1DBTableView1CustomDrawCell
      OnFocusedRecordChanged = cxGrid1DBTableView1FocusedRecordChanged
      DataController.DataSource = dsRooming
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsView.GroupByBox = False
      object cxGrid1DBTableView1REZERVACIJA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'REZERVACIJA_ID'
      end
      object cxGrid1DBTableView1DOLOCILO_ID: TcxGridDBColumn
        DataBinding.FieldName = 'DOLOCILO_ID'
        Width = 40
      end
      object cxGrid1DBTableView1OPIS_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OPIS_ID'
        Visible = False
      end
      object cxGrid1DBTableView1OPIS: TcxGridDBColumn
        DataBinding.FieldName = 'OPIS'
        Width = 140
      end
      object cxGrid1DBTableView1StSob: TcxGridDBColumn
        DataBinding.FieldName = 'StSob'
        Width = 50
      end
      object cxGrid1DBTableView1PROSTOR_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PROSTOR_ID'
        Width = 60
      end
      object cxGrid1DBTableView1FIKSIRANA: TcxGridDBColumn
        DataBinding.FieldName = 'FIKSIRANA'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = '1'
        Properties.ValueUnchecked = '0'
        Width = 40
      end
      object cxGrid1DBTableView1Kljuc: TcxGridDBColumn
        DataBinding.FieldName = 'Kljuc'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taRightJustify
        Properties.Glyph.SourceDPI = 96
        Properties.Glyph.Data = {
          89504E470D0A1A0A0000000D4948445200000060000000100806000000E9BA7A
          F9000000017352474200AECE1CE90000000467414D410000B18F0BFC61050000
          00097048597300000EC300000EC301C76FA8640000024C49444154584763A006
          F8FF9F8171774728FF7F06064620178CEBEBEB99C09243000C69F7831CFAFC42
          BDD8FDE7EF67AC3D7AE7E6EC1DD77EAE3870FBD7FAA377AE3D7AF961E2FC7A7B
          0EA8D2410986BAFB195695BBF05F7FF4B6DFA771C7379FFA2D977C1BB77FF56D
          DAF11F84E7EEBCF6FDE18B8F53D6D7FB0B40950F3A30D4DDCF70655516CF9C9D
          D71E79376DDBF6F3EBDBE64D27EF4E80790084676EBB7CE5DFAD89EC50E5830E
          0C75F733BCFEF8B525B075E77FEF862D179FBE7CDF7CE4DAB393C81EA85F7AFA
          8F7D7CFDA0CDC643DDFD0CF75F7CA80EEBD80D77303AAE5F7AEADFDA9D3BC540
          151D54CBA00243DDFD0C276EDDE29BB9FDCA476C8E07619FA61D7F779CBE3FE5
          D2D24CC1C1E889A1EE7E065005B5EFFCC3A5A9930F62F50008032BB83FEB8FDD
          99727E65BAF4606BDE0D75F73380DACE33D38C590BA6EDAF685A7EE613360F80
          3028256D387E67CE89B5293283C91343DDFD28A063E62AFE072F3ECCBBFDE46D
          FB96937736664D3BFC1F54C1F9C13CD2B8FDDFBA237716DE3E56A132183D31D4
          DD0F028C8F561672829A6DF7F7D7731C3CFF307DEFB9879979D30FBF424E4D5B
          4FDE5B7BEB5CA5E8999969AC507D83050C75F76307BD6BCF2CAA5974E23AB227
          266C383F7B50777090C050773FC3FEF9F11C3BCF3EDC026A53C33C3077D7B577
          D0B197410F86BAFBC115DDA69933B93C7227F275AFBD00F6C0E27D373E40A507
          3D18EAEE8783D0D050E65D671FCCDF7FF1D1C2AB0FDF2CDB56EFC107951A1260
          D0B9FFDFBF7F9E5026D1E0FFA7992287268688220DFF920DC8B11F190CBCFBFF
          7902009EFED529524F895D0000000049454E44AE426082}
        Properties.ValueChecked = 1
        Properties.ValueUnchecked = 0
        Width = 35
      end
      object cxGrid1DBTableView1TIP_PROSTOR_ID: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_PROSTOR_ID'
        Visible = False
      end
      object cxGrid1DBTableView1TIP_PROSTORA: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_PROSTORA'
        Width = 100
      end
      object cxGrid1DBTableView1DATUM_ZAC: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM_ZAC'
        Width = 80
      end
      object cxGrid1DBTableView1DATUM_KON: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM_KON'
        Width = 80
      end
      object cxGrid1DBTableView1StOseb: TcxGridDBColumn
        DataBinding.FieldName = 'StOseb'
        Width = 50
      end
      object cxGrid1DBTableView1NAZIV_OSEBA: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV_OSEBA'
        Width = 160
      end
      object cxGrid1DBTableView1GOST_ID: TcxGridDBColumn
        DataBinding.FieldName = 'GOST_ID'
        Visible = False
        Width = 60
      end
      object cxGrid1DBTableView1PRIIMEK: TcxGridDBColumn
        DataBinding.FieldName = 'PRIIMEK'
        Width = 160
      end
      object cxGrid1DBTableView1IME: TcxGridDBColumn
        DataBinding.FieldName = 'IME'
        Width = 160
      end
      object cxGrid1DBTableView1SPOL: TcxGridDBColumn
        DataBinding.FieldName = 'SPOL'
        Width = 40
      end
      object cxGrid1DBTableView1DAT_ROJSTVA: TcxGridDBColumn
        DataBinding.FieldName = 'DAT_ROJSTVA'
        Width = 80
      end
      object cxGrid1DBTableView1DRZAVA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'DRZAVA_ID'
        Visible = False
      end
      object cxGrid1DBTableView1OZNAKA: TcxGridDBColumn
        DataBinding.FieldName = 'OZNAKA'
        Width = 50
      end
      object cxGrid1DBTableView1TIP_OS_DOK: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_OS_DOK'
        Visible = False
      end
      object cxGrid1DBTableView1DOKUMENT: TcxGridDBColumn
        DataBinding.FieldName = 'DOKUMENT'
        Width = 160
      end
      object cxGrid1DBTableView1ID_OS_DOK: TcxGridDBColumn
        DataBinding.FieldName = 'ID_OS_DOK'
        Width = 160
      end
      object cxGrid1DBTableView1OBRAT_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_ID'
        Visible = False
      end
      object cxGrid1DBTableView1OBRAT: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT'
        Width = 160
      end
      object cxGrid1DBTableView1PARTNER_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PARTNER_ID'
        Visible = False
      end
      object cxGrid1DBTableView1SKUPINA: TcxGridDBColumn
        DataBinding.FieldName = 'SKUPINA'
        Width = 160
      end
      object cxGrid1DBTableView1KOLIKO_SOB: TcxGridDBColumn
        DataBinding.FieldName = 'KOLIKO_SOB'
        Visible = False
      end
      object cxGrid1DBTableView1SOB: TcxGridDBColumn
        DataBinding.FieldName = 'SOB'
        Visible = False
      end
      object cxGrid1DBTableView1KOLIKO_OSEB: TcxGridDBColumn
        DataBinding.FieldName = 'KOLIKO_OSEB'
        Visible = False
      end
      object cxGrid1DBTableView1OSEB: TcxGridDBColumn
        DataBinding.FieldName = 'OSEB'
        Visible = False
      end
      object cxGrid1DBTableView1ST_OSEB_SOBE: TcxGridDBColumn
        DataBinding.FieldName = 'ST_OSEB_SOBE'
        Visible = False
      end
      object cxGrid1DBTableView1ST_GOSTOV_SOBE: TcxGridDBColumn
        DataBinding.FieldName = 'ST_GOSTOV_SOBE'
        Visible = False
      end
      object cxGrid1DBTableView1REZERV_PROSTORI_AI: TcxGridDBColumn
        DataBinding.FieldName = 'REZERV_PROSTORI_AI'
        Visible = False
      end
      object cxGrid1DBTableView1KART_AI: TcxGridDBColumn
        DataBinding.FieldName = 'KART_AI'
        Visible = False
      end
      object cxGrid1DBTableView1TIP_KART: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_KART'
        PropertiesClassName = 'TcxImageProperties'
        Visible = False
      end
      object cxGrid1DBTableView1PRIJAVA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PRIJAVA_ID'
        Visible = False
      end
      object cxGrid1DBTableView1ST_KLUCEV_SOBE: TcxGridDBColumn
        DataBinding.FieldName = 'ST_KLUCEV_SOBE'
        Visible = False
      end
      object cxGrid1DBTableView1REZERV_GOSTI_AI: TcxGridDBColumn
        DataBinding.FieldName = 'REZERV_GOSTI_AI'
        Visible = False
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 137
    Width = 1013
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1009
    object btnSpreminjanjeR: TButton
      Left = 5
      Top = 6
      Width = 112
      Height = 29
      Hint = 'Vsebina rezervacije'
      Caption = 'Vsebina rez.'
      ImageIndex = 21
      ImageMargins.Left = 5
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      OnClick = btnSpreminjanjeRClick
    end
    object btnSpreminjanjeDolocila: TButton
      Left = 123
      Top = 6
      Width = 112
      Height = 29
      Hint = 'Vsebina dolo'#269'ila rezervacije'
      Caption = 'Vsebina dol.'
      ImageIndex = 21
      ImageMargins.Left = 5
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 1
      OnClick = btnSpreminjanjeDolocilaClick
    end
    object btnKljuc: TButton
      Left = 241
      Top = 6
      Width = 112
      Height = 29
      Hint = 'Izdelava klju'#269'ev sob'
      Caption = 'Pripravi klju'#269'.'
      ImageIndex = 401
      ImageMargins.Left = 5
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      OnClick = btnKljucClick
    end
    object btnKljucBrisi: TButton
      Left = 359
      Top = 6
      Width = 112
      Height = 29
      Hint = 'Brisanje klju'#269'a sobe'
      Caption = 'Bri'#353'i klju'#269'.'
      ImageIndex = 438
      ImageMargins.Left = 5
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 3
      OnClick = btnKljucBrisiClick
    end
    object btPoveziSobo: TButton
      Left = 477
      Top = 6
      Width = 136
      Height = 29
      Hint = 'Pove'#382'i gosta s sobo'
      Caption = 'Pove'#382'i s sobo'
      ImageIndex = 377
      ImageMargins.Left = 5
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 4
      OnClick = btPoveziSoboClick
    end
    object btRazveziSobo: TButton
      Left = 619
      Top = 6
      Width = 130
      Height = 29
      Hint = 'Brisanje klju'#269'a sobe'
      Caption = 'Razve'#382'i s sobo'
      ImageIndex = 378
      ImageMargins.Left = 5
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 6
      OnClick = pmZapisMenuRazveziClick
    end
    object btPrijaviGosta: TButton
      Left = 755
      Top = 6
      Width = 112
      Height = 29
      Hint = 'Prijava novega gosta'
      Caption = 'Prijavi gosta'
      ImageIndex = 371
      ImageMargins.Left = 5
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 7
      OnClick = pmZapisPrijaviGostaClick
    end
    object btPoveziSoboMore: TcxButton
      Left = 477
      Top = 6
      Width = 136
      Height = 29
      Caption = 'Pove'#382'i s sobo'
      DropDownMenu = pmPoveziNaSobo
      Kind = cxbkOfficeDropDown
      OptionsImage.ImageIndex = 377
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      OptionsImage.Margin = 5
      OptionsImage.Spacing = 5
      TabOrder = 5
      TabStop = False
    end
  end
  object dsRooming: TDataSource
    DataSet = sqlRooming
    Left = 868
    Top = 104
  end
  object sqlRooming: TFDQuery
    OnCalcFields = sqlRoomingCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select REZ.REZERVACIJA_ID,'
      '       REZ.DOLOCILO_ID,'
      '       REZ.OPIS,'
      '       REZ.PROSTOR_ID,'
      '       REZ.TIP_PROSTOR_ID,'
      '       REZ.TIP_PROSTORA,'
      '       REZ.DATUM_ZAC, REZ.DATUM_KON,'
      '       --'
      '       REZ.NAZIV_OSEBA,'
      '       REZ.GOST_ID, REZ.PRIIMEK, REZ.IME,'
      '       REZ.SPOL, REZ.DAT_ROJSTVA,'
      '       REZ.DRZAVA_ID, D.OZNAKA,'
      '       REZ.TIP_OS_DOK, OD.NAZIV DOKUMENT,'
      '       REZ.ID_OS_DOK,'
      '       --'
      '       REZ.OBRAT_ID, SM.NAZIV as OBRAT,'
      '       REZ.PARTNER_ID, P.NAZIV as SKUPINA,'
      '       REZ.KOLIKO_SOB,'
      '       REZ.SOB,'
      '       REZ.KOLIKO_OSEB,'
      '       REZ.OSEB,'
      '       REZ.ST_OSEB_SOBE,'
      '       REZ.ST_GOSTOV_SOBE,'
      '       REZ.ST_KLUCEV_SOBE,'
      '       REZ.FIKSIRANA,'
      '       REZ.REZERV_PROSTORI_AI,'
      '       REZ.REZERV_GOSTI_AI,'
      '       REZ.KART_AI,'
      '       KP.TIP_KART,'
      '       KP.PRIJAVA_ID,'
      '       0 AS OPIS_ID'
      'from ('
      'select RD.REZERVACIJA_ID,'
      '       RD.DOLOCILO_ID,'
      '       case when coalesce(RP_C.SOB,0)=0 then '#39'Dolo'#269'ilo brez sob'#39
      
        '            when RD.KOLIKO_SOB <> RP_C.SOB then '#39'Soba ni vpisana' +
        #39
      '       end OPIS,'
      '       null PROSTOR_ID,'
      
        '       coalesce(RP.TIP_PROSTOR_ID,RD.TIP_PROSTORA) as TIP_PROSTO' +
        'R_ID,'
      '       TP.NAZIV as TIP_PROSTORA,'
      '       RD.DATUM_ZAC, RD.DATUM_KON,'
      '       --'
      '       coalesce(RP.NAZIV_OSEBA,RD.NAZIV_OSEBA) as NAZIV_OSEBA,'
      '       null GOST_ID, null PRIIMEK, null IME,'
      '       null SPOL, null DAT_ROJSTVA, null DRZAVA_ID,'
      '       null TIP_OS_DOK, null ID_OS_DOK,'
      '       --'
      '       RD.OBRAT_ID, RD.PARTNER_ID,'
      '       RD.KOLIKO_SOB,'
      '       RP_C.SOB,'
      '       RD.KOLIKO_OSEB,'
      '       RP_C.OSEB,'
      '       RP.KOLIKO_OSEB as ST_OSEB_SOBE,'
      '       RG_C.OSEB as ST_GOSTOV_SOBE,'
      '       null as ST_KLUCEV_SOBE,'
      '       RP.FIKSIRANA,'
      '       RP.REZERV_PROSTORI_AI,'
      '       null REZERV_GOSTI_AI,'
      '       null KART_AI'
      'from REZERV_DOLOCILA RD'
      '     join REZERVACIJA R on R.REZERVACIJA_ID = RD.REZERVACIJA_ID'
      '                       and R.STATUS not in ('#39'W'#39','#39'X'#39','#39'L'#39','#39'Y'#39')'
      
        '     left outer join REZERV_PROSTORI RP on RP.REZERVACIJA_ID = R' +
        'D.REZERVACIJA_ID and RP.DOLOCILO_ID = RD.DOLOCILO_ID'
      
        '     inner join TIP_PROSTOR TP on TP.TIP_PROSTOR_ID = coalesce(R' +
        'P.TIP_PROSTOR_ID,RD.TIP_PROSTORA)'
      
        '                              and TP.VRSTA_PROSTORA = coalesce(R' +
        'P.VRSTA_PROSTORA,RD.VRSTA_PROSTORA)'
      
        '     left outer join (select REZERVACIJA_ID, DOLOCILO_ID, count(' +
        '1) SOB, sum(KOLIKO_OSEB) OSEB'
      '                        from REZERV_PROSTORI'
      
        '                      group by REZERVACIJA_ID, DOLOCILO_ID) RP_C' +
        ' on RP_C.REZERVACIJA_ID = RD.REZERVACIJA_ID and RP_C.DOLOCILO_ID' +
        ' = RD.DOLOCILO_ID'
      
        '     left outer join (select REZERVACIJA_ID, REZERV_PROSTORI_AI,' +
        ' count(1) OSEB'
      '                        from REZERV_GOSTI'
      
        '                      group by REZERVACIJA_ID, REZERV_PROSTORI_A' +
        'I) RG_C on RG_C.REZERVACIJA_ID = RP.REZERVACIJA_ID and RG_C.REZE' +
        'RV_PROSTORI_AI = RP.REZERV_PROSTORI_AI'
      
        '--     left outer join REZERV_GOSTI RG on RG.REZERVACIJA_ID = RP' +
        '.REZERVACIJA_ID and RG.REZERV_PROSTORI_AI = RP.REZERV_PROSTORI_A' +
        'I'
      'where RD.VRSTA_PROSTORA = 0 and'
      '      coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      RD.DATUM_ZAC >= :DatumOd and'
      '      RD.DATUM_ZAC <= :DatumDo and'
      '      RD.OBRAT_ID = :Obrat'
      'and ( (coalesce(RP_C.SOB,0)=0) OR (RD.KOLIKO_SOB <> RP_C.SOB) )'
      '--'
      'union all'
      '--'
      'select RD.REZERVACIJA_ID,'
      '       RD.DOLOCILO_ID,'
      '       null OPIS,'
      '       RP.PROSTOR_ID,'
      
        '       coalesce(RP.TIP_PROSTOR_ID,RD.TIP_PROSTORA) as TIP_PROSTO' +
        'R_ID,'
      '       TP.NAZIV as TIP_PROSTORA,'
      '       RD.DATUM_ZAC, RD.DATUM_KON,'
      '       --'
      
        '       coalesce(KP.IMEGOSTA, RP.NAZIV_OSEBA,RD.NAZIV_OSEBA) as N' +
        'AZIV_OSEBA,'
      '       RG.GOST_ID, RG.PRIIMEK, RG.IME,'
      '       RG.SPOL, RG.DAT_ROJSTVA, RG.DRZAVA_ID,'
      '       RG.TIP_OS_DOK, RG.ID_OS_DOK,'
      '       --'
      '       RD.OBRAT_ID, RD.PARTNER_ID,'
      '       RD.KOLIKO_SOB,'
      '       RP_C.SOB,'
      '       RD.KOLIKO_OSEB,'
      '       RP_C.OSEB,'
      '       RP.KOLIKO_OSEB as ST_OSEB_SOBE,'
      '       RG_C.OSEB as ST_GOSTOV_SOBE,'
      '       KP_C.KJUCI as ST_KLUCEV_SOBE,'
      '       RP.FIKSIRANA,'
      '       RP.REZERV_PROSTORI_AI,'
      '       RG.REZERV_GOSTI_AI,'
      
        '       case when RG.REZERV_GOSTI_AI is not null then RG.KART_AI ' +
        'else KP.KART_AI end KART_AI'
      'from REZERV_DOLOCILA RD'
      '     join REZERVACIJA R on R.REZERVACIJA_ID = RD.REZERVACIJA_ID'
      '                       and R.STATUS not in ('#39'W'#39','#39'X'#39','#39'L'#39','#39'Y'#39')'
      
        '     inner join REZERV_PROSTORI RP on RP.REZERVACIJA_ID = RD.REZ' +
        'ERVACIJA_ID'
      
        '                                  and RP.DOLOCILO_ID = RD.DOLOCI' +
        'LO_ID'
      
        '     inner join TIP_PROSTOR TP on TP.TIP_PROSTOR_ID = coalesce(R' +
        'P.TIP_PROSTOR_ID,RD.TIP_PROSTORA)'
      
        '                              and TP.VRSTA_PROSTORA = coalesce(R' +
        'P.VRSTA_PROSTORA,RD.VRSTA_PROSTORA)'
      
        '     left outer join (select REZERVACIJA_ID, DOLOCILO_ID, count(' +
        '1) SOB, sum(KOLIKO_OSEB) OSEB'
      '                        from REZERV_PROSTORI'
      
        '                      group by REZERVACIJA_ID, DOLOCILO_ID) RP_C' +
        ' on RP_C.REZERVACIJA_ID = RD.REZERVACIJA_ID and RP_C.DOLOCILO_ID' +
        ' = RD.DOLOCILO_ID'
      
        '     left outer join REZERV_GOSTI RG on RD.REZERVACIJA_ID = RG.R' +
        'EZERVACIJA_ID'
      
        '                                  and RP.REZERV_PROSTORI_AI = RG' +
        '.REZERV_PROSTORI_AI --or nvl(RG.REZERV_PROSTORI_AI,0)=0)'
      
        '     left outer join (select REZERVACIJA_ID, REZERV_PROSTORI_AI,' +
        ' count(1) OSEB'
      '                        from REZERV_GOSTI'
      
        '                      group by REZERVACIJA_ID, REZERV_PROSTORI_A' +
        'I) RG_C on RG_C.REZERVACIJA_ID = RP.REZERVACIJA_ID and RG_C.REZE' +
        'RV_PROSTORI_AI = RP.REZERV_PROSTORI_AI'
      
        '     left outer join KARTPRIJ KP on KP.REZERVACIJA_ID = RP.REZER' +
        'VACIJA_ID'
      
        '                                and KP.DOLOCILO_ID = RP.DOLOCILO' +
        '_ID'
      
        '                                and KP.PROSTOR_ID = RP.PROSTOR_I' +
        'D'
      '                                and KP.OBRAT_ID = RD.OBRAT_ID'
      '                                and KP.TIP_KART in ('#39'P'#39','#39'R'#39')'
      '                                and KP.DAT_PRI = RD.DATUM_ZAC'
      '                                and KP.DAT_ODH = RD.DATUM_KON'
      
        '     left outer join (select REZERVACIJA_ID, DOLOCILO_ID, PROSTO' +
        'R_ID, OBRAT_ID, TIP_KART, DAT_PRI, DAT_ODH, count(1) KJUCI'
      '                        from KARTPRIJ'
      
        '                      group by REZERVACIJA_ID, DOLOCILO_ID, PROS' +
        'TOR_ID, OBRAT_ID, TIP_KART, DAT_PRI, DAT_ODH) KP_C on KP_C.REZER' +
        'VACIJA_ID = RP.REZERVACIJA_ID'
      
        '                                                    and KP_C.DOL' +
        'OCILO_ID = RP.DOLOCILO_ID'
      
        '                                                    and KP_C.PRO' +
        'STOR_ID = RP.PROSTOR_ID'
      
        '                                                    and KP_C.OBR' +
        'AT_ID = RD.OBRAT_ID'
      
        '                                                    and KP_C.TIP' +
        '_KART in ('#39'P'#39','#39'R'#39')'
      
        '                                                    and KP_C.DAT' +
        '_PRI = RD.DATUM_ZAC'
      
        '                                                    and KP_C.DAT' +
        '_ODH = RD.DATUM_KON'
      'where RD.VRSTA_PROSTORA = 0 and'
      '      coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      RD.DATUM_ZAC >= :DatumOd and'
      '      RD.DATUM_ZAC <= :DatumDo and'
      '      RD.OBRAT_ID = :Obrat'
      '--'
      'union all'
      '--'
      'select RG.REZERVACIJA_ID,'
      '       null DOLOCILO_ID,'
      '       '#39'Gost ni povezan s sobo'#39' OPIS,'
      '       null PROSTOR_ID,'
      '       null TIP_PROSTOR_ID,'
      '       null TIP_PROSTORA,'
      '       RD.DATUM_ZAC, RD.DATUM_KON,'
      '       --'
      '       null as Ime_GOSTA,'
      '       RG.GOST_ID, RG.PRIIMEK, RG.IME,'
      '       RG.SPOL, RG.DAT_ROJSTVA, RG.DRZAVA_ID,'
      '       RG.TIP_OS_DOK, RG.ID_OS_DOK,'
      '       --'
      '       RD.OBRAT_ID, RD.PARTNER_ID,'
      '       null KOLIKO_SOB,'
      '       null SOB,'
      '       null KOLIKO_OSEB,'
      '       null OSEB,'
      '       null ST_OSEB_SOBE,'
      '       null as ST_GOSTOV_SOBE,'
      '       null as ST_KLUCEV_SOBE,'
      '       null FIKSIRANA,'
      '       null REZERV_PROSTORI_AI,'
      '       RG.REZERV_GOSTI_AI,'
      '       RG.KART_AI'
      'from REZERV_GOSTI RG'
      '     join REZERVACIJA R on R.REZERVACIJA_ID = RG.REZERVACIJA_ID'
      '                       and R.STATUS not in ('#39'W'#39','#39'X'#39','#39'L'#39','#39'Y'#39')'
      
        '      inner join (select REZERVACIJA_ID, DATUM_ZAC, DATUM_KON, P' +
        'ARTNER_ID, OBRAT_ID'
      '                    from REZERV_DOLOCILA RD1'
      '                  where exists (select null'
      '                                  from REZERV_DOLOCILA RD'
      
        '                                 where RD.DATUM_ZAC >= :DatumOd ' +
        'and'
      
        '                                       RD.DATUM_ZAC <= :DatumDo ' +
        'and'
      '                                       RD.OBRAT_ID = :Obrat and'
      
        '                                       RD.REZERVACIJA_ID = RD1.R' +
        'EZERVACIJA_ID'
      
        '                                 having min(RD.DOLOCILO_ID) = RD' +
        '1.DOLOCILO_ID)'
      '               and RD1.DATUM_ZAC >= :DatumOd'
      '               and RD1.DATUM_ZAC <= :DatumDo'
      '               and RD1.OBRAT_ID = :Obrat'
      '               ) RD on RD.REZERVACIJA_ID = RG.REZERVACIJA_ID'
      '                    and coalesce(RG.REZERV_PROSTORI_AI,0)=0'
      '--'
      'union all'
      '--'
      'select KP.REZERVACIJA_ID,'
      '       KP.DOLOCILO_ID,'
      '       '#39'Prosti vpis kartice'#39' OPIS,'
      '       KP.PROSTOR_ID,'
      '       P.TIP_PROSTOR_ID,'
      '       TP.NAZIV as TIP_PROSTORA,'
      '       KP.DAT_PRI as DATUM_ZAC, KP.DAT_ODH as DATUM_KON,'
      '       --'
      '       KP.IMEGOSTA as NAZIV_OSEBA,'
      '       null GOST_ID, null PRIIMEK, null IME,'
      '       null SPOL, null DAT_ROJSTVA, null DRZAVA_ID,'
      '       null TIP_OS_DOK, null ID_OS_DOK,'
      '       --'
      '       KP.OBRAT_ID, KP.PLACNIK_ID PARTNER_ID,'
      '       null KOLIKO_SOB,'
      '       null SOB,'
      '       null KOLIKO_OSEB,'
      '       null OSEB,'
      '       null ST_OSEB_SOBE,'
      '       null as ST_GOSTOV_SOBE,'
      '       null as ST_KLUCEV_SOBE,'
      '       null FIKSIRANA,'
      '       null REZERV_PROSTORI_AI,'
      '       null REZERV_GOSTI_AI,'
      '       KP.KART_AI'
      'from KARTPRIJ KP'
      
        '     inner join PROSTOR P on P.OBRAT_ID = KP.OBRAT_ID AND P.PROS' +
        'TOR_ID = KP.PROSTOR_ID'
      
        '     inner join TIP_PROSTOR TP on TP.TIP_PROSTOR_ID = P.TIP_PROS' +
        'TOR_ID AND TP.VRSTA_PROSTORA = P.VRSTA_PROSTORA'
      'where KP.TIP_KART = '#39'P'#39
      '  and KP.DAT_PRI >= :DatumOd'
      '  and KP.DAT_PRI <= :DatumDo'
      '  and KP.OBRAT_ID = :Obrat'
      '  and not exists (select null'
      '                    from REZERV_PROSTORI RP'
      
        '                         inner join REZERV_DOLOCILA RD on RD.REZ' +
        'ERVACIJA_ID = RP.REZERVACIJA_ID and RD.DOLOCILO_ID = RP.DOLOCILO' +
        '_ID'
      '                   where KP.REZERVACIJA_ID = RP.REZERVACIJA_ID'
      '                     and KP.DOLOCILO_ID = RP.DOLOCILO_ID'
      '                     and KP.PROSTOR_ID = RP.PROSTOR_ID'
      '                     and KP.OBRAT_ID = RD.OBRAT_ID'
      '                     and KP.TIP_KART in ('#39'P'#39','#39'R'#39')'
      '                     and KP.DAT_PRI = RD.DATUM_ZAC'
      '                     and KP.DAT_ODH = RD.DATUM_KON'
      '                    )'
      ') REZ'
      '     left outer join PARTNER P on P.PARTNER_ID = REZ.PARTNER_ID'
      '     inner join STR_MESTO SM on SM.STR_MESTO_ID = REZ.OBRAT_ID'
      '     left outer join DRZAVA D on D.DRZAVA_ID = REZ.DRZAVA_ID'
      
        '     left outer join OSEBNI_DOKUMENTI OD on OD.DOKUMENT_TIP = RE' +
        'Z.TIP_OS_DOK'
      '     left outer join KARTPRIJ KP on KP.KART_AI = REZ.KART_AI'
      '--where --REZ.REZERVACIJA_ID = 1296844'
      '--      coalesce(KP.TIP_KART,'#39' '#39') <> '#39'R'#39
      'order by REZ.REZERVACIJA_ID, REZ.DOLOCILO_ID,'
      '         REZ.PROSTOR_ID,'
      '         REZ.KART_AI'
      '')
    Left = 784
    Top = 100
    ParamData = <
      item
        Name = 'DATUMOD'
        DataType = ftDate
        ParamType = ptInput
        Value = 44298d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDate
        ParamType = ptInput
        Value = 44306d
      end
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
        Value = 112001
      end>
    object sqlRoomingREZERVACIJA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Rezervacija'
      FieldName = 'REZERVACIJA_ID'
      Origin = 'REZERVACIJA_ID'
    end
    object sqlRoomingDOLOCILO_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Dol.'
      FieldName = 'DOLOCILO_ID'
      Origin = 'DOLOCILO_ID'
    end
    object sqlRoomingOPIS: TStringField
      DisplayLabel = 'Opis'
      FieldName = 'OPIS'
      Origin = 'OPIS'
      Size = 22
    end
    object sqlRoomingPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
    end
    object sqlRoomingTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      Origin = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object sqlRoomingTIP_PROSTORA: TStringField
      DisplayLabel = 'Tip prostora'
      FieldName = 'TIP_PROSTORA'
      Origin = 'TIP_PROSTORA'
      Size = 30
    end
    object sqlRoomingDATUM_ZAC: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'DATUM_ZAC'
      Origin = 'DATUM_ZAC'
    end
    object sqlRoomingDATUM_KON: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'DATUM_KON'
      Origin = 'DATUM_KON'
    end
    object sqlRoomingNAZIV_OSEBA: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'NAZIV_OSEBA'
      Origin = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlRoomingGOST_ID: TFloatField
      FieldName = 'GOST_ID'
      Origin = 'GOST_ID'
      Visible = False
    end
    object sqlRoomingPRIIMEK: TStringField
      DisplayLabel = 'Priimek'
      FieldName = 'PRIIMEK'
      Origin = 'PRIIMEK'
      Size = 50
    end
    object sqlRoomingIME: TStringField
      DisplayLabel = 'Ime'
      FieldName = 'IME'
      Origin = 'IME'
      Size = 50
    end
    object sqlRoomingSPOL: TStringField
      DisplayLabel = 'Spol'
      FieldName = 'SPOL'
      Origin = 'SPOL'
      Size = 1
    end
    object sqlRoomingDAT_ROJSTVA: TDateTimeField
      DisplayLabel = 'Datum roj.'
      FieldName = 'DAT_ROJSTVA'
      Origin = 'DAT_ROJSTVA'
    end
    object sqlRoomingDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
      Origin = 'DRZAVA_ID'
      Visible = False
    end
    object sqlRoomingOZNAKA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      FieldName = 'OZNAKA'
      Origin = 'OZNAKA'
      Size = 5
    end
    object sqlRoomingTIP_OS_DOK: TStringField
      FieldName = 'TIP_OS_DOK'
      Origin = 'TIP_OS_DOK'
      Visible = False
      Size = 2
    end
    object sqlRoomingDOKUMENT: TStringField
      DisplayLabel = 'Dokument'
      FieldName = 'DOKUMENT'
      Origin = 'DOKUMENT'
      Size = 60
    end
    object sqlRoomingID_OS_DOK: TStringField
      DisplayLabel = #352't. dokumenta'
      FieldName = 'ID_OS_DOK'
      Origin = 'ID_OS_DOK'
      Size = 25
    end
    object sqlRoomingOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      Visible = False
    end
    object sqlRoomingOBRAT: TStringField
      DisplayLabel = 'Obrat'
      FieldName = 'OBRAT'
      Origin = 'OBRAT'
      Size = 30
    end
    object sqlRoomingPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
      Visible = False
    end
    object sqlRoomingSKUPINA: TStringField
      DisplayLabel = 'Skupina'
      FieldName = 'SKUPINA'
      Origin = 'SKUPINA'
      Size = 80
    end
    object sqlRoomingKOLIKO_SOB: TFloatField
      FieldName = 'KOLIKO_SOB'
      Origin = 'KOLIKO_SOB'
      Visible = False
    end
    object sqlRoomingSOB: TFloatField
      FieldName = 'SOB'
      Origin = 'SOB'
      Visible = False
    end
    object sqlRoomingKOLIKO_OSEB: TFloatField
      FieldName = 'KOLIKO_OSEB'
      Origin = 'KOLIKO_OSEB'
      Visible = False
    end
    object sqlRoomingOSEB: TFloatField
      FieldName = 'OSEB'
      Origin = 'OSEB'
      Visible = False
    end
    object sqlRoomingST_OSEB_SOBE: TFloatField
      FieldName = 'ST_OSEB_SOBE'
      Origin = 'ST_OSEB_SOBE'
      Visible = False
    end
    object sqlRoomingST_GOSTOV_SOBE: TFloatField
      FieldName = 'ST_GOSTOV_SOBE'
      Origin = 'ST_GOSTOV_SOBE'
      Visible = False
    end
    object sqlRoomingST_KLUCEV_SOBE: TFloatField
      FieldName = 'ST_KLUCEV_SOBE'
      Origin = 'ST_KLUCEV_SOBE'
      Visible = False
    end
    object sqlRoomingFIKSIRANA: TFloatField
      DisplayLabel = 'Fiks.'
      FieldName = 'FIKSIRANA'
      Origin = 'FIKSIRANA'
    end
    object sqlRoomingREZERV_PROSTORI_AI: TFloatField
      FieldName = 'REZERV_PROSTORI_AI'
      Origin = 'REZERV_PROSTORI_AI'
      Visible = False
    end
    object sqlRoomingREZERV_GOSTI_AI: TFloatField
      FieldName = 'REZERV_GOSTI_AI'
      Origin = 'REZERV_GOSTI_AI'
      Visible = False
    end
    object sqlRoomingKART_AI: TFloatField
      FieldName = 'KART_AI'
      Origin = 'KART_AI'
      Visible = False
    end
    object sqlRoomingTIP_KART: TStringField
      FieldName = 'TIP_KART'
      Origin = 'TIP_KART'
      Visible = False
      Size = 1
    end
    object sqlRoomingPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
      Visible = False
    end
    object sqlRoomingKljuc: TIntegerField
      DisplayLabel = 'Klju'#269' sobe'
      FieldKind = fkCalculated
      FieldName = 'Kljuc'
      Calculated = True
    end
    object sqlRoomingStSob: TIntegerField
      Alignment = taCenter
      DisplayLabel = #352't.Sob'
      FieldKind = fkCalculated
      FieldName = 'StSob'
      Calculated = True
    end
    object sqlRoomingStOseb: TIntegerField
      Alignment = taCenter
      DisplayLabel = #352't.Oseb'
      FieldKind = fkCalculated
      FieldName = 'StOseb'
      Calculated = True
    end
    object sqlRoomingOPIS_ID: TFloatField
      FieldName = 'OPIS_ID'
      Origin = 'OPIS_ID'
    end
  end
  object sqlRooming_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select REZ.REZERVACIJA_ID,'
      '       REZ.DOLOCILO_ID,'
      
        '       case when coalesce(REZ.KART_AI, 0) > 0 and coalesce(KP.PR' +
        'IJAVA_ID, 0) > 0 and coalesce(REZ.KART_AI, 0) <> coalesce(KP.PRI' +
        'JAVA_ID, 0) then '#39'Prijavljen'#39
      '            else REZ.OPIS'
      '       end OPIS,'
      
        '       case when coalesce(REZ.KART_AI, 0) > 0 and coalesce(KP.PR' +
        'IJAVA_ID, 0) > 0 and coalesce(REZ.KART_AI, 0) <> coalesce(KP.PRI' +
        'JAVA_ID, 0) then 10'
      '            else REZ.OPIS_ID'
      '       end OPIS_ID,'
      '       REZ.PROSTOR_ID,'
      '       REZ.TIP_PROSTOR_ID,'
      '       REZ.TIP_PROSTORA,'
      '       REZ.DATUM_ZAC, REZ.DATUM_KON,'
      '       --'
      '       REZ.NAZIV_OSEBA,'
      '       REZ.GOST_ID, REZ.PRIIMEK, REZ.IME,'
      '       REZ.SPOL, REZ.DAT_ROJSTVA,'
      '       REZ.DRZAVA_ID, D.OZNAKA,'
      '       REZ.TIP_OS_DOK, OD.NAZIV DOKUMENT,'
      '       REZ.ID_OS_DOK,'
      '       --'
      '       REZ.OBRAT_ID, SM.NAZIV as OBRAT,'
      '       REZ.PARTNER_ID, P.NAZIV as SKUPINA,'
      '       REZ.KOLIKO_SOB,'
      '       REZ.SOB,'
      '       REZ.KOLIKO_OSEB,'
      '       REZ.OSEB,'
      '       REZ.ST_OSEB_SOBE,'
      '       REZ.ST_GOSTOV_SOBE,'
      '       REZ.ST_KLUCEV_SOBE,'
      '       REZ.FIKSIRANA,'
      '       REZ.REZERV_PROSTORI_AI,'
      '       REZ.REZERV_GOSTI_AI,'
      '       REZ.KART_AI,'
      '       KP.TIP_KART,'
      '       KP.PRIJAVA_ID'
      'from ('
      'select RD.REZERVACIJA_ID,'
      '       RD.DOLOCILO_ID,'
      '       case when coalesce(RP_C.SOB,0)=0 then '#39'Dolo'#269'ilo brez sob'#39
      
        '            when RD.KOLIKO_SOB <> RP_C.SOB then '#39'Soba ni vpisana' +
        #39
      '       end OPIS,'
      '       case when coalesce(RP_C.SOB,0)=0 then 1'
      '            when RD.KOLIKO_SOB <> RP_C.SOB then 2'
      '       end OPIS_ID,'
      '       null PROSTOR_ID,'
      
        '       coalesce(RP.TIP_PROSTOR_ID,RD.TIP_PROSTORA) as TIP_PROSTO' +
        'R_ID,'
      '       TP.NAZIV as TIP_PROSTORA,'
      '       RD.DATUM_ZAC, RD.DATUM_KON,'
      '       --'
      '       coalesce(RP.NAZIV_OSEBA,RD.NAZIV_OSEBA) as NAZIV_OSEBA,'
      '       null GOST_ID, null PRIIMEK, null IME,'
      '       null SPOL, null DAT_ROJSTVA, null DRZAVA_ID,'
      '       null TIP_OS_DOK, null ID_OS_DOK,'
      '       --'
      '       RD.OBRAT_ID, RD.PARTNER_ID,'
      '       RD.KOLIKO_SOB,'
      '       RP_C.SOB,'
      '       RD.KOLIKO_OSEB,'
      '       RP_C.OSEB,'
      '       RP.KOLIKO_OSEB as ST_OSEB_SOBE,'
      '       RG_C.OSEB as ST_GOSTOV_SOBE,'
      '       null as ST_KLUCEV_SOBE,'
      '       RP.FIKSIRANA,'
      '       RP.REZERV_PROSTORI_AI,'
      '       null REZERV_GOSTI_AI,'
      '       null KART_AI'
      'from REZERV_DOLOCILA RD'
      '     join REZERVACIJA R on R.REZERVACIJA_ID = RD.REZERVACIJA_ID'
      '                       and R.STATUS not in ('#39'W'#39','#39'X'#39','#39'L'#39','#39'Y'#39')'
      
        '     left outer join REZERV_PROSTORI RP on RP.REZERVACIJA_ID = R' +
        'D.REZERVACIJA_ID and RP.DOLOCILO_ID = RD.DOLOCILO_ID'
      
        '     inner join TIP_PROSTOR TP on TP.TIP_PROSTOR_ID = coalesce(R' +
        'P.TIP_PROSTOR_ID,RD.TIP_PROSTORA)'
      
        '                              and TP.VRSTA_PROSTORA = coalesce(R' +
        'P.VRSTA_PROSTORA,RD.VRSTA_PROSTORA)'
      
        '     left outer join (select REZERVACIJA_ID, DOLOCILO_ID, count(' +
        '1) SOB, sum(KOLIKO_OSEB) OSEB'
      '                        from REZERV_PROSTORI'
      
        '                      group by REZERVACIJA_ID, DOLOCILO_ID) RP_C' +
        ' on RP_C.REZERVACIJA_ID = RD.REZERVACIJA_ID and RP_C.DOLOCILO_ID' +
        ' = RD.DOLOCILO_ID'
      
        '     left outer join (select REZERVACIJA_ID, REZERV_PROSTORI_AI,' +
        ' count(1) OSEB'
      '                        from REZERV_GOSTI'
      
        '                      group by REZERVACIJA_ID, REZERV_PROSTORI_A' +
        'I) RG_C on RG_C.REZERVACIJA_ID = RP.REZERVACIJA_ID and RG_C.REZE' +
        'RV_PROSTORI_AI = RP.REZERV_PROSTORI_AI'
      
        '--     left outer join REZERV_GOSTI RG on RG.REZERVACIJA_ID = RP' +
        '.REZERVACIJA_ID and RG.REZERV_PROSTORI_AI = RP.REZERV_PROSTORI_A' +
        'I'
      'where RD.VRSTA_PROSTORA = 0 and'
      '      coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      RD.DATUM_ZAC >= :DatumOd and'
      '      RD.DATUM_ZAC <= :DatumDo and'
      '      RD.OBRAT_ID = :Obrat'
      'and ( (coalesce(RP_C.SOB,0)=0) OR (RD.KOLIKO_SOB <> RP_C.SOB) )'
      '--SEARCH_REPLACE_1'
      '--'
      'union all'
      '--'
      'select RD.REZERVACIJA_ID,'
      '       RD.DOLOCILO_ID,'
      '       null OPIS,'
      '       5 AS OPIS_ID,'
      '       RP.PROSTOR_ID,'
      
        '       coalesce(RP.TIP_PROSTOR_ID,RD.TIP_PROSTORA) as TIP_PROSTO' +
        'R_ID,'
      '       TP.NAZIV as TIP_PROSTORA,'
      '       RD.DATUM_ZAC, RD.DATUM_KON,'
      '       --'
      '       coalesce(RP.NAZIV_OSEBA,RD.NAZIV_OSEBA) as NAZIV_OSEBA,'
      '       RG.GOST_ID, RG.PRIIMEK, RG.IME,'
      '       RG.SPOL, RG.DAT_ROJSTVA, RG.DRZAVA_ID,'
      '       RG.TIP_OS_DOK, RG.ID_OS_DOK,'
      '       --'
      '       RD.OBRAT_ID, RD.PARTNER_ID,'
      '       RD.KOLIKO_SOB,'
      '       RP_C.SOB,'
      '       RD.KOLIKO_OSEB,'
      '       RP_C.OSEB,'
      '       RP.KOLIKO_OSEB as ST_OSEB_SOBE,'
      '       RG_C.OSEB as ST_GOSTOV_SOBE,'
      '       RG_C.KJUCI as ST_KLUCEV_SOBE,'
      '       RP.FIKSIRANA,'
      '       RP.REZERV_PROSTORI_AI,'
      '       RG.REZERV_GOSTI_AI,'
      '       RG.KART_AI'
      'from REZERV_DOLOCILA RD'
      '     join REZERVACIJA R on R.REZERVACIJA_ID = RD.REZERVACIJA_ID'
      '                       and R.STATUS not in ('#39'W'#39','#39'X'#39','#39'L'#39','#39'Y'#39')'
      
        '     inner join REZERV_PROSTORI RP on RP.REZERVACIJA_ID = RD.REZ' +
        'ERVACIJA_ID'
      
        '                                  and RP.DOLOCILO_ID = RD.DOLOCI' +
        'LO_ID'
      
        '     inner join TIP_PROSTOR TP on TP.TIP_PROSTOR_ID = coalesce(R' +
        'P.TIP_PROSTOR_ID,RD.TIP_PROSTORA)'
      
        '                              and TP.VRSTA_PROSTORA = coalesce(R' +
        'P.VRSTA_PROSTORA,RD.VRSTA_PROSTORA)'
      
        '     left outer join (select REZERVACIJA_ID, DOLOCILO_ID, count(' +
        '1) SOB, sum(KOLIKO_OSEB) OSEB'
      '                        from REZERV_PROSTORI'
      
        '                      group by REZERVACIJA_ID, DOLOCILO_ID) RP_C' +
        ' on RP_C.REZERVACIJA_ID = RD.REZERVACIJA_ID and RP_C.DOLOCILO_ID' +
        ' = RD.DOLOCILO_ID'
      
        '     inner join REZERV_GOSTI RG on RD.REZERVACIJA_ID = RG.REZERV' +
        'ACIJA_ID'
      
        '                                  and RP.REZERV_PROSTORI_AI = RG' +
        '.REZERV_PROSTORI_AI --or nvl(RG.REZERV_PROSTORI_AI,0)=0)'
      
        '     left outer join (select REZERVACIJA_ID, REZERV_PROSTORI_AI,' +
        ' count(1) OSEB, sum(case when KART_AI<>0 then 1 else 0 end) KJUC' +
        'I'
      '                        from REZERV_GOSTI'
      
        '                      group by REZERVACIJA_ID, REZERV_PROSTORI_A' +
        'I) RG_C on RG_C.REZERVACIJA_ID = RP.REZERVACIJA_ID and RG_C.REZE' +
        'RV_PROSTORI_AI = RP.REZERV_PROSTORI_AI'
      'where RD.VRSTA_PROSTORA = 0 and'
      '      coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      RD.DATUM_ZAC >= :DatumOd and'
      '      RD.DATUM_ZAC <= :DatumDo and'
      '      RD.OBRAT_ID = :Obrat'
      '--SEARCH_REPLACE_2'
      '--'
      'union all'
      '/**/'
      'select RD.REZERVACIJA_ID,'
      '       RD.DOLOCILO_ID,'
      '       null OPIS,'
      '       6 AS OPIS_ID,'
      '       RP.PROSTOR_ID,'
      
        '       coalesce(RP.TIP_PROSTOR_ID,RD.TIP_PROSTORA) as TIP_PROSTO' +
        'R_ID,'
      '       TP.NAZIV as TIP_PROSTORA,'
      '       RD.DATUM_ZAC, RD.DATUM_KON,'
      '       --'
      
        '       coalesce(KP.IMEGOSTA, RP.NAZIV_OSEBA,RD.NAZIV_OSEBA) as N' +
        'AZIV_OSEBA,'
      '       null GOST_ID, null PRIIMEK, null IME,'
      '       null SPOL, null DAT_ROJSTVA, null DRZAVA_ID,'
      '       null TIP_OS_DOK, null ID_OS_DOK,'
      '       --'
      '       RD.OBRAT_ID, RD.PARTNER_ID,'
      '       RD.KOLIKO_SOB,'
      '       RP_C.SOB,'
      '       RD.KOLIKO_OSEB,'
      '       RP_C.OSEB,'
      '       RP.KOLIKO_OSEB as ST_OSEB_SOBE,'
      '       null ST_GOSTOV_SOBE,'
      '       KP_C.KJUCI as ST_KLUCEV_SOBE,'
      '       RP.FIKSIRANA,'
      '       RP.REZERV_PROSTORI_AI,'
      '       null REZERV_GOSTI_AI,'
      '       KP.KART_AI'
      'from REZERV_DOLOCILA RD'
      '     join REZERVACIJA R on R.REZERVACIJA_ID = RD.REZERVACIJA_ID'
      '                       and R.STATUS not in ('#39'W'#39','#39'X'#39','#39'L'#39','#39'Y'#39')'
      
        '     inner join REZERV_PROSTORI RP on RP.REZERVACIJA_ID = RD.REZ' +
        'ERVACIJA_ID'
      
        '                                  and RP.DOLOCILO_ID = RD.DOLOCI' +
        'LO_ID'
      
        '     inner join TIP_PROSTOR TP on TP.TIP_PROSTOR_ID = coalesce(R' +
        'P.TIP_PROSTOR_ID,RD.TIP_PROSTORA)'
      
        '                              and TP.VRSTA_PROSTORA = coalesce(R' +
        'P.VRSTA_PROSTORA,RD.VRSTA_PROSTORA)'
      
        '     left outer join (select REZERVACIJA_ID, DOLOCILO_ID, count(' +
        '1) SOB, sum(KOLIKO_OSEB) OSEB'
      '                        from REZERV_PROSTORI'
      
        '                      group by REZERVACIJA_ID, DOLOCILO_ID) RP_C' +
        ' on RP_C.REZERVACIJA_ID = RD.REZERVACIJA_ID and RP_C.DOLOCILO_ID' +
        ' = RD.DOLOCILO_ID'
      
        '--     left outer join (select REZERVACIJA_ID, REZERV_PROSTORI_A' +
        'I, count(1) OSEB'
      '--                        from REZERV_GOSTI'
      
        '--                      group by REZERVACIJA_ID, REZERV_PROSTORI' +
        '_AI) RG_C on RG_C.REZERVACIJA_ID = RP.REZERVACIJA_ID and RG_C.RE' +
        'ZERV_PROSTORI_AI = RP.REZERV_PROSTORI_AI'
      
        '     left outer join KARTPRIJ KP on KP.REZERVACIJA_ID = RP.REZER' +
        'VACIJA_ID'
      
        '                                and KP.DOLOCILO_ID = RP.DOLOCILO' +
        '_ID'
      
        '                                and KP.PROSTOR_ID = RP.PROSTOR_I' +
        'D'
      '                                and KP.OBRAT_ID = RD.OBRAT_ID'
      '                                and KP.TIP_KART in ('#39'P'#39','#39'R'#39')'
      '                                and KP.DAT_PRI = RD.DATUM_ZAC'
      '                                and KP.DAT_ODH = RD.DATUM_KON'
      
        '     left outer join (select REZERVACIJA_ID, DOLOCILO_ID, PROSTO' +
        'R_ID, OBRAT_ID, TIP_KART, DAT_PRI, DAT_ODH, count(1) KJUCI'
      '                        from KARTPRIJ'
      
        '                      group by REZERVACIJA_ID, DOLOCILO_ID, PROS' +
        'TOR_ID, OBRAT_ID, TIP_KART, DAT_PRI, DAT_ODH) KP_C on KP_C.REZER' +
        'VACIJA_ID = RP.REZERVACIJA_ID'
      
        '                                                    and KP_C.DOL' +
        'OCILO_ID = RP.DOLOCILO_ID'
      
        '                                                    and KP_C.PRO' +
        'STOR_ID = RP.PROSTOR_ID'
      
        '                                                    and KP_C.OBR' +
        'AT_ID = RD.OBRAT_ID'
      
        '                                                    and KP_C.TIP' +
        '_KART in ('#39'P'#39','#39'R'#39')'
      
        '                                                    and KP_C.DAT' +
        '_PRI = RD.DATUM_ZAC'
      
        '                                                    and KP_C.DAT' +
        '_ODH = RD.DATUM_KON'
      'where RD.VRSTA_PROSTORA = 0 and'
      '      coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      RD.DATUM_ZAC >= :DatumOd and'
      '      RD.DATUM_ZAC <= :DatumDo and'
      '      RD.OBRAT_ID = :Obrat and'
      
        '      not exists (select null from REZERV_GOSTI RG where RD.REZE' +
        'RVACIJA_ID = RG.REZERVACIJA_ID'
      
        '                                                     and RP.REZE' +
        'RV_PROSTORI_AI = RG.REZERV_PROSTORI_AI)'
      '--SEARCH_REPLACE_3'
      '--'
      'union all'
      '/**/'
      '--'
      'select RG.REZERVACIJA_ID,'
      '       null DOLOCILO_ID,'
      '       '#39'Gost ni povezan s sobo'#39' OPIS,'
      '       3 AS OPIS_ID,'
      '       null PROSTOR_ID,'
      '       null TIP_PROSTOR_ID,'
      '       null TIP_PROSTORA,'
      '       RD.DATUM_ZAC, RD.DATUM_KON,'
      '       --'
      '       null as Ime_GOSTA,'
      '       RG.GOST_ID, RG.PRIIMEK, RG.IME,'
      '       RG.SPOL, RG.DAT_ROJSTVA, RG.DRZAVA_ID,'
      '       RG.TIP_OS_DOK, RG.ID_OS_DOK,'
      '       --'
      '       RD.OBRAT_ID, RD.PARTNER_ID,'
      '       null KOLIKO_SOB,'
      '       null SOB,'
      '       null KOLIKO_OSEB,'
      '       null OSEB,'
      '       null ST_OSEB_SOBE,'
      '       null as ST_GOSTOV_SOBE,'
      '       null as ST_KLUCEV_SOBE,'
      '       null FIKSIRANA,'
      '       null REZERV_PROSTORI_AI,'
      '       RG.REZERV_GOSTI_AI,'
      '       null KART_AI'
      'from REZERV_GOSTI RG'
      '     join REZERVACIJA R on R.REZERVACIJA_ID = RG.REZERVACIJA_ID'
      '                       and R.STATUS not in ('#39'W'#39','#39'X'#39','#39'L'#39','#39'Y'#39')'
      
        '      inner join (select REZERVACIJA_ID, DATUM_ZAC, DATUM_KON, P' +
        'ARTNER_ID, OBRAT_ID'
      '                    from REZERV_DOLOCILA RD1'
      '                  where exists (select null'
      '                                  from REZERV_DOLOCILA RD'
      
        '                                 where RD.DATUM_ZAC >= :DatumOd ' +
        'and'
      
        '                                       RD.DATUM_ZAC <= :DatumDo ' +
        'and'
      '                                       RD.OBRAT_ID = :Obrat and'
      
        '                                       RD.REZERVACIJA_ID = RD1.R' +
        'EZERVACIJA_ID'
      
        '                                 having min(RD.DOLOCILO_ID) = RD' +
        '1.DOLOCILO_ID)'
      '               and RD1.DATUM_ZAC >= :DatumOd'
      '               and RD1.DATUM_ZAC <= :DatumDo'
      '               and RD1.OBRAT_ID = :Obrat'
      '               ) RD on RD.REZERVACIJA_ID = RG.REZERVACIJA_ID'
      '                    and coalesce(RG.REZERV_PROSTORI_AI,0)=0 '
      '--SEARCH_REPLACE_4                  '
      '--'
      'union all'
      '--'
      'select KP.REZERVACIJA_ID,'
      '       KP.DOLOCILO_ID,'
      '       '#39'Prosti vpis kartice'#39' OPIS,'
      '       4 AS OPIS_ID,'
      '       KP.PROSTOR_ID,'
      '       P.TIP_PROSTOR_ID,'
      '       TP.NAZIV as TIP_PROSTORA,'
      '       KP.DAT_PRI as DATUM_ZAC, KP.DAT_ODH as DATUM_KON,'
      '       --'
      '       KP.IMEGOSTA as NAZIV_OSEBA,'
      '       null GOST_ID, null PRIIMEK, null IME,'
      '       null SPOL, null DAT_ROJSTVA, null DRZAVA_ID,'
      '       null TIP_OS_DOK, null ID_OS_DOK,'
      '       --'
      '       KP.OBRAT_ID, KP.PLACNIK_ID PARTNER_ID,'
      '       null KOLIKO_SOB,'
      '       null SOB,'
      '       null KOLIKO_OSEB,'
      '       null OSEB,'
      '       null ST_OSEB_SOBE,'
      '       null as ST_GOSTOV_SOBE,'
      '       null as ST_KLUCEV_SOBE,'
      '       null FIKSIRANA,'
      '       null REZERV_PROSTORI_AI,'
      '       null REZERV_GOSTI_AI,'
      '       KP.KART_AI'
      'from KARTPRIJ KP'
      
        '     inner join PROSTOR P on P.OBRAT_ID = KP.OBRAT_ID AND P.PROS' +
        'TOR_ID = KP.PROSTOR_ID'
      
        '     inner join TIP_PROSTOR TP on TP.TIP_PROSTOR_ID = P.TIP_PROS' +
        'TOR_ID AND TP.VRSTA_PROSTORA = P.VRSTA_PROSTORA'
      'where KP.TIP_KART = '#39'P'#39
      '  and KP.DAT_PRI >= :DatumOd'
      '  and KP.DAT_PRI <= :DatumDo'
      '  and KP.OBRAT_ID = :Obrat'
      '  and not exists (select null'
      '                    from REZERV_PROSTORI RP'
      
        '                         inner join REZERV_DOLOCILA RD on RD.REZ' +
        'ERVACIJA_ID = RP.REZERVACIJA_ID and RD.DOLOCILO_ID = RP.DOLOCILO' +
        '_ID'
      '                   where KP.REZERVACIJA_ID = RP.REZERVACIJA_ID'
      '                     and KP.DOLOCILO_ID = RP.DOLOCILO_ID'
      '                     and KP.PROSTOR_ID = RP.PROSTOR_ID'
      '                     and KP.OBRAT_ID = RD.OBRAT_ID'
      '                     and KP.TIP_KART in ('#39'P'#39','#39'R'#39')'
      '                     and KP.DAT_PRI = RD.DATUM_ZAC'
      '                     and KP.DAT_ODH = RD.DATUM_KON'
      '                    )'
      '--SEARCH_REPLACE_5'
      ') REZ'
      '     left outer join PARTNER P on P.PARTNER_ID = REZ.PARTNER_ID'
      '     inner join STR_MESTO SM on SM.STR_MESTO_ID = REZ.OBRAT_ID'
      '     left outer join DRZAVA D on D.DRZAVA_ID = REZ.DRZAVA_ID'
      
        '     left outer join OSEBNI_DOKUMENTI OD on OD.DOKUMENT_TIP = RE' +
        'Z.TIP_OS_DOK'
      
        '     left outer join KARTPRIJ KP on KP.KART_AI = REZ.KART_AI and' +
        ' KP.TIP_KART in ('#39'P'#39','#39'R'#39')'
      '--SEARCH_REPLACE_ALL'
      '--where --REZ.REZERVACIJA_ID = 1296844'
      '--      coalesce(KP.TIP_KART,'#39' '#39') <> '#39'R'#39
      'order by REZ.REZERVACIJA_ID, REZ.DOLOCILO_ID,'
      '         REZ.PROSTOR_ID, REZ.REZERV_GOSTI_AI,'
      '         REZ.KART_AI')
    Left = 784
    Top = 44
    ParamData = <
      item
        Name = 'DATUMOD'
        DataType = ftDate
        ParamType = ptInput
        Value = 44298d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDate
        ParamType = ptInput
        Value = 44306d
      end
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
        Value = 112001
      end>
  end
  object pmZapisMenu: TPopupMenu
    Images = frmStylesRcp.IkoneRcp
    OnPopup = pmZapisMenuPopup
    Left = 945
    Top = 46
    object pmZapisMenuPrikaziIzbranoRez: TMenuItem
      Caption = 'Prika'#382'i samo izbrano rezervacijo'
      GroupIndex = 1
      OnClick = pmZapisMenuPrikaziIzbranoRezClick
    end
    object pmZapisMenuPrikaziVseRez: TMenuItem
      Caption = 'Prika'#382'i vse rezervacije'
      GroupIndex = 1
      OnClick = pmZapisMenuPrikaziVseRezClick
    end
    object N1: TMenuItem
      Caption = '-'
      GroupIndex = 1
    end
    object pmZapisMenuPrikaziRezervacijo: TMenuItem
      Caption = 'Vsebina rezervacije'
      GroupIndex = 1
      ImageIndex = 21
      OnClick = pmZapisMenuPrikaziRezervacijoClick
    end
    object pmZapisMenuPrikaziDolocilo: TMenuItem
      Caption = 'Vsebina dolo'#269'ila'
      GroupIndex = 1
      ImageIndex = 21
    end
    object N2: TMenuItem
      Caption = '-'
      GroupIndex = 1
    end
    object pmZapisMenuPovezi: TMenuItem
      Caption = 'Pove'#382'i s sobo'
      GroupIndex = 1
      ImageIndex = 377
      OnClick = pmZapisMenuPoveziClick
    end
    object pmZapisMenuPoveziMore: TMenuItem
      Caption = 'Pove'#382'i s sobo'
      GroupIndex = 1
      ImageIndex = 377
    end
    object pmZapisMenuRazvezi: TMenuItem
      Caption = 'Razve'#382'i s sobo'
      GroupIndex = 1
      ImageIndex = 378
      OnClick = pmZapisMenuRazveziClick
    end
    object N3: TMenuItem
      Caption = '-'
      GroupIndex = 1
    end
    object pmZapisMenuPripraviKljuc: TMenuItem
      Caption = 'Pripravi klju'#269
      GroupIndex = 1
      ImageIndex = 401
      OnClick = pmZapisMenuPripraviKljucClick
    end
    object pmZapisMenuBrisiKljuc: TMenuItem
      Caption = 'Bri'#353'i klju'#269
      GroupIndex = 1
      ImageIndex = 438
      OnClick = pmZapisMenuBrisiKljucClick
    end
    object N4: TMenuItem
      Caption = '-'
      GroupIndex = 1
    end
    object pmZapisPrijaviGosta: TMenuItem
      Caption = 'Prijavi gosta'
      GroupIndex = 1
      ImageIndex = 371
      OnClick = pmZapisPrijaviGostaClick
    end
  end
  object sqlWork: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      '')
    Left = 880
    Top = 16
  end
  object pmPoveziNaSobo: TPopupMenu
    Left = 945
    Top = 110
  end
end
