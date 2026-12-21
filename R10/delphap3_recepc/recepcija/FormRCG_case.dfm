object frmRCG_case: TfrmRCG_case
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = 'RCG - CALL CENTER'
  ClientHeight = 299
  ClientWidth = 1484
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poDesktopCenter
  TextHeight = 13
  object cxGrid1: TcxGrid
    Left = 0
    Top = 0
    Width = 1484
    Height = 262
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1480
    ExplicitHeight = 261
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsRCG_case
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsCustomize.ColumnGrouping = False
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsView.GroupByBox = False
      object cxGrid1DBTableView1RCGID: TcxGridDBColumn
        DataBinding.FieldName = 'RCGID'
        Width = 82
      end
      object cxGrid1DBTableView1ROSNUMBERS: TcxGridDBColumn
        DataBinding.FieldName = 'ROSNUMBERS'
        Width = 106
      end
      object cxGrid1DBTableView1SHORTDESCRIPTION: TcxGridDBColumn
        DataBinding.FieldName = 'SHORTDESCRIPTION'
        Width = 238
      end
      object cxGrid1DBTableView1AREA: TcxGridDBColumn
        DataBinding.FieldName = 'AREA'
        Width = 194
      end
      object cxGrid1DBTableView1SERVICETYPE: TcxGridDBColumn
        DataBinding.FieldName = 'SERVICETYPE'
        Visible = False
      end
      object cxGrid1DBTableView1PERSONLASTNAME: TcxGridDBColumn
        DataBinding.FieldName = 'PERSONLASTNAME'
        Width = 173
      end
      object cxGrid1DBTableView1PERSONFIRSTNAME: TcxGridDBColumn
        DataBinding.FieldName = 'PERSONFIRSTNAME'
        Width = 140
      end
      object cxGrid1DBTableView1PERSONEMAIL: TcxGridDBColumn
        DataBinding.FieldName = 'PERSONEMAIL'
        Width = 192
      end
      object cxGrid1DBTableView1PERSONPHONENUMBER: TcxGridDBColumn
        DataBinding.FieldName = 'PERSONPHONENUMBER'
        Width = 115
      end
      object cxGrid1DBTableView1PERSONCOUNTRY: TcxGridDBColumn
        DataBinding.FieldName = 'PERSONCOUNTRY'
        Width = 117
      end
      object cxGrid1DBTableView1PERSONADDRESS: TcxGridDBColumn
        DataBinding.FieldName = 'PERSONADDRESS'
        Width = 148
      end
      object cxGrid1DBTableView1PERSONHOUSENUMBER: TcxGridDBColumn
        DataBinding.FieldName = 'PERSONHOUSENUMBER'
        Width = 160
      end
      object cxGrid1DBTableView1LANGUAGE: TcxGridDBColumn
        DataBinding.FieldName = 'LANGUAGE'
        Width = 118
      end
      object cxGrid1DBTableView1COMMUNICATIONFROM: TcxGridDBColumn
        DataBinding.FieldName = 'COMMUNICATIONFROM'
        Width = 97
      end
      object cxGrid1DBTableView1STATUS: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS'
        Width = 95
      end
      object cxGrid1DBTableView1RCGPERSONID: TcxGridDBColumn
        DataBinding.FieldName = 'RCGPERSONID'
        Visible = False
      end
      object cxGrid1DBTableView1PERSONEXTRAHOUSENUMBER: TcxGridDBColumn
        DataBinding.FieldName = 'PERSONEXTRAHOUSENUMBER'
        Visible = False
      end
      object cxGrid1DBTableView1PERSONMUNICIPALITY: TcxGridDBColumn
        DataBinding.FieldName = 'PERSONMUNICIPALITY'
        Visible = False
      end
      object cxGrid1DBTableView1PERSONPLACE: TcxGridDBColumn
        DataBinding.FieldName = 'PERSONPLACE'
        Visible = False
      end
      object cxGrid1DBTableView1PERSONPOSTALNUMBER: TcxGridDBColumn
        DataBinding.FieldName = 'PERSONPOSTALNUMBER'
        Visible = False
      end
      object cxGrid1DBTableView1PERSONPOSTALOFFICE: TcxGridDBColumn
        DataBinding.FieldName = 'PERSONPOSTALOFFICE'
        Visible = False
        Width = 329
      end
      object cxGrid1DBTableView1PERSONSPOKENLANGUAGES: TcxGridDBColumn
        DataBinding.FieldName = 'PERSONSPOKENLANGUAGES'
        Visible = False
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 262
    Width = 1484
    Height = 37
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 261
    ExplicitWidth = 1480
    object btnRefresh: TSpeedButton
      AlignWithMargins = True
      Left = 371
      Top = 6
      Width = 23
      Height = 22
      Hint = 'Osve'#382'i pregled zasedenosti po tipih prostorov'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
        3333333777333777FF33339993707399933333773337F3777FF3399933000339
        9933377333777F3377F3399333707333993337733337333337FF993333333333
        399377F33333F333377F993333303333399377F33337FF333373993333707333
        333377F333777F333333993333101333333377F333777F3FFFFF993333000399
        999377FF33777F77777F3993330003399993373FF3777F37777F399933000333
        99933773FF777F3F777F339993707399999333773F373F77777F333999999999
        3393333777333777337333333999993333333333377777333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = btnRefreshClick
    end
    object BitBtn2: TBitBtn
      Left = 819
      Top = 3
      Width = 75
      Height = 26
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 0
    end
    object BitBtn1: TBitBtn
      Left = 906
      Top = 3
      Width = 75
      Height = 26
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
  end
  object dsRCG_case: TDataSource
    DataSet = tblRCG_case
    Left = 1040
    Top = 88
  end
  object tblRCG_case: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'pRCG_case'
    Left = 952
    Top = 72
    object tblRCG_caseRCGID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'RCG '#353'tevilka'
      FieldName = 'RCGID'
      Origin = 'RCGID'
    end
    object tblRCG_caseSHORTDESCRIPTION: TStringField
      DisplayLabel = 'Opis'
      FieldName = 'SHORTDESCRIPTION'
      Origin = 'SHORTDESCRIPTION'
      FixedChar = True
      Size = 100
    end
    object tblRCG_caseAREA: TStringField
      DisplayLabel = 'Area'
      FieldName = 'AREA'
      Origin = 'AREA'
      FixedChar = True
      Size = 100
    end
    object tblRCG_caseSERVICETYPE: TStringField
      DisplayLabel = 'Tip'
      FieldName = 'SERVICETYPE'
      Origin = 'SERVICETYPE'
      Visible = False
      FixedChar = True
      Size = 100
    end
    object tblRCG_caseROSNUMBERS: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'ROS Rezervacija'
      FieldName = 'ROSNUMBERS'
      Origin = 'ROSNUMBERS'
    end
    object tblRCG_caseLANGUAGE: TStringField
      DisplayLabel = 'Jezik. skupina'
      FieldName = 'LANGUAGE'
      Origin = '"LANGUAGE"'
      FixedChar = True
      Size = 100
    end
    object tblRCG_caseCOMMUNICATIONFROM: TStringField
      DisplayLabel = 'Komunikacija'
      FieldName = 'COMMUNICATIONFROM'
      Origin = 'COMMUNICATIONFROM'
      FixedChar = True
      Size = 100
    end
    object tblRCG_caseSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Origin = 'STATUS'
      FixedChar = True
      Size = 100
    end
    object tblRCG_caseRCGPERSONID: TFloatField
      DisplayLabel = #352't. gosta'
      FieldName = 'RCGPERSONID'
      Origin = 'RCGPERSONID'
      Visible = False
    end
    object tblRCG_casePERSONCOUNTRY: TStringField
      DisplayLabel = 'Dr'#382'ava'
      FieldName = 'PERSONCOUNTRY'
      Origin = 'PERSONCOUNTRY'
      FixedChar = True
      Size = 100
    end
    object tblRCG_casePERSONADDRESS: TStringField
      DisplayLabel = 'Naslov'
      FieldName = 'PERSONADDRESS'
      Origin = 'PERSONADDRESS'
      FixedChar = True
      Size = 100
    end
    object tblRCG_casePERSONEMAIL: TStringField
      DisplayLabel = 'Email'
      FieldName = 'PERSONEMAIL'
      Origin = 'PERSONEMAIL'
      FixedChar = True
      Size = 100
    end
    object tblRCG_casePERSONFIRSTNAME: TStringField
      DisplayLabel = 'Ime'
      FieldName = 'PERSONFIRSTNAME'
      Origin = 'PERSONFIRSTNAME'
      FixedChar = True
      Size = 100
    end
    object tblRCG_casePERSONLASTNAME: TStringField
      DisplayLabel = 'Priimek'
      FieldName = 'PERSONLASTNAME'
      Origin = 'PERSONLASTNAME'
      FixedChar = True
      Size = 100
    end
    object tblRCG_casePERSONPHONENUMBER: TStringField
      DisplayLabel = 'Telefon'
      FieldName = 'PERSONPHONENUMBER'
      Origin = 'PERSONPHONENUMBER'
      FixedChar = True
      Size = 100
    end
    object tblRCG_casePERSONHOUSENUMBER: TStringField
      DisplayLabel = 'Ulica'
      FieldName = 'PERSONHOUSENUMBER'
      Origin = 'PERSONHOUSENUMBER'
      FixedChar = True
      Size = 100
    end
    object tblRCG_casePERSONEXTRAHOUSENUMBER: TStringField
      FieldName = 'PERSONEXTRAHOUSENUMBER'
      Origin = 'PERSONEXTRAHOUSENUMBER'
      Visible = False
      FixedChar = True
      Size = 100
    end
    object tblRCG_casePERSONMUNICIPALITY: TStringField
      FieldName = 'PERSONMUNICIPALITY'
      Origin = 'PERSONMUNICIPALITY'
      Visible = False
      FixedChar = True
      Size = 100
    end
    object tblRCG_casePERSONPLACE: TStringField
      FieldName = 'PERSONPLACE'
      Origin = 'PERSONPLACE'
      Visible = False
      FixedChar = True
      Size = 100
    end
    object tblRCG_casePERSONPOSTALNUMBER: TStringField
      FieldName = 'PERSONPOSTALNUMBER'
      Origin = 'PERSONPOSTALNUMBER'
      Visible = False
      FixedChar = True
      Size = 100
    end
    object tblRCG_casePERSONPOSTALOFFICE: TStringField
      FieldName = 'PERSONPOSTALOFFICE'
      Origin = 'PERSONPOSTALOFFICE'
      Visible = False
      FixedChar = True
      Size = 100
    end
    object tblRCG_casePERSONSPOKENLANGUAGES: TStringField
      FieldName = 'PERSONSPOKENLANGUAGES'
      Origin = 'PERSONSPOKENLANGUAGES'
      Visible = False
      FixedChar = True
      Size = 100
    end
  end
  object sqlRCG_case: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select'
      '  0.0 rcgId,'
      '  cast('#39' '#39' as char(100)) as shortDescription,'
      '  cast('#39' '#39' as char(100)) as area,'
      '  cast('#39' '#39' as char(100)) as serviceType,'
      '  0.0 rosNumbers,'
      '  cast('#39' '#39' as char(100)) as language,'
      '  cast('#39' '#39' as char(100)) as communicationFrom,'
      '  cast('#39' '#39' as char(100)) as status,'
      '  0.0 rcgPersonId,'
      '  cast('#39' '#39' as char(100)) as personCountry,'
      '  cast('#39' '#39' as char(100)) as personAddress,'
      '  cast('#39' '#39' as char(100)) as personEmail,'
      '  cast('#39' '#39' as char(100)) as personFirstName,'
      '  cast('#39' '#39' as char(100)) as personLastName,'
      '  cast('#39' '#39' as char(100)) as personPhoneNumber,'
      '  cast('#39' '#39' as char(100)) as personHouseNumber,'
      '  cast('#39' '#39' as char(100)) as personExtraHouseNumber,'
      '  cast('#39' '#39' as char(100)) as personMunicipality,'
      '  cast('#39' '#39' as char(100)) as personPlace,'
      '  cast('#39' '#39' as char(100)) as personPostalNumber,'
      '  cast('#39' '#39' as char(100)) as personPostalOffice,'
      '  cast('#39' '#39' as char(100)) as personSpokenLanguages'
      'from dual'
      '')
    Left = 760
    Top = 64
    object sqlRCG_caseRCGID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'RCG ID'
      FieldName = 'RCGID'
      Origin = 'RCGID'
    end
    object sqlRCG_caseSHORTDESCRIPTION: TStringField
      DisplayLabel = 'Opis'
      FieldName = 'SHORTDESCRIPTION'
      Origin = 'SHORTDESCRIPTION'
      FixedChar = True
      Size = 100
    end
    object sqlRCG_caseAREA: TStringField
      DisplayLabel = 'Area'
      FieldName = 'AREA'
      Origin = 'AREA'
      FixedChar = True
      Size = 100
    end
    object sqlRCG_caseSERVICETYPE: TStringField
      DisplayLabel = 'Tip'
      FieldName = 'SERVICETYPE'
      Origin = 'SERVICETYPE'
      Visible = False
      FixedChar = True
      Size = 100
    end
    object sqlRCG_caseROSNUMBERS: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'ROS Rezervacija'
      FieldName = 'ROSNUMBERS'
      Origin = 'ROSNUMBERS'
    end
    object sqlRCG_caseLANGUAGE: TStringField
      DisplayLabel = 'Jezik. skupina'
      FieldName = 'LANGUAGE'
      Origin = '"LANGUAGE"'
      FixedChar = True
      Size = 100
    end
    object sqlRCG_caseCOMMUNICATIONFROM: TStringField
      DisplayLabel = 'Komunikacija'
      FieldName = 'COMMUNICATIONFROM'
      Origin = 'COMMUNICATIONFROM'
      FixedChar = True
      Size = 100
    end
    object sqlRCG_caseSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Origin = 'STATUS'
      FixedChar = True
      Size = 100
    end
    object sqlRCG_caseRCGPERSONID: TFloatField
      DisplayLabel = #352't. gosta'
      FieldName = 'RCGPERSONID'
      Origin = 'RCGPERSONID'
      Visible = False
    end
    object sqlRCG_casePERSONCOUNTRY: TStringField
      DisplayLabel = 'Dr'#382'ava'
      FieldName = 'PERSONCOUNTRY'
      Origin = 'PERSONCOUNTRY'
      FixedChar = True
      Size = 100
    end
    object sqlRCG_casePERSONADDRESS: TStringField
      DisplayLabel = 'Naslov'
      FieldName = 'PERSONADDRESS'
      Origin = 'PERSONADDRESS'
      FixedChar = True
      Size = 100
    end
    object sqlRCG_casePERSONEMAIL: TStringField
      DisplayLabel = 'Email'
      FieldName = 'PERSONEMAIL'
      Origin = 'PERSONEMAIL'
      FixedChar = True
      Size = 100
    end
    object sqlRCG_casePERSONFIRSTNAME: TStringField
      DisplayLabel = 'Ime'
      FieldName = 'PERSONFIRSTNAME'
      Origin = 'PERSONFIRSTNAME'
      FixedChar = True
      Size = 100
    end
    object sqlRCG_casePERSONLASTNAME: TStringField
      DisplayLabel = 'Priimek'
      FieldName = 'PERSONLASTNAME'
      Origin = 'PERSONLASTNAME'
      FixedChar = True
      Size = 100
    end
    object sqlRCG_casePERSONPHONENUMBER: TStringField
      DisplayLabel = 'Telefon'
      FieldName = 'PERSONPHONENUMBER'
      Origin = 'PERSONPHONENUMBER'
      FixedChar = True
      Size = 100
    end
    object sqlRCG_casePERSONHOUSENUMBER: TStringField
      DisplayLabel = 'Ulica'
      FieldName = 'PERSONHOUSENUMBER'
      Origin = 'PERSONHOUSENUMBER'
      FixedChar = True
      Size = 100
    end
    object sqlRCG_casePERSONEXTRAHOUSENUMBER: TStringField
      FieldName = 'PERSONEXTRAHOUSENUMBER'
      Origin = 'PERSONEXTRAHOUSENUMBER'
      Visible = False
      FixedChar = True
      Size = 100
    end
    object sqlRCG_casePERSONMUNICIPALITY: TStringField
      FieldName = 'PERSONMUNICIPALITY'
      Origin = 'PERSONMUNICIPALITY'
      Visible = False
      FixedChar = True
      Size = 100
    end
    object sqlRCG_casePERSONPLACE: TStringField
      FieldName = 'PERSONPLACE'
      Origin = 'PERSONPLACE'
      Visible = False
      FixedChar = True
      Size = 100
    end
    object sqlRCG_casePERSONPOSTALNUMBER: TStringField
      FieldName = 'PERSONPOSTALNUMBER'
      Origin = 'PERSONPOSTALNUMBER'
      Visible = False
      FixedChar = True
      Size = 100
    end
    object sqlRCG_casePERSONPOSTALOFFICE: TStringField
      FieldName = 'PERSONPOSTALOFFICE'
      Origin = 'PERSONPOSTALOFFICE'
      Visible = False
      FixedChar = True
      Size = 100
    end
    object sqlRCG_casePERSONSPOKENLANGUAGES: TStringField
      FieldName = 'PERSONSPOKENLANGUAGES'
      Origin = 'PERSONSPOKENLANGUAGES'
      Visible = False
      FixedChar = True
      Size = 100
    end
  end
  object pRCG_case: TDataSetProvider
    DataSet = sqlRCG_case
    Left = 858
    Top = 62
  end
end
