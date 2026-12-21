object dmGostiIzbira: TdmGostiIzbira
  OldCreateOrder = True
  OnCreate = dmGostiIzbiraCreate
  Height = 181
  Width = 301
  object ListaGostov: TwwLookupDialog
    Selected.Strings = (
      'NAZIV'#9'40'#9'Ime gosta'#9'F'
      'StatusGosta'#9'8'#9'Status'#9'F'
      'NAS_ULICA'#9'25'#9'Naslov'#9'F'
      'NAS_POSTA'#9'9'#9'Po'#353'ta'
      'NAS_KRAJ'#9'25'#9'Kraj'#9'F'
      'SPOL'#9'1'#9'Spol'
      'DAT_ROJSTVA'#9'10'#9'Rojen'
      'OPOMBA'#9'30'#9'Opomba'#9'F')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    Options = [opShowOKCancel, opGroupControls]
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = tblGostiIzbira
    Caption = 'Pregled gostov'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    UserButton1Caption = '&Novi gost'
    UserButton2Caption = '&Podatki o gostu'
    OnUserButton1Click = ListaGostovUserButton1Click
    OnUserButton2Click = ListaGostovUserButton2Click
    OnInitDialog = ListaGostovInitDialog
    Left = 120
    Top = 32
  end
  object tblGostiIzbira: TwwTable
    OnCalcFields = tblGostiIzbiraCalcFields
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'NAZIV'
    TableName = 'GOST'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 22
    Top = 32
    object tblGostiIzbiraNAZIV: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 40
      FieldName = 'NAZIV'
      Required = True
      Size = 50
    end
    object tblGostiIzbiraStatusGosta: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 8
      FieldKind = fkCalculated
      FieldName = 'StatusGosta'
      Calculated = True
    end
    object tblGostiIzbiraNAS_ULICA: TStringField
      DisplayLabel = 'Naslov'
      DisplayWidth = 25
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblGostiIzbiraNAS_POSTA: TStringField
      DisplayLabel = 'Po'#353'ta'
      DisplayWidth = 9
      FieldName = 'NAS_POSTA'
      Size = 9
    end
    object tblGostiIzbiraNAS_KRAJ: TStringField
      DisplayLabel = 'Kraj'
      DisplayWidth = 25
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object tblGostiIzbiraSPOL: TStringField
      DisplayLabel = 'Spol'
      DisplayWidth = 1
      FieldName = 'SPOL'
      Size = 1
    end
    object tblGostiIzbiraDAT_ROJSTVA: TDateTimeField
      DisplayLabel = 'Rojen'
      DisplayWidth = 10
      FieldName = 'DAT_ROJSTVA'
    end
    object tblGostiIzbiraOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 30
      FieldName = 'OPOMBA'
      Size = 255
    end
    object tblGostiIzbiraGOST_ID: TFloatField
      FieldName = 'GOST_ID'
      Required = True
      Visible = False
    end
    object tblGostiIzbiraTIP_GOST: TStringField
      FieldName = 'TIP_GOST'
      Required = True
      Visible = False
      Size = 1
    end
    object tblGostiIzbiraSTALNOST: TStringField
      FieldName = 'STALNOST'
      Required = True
      Visible = False
      Size = 3
    end
    object tblGostiIzbiraEMSO: TStringField
      FieldName = 'EMSO'
      Visible = False
      Size = 13
    end
    object tblGostiIzbiraOBCINA_ID: TFloatField
      FieldName = 'OBCINA_ID'
      Visible = False
    end
    object tblGostiIzbiraDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
      Visible = False
    end
    object tblGostiIzbiraPODJETJE: TStringField
      FieldName = 'PODJETJE'
      Visible = False
      Size = 40
    end
    object tblGostiIzbiraPOKLIC_ID: TStringField
      FieldName = 'POKLIC_ID'
      Visible = False
      Size = 2
    end
    object tblGostiIzbiraDEJAVNOST_ID: TStringField
      FieldName = 'DEJAVNOST_ID'
      Visible = False
      Size = 10
    end
    object tblGostiIzbiraSTOPNJA_IZOB: TFloatField
      FieldName = 'STOPNJA_IZOB'
      Visible = False
    end
    object tblGostiIzbiraSTAN: TFloatField
      FieldName = 'STAN'
      Visible = False
    end
    object tblGostiIzbiraTIP_OS_DOK: TStringField
      FieldName = 'TIP_OS_DOK'
      Visible = False
      Size = 2
    end
    object tblGostiIzbiraID_OS_DOK: TStringField
      FieldName = 'ID_OS_DOK'
      Visible = False
      Size = 15
    end
    object tblGostiIzbiraIZD_OS_DOK: TStringField
      FieldName = 'IZD_OS_DOK'
      Visible = False
      Size = 25
    end
    object tblGostiIzbiraDAT_IZD_OS_DOK: TDateTimeField
      FieldName = 'DAT_IZD_OS_DOK'
      Visible = False
    end
    object tblGostiIzbiraDAT_VELJ_OS_DOK: TDateTimeField
      FieldName = 'DAT_VELJ_OS_DOK'
      Visible = False
    end
    object tblGostiIzbiraSPOROCILA: TStringField
      FieldName = 'SPOROCILA'
      Visible = False
      Size = 1
    end
    object tblGostiIzbiraINTERES: TFloatField
      FieldName = 'INTERES'
      Visible = False
    end
    object tblGostiIzbiraSTEVILO_BIVANJ: TFloatField
      FieldName = 'STEVILO_BIVANJ'
      Visible = False
    end
    object tblGostiIzbiraTEL: TStringField
      FieldName = 'TEL'
      Visible = False
      Size = 50
    end
    object tblGostiIzbiraFAX: TStringField
      FieldName = 'FAX'
      Visible = False
      Size = 50
    end
    object tblGostiIzbiraEMAIL: TStringField
      DisplayWidth = 50
      FieldName = 'EMAIL'
      Visible = False
      Size = 50
    end
    object tblGostiIzbiraSPOROCILA_PREK: TStringField
      FieldName = 'SPOROCILA_PREK'
      Size = 5
    end
  end
end
