object dmROpombe: TdmROpombe
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 313
  Width = 720
  object sqlHISOpomba: TFDQuery
    BeforeOpen = sqlHISOpombaBeforeOpen
    AfterOpen = sqlHISOpombaAfterOpen
    BeforePost = sqlHISOpombaBeforePost
    AfterPost = sqlHISOpombaAfterPost
    AfterDelete = sqlHISOpombaAfterDelete
    OnNewRecord = sqlHISOpombaNewRecord
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.KeyFields = 'AI'
    SQL.Strings = (
      'SELECT '
      ' HIS_OPOMBE.ZA_BRANJE, '
      ' HIS_OPOMBE.V_UPORABI,  '
      ' obv.OPOMBA_ZA,   '
      ' HIS_OPOMBE.KOLICINA,  '
      ' HIS_OPOMBE.DATUM_SPREMEMBE, '
      ' HIS_OPOMBE.CENA,'
      ' HIS_OPOMBE.ALARM_PREJEMNIK,'
      ' HIS_OPOMBE.ALARM_STATUS,  '
      
        ' CASE WHEN COALESCE(HIS_OPOMBE.ALARM_STATUS,0) = 0 THEN '#39'Neaktiv' +
        'en'#39' ELSE '#39'Aktiven'#39' END AS ALARM_STATUS_OPIS,  '
      ' HIS_OPOMBE.ALARM_DATUM,'
      ' HIS_OPOMBE.ZA_STRM_ID,'
      ' STR_MESTO.NAZIV AS STR_MESTO_NAZIV,'
      ' HIS_OPOMBE.AI,HIS_OPOMBE.IZVOR_ID, '
      ' HIS_IZVOR_OPOMBE.NAZIV AS NAZIV_IZVOR, '
      ' HIS_IZVOR_OPOMBE.BARVA AS IZVOR_BARVA, '
      ' HIS_OPOMBE.ID, HIS_OPOMBE.ID_D,  '
      ' HIS_OPOMBE.OPOMBA,'
      ' HIS_OPOMBE.DATUM_VPISA, '
      ' HIS_OPOMBE.DATUM_VELJ_OD,'
      ' HIS_OPOMBE.DATUM_VELJ_DO, '
      ' HIS_OPOMBE.OSEBA_ID, OSEBJE.NAZIV AS NAZIV_OSEBA,'
      ' HIS_OPOMBE.TIP_ID,'
      ' --HIS_TIP_OPOMBE.NAZIV AS TIP_OPOMBE_NAZIV,'
      ' --HIS_TIP_OPOMBE.BARVA AS TIP_OPOMBE_BARVA,'
      ' HIS_OPOMBE.SPREMENIL_OSEBA_ID,'
      ' OSEBJES.NAZIV AS SPREMENIL_NAZIV,'
      ' HIS_OPOMBE.DELOVNI_NALOG,'
      ' HIS_OPOMBE.PONUDBA,'
      ' CAST('#39#39' AS VARCHAR(100)) AS GLAVA1,'
      ' CAST('#39#39' AS VARCHAR(100)) AS INFO_1,'
      ' CAST('#39#39' AS VARCHAR(100)) AS INFO_2,'
      ' CAST('#39#39' AS VARCHAR(100)) AS INFO_3,'
      ' CAST('#39#39' AS VARCHAR(100)) AS INFO_4,'
      ' '#39'Opomba:'#39' AS OPOMBA_CAPTION'
      'FROM HIS_OPOMBE '
      
        ' LEFT OUTER JOIN HIS_IZVOR_OPOMBE ON HIS_IZVOR_OPOMBE.IZVOR_ID =' +
        ' HIS_OPOMBE.IZVOR_ID'
      
        ' --LEFT OUTER JOIN HIS_TIP_OPOMBE ON HIS_TIP_OPOMBE.TIP_ID = HIS' +
        '_OPOMBE.TIP_ID'
      ' LEFT OUTER JOIN OSEBJE ON OSEBJE.OSEBA_ID = HIS_OPOMBE.OSEBA_ID'
      
        ' LEFT OUTER JOIN OSEBJE OSEBJES ON OSEBJES.OSEBA_ID = HIS_OPOMBE' +
        '.SPREMENIL_OSEBA_ID'
      
        ' LEFT OUTER JOIN HIS_DOSTOP_OPOMBE ON HIS_DOSTOP_OPOMBE.TIP_ID =' +
        ' HIS_OPOMBE.TIP_ID AND HIS_DOSTOP_OPOMBE.IZVOR_ID = HIS_OPOMBE.I' +
        'ZVOR_ID '
      
        ' LEFT OUTER JOIN STR_MESTO ON STR_MESTO.STR_MESTO_ID = HIS_OPOMB' +
        'E.ZA_STRM_ID'
      ' LEFT JOIN ('
      
        '    SELECT HIS_OPOMBE_TIP_VR.AI, LISTAGG(HIS_TIP_OPOMBE.NAZIV, '#39 +
        ', '#39') WITHIN GROUP (ORDER BY HIS_TIP_OPOMBE.TIP_ID) AS OPOMBA_ZA ' +
        '   --HIS_TIP_OPOMBE.NAZIV, '
      '    FROM HIS_OPOMBE_TIP_VR '
      
        '    LEFT JOIN HIS_TIP_OPOMBE ON HIS_OPOMBE_TIP_VR.TIP_ID = HIS_T' +
        'IP_OPOMBE.TIP_ID '
      '    GROUP BY HIS_OPOMBE_TIP_VR.AI '
      ' ) obv ON HIS_OPOMBE.AI = obv.AI '
      'WHERE (HIS_OPOMBE.IZVOR_ID = :IZVOR_OPERACIJE) AND'
      ' ((HIS_OPOMBE.IZVOR_ID = 1 AND HIS_OPOMBE.ID = :CENIK) OR '
      ' (HIS_OPOMBE.IZVOR_ID = 2 AND HIS_OPOMBE.ID = :POGODBA) OR'
      
        ' (HIS_OPOMBE.IZVOR_ID = 3 AND HIS_OPOMBE.ID = :REZERVACIJA AND C' +
        'OALESCE(HIS_OPOMBE.ID_D,0)=0) OR '
      
        ' (HIS_OPOMBE.IZVOR_ID = 4 AND HIS_OPOMBE.ID = :REZERVACIJA AND H' +
        'IS_OPOMBE.ID_D = :DOLOCILO) OR  '
      ' (HIS_OPOMBE.IZVOR_ID = 5 AND HIS_OPOMBE.ID = :PRIJAVA) OR  '
      ' (HIS_OPOMBE.IZVOR_ID = 6 AND HIS_OPOMBE.ID = :GOST) OR  '
      ' (HIS_OPOMBE.IZVOR_ID = 7 AND HIS_OPOMBE.ID = :RACUN))'
      'ORDER BY HIS_OPOMBE.DATUM_VPISA DESC')
    Left = 56
    Top = 12
    ParamData = <
      item
        Name = 'IZVOR_OPERACIJE'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3
      end
      item
        Name = 'CENIK'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'POGODBA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REZERVACIJA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 366443
      end
      item
        Name = 'DOLOCILO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRIJAVA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'GOST'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RACUN'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlHISOpombaZA_STRM_ID: TFloatField
      FieldName = 'ZA_STRM_ID'
      Origin = 'ZA_STRM_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlHISOpombaZA_BRANJE: TFloatField
      FieldName = 'ZA_BRANJE'
      Origin = 'ZA_BRANJE'
      ProviderFlags = [pfInUpdate]
    end
    object sqlHISOpombaOPOMBA_ZA: TStringField
      FieldName = 'OPOMBA_ZA'
      Origin = 'OPOMBA_ZA'
      ProviderFlags = []
      Size = 4000
    end
    object sqlHISOpombaV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
      ProviderFlags = [pfInUpdate]
    end
    object sqlHISOpombaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlHISOpombaKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlHISOpombaIZVOR_ID: TFloatField
      FieldName = 'IZVOR_ID'
      KeyFields = 'IZVOR_ID'
      Origin = 'IZVOR_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlHISOpombaID_D: TFloatField
      FieldName = 'ID_D'
      Origin = 'ID_D'
      ProviderFlags = [pfInUpdate]
    end
    object sqlHISOpombaID: TFloatField
      FieldName = 'ID'
      KeyFields = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlHISOpombaDATUM_VPISA: TDateTimeField
      FieldName = 'DATUM_VPISA'
      Origin = 'DATUM_VPISA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlHISOpombaDATUM_VELJ_OD: TDateTimeField
      FieldName = 'DATUM_VELJ_OD'
      Origin = 'DATUM_VELJ_OD'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = 'dd.mm.yyyy hh:mm'
    end
    object sqlHISOpombaDATUM_VELJ_DO: TDateTimeField
      FieldName = 'DATUM_VELJ_DO'
      Origin = 'DATUM_VELJ_DO'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = 'dd.mm.yyyy hh:mm'
    end
    object sqlHISOpombaDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
      Origin = 'DATUM_SPREMEMBE'
      ProviderFlags = [pfInUpdate]
    end
    object sqlHISOpombaCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlHISOpombaALARM_PREJEMNIK: TStringField
      FieldName = 'ALARM_PREJEMNIK'
      Origin = 'ALARM_PREJEMNIK'
      ProviderFlags = [pfInUpdate]
      Size = 500
    end
    object sqlHISOpombaALARM_DATUM: TDateTimeField
      FieldName = 'ALARM_DATUM'
      Origin = 'ALARM_DATUM'
      ProviderFlags = [pfInUpdate]
    end
    object sqlHISOpombaAI: TFloatField
      FieldName = 'AI'
      KeyFields = 'AI'
      Origin = 'AI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlHISOpombaNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      Origin = 'NAZIV_OSEBA'
      ProviderFlags = []
      Size = 50
    end
    object sqlHISOpombaALARM_STATUS_OPIS: TStringField
      DisplayWidth = 9
      FieldName = 'ALARM_STATUS_OPIS'
      Origin = 'ALARM_STATUS_OPIS'
      ProviderFlags = []
      Size = 9
    end
    object sqlHISOpombaSTR_MESTO_NAZIV: TStringField
      FieldName = 'STR_MESTO_NAZIV'
      Origin = 'STR_MESTO_NAZIV'
      ProviderFlags = []
      Size = 30
    end
    object sqlHISOpombaALARM_STATUS: TFloatField
      FieldName = 'ALARM_STATUS'
      Origin = 'ALARM_STATUS'
      ProviderFlags = [pfInUpdate]
    end
    object sqlHISOpombaTIP_ID: TFloatField
      FieldName = 'TIP_ID'
      Origin = 'TIP_ID'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object sqlHISOpombaOPOMBA: TMemoField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      ProviderFlags = [pfInUpdate]
      BlobType = ftWideMemo
    end
    object sqlHISOpombaSPREMENIL_OSEBA_ID: TFloatField
      FieldName = 'SPREMENIL_OSEBA_ID'
      Origin = 'SPREMENIL_OSEBA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlHISOpombaSPREMENIL_NAZIV: TStringField
      FieldName = 'SPREMENIL_NAZIV'
      Origin = 'SPREMENIL_NAZIV'
      ProviderFlags = []
      Size = 50
    end
    object sqlHISOpombaNAZIV_IZVOR: TStringField
      FieldName = 'NAZIV_IZVOR'
      Origin = 'NAZIV_IZVOR'
      ProviderFlags = []
      Size = 30
    end
    object sqlHISOpombaIZVOR_BARVA: TFloatField
      FieldName = 'IZVOR_BARVA'
      Origin = 'IZVOR_BARVA'
      ProviderFlags = []
    end
    object sqlHISOpombaDELOVNI_NALOG: TFloatField
      FieldName = 'DELOVNI_NALOG'
      Origin = 'DELOVNI_NALOG'
    end
    object sqlHISOpombaPONUDBA: TFloatField
      FieldName = 'PONUDBA'
      Origin = 'PONUDBA'
    end
    object sqlHISOpombaGLAVA1: TStringField
      FieldName = 'GLAVA1'
      KeyFields = 'AI'
      Origin = 'GLAVA1'
      ProviderFlags = []
      Size = 100
    end
    object sqlHISOpombaOPOMBA_CAPTION: TStringField
      FieldName = 'OPOMBA_CAPTION'
      Origin = 'OPOMBA_CAPTION'
      ProviderFlags = []
      FixedChar = True
      Size = 100
    end
    object sqlHISOpombaINFO_1: TStringField
      FieldName = 'INFO_1'
      Origin = 'INFO_1'
      ProviderFlags = []
      Size = 100
    end
    object sqlHISOpombaINFO_2: TStringField
      FieldName = 'INFO_2'
      Origin = 'INFO_2'
      ProviderFlags = []
      Size = 100
    end
    object sqlHISOpombaINFO_3: TStringField
      FieldName = 'INFO_3'
      Origin = 'INFO_3'
      ProviderFlags = []
      Size = 100
    end
    object sqlHISOpombaINFO_4: TStringField
      FieldName = 'INFO_4'
      Origin = 'INFO_4'
      ProviderFlags = []
      Size = 100
    end
  end
  object dsHISOpomba: TDataSource
    DataSet = sqlHISOpomba
    Left = 56
    Top = 78
  end
  object sqlOpombeTipiPrejemniki: TFDQuery
    BeforeOpen = sqlOpombeTipiPrejemnikiBeforeOpen
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT AI, TIP_ID FROM HIS_OPOMBE_TIP_VR'
      'WHERE AI = :PAI ')
    Left = 416
    Top = 12
    ParamData = <
      item
        Name = 'PAI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlOpombeTipiPrejemnikiAI: TFloatField
      FieldName = 'AI'
      Origin = 'AI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlOpombeTipiPrejemnikiTIP_ID: TFloatField
      FieldName = 'TIP_ID'
      Origin = 'TIP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object dsOpombeTipiPrejemniki: TDataSource
    DataSet = sqlOpombeTipiPrejemniki
    Left = 416
    Top = 78
  end
  object sqlOpombeTipi: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT TIP_ID, NAZIV FROM HIS_TIP_OPOMBE')
    Left = 304
    Top = 12
    object sqlOpombeTipiTIP_ID: TFloatField
      FieldName = 'TIP_ID'
      Origin = 'TIP_ID'
      ProviderFlags = [pfInWhere, pfInKey]
      Required = True
    end
    object sqlOpombeTipiNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 30
    end
  end
  object dsOpombeTipi: TDataSource
    DataSet = sqlOpombeTipi
    Left = 304
    Top = 80
  end
  object sqlAI: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT OPOMBA_AI.nextval FROM dual')
    Left = 656
    Top = 18
  end
  object sqlKombinacijeOpombeTipi: TFDQuery
    BeforeOpen = sqlKombinacijeOpombeTipiBeforeOpen
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT * FROM HIS_OPOMBE_TIP_VR WHERE AI = :POPOMBA_AI'
      ''
      
        '--SELECT HIS_OPOMBE_TIP_VR.*, HIS_TIP_OPOMBE.NAZIV FROM HIS_OPOM' +
        'BE_TIP_VR '
      
        '--LEFT JOIN HIS_TIP_OPOMBE ON HIS_OPOMBE_TIP_VR.TIP_ID = HIS_TIP' +
        '_OPOMBE.TIP_ID'
      '--WHERE AI = :POPOMBA_AI'
      ''
      
        '--SELECT t.TIP_ID, t.NAZIV, CASE WHEN COALESCE(v.AI, 0) = 0 THEN' +
        ' 0 ELSE 1 END AS IZBRANO FROM HIS_TIP_OPOMBE t'
      '--LEFT OUTER JOIN '
      '--(SELECT * FROM HIS_OPOMBE_TIP_VR WHERE AI = :POPOMBA_AI) v'
      '--ON t.TIP_ID = v.TIP_ID'
      ' ')
    Left = 176
    Top = 12
    ParamData = <
      item
        Name = 'POPOMBA_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlKombinacijeOpombeTipiAI: TFloatField
      FieldName = 'AI'
      Origin = 'AI'
      Required = True
    end
    object sqlKombinacijeOpombeTipiTIP_ID: TFloatField
      FieldName = 'TIP_ID'
      Origin = 'TIP_ID'
      Required = True
    end
  end
  object dsKombinacijeOpombeTipi: TDataSource
    DataSet = sqlKombinacijeOpombeTipi
    Left = 176
    Top = 80
  end
  object sqlSTRM: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT STR_MESTO_ID, STR_MESTO.NAZIV FROM STR_MESTO')
    Left = 304
    Top = 174
    object sqlSTRMSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'
      Origin = 'STR_MESTO_ID'
      Required = True
    end
    object sqlSTRMNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 30
    end
  end
  object dsSTRM: TDataSource
    DataSet = sqlSTRM
    Left = 304
    Top = 240
  end
  object sqlSelectedOpombeTipiAll: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT 0 AS TIP_ID, '#39'Vsi tipi opomb'#39' AS NAZIV FROM DUAL'
      'UNION SELECT TIP_ID, NAZIV FROM HIS_TIP_OPOMBE')
    Left = 176
    Top = 174
    object FloatField13: TFloatField
      FieldName = 'TIP_ID'
      Origin = 'TIP_ID'
      ProviderFlags = [pfInWhere, pfInKey]
      Required = True
    end
    object StringField3: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 30
    end
  end
  object dsSelectedOpombeTipiAll: TDataSource
    DataSet = sqlSelectedOpombeTipiAll
    Left = 176
    Top = 240
  end
  object sqlSelectedOpombeTipi: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT TIP_ID, NAZIV FROM HIS_TIP_OPOMBE'
      '--WHERE TIP_ID IN (:TIP_ID)')
    Left = 48
    Top = 174
    object FloatField14: TFloatField
      FieldName = 'TIP_ID'
      Origin = 'TIP_ID'
      ProviderFlags = [pfInWhere, pfInKey]
      Required = True
    end
    object StringField4: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 30
    end
  end
  object dsSelectedOpombeTipi: TDataSource
    DataSet = sqlSelectedOpombeTipi
    Left = 48
    Top = 240
  end
  object sqlVir: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT * FROM HIS_IZVOR_OPOMBE')
    Left = 392
    Top = 174
    object sqlVirIZVOR_ID: TFloatField
      FieldName = 'IZVOR_ID'
      Origin = 'IZVOR_ID'
      Required = True
    end
    object sqlVirNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 30
    end
    object sqlVirBARVA: TFloatField
      FieldName = 'BARVA'
      Origin = 'BARVA'
    end
  end
  object dsVir: TDataSource
    DataSet = sqlVir
    Left = 392
    Top = 240
  end
  object sqlVirAll: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT * FROM HIS_IZVOR_OPOMBE')
    Left = 464
    Top = 174
    object FloatField1: TFloatField
      FieldName = 'IZVOR_ID'
      Origin = 'IZVOR_ID'
      Required = True
    end
    object StringField1: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 30
    end
    object FloatField2: TFloatField
      FieldName = 'BARVA'
      Origin = 'BARVA'
    end
  end
  object dsVirAll: TDataSource
    DataSet = sqlVirAll
    Left = 464
    Top = 240
  end
  object qryDeleteOpombe: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    Left = 568
    Top = 174
  end
  object dsOsebje: TDataSource
    AutoEdit = False
    DataSet = sqlOsebje
    Left = 656
    Top = 242
  end
  object sqlOsebje: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT NAZIV,EMAIL, OSEBA_ID AS SIFRA '
      
        'FROM OSEBJE WHERE COALESCE(V_UPORABI,0) <> 2 AND NULLIF(EMAIL,'#39#39 +
        ') IS NOT NULL '
      'AND 1 = 0'
      'ORDER BY NAZIV')
    Left = 656
    Top = 172
    object sqlOsebjeNAZIV: TStringField
      FieldName = 'NAZIV'
      Required = True
      Size = 50
    end
    object sqlOsebjeEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 50
    end
    object sqlOsebjeSIFRA: TFloatField
      FieldName = 'SIFRA'
      Required = True
    end
  end
  object sqlWork: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    Left = 568
    Top = 238
  end
end
