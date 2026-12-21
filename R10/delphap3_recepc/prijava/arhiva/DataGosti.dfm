inherited dmGosti: TdmGosti
  Left = 461
  Top = 168
  Height = 147
  Width = 328
  inherited tblGosti: TwwTable
    BeforeEdit = tblGostiBeforeEdit
    BeforeCancel = tblGostiBeforeCancel
    BeforeDelete = tblGostiBeforeDelete
    OnNewRecord = tblGostiNewRecord
    PictureMasks.Strings = (
      
        'DAT_ROJSTVA'#9'{0{1,2,3,4,5,6,7,8,9},1#,2#,3{0,1}}.{0{1,2,3,4,5,6,7' +
        ',8,9},1{0,1,2}}.{19##,20##}'#9'T'#9'F')
    Left = 24
    inherited tblGostiNAZIV: TStringField [0]
    end
    inherited tblGostiNAS_ULICA: TStringField [1]
    end
    inherited tblGostiNAS_KRAJ: TStringField [2]
    end
    inherited tblGostiDAT_ROJSTVA: TDateTimeField [3]
    end
    inherited tblGostiOPOMBA: TStringField [4]
      Visible = True
    end
    inherited tblGostiGOST_ID: TFloatField [5]
    end
    inherited tblGostiTIP_GOST: TStringField [6]
    end
    inherited tblGostiSTALNOST: TStringField [7]
    end
    inherited tblGostiSPOL: TStringField [8]
    end
    inherited tblGostiEMSO: TStringField [9]
    end
    inherited tblGostiKRAJ_ROJSTVA: TStringField [10]
    end
    inherited tblGostiNAS_POSTA: TStringField [11]
    end
    inherited tblGostiOBCINA_ID: TFloatField [12]
    end
    inherited tblGostiDRZAVA_ID: TFloatField [13]
    end
    inherited tblGostiPODJETJE: TStringField [14]
    end
    inherited tblGostiPOKLIC_ID: TStringField [15]
    end
    inherited tblGostiDEJAVNOST_ID: TStringField [16]
    end
    inherited tblGostiSTOPNJA_IZOB: TFloatField [17]
    end
    inherited tblGostiSTAN: TFloatField [18]
    end
    inherited tblGostiTIP_OS_DOK: TStringField [19]
    end
    inherited tblGostiID_OS_DOK: TStringField [20]
    end
    inherited tblGostiIZD_OS_DOK: TStringField [21]
    end
    inherited tblGostiDAT_IZD_OS_DOK: TDateTimeField [22]
    end
    inherited tblGostiDAT_VELJ_OS_DOK: TDateTimeField [23]
    end
    inherited tblGostiSPOROCILA: TStringField [24]
    end
    inherited tblGostiINTERES: TFloatField [25]
    end
    inherited tblGostiSTEVILO_BIVANJ: TFloatField
      Alignment = taLeftJustify
    end
    inherited tblGostiPOPUST_ID: TFloatField
      Alignment = taRightJustify
    end
  end
  inherited ldGosti: TwwLookupDialog
    Selected.Strings = (
      'NAZIV'#9'50'#9'Priimek in ime'
      'NAS_ULICA'#9'30'#9'Naslov'
      'NAS_KRAJ'#9'30'#9'Kraj'
      'DAT_ROJSTVA'#9'10'#9'Rojen'
      'OPOMBA'#9'30'#9'OPOMBA'
      'GOST_ID'#9'10'#9'`tevilka')
    LookupTable = tblGosti
    MaxHeight = 400
    UserButton1Caption = '&Novi gost'
    UserButton2Caption = '&Podatki o gostu'
    OnUserButton1Click = ldGostiUserButton1Click
    OnUserButton2Click = ldGostiUserButton2Click
    OnInitDialog = ldGostiInitDialog
    Left = 72
    Top = 56
  end
  inherited wwIntl1: TwwIntl
    Left = 136
    Top = 24
  end
  inherited sqlGosti: TFDQuery
    Left = 24
    Top = 56
  end
  object dsGosti: TwwDataSource
    DataSet = tblGosti
    Left = 72
    Top = 8
  end
  object sqlVnesen: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT GOST.GOST_ID,GOST.NAZIV,GOST.PRIIMEK,GOST.IME,'
      
        '       decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'#39'Ot' +
        'rok'#39',null,STATUS_GOSTA.NAZIV)) as Status,'
      '       GOST.NAS_ULICA,GOST.NAS_KRAJ,'
      '       GOST.DAT_ROJSTVA,GOST.NAS_POSTA,GOST.KRAJ_ROJSTVA,'
      
        '       GOST.OPOMBA,DRZAVA.OZNAKA,DRZAVA.NAZIV as DRZAVA,DRZAVA.D' +
        'RZAVA_ID'
      'FROM GOST,DRZAVA,STATUS_GOSTA'
      'WHERE GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID(+) and'
      '      GOST.NAZIV LIKE :ime || '#39'%'#39
      'ORDER BY GOST.NAZIV,GOST.GOST_ID'
      '')
    Params.Data = {0100010003696D650001020030000000}
    ValidateWithMask = True
    Left = 192
    Top = 8
    object sqlVnesenNAZIV: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 30
      FieldName = 'NAZIV'

      Size = 50
    end
    object sqlVnesenSTATUS: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 7
      FieldName = 'STATUS'
      Size = 30
    end
    object sqlVnesenOZNAKA: TStringField
      DisplayLabel = 'Dr~ava'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlVnesenNAS_KRAJ: TStringField
      DisplayLabel = 'Kraj'
      DisplayWidth = 20
      FieldName = 'NAS_KRAJ'

      Size = 30
    end
    object sqlVnesenNAS_ULICA: TStringField
      DisplayLabel = 'Naslov'
      DisplayWidth = 20
      FieldName = 'NAS_ULICA'

      Size = 30
    end
    object sqlVnesenDAT_ROJSTVA: TDateTimeField
      DisplayLabel = 'Rojen'
      DisplayWidth = 10
      FieldName = 'DAT_ROJSTVA'

    end
    object sqlVnesenOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 30
      FieldName = 'OPOMBA'

      Size = 30
    end
    object sqlVnesenGOST_ID: TFloatField
      DisplayLabel = '`tevilka'
      DisplayWidth = 10
      FieldName = 'GOST_ID'

    end
    object sqlVnesenDRZAVA: TStringField
      DisplayLabel = 'Dr~ava'
      DisplayWidth = 15
      FieldName = 'DRZAVA'
      Visible = False
      Size = 40
    end
    object sqlVnesenDRZAVA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'DRZAVA_ID'
      Visible = False
    end
    object sqlVnesenKRAJ_ROJSTVA: TStringField
      DisplayWidth = 30
      FieldName = 'KRAJ_ROJSTVA'

      Visible = False
      Size = 30
    end
    object sqlVnesenNAS_POSTA: TStringField
      DisplayWidth = 9
      FieldName = 'NAS_POSTA'

      Visible = False
      Size = 9
    end
    object sqlVnesenPRIIMEK: TStringField
      FieldName = 'PRIIMEK'
      Size = 40
    end
    object sqlVnesenIME: TStringField
      FieldName = 'IME'
      Size = 40
    end
  end
  object ldVnesen: TwwLookupDialog
    Selected.Strings = (
      'NAZIV'#9'30'#9'Ime gosta'#9'F'
      'STATUS'#9'7'#9'Status'#9'F'
      'OZNAKA'#9'5'#9'Dr~ava'#9'F'
      'NAS_KRAJ'#9'20'#9'Kraj'#9'F'
      'NAS_ULICA'#9'20'#9'Naslov'#9'F'
      'DAT_ROJSTVA'#9'10'#9'Rojen'#9'F'
      'OPOMBA'#9'30'#9'Opomba'#9'F'
      'GOST_ID'#9'10'#9'`tevilka'#9'F')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = sqlVnesen
    Caption = 'Gostje'
    MaxWidth = 0
    MaxHeight = 150
    CharCase = ecNormal
    OnInitDialog = ldVnesenInitDialog
    Left = 192
    Top = 64
  end
  object tblStatusGosta: TwwTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'STATUS_GOSTA_ID'
    TableName = 'STATUS_GOSTA'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 256
    Top = 8
  end
end
