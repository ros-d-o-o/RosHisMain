object dmMICE: TdmMICE
  OnCreate = MDataModuleCreate
  Height = 765
  Width = 1170
  object sqlMICE_gl: TFDQuery
    AfterPost = sqlMICE_glAfterPost
    AfterDelete = sqlMICE_glAfterDelete
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'MICEGL_AI'
    SQL.Strings = (
      
        'SELECT MGL.* , PAR.NAZIV AS PARTNER_NAZIV, PLA.NAZIV AS PLACNIK_' +
        'NAZIV, OSB.NAZIV AS OSEBA_NAZIV, JSK.NAZIV AS JEZIKOVNA_SKUPINA_' +
        'NAZIV,'
      '        CASE STATUS'
      '         WHEN 1 THEN '#39'Ponudba'#39
      '         WHEN 2 THEN '#39'V teku'#39
      '         WHEN 3 THEN '#39'Potrjena'#39
      '         WHEN 4 THEN '#39'Stornirano'#39
      '        END AS STATUS_NAZIV'
      'FROM MICE_GL MGL '
      'LEFT JOIN PARTNER PAR ON MGL.PARTNER_ID = PAR.PARTNER_ID'
      'LEFT JOIN PARTNER PLA ON MGL.PLACNIK_ID = PLA.PARTNER_ID'
      'LEFT JOIN OSEBJE OSB ON MGL.OSEBA_ID = OSB.OSEBA_ID'
      
        'LEFT JOIN JEZIKOVNA_SKUPINA JSK ON MGL.JEZIKOVNA_SKUPINA = JSK.J' +
        'EZIKOVNA_SKUPINA'
      
        'WHERE POGODBA_ID = :POGODBA_ID AND (:DATUM_ZAC IS NULL OR DATUM_' +
        'URA_OD >= :DATUM_ZAC)')
    Left = 22
    Top = 28
    ParamData = <
      item
        Name = 'POGODBA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATUM_ZAC'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    object sqlMICE_glMICEGL_AI: TFloatField
      FieldName = 'MICEGL_AI'
      Origin = 'MICEGL_AI'
      Required = True
    end
    object sqlMICE_glNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 80
    end
    object sqlMICE_glJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
      Origin = 'JEZIKOVNA_SKUPINA'
    end
    object sqlMICE_glDATUM_URA_OD: TDateTimeField
      FieldName = 'DATUM_URA_OD'
      Origin = 'DATUM_URA_OD'
    end
    object sqlMICE_glDATUM_URA_DO: TDateTimeField
      FieldName = 'DATUM_URA_DO'
      Origin = 'DATUM_URA_DO'
    end
    object sqlMICE_glPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object sqlMICE_glOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
    end
    object sqlMICE_glPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
    end
    object sqlMICE_glPLACNIK_ID: TFloatField
      FieldName = 'PLACNIK_ID'
      Origin = 'PLACNIK_ID'
    end
    object sqlMICE_glDN_ID: TFloatField
      FieldName = 'DN_ID'
      Origin = 'DN_ID'
    end
    object sqlMICE_glSTATUS: TFloatField
      FieldName = 'STATUS'
      Origin = 'STATUS'
    end
    object sqlMICE_glPARTNER_NAZIV: TStringField
      FieldName = 'PARTNER_NAZIV'
      Origin = 'PARTNER_NAZIV'
      ProviderFlags = []
      Size = 80
    end
    object sqlMICE_glPLACNIK_NAZIV: TStringField
      FieldName = 'PLACNIK_NAZIV'
      Origin = 'PLACNIK_NAZIV'
      ProviderFlags = []
      Size = 80
    end
    object sqlMICE_glOSEBA_NAZIV: TStringField
      FieldName = 'OSEBA_NAZIV'
      Origin = 'OSEBA_NAZIV'
      ProviderFlags = []
      Size = 50
    end
    object sqlMICE_glJEZIKOVNA_SKUPINA_NAZIV: TStringField
      FieldName = 'JEZIKOVNA_SKUPINA_NAZIV'
      Origin = 'JEZIKOVNA_SKUPINA_NAZIV'
      ProviderFlags = []
      Size = 30
    end
    object sqlMICE_glSTATUS_NAZIV: TStringField
      FieldName = 'STATUS_NAZIV'
      Origin = 'STATUS_NAZIV'
      ProviderFlags = []
      Size = 10
    end
    object sqlMICE_glBARVA: TFloatField
      FieldName = 'BARVA'
      Origin = 'BARVA'
    end
    object sqlMICE_glKON_OSEBA: TStringField
      FieldName = 'KON_OSEBA'
      Origin = 'KON_OSEBA'
      Size = 50
    end
    object sqlMICE_glKON_EMAIL: TStringField
      FieldName = 'KON_EMAIL'
      Origin = 'KON_EMAIL'
      Size = 200
    end
    object sqlMICE_glKON_TEL: TStringField
      FieldName = 'KON_TEL'
      Origin = 'KON_TEL'
      Size = 50
    end
    object sqlMICE_glPRIKAZ_NA_PLAHTI_DANE: TFloatField
      FieldName = 'PRIKAZ_NA_PLAHTI_DANE'
      Origin = 'PRIKAZ_NA_PLAHTI_DANE'
    end
    object sqlMICE_glDATUM_OPCIJE: TDateTimeField
      FieldName = 'DATUM_OPCIJE'
      Origin = 'DATUM_OPCIJE'
    end
    object sqlMICE_glST_OSEB: TFloatField
      FieldName = 'ST_OSEB'
      Origin = 'ST_OSEB'
    end
    object sqlMICE_glOPOMBA: TMemoField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      BlobType = ftOraClob
    end
    object sqlMICE_glSTRM_ID: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
    end
    object sqlMICE_glOPOMBA2: TMemoField
      FieldName = 'OPOMBA2'
      Origin = 'OPOMBA2'
      BlobType = ftOraClob
    end
  end
  object dsMICE_gl: TDataSource
    DataSet = sqlMICE_gl
    Left = 72
    Top = 58
  end
  object sqlMICE_vr: TFDQuery
    AfterPost = sqlMICE_vrAfterPost
    AfterDelete = sqlMICE_vrAfterDelete
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'MICEVR_AI'
    SQL.Strings = (
      
        'SELECT MVR.*, MIT.NAZIV AS MICE_TIP_NAZIV , MIV.NAZIV AS MICE_VI' +
        'R_NAZIV, OSB.NAZIV AS OSEBA_NAZIV, PAR.NAZIV AS PARTNER_NAZIV, P' +
        'LA.NAZIV AS PLACNIK_NAZIV, MIL.NAZIV AS LOKACIJA_NAZIV, OSB1.NAZ' +
        'IV AS SPREMENIL_NAZIV, TAR.DAVEK_PROC, MIT.TIP AS MICE_TIP_TIP'
      'FROM MICE_VR MVR '
      'LEFT JOIN MICE_TIP MIT ON MVR.MICE_TIP_ID = MIT.MICE_TIP_ID'
      'LEFT JOIN MICE_VIR MIV ON MVR.MICE_VIR_ID = MIV.MICE_VIR_ID'
      
        'LEFT JOIN MICE_LOKACIJA MIL ON MVR.MICE_LOKACIJA_ID = MIL.MICE_L' +
        'OKACIJA_ID'
      'LEFT JOIN PARTNER PAR ON MVR.PARTNER_ID = PAR.PARTNER_ID'
      'LEFT JOIN PARTNER PLA ON MVR.PLACNIK_ID = PLA.PARTNER_ID'
      'LEFT JOIN OSEBJE OSB ON MVR.OSEBA_ID = OSB.OSEBA_ID'
      'LEFT JOIN OSEBJE OSB1 ON MVR.SPREMENIL_ID = OSB1.OSEBA_ID'
      'LEFT JOIN TARIFA TAR ON MVR.TARIFA_ID = TAR.TARIFA_ID'
      'WHERE MICEGL_AI = :MICEGL_AI')
    Left = 190
    Top = 24
    ParamData = <
      item
        Name = 'MICEGL_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlMICE_vrMICEGL_AI: TFloatField
      FieldName = 'MICEGL_AI'
      Origin = 'MICEGL_AI'
      Required = True
    end
    object sqlMICE_vrMICEVR_AI: TFloatField
      FieldName = 'MICEVR_AI'
      Origin = 'MICEVR_AI'
      Required = True
    end
    object sqlMICE_vrMICE_VIR_ID: TFloatField
      FieldName = 'MICE_VIR_ID'
      Origin = 'MICE_VIR_ID'
      OnChange = sqlMICE_vrMICE_VIR_IDChange
    end
    object sqlMICE_vrMICE_TIP_ID: TFloatField
      FieldName = 'MICE_TIP_ID'
      Origin = 'MICE_TIP_ID'
      OnChange = sqlMICE_vrMICE_TIP_IDChange
    end
    object sqlMICE_vrNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 240
    end
    object sqlMICE_vrDATUM_URA_OD: TDateTimeField
      FieldName = 'DATUM_URA_OD'
      Origin = 'DATUM_URA_OD'
    end
    object sqlMICE_vrDATUM_URA_DO: TDateTimeField
      FieldName = 'DATUM_URA_DO'
      Origin = 'DATUM_URA_DO'
    end
    object sqlMICE_vrSTRM_ID: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
    end
    object sqlMICE_vrMICE_LOKACIJA_ID: TFloatField
      FieldName = 'MICE_LOKACIJA_ID'
      Origin = 'MICE_LOKACIJA_ID'
    end
    object sqlMICE_vrKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
    end
    object sqlMICE_vrCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object sqlMICE_vrPOPUST_PROCENT: TFloatField
      FieldName = 'POPUST_PROCENT'
      Origin = 'POPUST_PROCENT'
    end
    object sqlMICE_vrPOPUST_ZNESEK: TFloatField
      FieldName = 'POPUST_ZNESEK'
      Origin = 'POPUST_ZNESEK'
    end
    object sqlMICE_vrZNESEK: TFloatField
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
    end
    object sqlMICE_vrTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
      Origin = 'TARIFA_ID'
    end
    object sqlMICE_vrPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object sqlMICE_vrPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
    end
    object sqlMICE_vrPLACNIK_ID: TFloatField
      FieldName = 'PLACNIK_ID'
      Origin = 'PLACNIK_ID'
    end
    object sqlMICE_vrOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
    end
    object sqlMICE_vrDATUM_KREIRANJA: TDateTimeField
      FieldName = 'DATUM_KREIRANJA'
      Origin = 'DATUM_KREIRANJA'
    end
    object sqlMICE_vrSPREMENIL_ID: TFloatField
      FieldName = 'SPREMENIL_ID'
      Origin = 'SPREMENIL_ID'
    end
    object sqlMICE_vrDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
      Origin = 'DATUM_SPREMEMBE'
    end
    object sqlMICE_vrOPOMBA: TMemoField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      BlobType = ftOraClob
    end
    object sqlMICE_vrV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
    object sqlMICE_vrPONUDBA_DANE: TFloatField
      FieldName = 'PONUDBA_DANE'
      Origin = 'PONUDBA_DANE'
    end
    object sqlMICE_vrFAKTURA_DANE: TFloatField
      FieldName = 'FAKTURA_DANE'
      Origin = 'FAKTURA_DANE'
    end
    object sqlMICE_vrFAKTURA_ID: TFloatField
      FieldName = 'FAKTURA_ID'
      Origin = 'FAKTURA_ID'
    end
    object sqlMICE_vrMICE_TIP_NAZIV: TStringField
      FieldName = 'MICE_TIP_NAZIV'
      Origin = 'MICE_TIP_NAZIV'
      ProviderFlags = []
      Size = 80
    end
    object sqlMICE_vrMICE_VIR_NAZIV: TStringField
      FieldName = 'MICE_VIR_NAZIV'
      Origin = 'MICE_VIR_NAZIV'
      ProviderFlags = []
      Size = 80
    end
    object sqlMICE_vrOSEBA_NAZIV: TStringField
      FieldName = 'OSEBA_NAZIV'
      Origin = 'OSEBA_NAZIV'
      ProviderFlags = []
      Size = 50
    end
    object sqlMICE_vrPARTNER_NAZIV: TStringField
      FieldName = 'PARTNER_NAZIV'
      Origin = 'PARTNER_NAZIV'
      ProviderFlags = []
      Size = 80
    end
    object sqlMICE_vrPLACNIK_NAZIV: TStringField
      FieldName = 'PLACNIK_NAZIV'
      Origin = 'PLACNIK_NAZIV'
      ProviderFlags = []
      Size = 80
    end
    object sqlMICE_vrLOKACIJA_NAZIV: TStringField
      FieldName = 'LOKACIJA_NAZIV'
      Origin = 'LOKACIJA_NAZIV'
      ProviderFlags = []
      Size = 80
    end
    object sqlMICE_vrSPREMENIL_NAZIV: TStringField
      FieldName = 'SPREMENIL_NAZIV'
      Origin = 'SPREMENIL_NAZIV'
      ProviderFlags = []
      Size = 50
    end
    object sqlMICE_vrDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
      Origin = 'DAVEK_PROC'
      ProviderFlags = []
    end
    object sqlMICE_vrTIP_POSTAVITVE: TStringField
      FieldName = 'TIP_POSTAVITVE'
      Origin = 'TIP_POSTAVITVE'
      Size = 100
    end
    object sqlMICE_vrPREJEMNIKI: TStringField
      FieldName = 'PREJEMNIKI'
      Origin = 'PREJEMNIKI'
      Size = 200
    end
    object sqlMICE_vrDN_DANE: TFloatField
      FieldName = 'DN_DANE'
      Origin = 'DN_DANE'
    end
    object sqlMICE_vrSTEVILO: TFloatField
      FieldName = 'STEVILO'
      Origin = 'STEVILO'
    end
    object sqlMICE_vrMICE_TIP_TIP: TFloatField
      FieldName = 'MICE_TIP_TIP'
      Origin = 'MICE_TIP_TIP'
      ProviderFlags = []
    end
    object sqlMICE_vrENOTA: TStringField
      FieldName = 'ENOTA'
      Origin = 'ENOTA'
      Size = 3
    end
    object sqlMICE_vrOPOMBA2: TMemoField
      FieldName = 'OPOMBA2'
      Origin = 'OPOMBA2'
      BlobType = ftOraClob
    end
  end
  object dsMICE_vr: TDataSource
    DataSet = sqlMICE_vr
    Left = 240
    Top = 58
  end
  object sqlMICE_GL_AI: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT MICEGL_AI.nextval FROM dual')
    Left = 1096
    Top = 22
  end
  object sqlMICE_VR_AI: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT MICEVR_AI.nextval FROM dual')
    Left = 1096
    Top = 86
  end
  object sqlJSall: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'SELECT 0 AS JEZIKOVNA_SKUPINA, '#39'VSI JEZIKI'#39' AS NAZIV, '#39#39' AS ISO_' +
        'OZNAKA FROM DUAL'
      'UNION'
      'SELECT'
      'JEZIKOVNA_SKUPINA,'
      'NAZIV,'
      'UPPER(ISO_639_1) AS ISO_OZNAKA'
      'FROM'
      'JEZIKOVNA_SKUPINA'
      
        'WHERE JEZIKOVNA_SKUPINA <> 1 AND NULLIF(ISO_639_1,'#39#39') IS NOT NUL' +
        'L'
      'ORDER BY'
      'JEZIKOVNA_SKUPINA ASC')
    Left = 508
    Top = 28
    object sqlJSallJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
      Origin = 'JEZIKOVNA_SKUPINA'
      Required = True
    end
    object sqlJSallNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 30
    end
    object sqlJSallISO_OZNAKA: TStringField
      FieldName = 'ISO_OZNAKA'
      Origin = 'ISO_OZNAKA'
      FixedChar = True
      Size = 2
    end
  end
  object dsJSall: TDataSource
    DataSet = sqlJSall
    Left = 511
    Top = 84
  end
  object sqlJS: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT'
      'JEZIKOVNA_SKUPINA,'
      'NAZIV,'
      'UPPER(ISO_639_1) AS ISO_OZNAKA'
      'FROM'
      'JEZIKOVNA_SKUPINA'
      
        'WHERE JEZIKOVNA_SKUPINA <> 1 AND NULLIF(ISO_639_1,'#39#39') IS NOT NUL' +
        'L'
      'ORDER BY'
      'JEZIKOVNA_SKUPINA ASC')
    Left = 572
    Top = 28
    object sqlJSJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
      Origin = 'JEZIKOVNA_SKUPINA'
      Required = True
    end
    object sqlJSNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 30
    end
    object sqlJSISO_OZNAKA: TStringField
      FieldName = 'ISO_OZNAKA'
      Origin = 'ISO_OZNAKA'
      FixedChar = True
      Size = 2
    end
  end
  object dsJS: TDataSource
    DataSet = sqlJS
    Left = 571
    Top = 84
  end
  object sqlWork: TFDQuery
    ConnectionName = 'DBRECEPC'
    Left = 328
    Top = 542
  end
  object sqlVir: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT MICE_VIR.* FROM MICE_VIR '
      
        'LEFT JOIN MICE_TIP ON MICE_TIP.MICE_TIP_ID = MICE_VIR.MICE_TIP_I' +
        'D'
      
        'WHERE MICE_VIR.MICE_TIP_ID = :MICE_TIP_ID AND MICE_TIP.TIP > 0 A' +
        'ND V_UPORABI = 1'
      '')
    Left = 818
    Top = 32
    ParamData = <
      item
        Name = 'MICE_TIP_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlVirMICE_VIR_ID: TFloatField
      FieldName = 'MICE_VIR_ID'
      Origin = 'MICE_VIR_ID'
      Required = True
    end
    object sqlVirMICE_TIP_ID: TFloatField
      FieldName = 'MICE_TIP_ID'
      Origin = 'MICE_TIP_ID'
      Required = True
    end
    object sqlVirNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 80
    end
    object sqlVirTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
      Origin = 'TARIFA_ID'
    end
    object sqlVirSTRM_ID: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
    end
    object sqlVirCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object sqlVirPONUDBA_DANE: TFloatField
      FieldName = 'PONUDBA_DANE'
      Origin = 'PONUDBA_DANE'
    end
    object sqlVirFAKTURA_DANE: TFloatField
      FieldName = 'FAKTURA_DANE'
      Origin = 'FAKTURA_DANE'
    end
    object sqlVirPOPUST_DANE: TFloatField
      FieldName = 'POPUST_DANE'
      Origin = 'POPUST_DANE'
    end
    object sqlVirKONTO_ID: TStringField
      FieldName = 'KONTO_ID'
      Origin = 'KONTO_ID'
    end
  end
  object sqlTip: TFDQuery
    BeforePost = sqlTipBeforePost
    AfterPost = sqlTipAfterPost
    AfterDelete = sqlTipAfterDelete
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'MICE_TIP_ID'
    SQL.Strings = (
      'SELECT * FROM MICE_TIP '
      'ORDER BY MICE_TIP_ID')
    Left = 626
    Top = 28
    object sqlTipMICE_TIP_ID: TFloatField
      FieldName = 'MICE_TIP_ID'
      Origin = 'MICE_TIP_ID'
      Required = True
    end
    object sqlTipNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 80
    end
    object sqlTipTIP: TFloatField
      FieldName = 'TIP'
      Origin = 'TIP'
    end
    object sqlTipPRIKAZ_NA_PLAHTI_DANE: TFloatField
      FieldName = 'PRIKAZ_NA_PLAHTI_DANE'
      Origin = 'PRIKAZ_NA_PLAHTI_DANE'
    end
    object sqlTipFAKTURA_DANE: TFloatField
      FieldName = 'FAKTURA_DANE'
      Origin = 'FAKTURA_DANE'
    end
    object sqlTipSORT: TFloatField
      FieldName = 'SORT'
      Origin = '"SORT"'
    end
  end
  object dsTip: TDataSource
    DataSet = sqlTip
    Left = 627
    Top = 84
  end
  object dsVir: TDataSource
    DataSet = sqlVir
    Left = 819
    Top = 104
  end
  object sqlLokacija: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'SELECT * FROM MICE_LOKACIJA WHERE COALESCE(V_UPORABI,0) = 1 AND ' +
        'STRM_ID = :STRM_ID ')
    Left = 38
    Top = 220
    ParamData = <
      item
        Name = 'STRM_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlLokacijaMICE_LOKACIJA_ID: TFloatField
      FieldName = 'MICE_LOKACIJA_ID'
      Origin = 'MICE_LOKACIJA_ID'
      Required = True
    end
    object sqlLokacijaNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 80
    end
    object sqlLokacijaSTRM_ID: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
    end
  end
  object dsLokacija: TDataSource
    DataSet = sqlLokacija
    Left = 39
    Top = 284
  end
  object memGl_status: TdxMemData
    Active = True
    Indexes = <>
    Persistent.Data = {
      5665728FC2F5285C8FFE3F020000000400000003000A007374617475735F6964
      001400000001000C007374617475735F6F706973000101000000010700000050
      6F6E7564626101020000000106000000562074656B7501030000000108000000
      506F74726A656E6F0104000000010A00000053746F726E6972616E6F}
    SortOptions = []
    Left = 1084
    Top = 504
    object memGl_statusstatus_id: TIntegerField
      FieldName = 'status_id'
    end
    object memGl_statusstatus_opis: TStringField
      FieldName = 'status_opis'
    end
  end
  object dsGlStatus: TDataSource
    DataSet = memGl_status
    Left = 1084
    Top = 580
  end
  object sqlSchedDogodki: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'SELECT MICE_VR.*,  MICE_GL.BARVA, PARTNER.NAZIV AS PARTNER_NAZIV' +
        ', MICE_GL.NAZIV AS KONGRES_NAZIV, MICE_GL.STATUS AS STATUS_ID, P' +
        'OGODBA.KON_OSEBA AS POGODBA_NAZIV, OSEBJE.NAZIV AS SKRBNIK_NAZIV' +
        ', MICE_GL.DATUM_OPCIJE,'
      '        CASE MICE_GL.STATUS'
      '         WHEN 1 THEN '#39'Ponudba'#39
      '         WHEN 2 THEN '#39'V teku'#39
      '         WHEN 3 THEN '#39'Potrjena'#39
      '         WHEN 4 THEN '#39'Stornirano'#39
      '        END AS STATUS_NAZIV'
      'FROM MICE_VR '
      'INNER JOIN MICE_GL ON MICE_GL.MICEGL_AI = MICE_VR.MICEGL_AI'
      'INNER JOIN PARTNER ON PARTNER.PARTNER_ID = MICE_GL.PARTNER_ID'
      'INNER JOIN POGODBA ON POGODBA.POGODBA_ID = MICE_GL.POGODBA_ID'
      'LEFT JOIN OSEBJE ON OSEBJE.OSEBA_ID = POGODBA.OSEBA_ID'
      
        'WHERE  MICE_VR.MICE_TIP_ID = :MICE_TIP_ID AND COALESCE(MICE_GL.P' +
        'RIKAZ_NA_PLAHTI_DANE,0) = 1 AND MICE_VR.DATUM_URA_OD >= :DATUM_U' +
        'RA_OD AND  MICE_VR.DATUM_URA_DO <= :DATUM_URA_DO')
    Left = 646
    Top = 240
    ParamData = <
      item
        Name = 'MICE_TIP_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATUM_URA_OD'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATUM_URA_DO'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    object sqlSchedDogodkiMICEGL_AI: TFloatField
      FieldName = 'MICEGL_AI'
      Origin = 'MICEGL_AI'
      Required = True
    end
    object sqlSchedDogodkiMICEVR_AI: TFloatField
      FieldName = 'MICEVR_AI'
      Origin = 'MICEVR_AI'
      Required = True
    end
    object sqlSchedDogodkiMICE_VIR_ID: TFloatField
      FieldName = 'MICE_VIR_ID'
      Origin = 'MICE_VIR_ID'
    end
    object sqlSchedDogodkiMICE_TIP_ID: TFloatField
      FieldName = 'MICE_TIP_ID'
      Origin = 'MICE_TIP_ID'
    end
    object sqlSchedDogodkiNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 240
    end
    object sqlSchedDogodkiDATUM_URA_OD: TDateTimeField
      FieldName = 'DATUM_URA_OD'
      Origin = 'DATUM_URA_OD'
    end
    object sqlSchedDogodkiDATUM_URA_DO: TDateTimeField
      FieldName = 'DATUM_URA_DO'
      Origin = 'DATUM_URA_DO'
    end
    object sqlSchedDogodkiSTRM_ID: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
    end
    object sqlSchedDogodkiMICE_LOKACIJA_ID: TFloatField
      FieldName = 'MICE_LOKACIJA_ID'
      Origin = 'MICE_LOKACIJA_ID'
    end
    object sqlSchedDogodkiKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
    end
    object sqlSchedDogodkiCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object sqlSchedDogodkiPOPUST_PROCENT: TFloatField
      FieldName = 'POPUST_PROCENT'
      Origin = 'POPUST_PROCENT'
    end
    object sqlSchedDogodkiPOPUST_ZNESEK: TFloatField
      FieldName = 'POPUST_ZNESEK'
      Origin = 'POPUST_ZNESEK'
    end
    object sqlSchedDogodkiZNESEK: TFloatField
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
    end
    object sqlSchedDogodkiTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
      Origin = 'TARIFA_ID'
    end
    object sqlSchedDogodkiPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object sqlSchedDogodkiPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
    end
    object sqlSchedDogodkiPLACNIK_ID: TFloatField
      FieldName = 'PLACNIK_ID'
      Origin = 'PLACNIK_ID'
    end
    object sqlSchedDogodkiOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
    end
    object sqlSchedDogodkiDATUM_KREIRANJA: TDateTimeField
      FieldName = 'DATUM_KREIRANJA'
      Origin = 'DATUM_KREIRANJA'
    end
    object sqlSchedDogodkiSPREMENIL_ID: TFloatField
      FieldName = 'SPREMENIL_ID'
      Origin = 'SPREMENIL_ID'
    end
    object sqlSchedDogodkiDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
      Origin = 'DATUM_SPREMEMBE'
    end
    object sqlSchedDogodkiOPOMBA: TMemoField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      BlobType = ftOraClob
    end
    object sqlSchedDogodkiV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
    object sqlSchedDogodkiPONUDBA_DANE: TFloatField
      FieldName = 'PONUDBA_DANE'
      Origin = 'PONUDBA_DANE'
    end
    object sqlSchedDogodkiFAKTURA_DANE: TFloatField
      FieldName = 'FAKTURA_DANE'
      Origin = 'FAKTURA_DANE'
    end
    object sqlSchedDogodkiFAKTURA_ID: TFloatField
      FieldName = 'FAKTURA_ID'
      Origin = 'FAKTURA_ID'
    end
    object sqlSchedDogodkiBARVA: TFloatField
      FieldName = 'BARVA'
      Origin = 'BARVA'
    end
    object sqlSchedDogodkiPARTNER_NAZIV: TStringField
      FieldName = 'PARTNER_NAZIV'
      Origin = 'PARTNER_NAZIV'
      Size = 80
    end
    object sqlSchedDogodkiKONGRES_NAZIV: TStringField
      FieldName = 'KONGRES_NAZIV'
      Origin = 'KONGRES_NAZIV'
      Size = 80
    end
    object sqlSchedDogodkiSTATUS_ID: TFloatField
      FieldName = 'STATUS_ID'
      Origin = 'STATUS_ID'
    end
    object sqlSchedDogodkiSTATUS_NAZIV: TStringField
      FieldName = 'STATUS_NAZIV'
      Origin = 'STATUS_NAZIV'
      Size = 10
    end
    object sqlSchedDogodkiTIP_POSTAVITVE: TStringField
      FieldName = 'TIP_POSTAVITVE'
      Origin = 'TIP_POSTAVITVE'
      Size = 100
    end
    object sqlSchedDogodkiPREJEMNIKI: TStringField
      FieldName = 'PREJEMNIKI'
      Origin = 'PREJEMNIKI'
      Size = 200
    end
    object sqlSchedDogodkiDN_DANE: TFloatField
      FieldName = 'DN_DANE'
      Origin = 'DN_DANE'
    end
    object sqlSchedDogodkiPOGODBA_NAZIV: TStringField
      FieldName = 'POGODBA_NAZIV'
      Origin = 'POGODBA_NAZIV'
      Size = 200
    end
    object sqlSchedDogodkiSKRBNIK_NAZIV: TStringField
      FieldName = 'SKRBNIK_NAZIV'
      Origin = 'SKRBNIK_NAZIV'
      Size = 50
    end
    object sqlSchedDogodkiDATUM_OPCIJE: TDateTimeField
      FieldName = 'DATUM_OPCIJE'
      Origin = 'DATUM_OPCIJE'
    end
    object sqlSchedDogodkiSTEVILO: TFloatField
      FieldName = 'STEVILO'
      Origin = 'STEVILO'
    end
    object sqlSchedDogodkiENOTA: TStringField
      FieldName = 'ENOTA'
      Origin = 'ENOTA'
      Size = 3
    end
  end
  object sqlSchedVir: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT * FROM MICE_VR WHERE STRM_ID = :STRM_ID AND V_UPORABI = 1')
    Left = 530
    Top = 236
    ParamData = <
      item
        Name = 'STRM_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object FloatField1: TFloatField
      FieldName = 'MICEGL_AI'
      Origin = 'MICEGL_AI'
      Required = True
    end
    object FloatField2: TFloatField
      FieldName = 'MICEVR_AI'
      Origin = 'MICEVR_AI'
      Required = True
    end
    object FloatField3: TFloatField
      FieldName = 'MICE_VIR_ID'
      Origin = 'MICE_VIR_ID'
    end
    object FloatField4: TFloatField
      FieldName = 'MICE_TIP_ID'
      Origin = 'MICE_TIP_ID'
    end
    object StringField1: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 240
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'DATUM_URA_OD'
      Origin = 'DATUM_URA_OD'
    end
    object DateTimeField2: TDateTimeField
      FieldName = 'DATUM_URA_DO'
      Origin = 'DATUM_URA_DO'
    end
    object FloatField5: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
    end
    object FloatField6: TFloatField
      FieldName = 'MICE_LOKACIJA_ID'
      Origin = 'MICE_LOKACIJA_ID'
    end
    object FloatField7: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
    end
    object FloatField8: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object FloatField9: TFloatField
      FieldName = 'POPUST_PROCENT'
      Origin = 'POPUST_PROCENT'
    end
    object FloatField10: TFloatField
      FieldName = 'POPUST_ZNESEK'
      Origin = 'POPUST_ZNESEK'
    end
    object FloatField11: TFloatField
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
    end
    object FloatField12: TFloatField
      FieldName = 'TARIFA_ID'
      Origin = 'TARIFA_ID'
    end
    object FloatField13: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object FloatField14: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
    end
    object FloatField15: TFloatField
      FieldName = 'PLACNIK_ID'
      Origin = 'PLACNIK_ID'
    end
    object FloatField16: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
    end
    object DateTimeField3: TDateTimeField
      FieldName = 'DATUM_KREIRANJA'
      Origin = 'DATUM_KREIRANJA'
    end
    object FloatField17: TFloatField
      FieldName = 'SPREMENIL_ID'
      Origin = 'SPREMENIL_ID'
    end
    object DateTimeField4: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
      Origin = 'DATUM_SPREMEMBE'
    end
    object MemoField1: TMemoField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      BlobType = ftOraClob
    end
    object FloatField18: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
    object FloatField19: TFloatField
      FieldName = 'PONUDBA_DANE'
      Origin = 'PONUDBA_DANE'
    end
    object FloatField20: TFloatField
      FieldName = 'FAKTURA_DANE'
      Origin = 'FAKTURA_DANE'
    end
    object FloatField21: TFloatField
      FieldName = 'FAKTURA_ID'
      Origin = 'FAKTURA_ID'
    end
  end
  object sqlMICE_vr_edit: TFDQuery
    AfterPost = sqlMICE_vr_editAfterPost
    AfterDelete = sqlMICE_vr_editAfterDelete
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'MICEVR_AI'
    SQL.Strings = (
      
        'SELECT MVR.*, MIT.NAZIV AS MICE_TIP_NAZIV , MIV.NAZIV AS MICE_VI' +
        'R_NAZIV, OSB.NAZIV AS OSEBA_NAZIV, PAR.NAZIV AS PARTNER_NAZIV, P' +
        'LA.NAZIV AS PLACNIK_NAZIV, MIL.NAZIV AS LOKACIJA_NAZIV, OSB1.NAZ' +
        'IV AS SPREMENIL_NAZIV, TAR.DAVEK_PROC, MIT.TIP AS MICE_TIP_TIP'
      'FROM MICE_VR MVR '
      'LEFT JOIN MICE_TIP MIT ON MVR.MICE_TIP_ID = MIT.MICE_TIP_ID'
      'LEFT JOIN MICE_VIR MIV ON MVR.MICE_VIR_ID = MIV.MICE_VIR_ID'
      
        'LEFT JOIN MICE_LOKACIJA MIL ON MVR.MICE_LOKACIJA_ID = MIL.MICE_L' +
        'OKACIJA_ID'
      'LEFT JOIN PARTNER PAR ON MVR.PARTNER_ID = PAR.PARTNER_ID'
      'LEFT JOIN PARTNER PLA ON MVR.PLACNIK_ID = PLA.PARTNER_ID'
      'LEFT JOIN OSEBJE OSB ON MVR.OSEBA_ID = OSB.OSEBA_ID'
      'LEFT JOIN OSEBJE OSB1 ON MVR.SPREMENIL_ID = OSB1.OSEBA_ID'
      'LEFT JOIN TARIFA TAR ON MVR.TARIFA_ID = TAR.TARIFA_ID'
      'WHERE MICEVR_AI = :MICEVR_AI')
    Left = 258
    Top = 4
    ParamData = <
      item
        Name = 'MICEVR_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlMICE_vr_editMICEGL_AI: TFloatField
      FieldName = 'MICEGL_AI'
      Origin = 'MICEGL_AI'
      Required = True
    end
    object sqlMICE_vr_editMICEVR_AI: TFloatField
      FieldName = 'MICEVR_AI'
      Origin = 'MICEVR_AI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlMICE_vr_editMICE_VIR_ID: TFloatField
      FieldName = 'MICE_VIR_ID'
      Origin = 'MICE_VIR_ID'
    end
    object sqlMICE_vr_editMICE_TIP_ID: TFloatField
      FieldName = 'MICE_TIP_ID'
      Origin = 'MICE_TIP_ID'
    end
    object sqlMICE_vr_editNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 240
    end
    object sqlMICE_vr_editDATUM_URA_OD: TDateTimeField
      FieldName = 'DATUM_URA_OD'
      Origin = 'DATUM_URA_OD'
    end
    object sqlMICE_vr_editDATUM_URA_DO: TDateTimeField
      FieldName = 'DATUM_URA_DO'
      Origin = 'DATUM_URA_DO'
    end
    object sqlMICE_vr_editSTRM_ID: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
    end
    object sqlMICE_vr_editMICE_LOKACIJA_ID: TFloatField
      FieldName = 'MICE_LOKACIJA_ID'
      Origin = 'MICE_LOKACIJA_ID'
    end
    object sqlMICE_vr_editKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
    end
    object sqlMICE_vr_editCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object sqlMICE_vr_editPOPUST_PROCENT: TFloatField
      FieldName = 'POPUST_PROCENT'
      Origin = 'POPUST_PROCENT'
    end
    object sqlMICE_vr_editPOPUST_ZNESEK: TFloatField
      FieldName = 'POPUST_ZNESEK'
      Origin = 'POPUST_ZNESEK'
    end
    object sqlMICE_vr_editZNESEK: TFloatField
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
    end
    object sqlMICE_vr_editTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
      Origin = 'TARIFA_ID'
    end
    object sqlMICE_vr_editPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object sqlMICE_vr_editPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
    end
    object sqlMICE_vr_editPLACNIK_ID: TFloatField
      FieldName = 'PLACNIK_ID'
      Origin = 'PLACNIK_ID'
    end
    object sqlMICE_vr_editOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
    end
    object sqlMICE_vr_editDATUM_KREIRANJA: TDateTimeField
      FieldName = 'DATUM_KREIRANJA'
      Origin = 'DATUM_KREIRANJA'
    end
    object sqlMICE_vr_editSPREMENIL_ID: TFloatField
      FieldName = 'SPREMENIL_ID'
      Origin = 'SPREMENIL_ID'
    end
    object sqlMICE_vr_editDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
      Origin = 'DATUM_SPREMEMBE'
    end
    object sqlMICE_vr_editOPOMBA: TMemoField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      BlobType = ftOraClob
    end
    object sqlMICE_vr_editV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
    object sqlMICE_vr_editPONUDBA_DANE: TFloatField
      FieldName = 'PONUDBA_DANE'
      Origin = 'PONUDBA_DANE'
    end
    object sqlMICE_vr_editFAKTURA_DANE: TFloatField
      FieldName = 'FAKTURA_DANE'
      Origin = 'FAKTURA_DANE'
    end
    object sqlMICE_vr_editFAKTURA_ID: TFloatField
      FieldName = 'FAKTURA_ID'
      Origin = 'FAKTURA_ID'
    end
    object sqlMICE_vr_editMICE_TIP_NAZIV: TStringField
      FieldName = 'MICE_TIP_NAZIV'
      Origin = 'MICE_TIP_NAZIV'
      ProviderFlags = []
      Size = 80
    end
    object sqlMICE_vr_editMICE_VIR_NAZIV: TStringField
      FieldName = 'MICE_VIR_NAZIV'
      Origin = 'MICE_VIR_NAZIV'
      ProviderFlags = []
      Size = 80
    end
    object sqlMICE_vr_editOSEBA_NAZIV: TStringField
      FieldName = 'OSEBA_NAZIV'
      Origin = 'OSEBA_NAZIV'
      ProviderFlags = []
      Size = 50
    end
    object sqlMICE_vr_editPARTNER_NAZIV: TStringField
      FieldName = 'PARTNER_NAZIV'
      Origin = 'PARTNER_NAZIV'
      ProviderFlags = []
      Size = 80
    end
    object sqlMICE_vr_editPLACNIK_NAZIV: TStringField
      FieldName = 'PLACNIK_NAZIV'
      Origin = 'PLACNIK_NAZIV'
      ProviderFlags = []
      Size = 80
    end
    object sqlMICE_vr_editLOKACIJA_NAZIV: TStringField
      FieldName = 'LOKACIJA_NAZIV'
      Origin = 'LOKACIJA_NAZIV'
      ProviderFlags = []
      Size = 80
    end
    object sqlMICE_vr_editSPREMENIL_NAZIV: TStringField
      FieldName = 'SPREMENIL_NAZIV'
      Origin = 'SPREMENIL_NAZIV'
      ProviderFlags = []
      Size = 50
    end
    object sqlMICE_vr_editDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
      Origin = 'DAVEK_PROC'
      ProviderFlags = []
    end
    object sqlMICE_vr_editTIP_POSTAVITVE: TStringField
      FieldName = 'TIP_POSTAVITVE'
      Origin = 'TIP_POSTAVITVE'
      Size = 100
    end
    object sqlMICE_vr_editPREJEMNIKI: TStringField
      FieldName = 'PREJEMNIKI'
      Origin = 'PREJEMNIKI'
      Size = 200
    end
    object sqlMICE_vr_editDN_DANE: TFloatField
      FieldName = 'DN_DANE'
      Origin = 'DN_DANE'
    end
    object sqlMICE_vr_editSTEVILO: TFloatField
      FieldName = 'STEVILO'
      Origin = 'STEVILO'
    end
    object sqlMICE_vr_editMICE_TIP_TIP: TFloatField
      FieldName = 'MICE_TIP_TIP'
      Origin = 'MICE_TIP_TIP'
      ProviderFlags = []
    end
    object sqlMICE_vr_editENOTA: TStringField
      FieldName = 'ENOTA'
      Origin = 'ENOTA'
      Size = 3
    end
    object sqlMICE_vr_editOPOMBA2: TMemoField
      FieldName = 'OPOMBA2'
      Origin = 'OPOMBA2'
      BlobType = ftOraClob
    end
  end
  object sqlSchedDogodek: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'SELECT MICE_VR .*,  MICE_GL.BARVA, PARTNER.NAZIV AS PARTNER_NAZI' +
        'V, MICE_GL.NAZIV AS KONGRES_NAZIV, MICE_GL.STATUS AS STATUS_ID, ' +
        'POGODBA.KON_OSEBA AS POGODBA_NAZIV, OSEBJE.NAZIV AS SKRBNIK_NAZI' +
        'V, MICE_GL.DATUM_OPCIJE,'
      '        CASE MICE_GL.STATUS'
      '         WHEN 1 THEN '#39'Ponudba'#39
      '         WHEN 2 THEN '#39'V teku'#39
      '         WHEN 3 THEN '#39'Potrjena'#39
      '         WHEN 4 THEN '#39'Stornirano'#39
      '        END AS STATUS_NAZIV '
      'FROM MICE_VR '
      'LEFT JOIN MICE_GL ON MICE_GL.MICEGL_AI = MICE_VR.MICEGL_AI'
      'LEFT JOIN PARTNER ON PARTNER.PARTNER_ID = MICE_GL.PARTNER_ID'
      'LEFT JOIN POGODBA ON POGODBA.POGODBA_ID = MICE_GL.POGODBA_ID'
      'LEFT JOIN OSEBJE ON OSEBJE.OSEBA_ID = POGODBA.OSEBA_ID'
      
        'WHERE MICEVR_AI = :MICEVR_AI AND COALESCE(MICE_GL.PRIKAZ_NA_PLAH' +
        'TI_DANE,0) = 1')
    Left = 646
    Top = 304
    ParamData = <
      item
        Name = 'MICEVR_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object FloatField43: TFloatField
      FieldName = 'MICEGL_AI'
      Origin = 'MICEGL_AI'
      Required = True
    end
    object FloatField44: TFloatField
      FieldName = 'MICEVR_AI'
      Origin = 'MICEVR_AI'
      Required = True
    end
    object FloatField45: TFloatField
      FieldName = 'MICE_VIR_ID'
      Origin = 'MICE_VIR_ID'
    end
    object FloatField46: TFloatField
      FieldName = 'MICE_TIP_ID'
      Origin = 'MICE_TIP_ID'
    end
    object StringField9: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 240
    end
    object DateTimeField9: TDateTimeField
      FieldName = 'DATUM_URA_OD'
      Origin = 'DATUM_URA_OD'
    end
    object DateTimeField10: TDateTimeField
      FieldName = 'DATUM_URA_DO'
      Origin = 'DATUM_URA_DO'
    end
    object FloatField47: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
    end
    object FloatField48: TFloatField
      FieldName = 'MICE_LOKACIJA_ID'
      Origin = 'MICE_LOKACIJA_ID'
    end
    object FloatField49: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
    end
    object FloatField50: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object FloatField51: TFloatField
      FieldName = 'POPUST_PROCENT'
      Origin = 'POPUST_PROCENT'
    end
    object FloatField52: TFloatField
      FieldName = 'POPUST_ZNESEK'
      Origin = 'POPUST_ZNESEK'
    end
    object FloatField53: TFloatField
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
    end
    object FloatField54: TFloatField
      FieldName = 'TARIFA_ID'
      Origin = 'TARIFA_ID'
    end
    object FloatField55: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object FloatField56: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
    end
    object FloatField57: TFloatField
      FieldName = 'PLACNIK_ID'
      Origin = 'PLACNIK_ID'
    end
    object FloatField58: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
    end
    object DateTimeField11: TDateTimeField
      FieldName = 'DATUM_KREIRANJA'
      Origin = 'DATUM_KREIRANJA'
    end
    object FloatField59: TFloatField
      FieldName = 'SPREMENIL_ID'
      Origin = 'SPREMENIL_ID'
    end
    object DateTimeField12: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
      Origin = 'DATUM_SPREMEMBE'
    end
    object MemoField3: TMemoField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      BlobType = ftOraClob
    end
    object FloatField60: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
    object FloatField61: TFloatField
      FieldName = 'PONUDBA_DANE'
      Origin = 'PONUDBA_DANE'
    end
    object FloatField62: TFloatField
      FieldName = 'FAKTURA_DANE'
      Origin = 'FAKTURA_DANE'
    end
    object FloatField63: TFloatField
      FieldName = 'FAKTURA_ID'
      Origin = 'FAKTURA_ID'
    end
    object sqlSchedDogodekBARVA: TFloatField
      FieldName = 'BARVA'
      Origin = 'BARVA'
    end
    object sqlSchedDogodekPARTNER_NAZIV: TStringField
      FieldName = 'PARTNER_NAZIV'
      Origin = 'PARTNER_NAZIV'
      Size = 80
    end
    object sqlSchedDogodekKONGRES_NAZIV: TStringField
      FieldName = 'KONGRES_NAZIV'
      Origin = 'KONGRES_NAZIV'
      Size = 80
    end
    object sqlSchedDogodekSTATUS_ID: TFloatField
      FieldName = 'STATUS_ID'
      Origin = 'STATUS_ID'
    end
    object sqlSchedDogodekSTATUS_NAZIV: TStringField
      FieldName = 'STATUS_NAZIV'
      Origin = 'STATUS_NAZIV'
      Size = 10
    end
    object sqlSchedDogodekTIP_POSTAVITVE: TStringField
      FieldName = 'TIP_POSTAVITVE'
      Origin = 'TIP_POSTAVITVE'
      Size = 100
    end
    object sqlSchedDogodekPREJEMNIKI: TStringField
      FieldName = 'PREJEMNIKI'
      Origin = 'PREJEMNIKI'
      Size = 200
    end
    object sqlSchedDogodekDN_DANE: TFloatField
      FieldName = 'DN_DANE'
      Origin = 'DN_DANE'
    end
    object sqlSchedDogodekPOGODBA_NAZIV: TStringField
      FieldName = 'POGODBA_NAZIV'
      Origin = 'POGODBA_NAZIV'
      Size = 200
    end
    object sqlSchedDogodekSKRBNIK_NAZIV: TStringField
      FieldName = 'SKRBNIK_NAZIV'
      Origin = 'SKRBNIK_NAZIV'
      Size = 50
    end
    object sqlSchedDogodekDATUM_OPCIJE: TDateTimeField
      FieldName = 'DATUM_OPCIJE'
      Origin = 'DATUM_OPCIJE'
    end
    object sqlSchedDogodekSTEVILO: TFloatField
      FieldName = 'STEVILO'
      Origin = 'STEVILO'
    end
    object sqlSchedDogodekENOTA: TStringField
      FieldName = 'ENOTA'
      Origin = 'ENOTA'
      Size = 3
    end
  end
  object sqlKongresiAktivni: TFDQuery
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'MICEGL_AI'
    SQL.Strings = (
      
        'SELECT MGL.MICEGL_AI, MGL.NAZIV, MGL.DATUM_URA_OD, MGL.DATUM_URA' +
        '_DO, MGL.POGODBA_ID, MGL.PARTNER_ID, PAR.NAZIV AS PARTNER_NAZIV,' +
        ' MGL.PLACNIK_ID, PAR1.NAZIV AS PLACNIK_NAZIV, '
      '        CASE STATUS'
      '         WHEN 1 THEN '#39'Ponudba'#39
      '         WHEN 2 THEN '#39'V '#269'akanju'#39
      '         WHEN 3 THEN '#39'Potrjena'#39
      '         WHEN 4 THEN '#39'Stornirano'#39
      '        END AS STATUS_NAZIV'
      'FROM MICE_GL MGL '
      'LEFT JOIN PARTNER PAR ON MGL.PARTNER_ID = PAR.PARTNER_ID'
      'LEFT JOIN PARTNER PAR1 ON MGL.PLACNIK_ID = PAR1.PARTNER_ID')
    Left = 50
    Top = 376
    object sqlKongresiAktivniMICEGL_AI: TFloatField
      FieldName = 'MICEGL_AI'
      Origin = 'MICEGL_AI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlKongresiAktivniNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 80
    end
    object sqlKongresiAktivniDATUM_URA_OD: TDateTimeField
      FieldName = 'DATUM_URA_OD'
      Origin = 'DATUM_URA_OD'
    end
    object sqlKongresiAktivniDATUM_URA_DO: TDateTimeField
      FieldName = 'DATUM_URA_DO'
      Origin = 'DATUM_URA_DO'
    end
    object sqlKongresiAktivniPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object sqlKongresiAktivniSTATUS_NAZIV: TStringField
      FieldName = 'STATUS_NAZIV'
      Origin = 'STATUS_NAZIV'
      Size = 10
    end
    object sqlKongresiAktivniPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
    end
    object sqlKongresiAktivniPARTNER_NAZIV: TStringField
      FieldName = 'PARTNER_NAZIV'
      Origin = 'PARTNER_NAZIV'
      Size = 80
    end
    object sqlKongresiAktivniPLACNIK_ID: TFloatField
      FieldName = 'PLACNIK_ID'
      Origin = 'PLACNIK_ID'
    end
    object sqlKongresiAktivniPLACNIK_NAZIV: TStringField
      FieldName = 'PLACNIK_NAZIV'
      Origin = 'PLACNIK_NAZIV'
      Size = 80
    end
  end
  object dsKongresiAktivni: TDataSource
    DataSet = sqlKongresiAktivni
    Left = 51
    Top = 432
  end
  object sqlStoritveNast: TFDQuery
    BeforePost = sqlStoritveNastBeforePost
    AfterPost = sqlStoritveNastAfterPost
    AfterDelete = sqlStoritveNastAfterDelete
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'MICE_VIR_ID'
    SQL.Strings = (
      'SELECT * FROM MICE_VIR')
    Left = 990
    Top = 36
    object sqlStoritveNastMICE_VIR_ID: TFloatField
      FieldName = 'MICE_VIR_ID'
      Origin = 'MICE_VIR_ID'
      Required = True
    end
    object sqlStoritveNastMICE_TIP_ID: TFloatField
      FieldName = 'MICE_TIP_ID'
      Origin = 'MICE_TIP_ID'
      Required = True
    end
    object sqlStoritveNastNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 80
    end
    object sqlStoritveNastTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
      Origin = 'TARIFA_ID'
    end
    object sqlStoritveNastSTRM_ID: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
    end
    object sqlStoritveNastCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object sqlStoritveNastPONUDBA_DANE: TFloatField
      FieldName = 'PONUDBA_DANE'
      Origin = 'PONUDBA_DANE'
    end
    object sqlStoritveNastFAKTURA_DANE: TFloatField
      FieldName = 'FAKTURA_DANE'
      Origin = 'FAKTURA_DANE'
    end
    object sqlStoritveNastPOPUST_DANE: TFloatField
      FieldName = 'POPUST_DANE'
      Origin = 'POPUST_DANE'
    end
    object sqlStoritveNastKONTO_ID: TStringField
      FieldName = 'KONTO_ID'
      Origin = 'KONTO_ID'
    end
    object sqlStoritveNastDN_DANE: TFloatField
      FieldName = 'DN_DANE'
      Origin = 'DN_DANE'
    end
    object sqlStoritveNastV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
    object sqlStoritveNastDESTINACIJA_ID: TFloatField
      FieldName = 'DESTINACIJA_ID'
      Origin = 'DESTINACIJA_ID'
    end
    object sqlStoritveNastSORT: TFloatField
      FieldName = 'SORT'
      Origin = '"SORT"'
    end
    object sqlStoritveNastST_NA_VOLJO: TFloatField
      FieldName = 'ST_NA_VOLJO'
      Origin = 'ST_NA_VOLJO'
    end
    object sqlStoritveNastOPOMBA: TMemoField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      BlobType = ftOraClob
    end
    object sqlStoritveNastOPOMBA2: TMemoField
      FieldName = 'OPOMBA2'
      Origin = 'OPOMBA2'
      BlobType = ftOraClob
    end
  end
  object dsStoritveNast: TDataSource
    DataSet = sqlStoritveNast
    Left = 991
    Top = 104
  end
  object sqlLokacijaNast: TFDQuery
    BeforePost = sqlLokacijaNastBeforePost
    AfterPost = sqlLokacijaNastAfterPost
    AfterDelete = sqlLokacijaNastAfterDelete
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'MICE_LOKACIJA_ID'
    SQL.Strings = (
      'SELECT * FROM MICE_LOKACIJA')
    Left = 134
    Top = 224
    object sqlLokacijaNastMICE_LOKACIJA_ID: TFloatField
      FieldName = 'MICE_LOKACIJA_ID'
      Origin = 'MICE_LOKACIJA_ID'
      Required = True
    end
    object sqlLokacijaNastNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 80
    end
    object sqlLokacijaNastSTRM_ID: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
    end
    object sqlLokacijaNastV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
    object sqlLokacijaNastDESTINACIJA_ID: TFloatField
      FieldName = 'DESTINACIJA_ID'
      Origin = 'DESTINACIJA_ID'
    end
  end
  object dsLokacijaNast: TDataSource
    DataSet = sqlLokacijaNast
    Left = 135
    Top = 288
  end
  object sqlStrMesto: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'SELECT SM.STR_MESTO_ID AS STRM_ID, SM.NAZIV, SM.TIP_STR_MESTO, T' +
        'P.NAZIV AS TIP_STR_MESTO_NAZIV, DS.DESTINACIJA_ID, SM.FIRMA '
      'FROM STR_MESTO SM'
      'LEFT JOIN TIPPARTNER TP ON SM.TIP_STR_MESTO = TP.TIP_PARTNER'
      'LEFT JOIN DESTINACIJE DS ON SM.FIRMA = DS.FIRMA '
      'WHERE COALESCE(SM.V_UPORABI, 1) <> 2 AND SM.TIP_STR_MESTO <> 99')
    Left = 346
    Top = 228
    object sqlStrMestoSTRM_ID: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
      Required = True
    end
    object sqlStrMestoNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 30
    end
    object sqlStrMestoTIP_STR_MESTO: TFloatField
      FieldName = 'TIP_STR_MESTO'
      Origin = 'TIP_STR_MESTO'
    end
    object sqlStrMestoTIP_STR_MESTO_NAZIV: TStringField
      FieldName = 'TIP_STR_MESTO_NAZIV'
      Origin = 'TIP_STR_MESTO_NAZIV'
      Size = 30
    end
    object sqlStrMestoDESTINACIJA_ID: TFloatField
      FieldName = 'DESTINACIJA_ID'
      Origin = 'DESTINACIJA_ID'
    end
    object sqlStrMestoFIRMA: TStringField
      FieldName = 'FIRMA'
      Origin = 'FIRMA'
      Size = 15
    end
  end
  object dsStrMesto: TDataSource
    DataSet = sqlStrMesto
    Left = 347
    Top = 292
  end
  object GVRepository: TcxGridViewRepository
    Left = 352
    Top = 368
    object StrMesto_tv: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsStrMesto
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'STRM_ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.InfoText = 'Vnesite kriterije iskanja'
      FilterRow.Visible = True
      FilterRow.ApplyChanges = fracImmediately
      OptionsView.GroupByBox = False
      object StrMesto_tvSTRM_ID: TcxGridDBColumn
        Caption = 'Str. mesto ID'
        DataBinding.FieldName = 'STRM_ID'
        Width = 100
      end
      object StrMesto_tvNAZIV: TcxGridDBColumn
        Caption = 'Naziv str. mesta'
        DataBinding.FieldName = 'NAZIV'
        Width = 200
      end
      object StrMesto_tvTIP_STR_MESTO: TcxGridDBColumn
        Caption = 'Tip ID'
        DataBinding.FieldName = 'TIP_STR_MESTO'
        Width = 50
      end
      object StrMesto_tvTIP_STR_MESTO_NAZIV: TcxGridDBColumn
        Caption = 'Tip stro'#353'kovnega mesta'
        DataBinding.FieldName = 'TIP_STR_MESTO_NAZIV'
        Width = 150
      end
      object StrMesto_tvDESTINACIJA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'DESTINACIJA_ID'
      end
      object StrMesto_tvFIRMA: TcxGridDBColumn
        DataBinding.FieldName = 'FIRMA'
      end
    end
    object StrMestoAll_tv: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsStrMesto
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'STRM_ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.InfoText = 'Vnesite kriterije iskanja'
      FilterRow.Visible = True
      FilterRow.ApplyChanges = fracImmediately
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      object StrMestoAll_tvSTRM_ID: TcxGridDBColumn
        Caption = 'Str. mesto ID'
        DataBinding.FieldName = 'STRM_ID'
        Width = 100
      end
      object StrMestoAll_tvNAZIV: TcxGridDBColumn
        Caption = 'Naziv str. mesta'
        DataBinding.FieldName = 'NAZIV'
        Width = 200
      end
      object StrMestoAll_tvTIP_STR_MESTO: TcxGridDBColumn
        Caption = 'Tip ID'
        DataBinding.FieldName = 'TIP_STR_MESTO'
        Width = 50
      end
      object StrMestoAll_tvTIP_STR_MESTO_NAZIV: TcxGridDBColumn
        Caption = 'Tip stro'#353'kovnega mesta'
        DataBinding.FieldName = 'TIP_STR_MESTO_NAZIV'
        Width = 150
      end
      object StrMestoAll_tvDESTINACIJA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'DESTINACIJA_ID'
      end
      object StrMestoAll_tvFIRMA: TcxGridDBColumn
        DataBinding.FieldName = 'FIRMA'
      end
    end
    object DestinacijeAll_tv: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsDestinacijeAll
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      object DestinacijeAll_tvDESTINACIJA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'DESTINACIJA_ID'
      end
      object DestinacijeAll_tvNAZIV: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV'
      end
      object DestinacijeAll_tvFIRMA: TcxGridDBColumn
        DataBinding.FieldName = 'FIRMA'
      end
      object DestinacijeAll_tvSTRM_ID_OD: TcxGridDBColumn
        DataBinding.FieldName = 'STRM_ID_OD'
      end
      object DestinacijeAll_tvSTRM_ID_DO: TcxGridDBColumn
        DataBinding.FieldName = 'STRM_ID_DO'
      end
    end
    object StrMestoDest_tv: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsStrMestoDest
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'STRM_ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.InfoText = 'Vnesite kriterije iskanja'
      FilterRow.Visible = True
      FilterRow.ApplyChanges = fracImmediately
      OptionsView.GroupByBox = False
      object StrMestoDest_tvSTRM_ID: TcxGridDBColumn
        Caption = 'Str. mesto ID'
        DataBinding.FieldName = 'STRM_ID'
      end
      object StrMestoDest_tvNAZIV: TcxGridDBColumn
        Caption = 'Naziv str. mesta'
        DataBinding.FieldName = 'NAZIV'
      end
      object StrMestoDest_tvTIP_STR_MESTO: TcxGridDBColumn
        Caption = 'Tip ID'
        DataBinding.FieldName = 'TIP_STR_MESTO'
      end
      object StrMestoDest_tvTIP_STR_MESTO_NAZIV: TcxGridDBColumn
        Caption = 'Tip stro'#353'kovnega mesta'
        DataBinding.FieldName = 'TIP_STR_MESTO_NAZIV'
      end
      object StrMestoDest_tvDESTINACIJA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'DESTINACIJA_ID'
      end
      object StrMestoDest_tvFIRMA: TcxGridDBColumn
        DataBinding.FieldName = 'FIRMA'
      end
    end
  end
  object sqlMICE_gl_edit: TFDQuery
    AfterPost = sqlMICE_gl_editAfterPost
    AfterDelete = sqlMICE_gl_editAfterDelete
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'MICEGL_AI'
    SQL.Strings = (
      
        'SELECT MGL.* , PAR.NAZIV AS PARTNER_NAZIV, PLA.NAZIV AS PLACNIK_' +
        'NAZIV, OSB.NAZIV AS OSEBA_NAZIV, JSK.NAZIV AS JEZIKOVNA_SKUPINA_' +
        'NAZIV,'
      '        CASE STATUS'
      '         WHEN 1 THEN '#39'Ponudba'#39
      '         WHEN 2 THEN '#39'V teku'#39
      '         WHEN 3 THEN '#39'Potrjena'#39
      '         WHEN 4 THEN '#39'Stornirano'#39
      '        END AS STATUS_NAZIV'
      'FROM MICE_GL MGL '
      'LEFT JOIN PARTNER PAR ON MGL.PARTNER_ID = PAR.PARTNER_ID'
      'LEFT JOIN PARTNER PLA ON MGL.PLACNIK_ID = PLA.PARTNER_ID'
      'LEFT JOIN OSEBJE OSB ON MGL.OSEBA_ID = OSB.OSEBA_ID'
      
        'LEFT JOIN JEZIKOVNA_SKUPINA JSK ON MGL.JEZIKOVNA_SKUPINA = JSK.J' +
        'EZIKOVNA_SKUPINA'
      'WHERE MGL.MICEGL_AI = :MICEGL_AI')
    Left = 98
    Top = 4
    ParamData = <
      item
        Name = 'MICEGL_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlMICE_gl_editMICEGL_AI: TFloatField
      FieldName = 'MICEGL_AI'
      Origin = 'MICEGL_AI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlMICE_gl_editNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 80
    end
    object sqlMICE_gl_editJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
      Origin = 'JEZIKOVNA_SKUPINA'
    end
    object sqlMICE_gl_editDATUM_URA_OD: TDateTimeField
      FieldName = 'DATUM_URA_OD'
      Origin = 'DATUM_URA_OD'
    end
    object sqlMICE_gl_editDATUM_URA_DO: TDateTimeField
      FieldName = 'DATUM_URA_DO'
      Origin = 'DATUM_URA_DO'
    end
    object sqlMICE_gl_editPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object sqlMICE_gl_editOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
    end
    object sqlMICE_gl_editPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
    end
    object sqlMICE_gl_editPLACNIK_ID: TFloatField
      FieldName = 'PLACNIK_ID'
      Origin = 'PLACNIK_ID'
    end
    object sqlMICE_gl_editDN_ID: TFloatField
      FieldName = 'DN_ID'
      Origin = 'DN_ID'
    end
    object sqlMICE_gl_editSTATUS: TFloatField
      FieldName = 'STATUS'
      Origin = 'STATUS'
    end
    object sqlMICE_gl_editBARVA: TFloatField
      FieldName = 'BARVA'
      Origin = 'BARVA'
    end
    object sqlMICE_gl_editKON_OSEBA: TStringField
      FieldName = 'KON_OSEBA'
      Origin = 'KON_OSEBA'
      Size = 50
    end
    object sqlMICE_gl_editKON_EMAIL: TStringField
      FieldName = 'KON_EMAIL'
      Origin = 'KON_EMAIL'
      Size = 200
    end
    object sqlMICE_gl_editKON_TEL: TStringField
      FieldName = 'KON_TEL'
      Origin = 'KON_TEL'
      Size = 50
    end
    object sqlMICE_gl_editPRIKAZ_NA_PLAHTI_DANE: TFloatField
      FieldName = 'PRIKAZ_NA_PLAHTI_DANE'
      Origin = 'PRIKAZ_NA_PLAHTI_DANE'
    end
    object sqlMICE_gl_editDATUM_OPCIJE: TDateTimeField
      FieldName = 'DATUM_OPCIJE'
      Origin = 'DATUM_OPCIJE'
    end
    object sqlMICE_gl_editPARTNER_NAZIV: TStringField
      FieldName = 'PARTNER_NAZIV'
      Origin = 'PARTNER_NAZIV'
      ProviderFlags = []
      Size = 80
    end
    object sqlMICE_gl_editPLACNIK_NAZIV: TStringField
      FieldName = 'PLACNIK_NAZIV'
      Origin = 'PLACNIK_NAZIV'
      ProviderFlags = []
      Size = 80
    end
    object sqlMICE_gl_editOSEBA_NAZIV: TStringField
      FieldName = 'OSEBA_NAZIV'
      Origin = 'OSEBA_NAZIV'
      ProviderFlags = []
      Size = 50
    end
    object sqlMICE_gl_editJEZIKOVNA_SKUPINA_NAZIV: TStringField
      FieldName = 'JEZIKOVNA_SKUPINA_NAZIV'
      Origin = 'JEZIKOVNA_SKUPINA_NAZIV'
      ProviderFlags = []
      Size = 30
    end
    object sqlMICE_gl_editSTATUS_NAZIV: TStringField
      FieldName = 'STATUS_NAZIV'
      Origin = 'STATUS_NAZIV'
      ProviderFlags = []
      Size = 10
    end
    object sqlMICE_gl_editST_OSEB: TFloatField
      FieldName = 'ST_OSEB'
      Origin = 'ST_OSEB'
    end
    object sqlMICE_gl_editOPOMBA: TMemoField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      BlobType = ftOraClob
    end
    object sqlMICE_gl_editSTRM_ID: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
    end
    object sqlMICE_gl_editOPOMBA2: TMemoField
      FieldName = 'OPOMBA2'
      Origin = 'OPOMBA2'
      BlobType = ftOraClob
    end
  end
  object sqlSchedStoritveDogodka: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'SELECT MICE_VR.*,  MICE_GL.BARVA, PARTNER.NAZIV AS PARTNER_NAZIV' +
        ', MICE_GL.NAZIV AS KONGRES_NAZIV, MICE_GL.STATUS AS STATUS_ID, P' +
        'OGODBA.KON_OSEBA AS POGODBA_NAZIV, OSEBJE.NAZIV AS SKRBNIK_NAZIV' +
        ', MICE_GL.DATUM_OPCIJE,'
      '        CASE MICE_GL.STATUS'
      '         WHEN 1 THEN '#39'Ponudba'#39
      '         WHEN 2 THEN '#39'V teku'#39
      '         WHEN 3 THEN '#39'Potrjena'#39
      '         WHEN 4 THEN '#39'Stornirano'#39
      '        END AS STATUS_NAZIV'
      'FROM MICE_VR '
      'LEFT JOIN MICE_GL ON MICE_GL.MICEGL_AI = MICE_VR.MICEGL_AI'
      'LEFT JOIN PARTNER ON PARTNER.PARTNER_ID = MICE_GL.PARTNER_ID'
      'LEFT JOIN POGODBA ON POGODBA.POGODBA_ID = MICE_GL.POGODBA_ID'
      'LEFT JOIN OSEBJE ON OSEBJE.OSEBA_ID = POGODBA.OSEBA_ID'
      'WHERE MICE_VR.MICEGL_AI = :MICEGL_AI')
    Left = 650
    Top = 376
    ParamData = <
      item
        Name = 'MICEGL_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlSchedStoritveDogodkaMICEGL_AI: TFloatField
      FieldName = 'MICEGL_AI'
      Origin = 'MICEGL_AI'
    end
    object sqlSchedStoritveDogodkaMICEVR_AI: TFloatField
      FieldName = 'MICEVR_AI'
      Origin = 'MICEVR_AI'
    end
    object sqlSchedStoritveDogodkaMICE_VIR_ID: TFloatField
      FieldName = 'MICE_VIR_ID'
      Origin = 'MICE_VIR_ID'
    end
    object sqlSchedStoritveDogodkaMICE_TIP_ID: TFloatField
      FieldName = 'MICE_TIP_ID'
      Origin = 'MICE_TIP_ID'
    end
    object sqlSchedStoritveDogodkaNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 240
    end
    object sqlSchedStoritveDogodkaDATUM_URA_OD: TDateTimeField
      FieldName = 'DATUM_URA_OD'
      Origin = 'DATUM_URA_OD'
    end
    object sqlSchedStoritveDogodkaDATUM_URA_DO: TDateTimeField
      FieldName = 'DATUM_URA_DO'
      Origin = 'DATUM_URA_DO'
    end
    object sqlSchedStoritveDogodkaSTRM_ID: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
    end
    object sqlSchedStoritveDogodkaMICE_LOKACIJA_ID: TFloatField
      FieldName = 'MICE_LOKACIJA_ID'
      Origin = 'MICE_LOKACIJA_ID'
    end
    object sqlSchedStoritveDogodkaKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
    end
    object sqlSchedStoritveDogodkaCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object sqlSchedStoritveDogodkaPOPUST_PROCENT: TFloatField
      FieldName = 'POPUST_PROCENT'
      Origin = 'POPUST_PROCENT'
    end
    object sqlSchedStoritveDogodkaPOPUST_ZNESEK: TFloatField
      FieldName = 'POPUST_ZNESEK'
      Origin = 'POPUST_ZNESEK'
    end
    object sqlSchedStoritveDogodkaZNESEK: TFloatField
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
    end
    object sqlSchedStoritveDogodkaTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
      Origin = 'TARIFA_ID'
    end
    object sqlSchedStoritveDogodkaPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object sqlSchedStoritveDogodkaPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
    end
    object sqlSchedStoritveDogodkaPLACNIK_ID: TFloatField
      FieldName = 'PLACNIK_ID'
      Origin = 'PLACNIK_ID'
    end
    object sqlSchedStoritveDogodkaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
    end
    object sqlSchedStoritveDogodkaDATUM_KREIRANJA: TDateTimeField
      FieldName = 'DATUM_KREIRANJA'
      Origin = 'DATUM_KREIRANJA'
    end
    object sqlSchedStoritveDogodkaSPREMENIL_ID: TFloatField
      FieldName = 'SPREMENIL_ID'
      Origin = 'SPREMENIL_ID'
    end
    object sqlSchedStoritveDogodkaDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
      Origin = 'DATUM_SPREMEMBE'
    end
    object sqlSchedStoritveDogodkaOPOMBA: TMemoField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      BlobType = ftOraClob
    end
    object sqlSchedStoritveDogodkaPONUDBA_DANE: TFloatField
      FieldName = 'PONUDBA_DANE'
      Origin = 'PONUDBA_DANE'
    end
    object sqlSchedStoritveDogodkaFAKTURA_DANE: TFloatField
      FieldName = 'FAKTURA_DANE'
      Origin = 'FAKTURA_DANE'
    end
    object sqlSchedStoritveDogodkaFAKTURA_ID: TFloatField
      FieldName = 'FAKTURA_ID'
      Origin = 'FAKTURA_ID'
    end
    object sqlSchedStoritveDogodkaTIP_POSTAVITVE: TStringField
      FieldName = 'TIP_POSTAVITVE'
      Origin = 'TIP_POSTAVITVE'
      Size = 100
    end
    object sqlSchedStoritveDogodkaPREJEMNIKI: TStringField
      FieldName = 'PREJEMNIKI'
      Origin = 'PREJEMNIKI'
      Size = 200
    end
    object sqlSchedStoritveDogodkaDN_DANE: TFloatField
      FieldName = 'DN_DANE'
      Origin = 'DN_DANE'
    end
    object sqlSchedStoritveDogodkaV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
    object sqlSchedStoritveDogodkaBARVA: TFloatField
      FieldName = 'BARVA'
      Origin = 'BARVA'
    end
    object sqlSchedStoritveDogodkaPARTNER_NAZIV: TStringField
      FieldName = 'PARTNER_NAZIV'
      Origin = 'PARTNER_NAZIV'
      Size = 80
    end
    object sqlSchedStoritveDogodkaKONGRES_NAZIV: TStringField
      FieldName = 'KONGRES_NAZIV'
      Origin = 'KONGRES_NAZIV'
      Size = 80
    end
    object sqlSchedStoritveDogodkaSTATUS_ID: TFloatField
      FieldName = 'STATUS_ID'
      Origin = 'STATUS_ID'
    end
    object sqlSchedStoritveDogodkaPOGODBA_NAZIV: TStringField
      FieldName = 'POGODBA_NAZIV'
      Origin = 'POGODBA_NAZIV'
      Size = 200
    end
    object sqlSchedStoritveDogodkaSKRBNIK_NAZIV: TStringField
      FieldName = 'SKRBNIK_NAZIV'
      Origin = 'SKRBNIK_NAZIV'
      Size = 50
    end
    object sqlSchedStoritveDogodkaDATUM_OPCIJE: TDateTimeField
      FieldName = 'DATUM_OPCIJE'
      Origin = 'DATUM_OPCIJE'
    end
    object sqlSchedStoritveDogodkaSTATUS_NAZIV: TStringField
      FieldName = 'STATUS_NAZIV'
      Origin = 'STATUS_NAZIV'
      Size = 10
    end
    object sqlSchedStoritveDogodkaSTEVILO: TFloatField
      FieldName = 'STEVILO'
      Origin = 'STEVILO'
    end
  end
  object sqlDestinacijeAll: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'SELECT 0 AS DESTINACIJA_ID, '#39'Vse destinacije'#39' AS NAZIV, '#39'0'#39' AS F' +
        'IRMA, (SELECT MIN(COALESCE(STRM_ID_OD,0)) FROM DESTINACIJE) AS S' +
        'TRM_ID_OD, (SELECT MAX(COALESCE(STRM_ID_DO,999999)) FROM DESTINA' +
        'CIJE) AS STRM_ID_DO FROM DUAL'
      'UNION ALL'
      
        'SELECT DESTINACIJA_ID, NAZIV, FIRMA, STRM_ID_OD, STRM_ID_DO FROM' +
        ' DESTINACIJE')
    Left = 770
    Top = 240
    object sqlDestinacijeAllDESTINACIJA_ID: TFloatField
      FieldName = 'DESTINACIJA_ID'
      Origin = 'DESTINACIJA_ID'
    end
    object sqlDestinacijeAllNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 50
    end
    object sqlDestinacijeAllFIRMA: TStringField
      FieldName = 'FIRMA'
      Origin = 'FIRMA'
      Size = 15
    end
    object sqlDestinacijeAllSTRM_ID_OD: TFloatField
      FieldName = 'STRM_ID_OD'
      Origin = 'STRM_ID_OD'
    end
    object sqlDestinacijeAllSTRM_ID_DO: TFloatField
      FieldName = 'STRM_ID_DO'
      Origin = 'STRM_ID_DO'
    end
  end
  object dsDestinacijeAll: TDataSource
    DataSet = sqlDestinacijeAll
    Left = 767
    Top = 308
  end
  object sqlStrMestoAll: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'SELECT 0 AS STRM_ID, '#39'VSA STRO'#352'KOVNA MESTA'#39' AS NAZIV, 0 AS TIP_S' +
        'TR_MESTO, '#39' '#39' AS TIP_STR_MESTO_NAZIV, 0 AS DESTINACIJA_ID, '#39' '#39' A' +
        'S FIRMA FROM DUAL'
      'UNION ALL'
      
        'SELECT SM.STR_MESTO_ID AS STRM_ID, SM.NAZIV, SM.TIP_STR_MESTO, T' +
        'P.NAZIV AS TIP_STR_MESTO_NAZIV, DS.DESTINACIJA_ID, SM.FIRMA '
      'FROM STR_MESTO SM'
      'LEFT JOIN TIPPARTNER TP ON SM.TIP_STR_MESTO = TP.TIP_PARTNER'
      'LEFT JOIN DESTINACIJE DS ON SM.FIRMA = DS.FIRMA '
      'WHERE COALESCE(SM.V_UPORABI, 1) <> 2 AND SM.TIP_STR_MESTO <> 99')
    Left = 434
    Top = 232
    object FloatField22: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
      Required = True
    end
    object StringField2: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 30
    end
    object FloatField23: TFloatField
      FieldName = 'TIP_STR_MESTO'
      Origin = 'TIP_STR_MESTO'
    end
    object StringField3: TStringField
      FieldName = 'TIP_STR_MESTO_NAZIV'
      Origin = 'TIP_STR_MESTO_NAZIV'
      Size = 30
    end
    object FloatField24: TFloatField
      FieldName = 'DESTINACIJA_ID'
      Origin = 'DESTINACIJA_ID'
    end
    object StringField4: TStringField
      FieldName = 'FIRMA'
      Origin = 'FIRMA'
      Size = 15
    end
  end
  object dsStrMestoAll: TDataSource
    DataSet = sqlStrMestoAll
    Left = 439
    Top = 296
  end
  object sqlStrMestoDest: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'SELECT SM.STR_MESTO_ID AS STRM_ID, SM.NAZIV, SM.TIP_STR_MESTO, T' +
        'P.NAZIV AS TIP_STR_MESTO_NAZIV, DS.DESTINACIJA_ID, SM.FIRMA, SM.' +
        'V_UPORABI '
      'FROM STR_MESTO SM'
      'LEFT JOIN TIPPARTNER TP ON SM.TIP_STR_MESTO = TP.TIP_PARTNER'
      'LEFT JOIN DESTINACIJE DS ON SM.FIRMA = DS.FIRMA '
      
        'WHERE COALESCE(SM.V_UPORABI, 1) <> 2 AND (0 = :DESTINACIJA_ID OR' +
        ' DS.DESTINACIJA_ID = :DESTINACIJA_ID) AND SM.TIP_STR_MESTO <> 99')
    Left = 238
    Top = 228
    ParamData = <
      item
        Name = 'DESTINACIJA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlStrMestoDestSTRM_ID: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
      Required = True
    end
    object sqlStrMestoDestNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 30
    end
    object sqlStrMestoDestTIP_STR_MESTO: TFloatField
      FieldName = 'TIP_STR_MESTO'
      Origin = 'TIP_STR_MESTO'
    end
    object sqlStrMestoDestTIP_STR_MESTO_NAZIV: TStringField
      FieldName = 'TIP_STR_MESTO_NAZIV'
      Origin = 'TIP_STR_MESTO_NAZIV'
      Size = 30
    end
    object sqlStrMestoDestDESTINACIJA_ID: TFloatField
      FieldName = 'DESTINACIJA_ID'
      Origin = 'DESTINACIJA_ID'
    end
    object sqlStrMestoDestFIRMA: TStringField
      FieldName = 'FIRMA'
      Origin = 'FIRMA'
      Size = 15
    end
  end
  object dsStrMestoDest: TDataSource
    DataSet = sqlStrMestoDest
    Left = 239
    Top = 292
  end
  object sqlDestinacijeFilteredAll: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode, uvCheckRequired]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT 0 AS DESTINACIJA_ID, '#39'Vse destinacije'#39' AS NAZIV, '#39'0'#39' AS F' +
        'IRMA, (SELECT MIN(COALESCE(STRM_ID_OD,0)) FROM DESTINACIJE) AS S' +
        'TRM_ID_OD, (SELECT MAX(COALESCE(STRM_ID_DO,999999)) FROM DESTINA' +
        'CIJE) AS STRM_ID_DO FROM DUAL'
      'UNION ALL'
      
        'SELECT DESTINACIJA_ID, NAZIV, FIRMA, STRM_ID_OD, STRM_ID_DO FROM' +
        ' DESTINACIJE')
    Left = 904
    Top = 240
    object sqlDestinacijeFilteredAllDESTINACIJA_ID: TFloatField
      FieldName = 'DESTINACIJA_ID'
      Origin = 'DESTINACIJA_ID'
    end
    object sqlDestinacijeFilteredAllNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 50
    end
    object sqlDestinacijeFilteredAllFIRMA: TStringField
      FieldName = 'FIRMA'
      Origin = 'FIRMA'
      Size = 15
    end
    object sqlDestinacijeFilteredAllSTRM_ID_OD: TFloatField
      FieldName = 'STRM_ID_OD'
      Origin = 'STRM_ID_OD'
    end
    object sqlDestinacijeFilteredAllSTRM_ID_DO: TFloatField
      FieldName = 'STRM_ID_DO'
      Origin = 'STRM_ID_DO'
    end
  end
  object dsDestinacijeFilteredAll: TDataSource
    DataSet = sqlDestinacijeFilteredAll
    Left = 904
    Top = 302
  end
  object dsVirPlahta: TDataSource
    DataSet = sqlVirPlahta
    Left = 887
    Top = 104
  end
  object sqlVirPlahta: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT MICE_VIR.* FROM MICE_VIR '
      
        'LEFT JOIN MICE_TIP ON MICE_TIP.MICE_TIP_ID = MICE_VIR.MICE_TIP_I' +
        'D'
      'WHERE MICE_VIR.MICE_TIP_ID = :MICE_TIP_ID AND MICE_TIP.TIP > 0'
      'AND MICE_VIR.V_UPORABI = 1'
      
        'AND (MICE_VIR.DESTINACIJA_ID = :DESTINACIJA_ID OR MICE_VIR.DESTI' +
        'NACIJA_ID = 0 OR 0 = :DESTINACIJA_ID)')
    Left = 890
    Top = 32
    ParamData = <
      item
        Name = 'MICE_TIP_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DESTINACIJA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlVirPlahtaMICE_VIR_ID: TFloatField
      FieldName = 'MICE_VIR_ID'
      Origin = 'MICE_VIR_ID'
      Required = True
    end
    object sqlVirPlahtaMICE_TIP_ID: TFloatField
      FieldName = 'MICE_TIP_ID'
      Origin = 'MICE_TIP_ID'
      Required = True
    end
    object sqlVirPlahtaNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 80
    end
    object sqlVirPlahtaTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
      Origin = 'TARIFA_ID'
    end
    object sqlVirPlahtaSTRM_ID: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
    end
    object sqlVirPlahtaCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object sqlVirPlahtaPONUDBA_DANE: TFloatField
      FieldName = 'PONUDBA_DANE'
      Origin = 'PONUDBA_DANE'
    end
    object sqlVirPlahtaFAKTURA_DANE: TFloatField
      FieldName = 'FAKTURA_DANE'
      Origin = 'FAKTURA_DANE'
    end
    object sqlVirPlahtaPOPUST_DANE: TFloatField
      FieldName = 'POPUST_DANE'
      Origin = 'POPUST_DANE'
    end
    object sqlVirPlahtaKONTO_ID: TStringField
      FieldName = 'KONTO_ID'
      Origin = 'KONTO_ID'
    end
    object sqlVirPlahtaDN_DANE: TFloatField
      FieldName = 'DN_DANE'
      Origin = 'DN_DANE'
    end
    object sqlVirPlahtaV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
    object sqlVirPlahtaDESTINACIJA_ID: TFloatField
      FieldName = 'DESTINACIJA_ID'
      Origin = 'DESTINACIJA_ID'
    end
  end
  object sqlTipPlahta: TFDQuery
    BeforePost = sqlTipBeforePost
    AfterPost = sqlTipAfterPost
    AfterDelete = sqlTipAfterDelete
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'MICE_TIP_ID'
    SQL.Strings = (
      'SELECT * FROM MICE_TIP '
      'WHERE COALESCE(PRIKAZ_NA_PLAHTI_DANE,0) = 1'
      'ORDER BY MICE_TIP_ID')
    Left = 750
    Top = 28
    object sqlTipPlahtaMICE_TIP_ID: TFloatField
      FieldName = 'MICE_TIP_ID'
      Origin = 'MICE_TIP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlTipPlahtaNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 80
    end
    object sqlTipPlahtaTIP: TFloatField
      FieldName = 'TIP'
      Origin = 'TIP'
    end
    object sqlTipPlahtaPRIKAZ_NA_PLAHTI_DANE: TFloatField
      FieldName = 'PRIKAZ_NA_PLAHTI_DANE'
      Origin = 'PRIKAZ_NA_PLAHTI_DANE'
    end
  end
  object dsTipPlahta: TDataSource
    DataSet = sqlTipPlahta
    Left = 755
    Top = 84
  end
  object sqlMicePlacila: TFDQuery
    BeforePost = sqlMicePlacilaBeforePost
    AfterPost = sqlMicePlacilaAfterPost
    AfterDelete = sqlMicePlacilaAfterDelete
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode, uvCheckRequired]
    UpdateOptions.KeyFields = 'MICEPLACILO_AI'
    SQL.Strings = (
      'SELECT MICE_PLACILA.*, PARTNER.NAZIV AS PARTNER_NAZIV,'
      'CASE TIP_VNOSA'
      '  WHEN 0 THEN '#39'Zahteva'#39
      '  WHEN 1 THEN '#39'Pla'#269'ilo'#39
      '  ELSE '#39#39
      'END AS TIP_VNOSA_NAZIV  '
      'FROM MICE_PLACILA '
      
        'LEFT JOIN PARTNER ON MICE_PLACILA.PARTNER_ID = PARTNER.PARTNER_I' +
        'D'
      'WHERE MICEGL_AI = :MICEGL_AI')
    Left = 344
    Top = 36
    ParamData = <
      item
        Name = 'MICEGL_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlMicePlacilaMICEPLACILO_AI: TFloatField
      FieldName = 'MICEPLACILO_AI'
      Origin = 'MICEPLACILO_AI'
      Required = True
    end
    object sqlMicePlacilaMICEGL_AI: TFloatField
      FieldName = 'MICEGL_AI'
      Origin = 'MICEGL_AI'
      Required = True
    end
    object sqlMicePlacilaPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
    end
    object sqlMicePlacilaPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object sqlMicePlacilaZNESEK: TFloatField
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
    end
    object sqlMicePlacilaKORISCENO: TFloatField
      FieldName = 'KORISCENO'
      Origin = 'KORISCENO'
    end
    object sqlMicePlacilaDATUM_PLAC: TDateTimeField
      FieldName = 'DATUM_PLAC'
      Origin = 'DATUM_PLAC'
    end
    object sqlMicePlacilaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Origin = 'VALUTA_ID'
    end
    object sqlMicePlacilaSKLIC: TStringField
      FieldName = 'SKLIC'
      Origin = 'SKLIC'
      Size = 35
    end
    object sqlMicePlacilaFAKTURA_ID: TFloatField
      FieldName = 'FAKTURA_ID'
      Origin = 'FAKTURA_ID'
    end
    object sqlMicePlacilaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
    end
    object sqlMicePlacilaDATUM_KREIRANJA: TDateTimeField
      FieldName = 'DATUM_KREIRANJA'
      Origin = 'DATUM_KREIRANJA'
    end
    object sqlMicePlacilaSPREMENIL_ID: TFloatField
      FieldName = 'SPREMENIL_ID'
      Origin = 'SPREMENIL_ID'
    end
    object sqlMicePlacilaDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
      Origin = 'DATUM_SPREMEMBE'
    end
    object sqlMicePlacilaPARTNER_NAZIV: TStringField
      FieldName = 'PARTNER_NAZIV'
      Origin = 'PARTNER_NAZIV'
      ProviderFlags = []
      Size = 80
    end
    object sqlMicePlacilaTIP_VNOSA: TFloatField
      FieldName = 'TIP_VNOSA'
      Origin = 'TIP_VNOSA'
    end
    object sqlMicePlacilaPROCENT: TFloatField
      FieldName = 'PROCENT'
      Origin = 'PROCENT'
    end
    object sqlMicePlacilaTEKST: TStringField
      FieldName = 'TEKST'
      Origin = 'TEKST'
      Size = 100
    end
    object sqlMicePlacilaMGUID: TStringField
      FieldName = 'MGUID'
      Origin = 'MGUID'
      Size = 50
    end
    object sqlMicePlacilaTIP_VNOSA_NAZIV: TStringField
      FieldName = 'TIP_VNOSA_NAZIV'
      Origin = 'TIP_VNOSA_NAZIV'
      ProviderFlags = []
      Size = 7
    end
    object sqlMicePlacilaZAHTEVANO: TFloatField
      FieldName = 'ZAHTEVANO'
      Origin = 'ZAHTEVANO'
    end
    object sqlMicePlacilaSTEVILKA: TStringField
      FieldName = 'STEVILKA'
      Origin = 'STEVILKA'
      Size = 36
    end
    object sqlMicePlacilaLIKVIDATOR: TFloatField
      FieldName = 'LIKVIDATOR'
      Origin = 'LIKVIDATOR'
    end
  end
  object dsMicePlacila: TDataSource
    DataSet = sqlMicePlacila
    Left = 408
    Top = 70
  end
  object sqlPlacniki: TFDQuery
    BeforePost = sqlMicePlacilaBeforePost
    AfterPost = sqlMicePlacilaAfterPost
    AfterDelete = sqlMicePlacilaAfterDelete
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode, uvCheckRequired]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PLACNIK_ID, PLACNIK_NAZIV FROM ('
      '    SELECT PLACNIK_ID, PARTNER.NAZIV AS PLACNIK_NAZIV '
      '    FROM MICE_GL '
      
        '    LEFT JOIN PARTNER ON MICE_GL.PLACNIK_ID = PARTNER.PARTNER_ID' +
        ' '
      '    WHERE MICE_GL.MICEGL_AI = :MICEGL_AI'
      '    UNION ALL'
      '    SELECT PLACNIK_ID, PARTNER.NAZIV AS PLACNIK_NAZIV '
      '    FROM MICE_VR '
      
        '    LEFT JOIN PARTNER ON MICE_VR.PLACNIK_ID = PARTNER.PARTNER_ID' +
        ' '
      '    WHERE MICE_VR.MICEGL_AI = :MICEGL_AI'
      ')'
      'GROUP BY PLACNIK_ID, PLACNIK_NAZIV')
    Left = 1020
    Top = 164
    ParamData = <
      item
        Name = 'MICEGL_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlPlacnikiPLACNIK_ID: TFloatField
      FieldName = 'PLACNIK_ID'
      Origin = 'PLACNIK_ID'
    end
    object sqlPlacnikiPLACNIK_NAZIV: TStringField
      FieldName = 'PLACNIK_NAZIV'
      Origin = 'PLACNIK_NAZIV'
      Size = 80
    end
  end
  object dsPlacniki: TDataSource
    DataSet = sqlPlacniki
    Left = 1020
    Top = 226
  end
  object sqlMiceGlPlacniki: TFDQuery
    AfterPost = sqlMiceGlPlacnikiAfterPost
    CachedUpdates = True
    IndexFieldNames = 'PLACNIK_ID'
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode, uvCheckRequired]
    UpdateOptions.KeyFields = 'MICEGL_AI;PLACNIK_ID'
    SQL.Strings = (
      'SELECT MICE_GL_PLACNIKI.*, PARTNER.NAZIV FROM MICE_GL_PLACNIKI '
      
        'LEFT JOIN PARTNER ON MICE_GL_PLACNIKI.PLACNIK_ID = PARTNER.PARTN' +
        'ER_ID'
      'WHERE MICEGL_AI = :MICEGL_AI AND MICE_GL_PLACNIKI.V_UPORABI = 1 ')
    Left = 1008
    Top = 364
    ParamData = <
      item
        Name = 'MICEGL_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlMiceGlPlacnikiMICEGL_AI: TFloatField
      FieldName = 'MICEGL_AI'
      Origin = 'MICEGL_AI'
      Required = True
    end
    object sqlMiceGlPlacnikiPLACNIK_ID: TFloatField
      FieldName = 'PLACNIK_ID'
      Origin = 'PLACNIK_ID'
    end
    object sqlMiceGlPlacnikiKON_OSEBA: TStringField
      FieldName = 'KON_OSEBA'
      Origin = 'KON_OSEBA'
      Size = 50
    end
    object sqlMiceGlPlacnikiKON_EMAIL: TStringField
      FieldName = 'KON_EMAIL'
      Origin = 'KON_EMAIL'
      Size = 200
    end
    object sqlMiceGlPlacnikiKON_TEL: TStringField
      FieldName = 'KON_TEL'
      Origin = 'KON_TEL'
      Size = 50
    end
    object sqlMiceGlPlacnikiV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
      ProviderFlags = []
    end
    object sqlMiceGlPlacnikiNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      ProviderFlags = []
      Size = 80
    end
  end
  object dsMiceGlPlacniki: TDataSource
    DataSet = sqlMiceGlPlacniki
    Left = 1008
    Top = 422
  end
  object sqlMicePlacila_edit: TFDQuery
    BeforePost = sqlMicePlacila_editBeforePost
    AfterPost = sqlMicePlacila_editAfterPost
    AfterDelete = sqlMicePlacila_editAfterDelete
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode, uvCheckRequired]
    UpdateOptions.KeyFields = 'MICEPLACILO_AI'
    SQL.Strings = (
      'SELECT MICE_PLACILA.*, PARTNER.NAZIV AS PARTNER_NAZIV,'
      'CASE TIP_VNOSA'
      '  WHEN 0 THEN '#39'Zahteva'#39
      '  WHEN 1 THEN '#39'Pla'#269'ilo'#39
      '  ELSE '#39#39
      'END AS TIP_VNOSA_NAZIV  '
      'FROM MICE_PLACILA '
      
        'LEFT JOIN PARTNER ON MICE_PLACILA.PARTNER_ID = PARTNER.PARTNER_I' +
        'D'
      'WHERE MICEGL_AI = :MICEGL_AI')
    Left = 412
    Top = 12
    ParamData = <
      item
        Name = 'MICEGL_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlMicePlacila_editMICEPLACILO_AI: TFloatField
      FieldName = 'MICEPLACILO_AI'
      Origin = 'MICEPLACILO_AI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlMicePlacila_editMICEGL_AI: TFloatField
      FieldName = 'MICEGL_AI'
      Origin = 'MICEGL_AI'
      Required = True
    end
    object sqlMicePlacila_editPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
    end
    object sqlMicePlacila_editPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object sqlMicePlacila_editZNESEK: TFloatField
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
    end
    object sqlMicePlacila_editKORISCENO: TFloatField
      FieldName = 'KORISCENO'
      Origin = 'KORISCENO'
    end
    object sqlMicePlacila_editDATUM_PLAC: TDateTimeField
      FieldName = 'DATUM_PLAC'
      Origin = 'DATUM_PLAC'
    end
    object sqlMicePlacila_editVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Origin = 'VALUTA_ID'
    end
    object sqlMicePlacila_editSKLIC: TStringField
      FieldName = 'SKLIC'
      Origin = 'SKLIC'
      Size = 35
    end
    object sqlMicePlacila_editFAKTURA_ID: TFloatField
      FieldName = 'FAKTURA_ID'
      Origin = 'FAKTURA_ID'
    end
    object sqlMicePlacila_editOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
    end
    object sqlMicePlacila_editDATUM_KREIRANJA: TDateTimeField
      FieldName = 'DATUM_KREIRANJA'
      Origin = 'DATUM_KREIRANJA'
    end
    object sqlMicePlacila_editSPREMENIL_ID: TFloatField
      FieldName = 'SPREMENIL_ID'
      Origin = 'SPREMENIL_ID'
    end
    object sqlMicePlacila_editDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
      Origin = 'DATUM_SPREMEMBE'
    end
    object sqlMicePlacila_editPARTNER_NAZIV: TStringField
      FieldName = 'PARTNER_NAZIV'
      Origin = 'PARTNER_NAZIV'
      ProviderFlags = []
      Size = 80
    end
    object sqlMicePlacila_editTIP_VNOSA: TFloatField
      FieldName = 'TIP_VNOSA'
      Origin = 'TIP_VNOSA'
    end
    object sqlMicePlacila_editPROCENT: TFloatField
      FieldName = 'PROCENT'
      Origin = 'PROCENT'
    end
    object sqlMicePlacila_editTEKST: TStringField
      FieldName = 'TEKST'
      Origin = 'TEKST'
      Size = 100
    end
    object sqlMicePlacila_editMGUID: TStringField
      FieldName = 'MGUID'
      Origin = 'MGUID'
      Size = 50
    end
    object sqlMicePlacila_editTIP_VNOSA_NAZIV: TStringField
      FieldName = 'TIP_VNOSA_NAZIV'
      Origin = 'TIP_VNOSA_NAZIV'
      ProviderFlags = []
      Size = 7
    end
    object sqlMicePlacila_editZAHTEVANO: TFloatField
      FieldName = 'ZAHTEVANO'
      Origin = 'ZAHTEVANO'
    end
    object sqlMicePlacila_editSTEVILKA: TStringField
      FieldName = 'STEVILKA'
      Origin = 'STEVILKA'
      Size = 36
    end
    object sqlMicePlacila_editLIKVIDATOR: TFloatField
      FieldName = 'LIKVIDATOR'
      Origin = 'LIKVIDATOR'
    end
  end
  object qryIzracunZneskov: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode, uvCheckRequired]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT T_1.SUM_PROSTORI, T_2.SUM_GASTRO, T_3.SUM_TEHN, T_4.SUM_Z' +
        'UNANJI, T_99.SUM_OSTALO FROM '
      '('
      '    SELECT COALESCE(SUM(MVR.ZNESEK),0) AS SUM_PROSTORI'
      '    FROM MICE_VR MVR '
      
        '    INNER JOIN MICE_TIP MIT ON MVR.MICE_TIP_ID = MIT.MICE_TIP_ID' +
        ' WHERE MVR.MICEGL_AI = :MICEGL_AI AND MIT.TIP = 1'
      ') T_1'
      'CROSS JOIN '
      '('
      'SELECT COALESCE(SUM(MVR.ZNESEK),0) AS SUM_GASTRO'
      '    FROM MICE_VR MVR '
      '    INNER JOIN MICE_TIP MIT ON MVR.MICE_TIP_ID = MIT.MICE_TIP_ID'
      '    WHERE MVR.MICEGL_AI = :MICEGL_AI AND MIT.TIP = 2'
      ') T_2'
      'CROSS JOIN '
      '('
      'SELECT COALESCE(SUM(MVR.ZNESEK),0) AS SUM_TEHN'
      '    FROM MICE_VR MVR '
      '    INNER JOIN MICE_TIP MIT ON MVR.MICE_TIP_ID = MIT.MICE_TIP_ID'
      '    WHERE MVR.MICEGL_AI = :MICEGL_AI AND MIT.TIP = 3'
      ') T_3  '
      'CROSS JOIN '
      '('
      'SELECT COALESCE(SUM(MVR.ZNESEK),0) AS SUM_ZUNANJI'
      '    FROM MICE_VR MVR '
      '    INNER JOIN MICE_TIP MIT ON MVR.MICE_TIP_ID = MIT.MICE_TIP_ID'
      '    WHERE MVR.MICEGL_AI = :MICEGL_AI AND MIT.TIP = 4'
      ') T_4 '
      'CROSS JOIN '
      '('
      'SELECT COALESCE(SUM(MVR.ZNESEK),0) AS SUM_OSTALO'
      '    FROM MICE_VR MVR '
      '    INNER JOIN MICE_TIP MIT ON MVR.MICE_TIP_ID = MIT.MICE_TIP_ID'
      '    WHERE MVR.MICEGL_AI = :MICEGL_AI AND MIT.TIP = 99'
      ') T_99 '
      '')
    Left = 40
    Top = 548
    ParamData = <
      item
        Name = 'MICEGL_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object qryIzracunZneskovSUM_PROSTORI: TFloatField
      FieldName = 'SUM_PROSTORI'
      Origin = 'SUM_PROSTORI'
    end
    object qryIzracunZneskovSUM_GASTRO: TFloatField
      FieldName = 'SUM_GASTRO'
      Origin = 'SUM_GASTRO'
    end
    object qryIzracunZneskovSUM_TEHN: TFloatField
      FieldName = 'SUM_TEHN'
      Origin = 'SUM_TEHN'
    end
    object qryIzracunZneskovSUM_ZUNANJI: TFloatField
      FieldName = 'SUM_ZUNANJI'
      Origin = 'SUM_ZUNANJI'
    end
    object qryIzracunZneskovSUM_OSTALO: TFloatField
      FieldName = 'SUM_OSTALO'
      Origin = 'SUM_OSTALO'
    end
  end
  object sqlPovezaneStoritve: TFDQuery
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode, uvCheckRequired]
    SQL.Strings = (
      
        'SELECT MICE_VR_POVEZANE.*, MICE_VIR.NAZIV AS NAZIV_STORITVE FROM' +
        ' MICE_VR_POVEZANE '
      
        'INNER JOIN MICE_VIR ON MICE_VIR.MICE_VIR_ID = MICE_VR_POVEZANE.M' +
        'ICE_VIR_ID'
      'WHERE MICEVR_AI = :MICEVR_AI')
    Left = 204
    Top = 376
    ParamData = <
      item
        Name = 'MICEVR_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlPovezaneStoritveMICEVR_AI: TFloatField
      FieldName = 'MICEVR_AI'
      Origin = 'MICEVR_AI'
      Required = True
    end
    object sqlPovezaneStoritveMICE_VIR_ID: TFloatField
      FieldName = 'MICE_VIR_ID'
      Origin = 'MICE_VIR_ID'
    end
    object sqlPovezaneStoritveNAZIV_STORITVE: TStringField
      FieldName = 'NAZIV_STORITVE'
      Origin = 'NAZIV_STORITVE'
      ProviderFlags = []
      Size = 80
    end
  end
  object dsPovezaneStoritve: TDataSource
    DataSet = sqlPovezaneStoritve
    Left = 203
    Top = 432
  end
  object qryJeStoritevVuporabi: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode, uvCheckRequired]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT COUNT(MICEVR_AI) AS STEVILO_UPORABLJENIH, NA_VOLJO AS NA_' +
        'VOLJO FROM ('
      '    -- STORITVE'
      
        '    SELECT MVR.MICE_TIP_ID, MVR.MICEVR_AI, MVR.MICE_VIR_ID, VIR.' +
        'NAZIV, MVR.DATUM_URA_OD, MVR.DATUM_URA_DO, '#39'SS'#39' as VIR_STORITVE,' +
        ' COALESCE(VIR.ST_NA_VOLJO, 0) AS NA_VOLJO  '
      '    FROM MICE_VR MVR'
      '    INNER JOIN MICE_GL MGL ON MGL.MICEGL_AI = MVR.MICEGL_AI '
      '    INNER JOIN MICE_VIR VIR ON VIR.MICE_VIR_ID = MVR.MICE_VIR_ID'
      
        '    WHERE MVR.MICE_TIP_ID = :MICE_TIP_ID AND MVR.MICE_VIR_ID = :' +
        'MICE_VIR_ID AND MGL.STATUS <> 4'
      
        '     AND NOT (MVR.DATUM_URA_DO < :DAT_ZAC OR MVR.DATUM_URA_OD > ' +
        ':DAT_KON) AND (MVR.MICEVR_AI <> :MICEVR_AI OR 0 = :MICEVR_AI) '
      '    -- POVEZANE STORITVE'
      '    UNION ALL '
      
        '    SELECT MVR.MICE_TIP_ID , MVP.MICEVR_AI, MVP.MICE_VIR_ID, VIR' +
        '.NAZIV, MVR.DATUM_URA_OD, MVR.DATUM_URA_DO, '#39'PS'#39' AS VIR_STORITVE' +
        ', COALESCE(VIR.ST_NA_VOLJO,0) AS NA_VOLJO '
      '    FROM MICE_VR_POVEZANE MVP '
      '    INNER JOIN MICE_VR MVR ON MVR.MICEVR_AI = MVP.MICEVR_AI'
      '    INNER JOIN MICE_GL MGL ON MGL.MICEGL_AI = MVR.MICEGL_AI'
      '    INNER JOIN MICE_VIR VIR ON VIR.MICE_VIR_ID = MVP.MICE_VIR_ID'
      '    WHERE MVP.MICE_VIR_ID = :MICE_VIR_ID AND MGL.STATUS <> 4 '
      
        '      AND NOT (MVR.DATUM_URA_DO < :DAT_ZAC OR MVR.DATUM_URA_OD >' +
        ' :DAT_KON) AND (MVR.MICEVR_AI <> :MICEVR_AI OR 0 = :MICEVR_AI)  ' +
        ' '
      ') X GROUP BY NA_VOLJO')
    Left = 204
    Top = 548
    ParamData = <
      item
        Name = 'MICE_TIP_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MICE_VIR_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DAT_ZAC'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DAT_KON'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MICEVR_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object sqlTipPostNast: TFDQuery
    BeforePost = sqlTipPostNastBeforePost
    AfterPost = sqlTipPostNastAfterPost
    AfterDelete = sqlTipPostNastAfterDelete
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'MICE_NASTAVITEV_AI'
    SQL.Strings = (
      
        'SELECT MICE_NASTAVITEV_AI, TIP_NAST, NAZIV, DESTINACIJA_ID, STRM' +
        '_ID, V_UPORABI, SORT FROM MICE_NASTAVITVE WHERE TIP_NAST=1')
    Left = 462
    Top = 460
    object sqlTipPostNastMICE_NASTAVITEV_AI: TFloatField
      FieldName = 'MICE_NASTAVITEV_AI'
      Origin = 'MICE_NASTAVITEV_AI'
      Required = True
    end
    object sqlTipPostNastTIP_NAST: TFloatField
      FieldName = 'TIP_NAST'
      Origin = 'TIP_NAST'
      Required = True
    end
    object sqlTipPostNastNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 100
    end
    object sqlTipPostNastSTRM_ID: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
    end
    object sqlTipPostNastV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
    object sqlTipPostNastSORT: TFloatField
      FieldName = 'SORT'
      Origin = '"SORT"'
      Required = True
    end
    object sqlTipPostNastDESTINACIJA_ID: TFloatField
      FieldName = 'DESTINACIJA_ID'
      Origin = 'DESTINACIJA_ID'
    end
  end
  object dsTipPostNast: TDataSource
    DataSet = sqlTipPostNast
    Left = 463
    Top = 512
  end
  object sqlTipPostNull: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT NAZIV FROM MICE_NASTAVITVE  WHERE TIP_NAST=1 AND V_UPORAB' +
        'I = 1 ORDER BY SORT, MICE_NASTAVITEV_AI')
    Left = 574
    Top = 464
    object sqlTipPostNullNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 100
    end
  end
  object dsTipPostNull: TDataSource
    DataSet = sqlTipPostNull
    Left = 575
    Top = 516
  end
  object sqlPredlOpNast: TFDQuery
    BeforePost = sqlPredlOpNastBeforePost
    AfterPost = sqlPredlOpNastAfterPost
    AfterDelete = sqlPredlOpNastAfterDelete
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'MICE_NASTAVITEV_AI'
    SQL.Strings = (
      
        'SELECT MICE_NASTAVITEV_AI, TIP_NAST, NAZIV, DESTINACIJA_ID, FILT' +
        'ER1, FILTER2, STRM_ID, OPIS, V_UPORABI, SORT FROM MICE_NASTAVITV' +
        'E  WHERE TIP_NAST=2')
    Left = 710
    Top = 464
    object sqlPredlOpNastMICE_NASTAVITEV_AI: TFloatField
      FieldName = 'MICE_NASTAVITEV_AI'
      Origin = 'MICE_NASTAVITEV_AI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlPredlOpNastTIP_NAST: TFloatField
      FieldName = 'TIP_NAST'
      Origin = 'TIP_NAST'
      Required = True
    end
    object sqlPredlOpNastNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 100
    end
    object sqlPredlOpNastDESTINACIJA_ID: TFloatField
      FieldName = 'DESTINACIJA_ID'
      Origin = 'DESTINACIJA_ID'
    end
    object sqlPredlOpNastSTRM_ID: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
    end
    object sqlPredlOpNastOPIS: TMemoField
      FieldName = 'OPIS'
      Origin = 'OPIS'
      BlobType = ftOraClob
    end
    object sqlPredlOpNastV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
    object sqlPredlOpNastSORT: TFloatField
      FieldName = 'SORT'
      Origin = '"SORT"'
    end
    object sqlPredlOpNastFILTER1: TFloatField
      FieldName = 'FILTER1'
      Origin = 'FILTER1'
    end
    object sqlPredlOpNastFILTER2: TFloatField
      FieldName = 'FILTER2'
      Origin = 'FILTER2'
    end
  end
  object dsPredlOpNast: TDataSource
    DataSet = sqlPredlOpNast
    Left = 711
    Top = 516
  end
  object sqlTipAll: TFDQuery
    BeforePost = sqlTipBeforePost
    AfterPost = sqlTipAfterPost
    AfterDelete = sqlTipAfterDelete
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'MICE_TIP_ID'
    SQL.Strings = (
      
        'SELECT 0 AS MICE_TIP_ID, '#39'Vsi tipi'#39' AS NAZIV, 0 AS SORT FROM DUA' +
        'L'
      'UNION ALL SELECT MICE_TIP_ID, NAZIV, SORT FROM MICE_TIP '
      'ORDER BY SORT, MICE_TIP_ID')
    Left = 678
    Top = 28
    object FloatField25: TFloatField
      FieldName = 'MICE_TIP_ID'
      Origin = 'MICE_TIP_ID'
      Required = True
    end
    object StringField5: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 80
    end
    object FloatField26: TFloatField
      FieldName = 'TIP'
      Origin = 'TIP'
    end
    object FloatField27: TFloatField
      FieldName = 'PRIKAZ_NA_PLAHTI_DANE'
      Origin = 'PRIKAZ_NA_PLAHTI_DANE'
    end
    object FloatField28: TFloatField
      FieldName = 'FAKTURA_DANE'
      Origin = 'FAKTURA_DANE'
    end
    object FloatField29: TFloatField
      FieldName = 'SORT'
      Origin = '"SORT"'
    end
  end
  object dsTipAll: TDataSource
    DataSet = sqlTipAll
    Left = 679
    Top = 84
  end
  object sqlTarifa: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select tarifa_id,naziv,oznaka,davek_proc,tip,lastnosti,metoda_id' +
        ', ddv_negre,naziv2,knj_sifra,v_uporabi,davek_proc2 from tarifa')
    Left = 824
    Top = 468
    object sqlTarifaTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
      Origin = 'TARIFA_ID'
      Required = True
    end
    object sqlTarifaNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 50
    end
    object sqlTarifaOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Origin = 'OZNAKA'
      Size = 8
    end
    object sqlTarifaDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
      Origin = 'DAVEK_PROC'
    end
    object sqlTarifaTIP: TStringField
      FieldName = 'TIP'
      Origin = 'TIP'
      Size = 1
    end
    object sqlTarifaLASTNOSTI: TStringField
      FieldName = 'LASTNOSTI'
      Origin = 'LASTNOSTI'
      Size = 30
    end
    object sqlTarifaMETODA_ID: TFloatField
      FieldName = 'METODA_ID'
      Origin = 'METODA_ID'
    end
    object sqlTarifaDDV_NEGRE: TFloatField
      FieldName = 'DDV_NEGRE'
      Origin = 'DDV_NEGRE'
    end
    object sqlTarifaNAZIV2: TStringField
      FieldName = 'NAZIV2'
      Origin = 'NAZIV2'
      Size = 50
    end
    object sqlTarifaKNJ_SIFRA: TStringField
      FieldName = 'KNJ_SIFRA'
      Origin = 'KNJ_SIFRA'
      Size = 10
    end
    object sqlTarifaV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
    object sqlTarifaDAVEK_PROC2: TFloatField
      FieldName = 'DAVEK_PROC2'
      Origin = 'DAVEK_PROC2'
    end
  end
  object dsTarifa: TDataSource
    DataSet = sqlTarifa
    Left = 827
    Top = 524
  end
end
