object dmRezervDokumenti: TdmRezervDokumenti
  OnCreate = DataModuleCreate
  Height = 609
  Width = 1099
  object sqlRezDok: TFDQuery
    ConnectionName = 'dbRecepc'
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.KeyFields = 'DOKUMENT_AI'
    SQL.Strings = (
      'SELECT * FROM ('
      'SELECT D.*, O.NAZIV AS OSEBA_NAZIV, '
      'CASE D.STATUS '
      ' WHEN 0 THEN '#39'Novo'#39
      ' WHEN 1 THEN '#39'Neposlan'#39' '
      ' WHEN 2 THEN '#39'Poslano'#39
      ' WHEN 3 THEN '#39'Ponovno poslano'#39
      ' WHEN 10 THEN '#39'Napaka pri po'#353'iljanju'#39'   '
      ' ELSE '#39#39' '
      'END AS STATUS_NAZIV,'
      'CASE D.TIP_DOKUMENT '
      ' WHEN '#39'PON'#39' THEN '#39'Ponudba'#39
      ' WHEN '#39'POT'#39' THEN '#39'Potrditev'#39' '
      ' WHEN '#39'STO'#39' THEN '#39'Storno'#39
      ' WHEN '#39'OST'#39' THEN '#39'Ostalo'#39' '
      ' WHEN '#39'DOK'#39' THEN '#39'Dokument'#39
      ' WHEN '#39'PONMICE'#39' THEN '#39'Ponudba MICE'#39
      ' WHEN '#39'POTMICE'#39' THEN '#39'Potrditev MICE'#39' '
      ' WHEN '#39'STOMICE'#39' THEN '#39'Storno MICE'#39
      ' WHEN '#39'OSTMICE'#39' THEN '#39'Ostalo MICE'#39' '
      ' ELSE '#39#39' '
      'END AS TIP_DOKUMENT_NAZIV'
      'FROM REZERV_DOKUMENTI D'
      'LEFT JOIN OSEBJE O ON O.OSEBA_ID = D.OSEBA_ID'
      
        'WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND POGODBA_ID = :POGODBA' +
        '_ID AND (0 = :MICEGL_AI OR MICEGL_AI = :MICEGL_AI)'
      'UNION ALL '
      
        'SELECT 0 AS DOKUMENT_AI, REZERVACIJA_ID, '#39#39' AS TIP_DOKUMENT, POT' +
        '_DOKUMENT_1, '#39#39' AS VERZIJA, OSEBA_ID, 0 AS JEZIKOVNA_SKUPINA, DA' +
        'T_REZERVACIJA AS DATUM_DOKUMENTA, NULL AS DATUM_POSLAN, NULL AS ' +
        'VSEBINA, 4 AS STATUS, 0 AS POGODBA_ID, 0 AS MICEGL_AI, 0 AS EVRO' +
        'CANJE_ID, '#39#39' AS OSEBA_NAZIV, '#39'Poslano (stari na'#269'in)'#39' AS STATUS_N' +
        'AZIV, '#39#39' AS TIP_DOKUMENT_NAZIV'
      'FROM REZERVACIJA '
      
        'WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND (POT_DOKUMENT_1 IS NO' +
        'T NULL OR POT_DOKUMENT_1 <> '#39#39')'
      'UNION ALL'
      
        'SELECT 0 AS DOKUMENT_AI, REZERVACIJA_ID, '#39#39' AS TIP_DOKUMENT, POT' +
        '_DOKUMENT_2, '#39#39' AS VERZIJA, OSEBA_ID, 0 AS JEZIKOVNA_SKUPINA, DA' +
        'T_REZERVACIJA AS DATUM_DOKUMENTA, NULL AS DATUM_POSLAN, NULL AS ' +
        'VSEBINA, 4 AS STATUS, 0 AS POGODBA_ID, 0 AS MICEGL_AI, 0 AS EVRO' +
        'CANJE_ID, '#39#39' AS OSEBA_NAZIV, '#39'Poslano (stari na'#269'in)'#39' AS STATUS_N' +
        'AZIV, '#39#39' AS TIP_DOKUMENT_NAZIV'
      'FROM REZERVACIJA '
      
        'WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND (POT_DOKUMENT_2 IS NO' +
        'T NULL OR POT_DOKUMENT_2 <> '#39#39') '
      'UNION ALL'
      
        'SELECT 0 AS DOKUMENT_AI, REZERVACIJA_ID, '#39#39' AS TIP_DOKUMENT, POT' +
        '_DOKUMENT_3, '#39#39' AS VERZIJA, OSEBA_ID, 0 AS JEZIKOVNA_SKUPINA, DA' +
        'T_REZERVACIJA AS DATUM_DOKUMENTA, NULL AS DATUM_POSLAN, NULL AS ' +
        'VSEBINA, 4 AS STATUS, 0 AS POGODBA_ID, 0 AS MICEGL_AI, 0 AS EVRO' +
        'CANJE_ID, '#39#39' AS OSEBA_NAZIV, '#39'Poslano (stari na'#269'in)'#39' AS STATUS_N' +
        'AZIV, '#39#39' AS TIP_DOKUMENT_NAZIV'
      'FROM REZERVACIJA '
      
        'WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND (POT_DOKUMENT_3 IS NO' +
        'T NULL OR POT_DOKUMENT_3 <> '#39#39') '
      'UNION ALL'
      
        'SELECT 0 AS DOKUMENT_AI, REZERVACIJA_ID, '#39#39' AS TIP_DOKUMENT, POT' +
        '_DOKUMENT_4, '#39#39' AS VERZIJA, OSEBA_ID, 0 AS JEZIKOVNA_SKUPINA, DA' +
        'T_REZERVACIJA AS DATUM_DOKUMENTA, NULL AS DATUM_POSLAN, NULL AS ' +
        'VSEBINA, 4 AS STATUS, 0 AS POGODBA_ID, 0 AS MICEGL_AI, 0 AS EVRO' +
        'CANJE_ID, '#39#39' AS OSEBA_NAZIV, '#39'Poslano (stari na'#269'in)'#39' AS STATUS_N' +
        'AZIV, '#39#39' AS TIP_DOKUMENT_NAZIV'
      'FROM REZERVACIJA '
      
        'WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND (POT_DOKUMENT_4 IS NO' +
        'T NULL OR POT_DOKUMENT_4 <> '#39#39') '
      'UNION ALL'
      
        'SELECT 0 AS DOKUMENT_AI, REZERVACIJA_ID, '#39#39' AS TIP_DOKUMENT, POT' +
        '_DOKUMENT_5, '#39#39' AS VERZIJA, OSEBA_ID, 0 AS JEZIKOVNA_SKUPINA, DA' +
        'T_REZERVACIJA AS DATUM_DOKUMENTA, NULL AS DATUM_POSLAN, NULL AS ' +
        'VSEBINA, 4 AS STATUS, 0 AS POGODBA_ID, 0 AS MICEGL_AI, 0 AS EVRO' +
        'CANJE_ID, '#39#39' AS OSEBA_NAZIV, '#39'Poslano (stari na'#269'in)'#39' AS STATUS_N' +
        'AZIV, '#39#39' AS TIP_DOKUMENT_NAZIV'
      'FROM REZERVACIJA '
      
        'WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND (POT_DOKUMENT_5 IS NO' +
        'T NULL OR POT_DOKUMENT_5 <> '#39#39') '
      'UNION ALL'
      
        'SELECT 0 AS DOKUMENT_AI, REZERVACIJA_ID, '#39#39' AS TIP_DOKUMENT, POT' +
        '_DOKUMENT_6, '#39#39' AS VERZIJA, OSEBA_ID, 0 AS JEZIKOVNA_SKUPINA, DA' +
        'T_REZERVACIJA AS DATUM_DOKUMENTA, NULL AS DATUM_POSLAN, NULL AS ' +
        'VSEBINA, 4 AS STATUS, 0 AS POGODBA_ID, 0 AS MICEGL_AI, 0 AS EVRO' +
        'CANJE_ID, '#39#39' AS OSEBA_NAZIV, '#39'Poslano (stari na'#269'in)'#39' AS STATUS_N' +
        'AZIV, '#39#39' AS TIP_DOKUMENT_NAZIV'
      'FROM REZERVACIJA '
      
        'WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND (POT_DOKUMENT_6 IS NO' +
        'T NULL OR POT_DOKUMENT_6 <> '#39#39')'
      ')'
      'ORDER BY DATUM_DOKUMENTA DESC')
    Left = 27
    Top = 14
    ParamData = <
      item
        Name = 'REZERVACIJA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'POGODBA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MICEGL_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlRezDokDOKUMENT_AI: TFloatField
      FieldName = 'DOKUMENT_AI'
      Origin = 'DOKUMENT_AI'
      Required = True
    end
    object sqlRezDokREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      Origin = 'REZERVACIJA_ID'
      Required = True
    end
    object sqlRezDokTIP_DOKUMENT: TStringField
      FieldName = 'TIP_DOKUMENT'
      Origin = 'TIP_DOKUMENT'
      Size = 30
    end
    object sqlRezDokPOT_DOKUMENT: TStringField
      FieldName = 'POT_DOKUMENT'
      Origin = 'POT_DOKUMENT'
      Size = 250
    end
    object sqlRezDokVERZIJA: TStringField
      FieldName = 'VERZIJA'
      Origin = 'VERZIJA'
      Size = 3
    end
    object sqlRezDokOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
    end
    object sqlRezDokDATUM_DOKUMENTA: TDateTimeField
      FieldName = 'DATUM_DOKUMENTA'
      Origin = 'DATUM_DOKUMENTA'
    end
    object sqlRezDokDATUM_POSLAN: TDateTimeField
      FieldName = 'DATUM_POSLAN'
      Origin = 'DATUM_POSLAN'
    end
    object sqlRezDokVSEBINA: TMemoField
      FieldName = 'VSEBINA'
      Origin = 'VSEBINA'
      BlobType = ftOraClob
    end
    object sqlRezDokSTATUS: TFloatField
      FieldName = 'STATUS'
      Origin = 'STATUS'
    end
    object sqlRezDokOSEBA_NAZIV: TStringField
      FieldName = 'OSEBA_NAZIV'
      Origin = 'OSEBA_NAZIV'
      ProviderFlags = []
      Size = 50
    end
    object sqlRezDokSTATUS_NAZIV: TStringField
      DisplayWidth = 30
      FieldName = 'STATUS_NAZIV'
      Origin = 'STATUS_NAZIV'
      ProviderFlags = []
      Size = 30
    end
    object sqlRezDokJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
      Origin = 'JEZIKOVNA_SKUPINA'
    end
    object sqlRezDokTIP_DOKUMENT_NAZIV: TStringField
      FieldName = 'TIP_DOKUMENT_NAZIV'
      Origin = 'TIP_DOKUMENT_NAZIV'
      ProviderFlags = []
      Size = 30
    end
    object sqlRezDokPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object sqlRezDokMICEGL_AI: TFloatField
      FieldName = 'MICEGL_AI'
      Origin = 'MICEGL_AI'
    end
    object sqlRezDokEVROCANJE_ID: TFloatField
      FieldName = 'EVROCANJE_ID'
      Origin = 'EVROCANJE_ID'
    end
  end
  object sqlRezPoslano: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT D.*, O.NAZIV AS OSEBA_NAZIV, '
      'CASE D.STATUS '
      ' WHEN 0 THEN '#39'Novo'#39
      ' WHEN 1 THEN '#39'Neposlan'#39' '
      ' WHEN 2 THEN '#39'Poslano'#39
      ' WHEN 3 THEN '#39'Ponovno poslano'#39
      ' WHEN 10 THEN '#39'Napaka pri po'#353'iljanju'#39' '
      ' ELSE '#39#39' '
      'END AS STATUS_NAZIV'
      'FROM REZERV_POSILJ_DOK D'
      'LEFT JOIN OSEBJE O ON D.OSEBA_ID = O.OSEBA_ID'
      
        'WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND POGODBA_ID = :POGODBA' +
        '_ID AND (0 = :MICEGL_AI OR MICEGL_AI = :MICEGL_AI)'
      'ORDER BY REZERV_POSILJ_DOK_AI DESC'
      ''
      '')
    Left = 119
    Top = 14
    ParamData = <
      item
        Name = 'REZERVACIJA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'POGODBA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MICEGL_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlRezPoslanoREZERV_POSILJ_DOK_AI: TFloatField
      FieldName = 'REZERV_POSILJ_DOK_AI'
      Origin = 'REZERV_POSILJ_DOK_AI'
      Required = True
    end
    object sqlRezPoslanoREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      Origin = 'REZERVACIJA_ID'
      Required = True
    end
    object sqlRezPoslanoDATUM_POSLAN: TDateTimeField
      FieldName = 'DATUM_POSLAN'
      Origin = 'DATUM_POSLAN'
    end
    object sqlRezPoslanoOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
    end
    object sqlRezPoslanoNASLOV_PREJEMNIK: TStringField
      FieldName = 'NASLOV_PREJEMNIK'
      Origin = 'NASLOV_PREJEMNIK'
      Required = True
      Size = 100
    end
    object sqlRezPoslanoNASLOV_POSILJATELJ: TStringField
      FieldName = 'NASLOV_POSILJATELJ'
      Origin = 'NASLOV_POSILJATELJ'
      Required = True
      Size = 100
    end
    object sqlRezPoslanoNASLOV_REPLYTO: TStringField
      FieldName = 'NASLOV_REPLYTO'
      Origin = 'NASLOV_REPLYTO'
      Size = 100
    end
    object sqlRezPoslanoSUBJECT: TStringField
      FieldName = 'SUBJECT'
      Origin = 'SUBJECT'
      Size = 100
    end
    object sqlRezPoslanoSPOROCILO: TMemoField
      FieldName = 'SPOROCILO'
      Origin = 'SPOROCILO'
      Required = True
      BlobType = ftOraClob
    end
    object sqlRezPoslanoSTATUS: TFloatField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Required = True
    end
    object sqlRezPoslanoOSEBA_NAZIV: TStringField
      FieldName = 'OSEBA_NAZIV'
      Origin = 'OSEBA_NAZIV'
      ProviderFlags = []
      Size = 40
    end
    object sqlRezPoslanoSTATUS_NAZIV: TStringField
      DisplayWidth = 30
      FieldName = 'STATUS_NAZIV'
      Origin = 'STATUS_NAZIV'
      ProviderFlags = []
      Size = 30
    end
    object sqlRezPoslanoJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
      Origin = 'JEZIKOVNA_SKUPINA'
    end
    object sqlRezPoslanoTIP_POSILJANJA: TFloatField
      FieldName = 'TIP_POSILJANJA'
      Origin = 'TIP_POSILJANJA'
    end
    object sqlRezPoslanoDATUM_KREIRANJA: TDateTimeField
      FieldName = 'DATUM_KREIRANJA'
      Origin = 'DATUM_KREIRANJA'
    end
    object sqlRezPoslanoNASLOV_SKP: TStringField
      FieldName = 'NASLOV_SKP'
      Origin = 'NASLOV_SKP'
      Size = 100
    end
    object sqlRezPoslanoPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object sqlRezPoslanoMICEGL_AI: TFloatField
      FieldName = 'MICEGL_AI'
      Origin = 'MICEGL_AI'
    end
  end
  object sqlRezPoslanoDok: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT DP.*, '
      'CASE VRSTA_DOKUMENTA '
      ' WHEN 1 THEN '#39'DOKUMENT'#39' '
      ' WHEN 3 THEN '#39'PRILOGA'#39' '
      ' WHEN 4 THEN '#39'LASTEN DOKUMENT'#39
      ' ELSE '#39#39' '
      'END AS VRSTA_DOKUMENTA_NAZIV '
      'FROM REZERV_POSILJ_DOK_VR DP '
      'WHERE REZERV_POSILJ_DOK_AI = :REZERV_POSILJ_DOK_AI'
      'ORDER BY VRSTA_DOKUMENTA'
      '')
    Left = 223
    Top = 18
    ParamData = <
      item
        Name = 'REZERV_POSILJ_DOK_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlRezPoslanoDokREZERV_POSILJ_DOK_AI: TFloatField
      FieldName = 'REZERV_POSILJ_DOK_AI'
      Origin = 'REZERV_POSILJ_DOK_AI'
      Required = True
    end
    object sqlRezPoslanoDokVRSTA_DOKUMENTA: TFloatField
      FieldName = 'VRSTA_DOKUMENTA'
      Origin = 'VRSTA_DOKUMENTA'
      Required = True
    end
    object sqlRezPoslanoDokDOKUMENT_ID: TFloatField
      FieldName = 'DOKUMENT_ID'
      Origin = 'DOKUMENT_ID'
      Required = True
    end
    object sqlRezPoslanoDokPOT_DOKUMENT: TStringField
      FieldName = 'POT_DOKUMENT'
      Origin = 'POT_DOKUMENT'
      Size = 250
    end
    object sqlRezPoslanoDokVSEBINA_DOKUMENTA: TBlobField
      FieldName = 'VSEBINA_DOKUMENTA'
      Origin = 'VSEBINA_DOKUMENTA'
      BlobType = ftOraBlob
    end
    object sqlRezPoslanoDokVRSTA_DOKUMENTA_NAZIV: TStringField
      FieldName = 'VRSTA_DOKUMENTA_NAZIV'
      Origin = 'VRSTA_DOKUMENTA_NAZIV'
    end
  end
  object dsRezDok: TDataSource
    DataSet = sqlRezDok
    Left = 27
    Top = 80
  end
  object dsRezPoslano: TDataSource
    DataSet = sqlRezPoslano
    Left = 119
    Top = 76
  end
  object dsRezPoslanoDok: TDataSource
    DataSet = sqlRezPoslanoDok
    Left = 223
    Top = 80
  end
  object sqlRezDokPredloga: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT PR.*, JS1.ISO_639_1 AS ISO_OZNAKA'
      'FROM REZERV_DOK_PREDLOGA PR  '
      
        'LEFT JOIN JEZIKOVNA_SKUPINA JS1 ON PR.JEZIKOVNA_SKUPINA = JS1.JE' +
        'ZIKOVNA_SKUPINA '
      'WHERE PR.REZERV_DOK_PREDLOGA_AI IN ('
      '    SELECT P.REZERV_DOK_PREDLOGA_AI'
      '    FROM REZERV_DOK_PREDLOGA P '
      
        '    INNER JOIN REZERV_DOK_PREDLOGA_OBR O ON P.REZERV_DOK_PREDLOG' +
        'A_AI = O.REZERV_DOK_PREDLOGA_AI '
      
        '    LEFT JOIN JEZIKOVNA_SKUPINA JS ON P.JEZIKOVNA_SKUPINA = JS.J' +
        'EZIKOVNA_SKUPINA '
      '    WHERE P.VRSTA_PREDLOGE = :VRSTA_PREDLOGE '
      
        '    AND (P.JEZIKOVNA_SKUPINA = 0 OR (P.JEZIKOVNA_SKUPINA = :JEZI' +
        'KOVNA_SKUPINA OR 0 = :JEZIKOVNA_SKUPINA)) '
      
        '    AND (P.VELJA_OD <= :VELJA_OD OR P.VELJA_OD IS NULL) AND (P.V' +
        'ELJA_DO >= :VELJA_DO OR P.VELJA_DO IS NULL) '
      '    AND COALESCE(P.V_UPORABI, 0) <> 2 '
      
        '    AND ((O.OBRAT_ID IN ( SELECT OBRAT_ID FROM REZERVACIJA WHERE' +
        ' REZERVACIJA_ID = :REZERVACIJA_ID'
      '                          UNION ALL'
      
        '                          SELECT OBRAT_ID FROM REZERV_DOLOCILA W' +
        'HERE REZERVACIJA_ID = :REZERVACIJA_ID) AND :POGODBA_ID = 0) '
      
        '                     OR (:POGODBA_ID > 0 AND :REZERVACIJA_ID = 0' +
        ')  '
      '        )'
      '    AND (P.TIP = 0 OR P.TIP = :TIP OR 0 = :TIP) '
      ')'
      'ORDER BY PR.SORT')
    Left = 375
    Top = 18
    ParamData = <
      item
        Name = 'VRSTA_PREDLOGE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JEZIKOVNA_SKUPINA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VELJA_OD'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VELJA_DO'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REZERVACIJA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'POGODBA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TIP'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlRezDokPredlogaREZERV_DOK_PREDLOGA_AI: TFloatField
      FieldName = 'REZERV_DOK_PREDLOGA_AI'
      Origin = 'REZERV_DOK_PREDLOGA_AI'
      Required = True
    end
    object sqlRezDokPredlogaVRSTA_PREDLOGE: TFloatField
      FieldName = 'VRSTA_PREDLOGE'
      Origin = 'VRSTA_PREDLOGE'
    end
    object sqlRezDokPredlogaTIP: TFloatField
      FieldName = 'TIP'
      Origin = 'TIP'
    end
    object sqlRezDokPredlogaJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
      Origin = 'JEZIKOVNA_SKUPINA'
    end
    object sqlRezDokPredlogaNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 100
    end
    object sqlRezDokPredlogaVELJA_OD: TDateTimeField
      FieldName = 'VELJA_OD'
      Origin = 'VELJA_OD'
    end
    object sqlRezDokPredlogaVELJA_DO: TDateTimeField
      FieldName = 'VELJA_DO'
      Origin = 'VELJA_DO'
    end
    object sqlRezDokPredlogaNASLOV_REPLYTO: TStringField
      FieldName = 'NASLOV_REPLYTO'
      Origin = 'NASLOV_REPLYTO'
      Size = 100
    end
    object sqlRezDokPredlogaSUBJECT: TStringField
      FieldName = 'SUBJECT'
      Origin = 'SUBJECT'
      Size = 100
    end
    object sqlRezDokPredlogaVSEBINA: TMemoField
      FieldName = 'VSEBINA'
      Origin = 'VSEBINA'
      BlobType = ftOraClob
    end
    object sqlRezDokPredlogaPOT_DOKUMENT: TStringField
      FieldName = 'POT_DOKUMENT'
      Origin = 'POT_DOKUMENT'
      Size = 250
    end
    object sqlRezDokPredlogaV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
    object sqlRezDokPredlogaISO_OZNAKA: TStringField
      FieldName = 'ISO_OZNAKA'
      Origin = 'ISO_OZNAKA'
      FixedChar = True
      Size = 2
    end
    object sqlRezDokPredlogaSORT: TFloatField
      FieldName = 'SORT'
      Origin = '"SORT"'
    end
    object sqlRezDokPredlogaNASLOV_SENDER: TStringField
      FieldName = 'NASLOV_SENDER'
      Origin = 'NASLOV_SENDER'
      Size = 100
    end
  end
  object dsRezDokPredloga: TDataSource
    DataSet = sqlRezDokPredloga
    Left = 375
    Top = 80
  end
  object sqlJS: TFDQuery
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
    Left = 604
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
    Left = 607
    Top = 92
  end
  object sqlRezDokPriloga: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT *'
      'FROM REZERV_DOK_PREDLOGA PR'
      'WHERE PR.REZERV_DOK_PREDLOGA_AI IN ('
      '    SELECT P.REZERV_DOK_PREDLOGA_AI'
      '    FROM REZERV_DOK_PREDLOGA P'
      
        '    INNER JOIN REZERV_DOK_PREDLOGA_OBR O ON P.REZERV_DOK_PREDLOG' +
        'A_AI = O.REZERV_DOK_PREDLOGA_AI '
      '    WHERE P.VRSTA_PREDLOGE = :VRSTA_PREDLOGE '
      
        '    AND (P.JEZIKOVNA_SKUPINA = 0 OR (P.JEZIKOVNA_SKUPINA = :JEZI' +
        'KOVNA_SKUPINA OR 0 = :JEZIKOVNA_SKUPINA)) '
      
        '    AND (P.VELJA_OD <= :VELJA_OD OR P.VELJA_OD IS NULL) AND (P.V' +
        'ELJA_DO >= :VELJA_DO OR P.VELJA_DO IS NULL) '
      '    AND COALESCE(P.V_UPORABI, 0) <> 2'
      
        '    AND ((O.OBRAT_ID IN ( SELECT OBRAT_ID FROM REZERVACIJA WHERE' +
        ' REZERVACIJA_ID = :REZERVACIJA_ID'
      '                          UNION ALL'
      
        '                          SELECT OBRAT_ID FROM REZERV_DOLOCILA W' +
        'HERE REZERVACIJA_ID = :REZERVACIJA_ID) AND :POGODBA_ID = 0 AND T' +
        'IP = 1) '
      
        '                     OR (:POGODBA_ID > 0 AND :REZERVACIJA_ID = 0' +
        ' AND TIP = 3)'
      '        )'
      ')'
      'ORDER BY PR.SORT')
    Left = 487
    Top = 22
    ParamData = <
      item
        Name = 'VRSTA_PREDLOGE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JEZIKOVNA_SKUPINA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VELJA_OD'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VELJA_DO'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REZERVACIJA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'POGODBA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlRezDokPrilogaREZERV_DOK_PREDLOGA_AI: TFloatField
      FieldName = 'REZERV_DOK_PREDLOGA_AI'
      Origin = 'REZERV_DOK_PREDLOGA_AI'
      Required = True
    end
    object sqlRezDokPrilogaVRSTA_PREDLOGE: TFloatField
      FieldName = 'VRSTA_PREDLOGE'
      Origin = 'VRSTA_PREDLOGE'
    end
    object sqlRezDokPrilogaTIP: TFloatField
      FieldName = 'TIP'
      Origin = 'TIP'
    end
    object sqlRezDokPrilogaJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
      Origin = 'JEZIKOVNA_SKUPINA'
    end
    object sqlRezDokPrilogaNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 100
    end
    object sqlRezDokPrilogaVELJA_OD: TDateTimeField
      FieldName = 'VELJA_OD'
      Origin = 'VELJA_OD'
    end
    object sqlRezDokPrilogaVELJA_DO: TDateTimeField
      FieldName = 'VELJA_DO'
      Origin = 'VELJA_DO'
    end
    object sqlRezDokPrilogaPOT_DOKUMENT: TStringField
      FieldName = 'POT_DOKUMENT'
      Origin = 'POT_DOKUMENT'
      Size = 250
    end
    object sqlRezDokPrilogaV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
  end
  object dsRezDokPriloga: TDataSource
    DataSet = sqlRezDokPriloga
    Left = 483
    Top = 80
  end
  object sqlNastPredlogeDokumentov: TFDQuery
    BeforePost = sqlNastPredlogeDokumentovBeforePost
    ConnectionName = 'dbRecepc'
    UpdateOptions.KeyFields = 'REZERV_DOK_PREDLOGA_AI'
    SQL.Strings = (
      'SELECT * FROM REZERV_DOK_PREDLOGA '
      'WHERE VRSTA_PREDLOGE = 1'
      
        'AND (VELJA_OD <= :VELJA_OD OR VELJA_OD IS NULL OR :PRIKAZI_VSE =' +
        ' 1) AND (VELJA_DO >= :VELJA_DO OR VELJA_DO IS NULL OR :PRIKAZI_V' +
        'SE = 1)'
      'AND (COALESCE(V_UPORABI, 0) <> 2 OR :PRIKAZI_VSE = 1)'
      '--AND TIP IN (0)'
      'ORDER BY SORT')
    Left = 67
    Top = 174
    ParamData = <
      item
        Name = 'VELJA_OD'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRIKAZI_VSE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VELJA_DO'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object sqlNastPredlogeDokumentovREZERV_DOK_PREDLOGA_AI: TFloatField
      FieldName = 'REZERV_DOK_PREDLOGA_AI'
      Origin = 'REZERV_DOK_PREDLOGA_AI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlNastPredlogeDokumentovVRSTA_PREDLOGE: TFloatField
      FieldName = 'VRSTA_PREDLOGE'
      Origin = 'VRSTA_PREDLOGE'
    end
    object sqlNastPredlogeDokumentovTIP: TFloatField
      FieldName = 'TIP'
      Origin = 'TIP'
    end
    object sqlNastPredlogeDokumentovJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
      Origin = 'JEZIKOVNA_SKUPINA'
    end
    object sqlNastPredlogeDokumentovNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 100
    end
    object sqlNastPredlogeDokumentovVELJA_OD: TDateTimeField
      FieldName = 'VELJA_OD'
      Origin = 'VELJA_OD'
    end
    object sqlNastPredlogeDokumentovVELJA_DO: TDateTimeField
      FieldName = 'VELJA_DO'
      Origin = 'VELJA_DO'
    end
    object sqlNastPredlogeDokumentovVSEBINA: TMemoField
      FieldName = 'VSEBINA'
      Origin = 'VSEBINA'
      BlobType = ftOraClob
    end
    object sqlNastPredlogeDokumentovV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
    object sqlNastPredlogeDokumentovNASLOV_REPLYTO: TStringField
      FieldName = 'NASLOV_REPLYTO'
      Origin = 'NASLOV_REPLYTO'
      Size = 100
    end
    object sqlNastPredlogeDokumentovSUBJECT: TStringField
      FieldName = 'SUBJECT'
      Origin = 'SUBJECT'
      Size = 100
    end
    object sqlNastPredlogeDokumentovPOT_DOKUMENT: TStringField
      FieldName = 'POT_DOKUMENT'
      Origin = 'POT_DOKUMENT'
      Size = 250
    end
    object sqlNastPredlogeDokumentovSORT: TFloatField
      FieldName = 'SORT'
      Origin = '"SORT"'
    end
  end
  object dsNastPredlogeDokumentov: TDataSource
    DataSet = sqlNastPredlogeDokumentov
    Left = 63
    Top = 236
  end
  object sqlNastPredlogeEmailov: TFDQuery
    BeforePost = sqlNastPredlogeEmailovBeforePost
    ConnectionName = 'dbRecepc'
    UpdateOptions.KeyFields = 'REZERV_DOK_PREDLOGA_AI'
    SQL.Strings = (
      'SELECT * FROM REZERV_DOK_PREDLOGA '
      'WHERE VRSTA_PREDLOGE = 2'
      
        'AND (VELJA_OD <= :VELJA_OD OR VELJA_OD IS NULL OR :PRIKAZI_VSE =' +
        ' 1) AND (VELJA_DO >= :VELJA_DO OR VELJA_DO IS NULL OR :PRIKAZI_V' +
        'SE = 1)'
      'AND (COALESCE(V_UPORABI, 0) <> 2 OR :PRIKAZI_VSE = 1)'
      '--AND TIP IN (0)'
      'ORDER BY SORT')
    Left = 223
    Top = 174
    ParamData = <
      item
        Name = 'VELJA_OD'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRIKAZI_VSE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VELJA_DO'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object sqlNastPredlogeEmailovREZERV_DOK_PREDLOGA_AI: TFloatField
      FieldName = 'REZERV_DOK_PREDLOGA_AI'
      Origin = 'REZERV_DOK_PREDLOGA_AI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlNastPredlogeEmailovVRSTA_PREDLOGE: TFloatField
      FieldName = 'VRSTA_PREDLOGE'
      Origin = 'VRSTA_PREDLOGE'
    end
    object sqlNastPredlogeEmailovTIP: TFloatField
      FieldName = 'TIP'
      Origin = 'TIP'
    end
    object sqlNastPredlogeEmailovJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
      Origin = 'JEZIKOVNA_SKUPINA'
    end
    object sqlNastPredlogeEmailovNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 100
    end
    object sqlNastPredlogeEmailovVELJA_OD: TDateTimeField
      FieldName = 'VELJA_OD'
      Origin = 'VELJA_OD'
    end
    object sqlNastPredlogeEmailovVELJA_DO: TDateTimeField
      FieldName = 'VELJA_DO'
      Origin = 'VELJA_DO'
    end
    object sqlNastPredlogeEmailovNASLOV_REPLYTO: TStringField
      FieldName = 'NASLOV_REPLYTO'
      Origin = 'NASLOV_REPLYTO'
      Size = 100
    end
    object sqlNastPredlogeEmailovSUBJECT: TStringField
      FieldName = 'SUBJECT'
      Origin = 'SUBJECT'
      Size = 100
    end
    object sqlNastPredlogeEmailovVSEBINA: TMemoField
      FieldName = 'VSEBINA'
      Origin = 'VSEBINA'
      BlobType = ftOraClob
    end
    object sqlNastPredlogeEmailovPOT_DOKUMENT: TStringField
      FieldName = 'POT_DOKUMENT'
      Origin = 'POT_DOKUMENT'
      Size = 250
    end
    object sqlNastPredlogeEmailovV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
    object sqlNastPredlogeEmailovSORT: TFloatField
      FieldName = 'SORT'
      Origin = '"SORT"'
    end
    object sqlNastPredlogeEmailovNASLOV_SENDER: TStringField
      FieldName = 'NASLOV_SENDER'
      Origin = 'NASLOV_SENDER'
      Size = 100
    end
  end
  object dsNastPredlogeEmailov: TDataSource
    DataSet = sqlNastPredlogeEmailov
    Left = 219
    Top = 236
  end
  object sqlNastPriloge: TFDQuery
    BeforePost = sqlNastPrilogeBeforePost
    ConnectionName = 'dbRecepc'
    UpdateOptions.KeyFields = 'REZERV_DOK_PREDLOGA_AI'
    SQL.Strings = (
      'SELECT * FROM REZERV_DOK_PREDLOGA '
      'WHERE VRSTA_PREDLOGE = 3'
      
        'AND (VELJA_OD <= :VELJA_OD OR VELJA_OD IS NULL OR :PRIKAZI_VSE =' +
        ' 1) AND (VELJA_DO >= :VELJA_DO OR VELJA_DO IS NULL OR :PRIKAZI_V' +
        'SE = 1)'
      'AND (COALESCE(V_UPORABI, 0) <> 2 OR :PRIKAZI_VSE = 1)'
      'AND ((TIP = :TIP) OR (0 = :TIP))'
      'ORDER BY SORT')
    Left = 375
    Top = 174
    ParamData = <
      item
        Name = 'VELJA_OD'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRIKAZI_VSE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VELJA_DO'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TIP'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlNastPrilogeREZERV_DOK_PREDLOGA_AI: TFloatField
      FieldName = 'REZERV_DOK_PREDLOGA_AI'
      Origin = 'REZERV_DOK_PREDLOGA_AI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlNastPrilogeVRSTA_PREDLOGE: TFloatField
      FieldName = 'VRSTA_PREDLOGE'
      Origin = 'VRSTA_PREDLOGE'
    end
    object sqlNastPrilogeTIP: TFloatField
      FieldName = 'TIP'
      Origin = 'TIP'
    end
    object sqlNastPrilogeJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
      Origin = 'JEZIKOVNA_SKUPINA'
    end
    object sqlNastPrilogeNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 100
    end
    object sqlNastPrilogeVELJA_OD: TDateTimeField
      FieldName = 'VELJA_OD'
      Origin = 'VELJA_OD'
    end
    object sqlNastPrilogeVELJA_DO: TDateTimeField
      FieldName = 'VELJA_DO'
      Origin = 'VELJA_DO'
    end
    object sqlNastPrilogeNASLOV_REPLYTO: TStringField
      FieldName = 'NASLOV_REPLYTO'
      Origin = 'NASLOV_REPLYTO'
      Size = 100
    end
    object sqlNastPrilogeSUBJECT: TStringField
      FieldName = 'SUBJECT'
      Origin = 'SUBJECT'
      Size = 100
    end
    object sqlNastPrilogeVSEBINA: TMemoField
      FieldName = 'VSEBINA'
      Origin = 'VSEBINA'
      BlobType = ftOraClob
    end
    object sqlNastPrilogePOT_DOKUMENT: TStringField
      FieldName = 'POT_DOKUMENT'
      Origin = 'POT_DOKUMENT'
      Size = 250
    end
    object sqlNastPrilogeV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
    object sqlNastPrilogeSORT: TFloatField
      FieldName = 'SORT'
      Origin = '"SORT"'
    end
  end
  object dsNastPriloge: TDataSource
    DataSet = sqlNastPriloge
    Left = 371
    Top = 236
  end
  object memTipPredlogeDokumentov: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'ID'
        DataType = ftInteger
      end
      item
        Name = 'NAZIV'
        DataType = ftString
        Size = 25
      end
      item
        Name = 'SORT'
        DataType = ftInteger
      end
      item
        Name = 'ZA_VIR'
        DataType = ftInteger
      end>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvPersistent, rvSilentMode]
    ResourceOptions.Persistent = True
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 64
    Top = 312
    Content = {
      414442531000000065030000FF00010001FF02FF030400300000006D0065006D
      0054006900700050007200650064006C006F006700650044006F006B0075006D
      0065006E0074006F00760005000A0000005400610062006C0065000600000000
      00070000080032000000090000FF0AFF0B040004000000490044000500040000
      00490044000C00010000000E000D000F00011000011100011200011300011400
      0115000400000049004400FEFF0B04000A0000004E0041005A00490056000500
      0A0000004E0041005A00490056000C00020000000E0016001700190000000F00
      0110000111000112000113000114000115000A0000004E0041005A0049005600
      180019000000FEFF0B04000800000053004F005200540005000800000053004F
      00520054000C00030000000E000D000F00011000011100011200011300011400
      0115000800000053004F0052005400FEFF0B04000C0000005A0041005F005600
      4900520005000C0000005A0041005F005600490052000C00040000000E000D00
      0F000110000111000112000113000114000115000C0000005A0041005F005600
      49005200FEFEFF19FEFF1AFEFF1BFF1C1D0000000000FF1E0000040000000100
      13000000504F4E554442412052455A4552564143494A45020001000000030001
      000000FEFEFF1C1D0001000000FF1E000001000000010015000000504F545244
      495445562052455A4552564143494A45020002000000030001000000FEFEFF1C
      1D0002000000FF1E00000500000001001200000053544F524E4F2052455A4552
      564143494A45020003000000030001000000FEFEFF1C1D000300000020001F00
      FF1E0000020000000100060000004F5354414C4F020004000000030001000000
      FEFEFF1C1D000400000020001F00FF1E00000E00000001000C000000504F4E55
      444241204D494345020005000000030003000000FEFEFF1C1D00050000002000
      1F00FF1E00000B00000001000E000000504F54524449544556204D4943450200
      06000000030003000000FEFEFF1C1D000600000020001F00FF1E00000F000000
      01000B00000053544F524E4F204D494345020007000000030003000000FEFEFF
      1C1D000700000020001F00FF1E00000C00000001000B0000004F5354414C4F20
      4D494345020008000000030003000000FEFEFEFEFEFF21FEFF2223001D000000
      FF24FEFEFE0E004D0061006E0061006700650072001E00550070006400610074
      00650073005200650067006900730074007200790012005400610062006C0065
      004C006900730074000A005400610062006C00650008004E0061006D00650014
      0053006F0075007200630065004E0061006D0065000A00540061006200490044
      00240045006E0066006F0072006300650043006F006E00730074007200610069
      006E00740073001E004D0069006E0069006D0075006D00430061007000610063
      00690074007900180043006800650063006B004E006F0074004E0075006C006C
      00140043006F006C0075006D006E004C006900730074000C0043006F006C0075
      006D006E00100053006F007500720063006500490044000E006400740049006E
      0074003300320010004400610074006100540079007000650014005300650061
      00720063006800610062006C006500120041006C006C006F0077004E0075006C
      006C000800420061007300650014004F0041006C006C006F0077004E0075006C
      006C0012004F0049006E0055007000640061007400650010004F0049006E0057
      0068006500720065001A004F0072006900670069006E0043006F006C004E0061
      006D00650018006400740041006E007300690053007400720069006E00670008
      00530069007A006500140053006F007500720063006500530069007A0065001C
      0043006F006E00730074007200610069006E0074004C00690073007400100056
      006900650077004C006900730074000E0052006F0077004C0069007300740006
      0052006F0077000A0052006F0077004900440010004F0072006900670069006E
      0061006C0016007200730055006E006300680061006E006700650064001A0052
      006F0077005000720069006F007200530074006100740065001800520065006C
      006100740069006F006E004C006900730074001C005500700064006100740065
      0073004A006F00750072006E0061006C001200530061007600650050006F0069
      006E0074000E004300680061006E00670065007300}
  end
  object dsTipPredlogeDokumentov: TDataSource
    DataSet = memTipPredlogeDokumentov
    Left = 59
    Top = 380
  end
  object sqlSM: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT SM.STR_MESTO_ID AS OBRAT_ID, D.NAZIV AS DESTINACIJA, SM.N' +
        'AZIV AS OBRAT '
      'FROM STR_MESTO SM'
      'LEFT JOIN DESTINACIJE D ON SM.FIRMA = D.FIRMA               '
      'WHERE SM.STR_MESTO_ID BETWEEN D.STRM_ID_OD AND D.STRM_ID_DO '
      ' AND SM.TIP_STR_MESTO = 14'
      ' AND COALESCE(SM.V_UPORABI, 0) <> 2'
      ' ORDER BY D.DESTINACIJA_ID,SM.STR_MESTO_ID')
    Left = 611
    Top = 174
    object sqlSMOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      Required = True
    end
    object sqlSMDESTINACIJA: TStringField
      FieldName = 'DESTINACIJA'
      Origin = 'DESTINACIJA'
      Required = True
      Size = 50
    end
    object sqlSMOBRAT: TStringField
      FieldName = 'OBRAT'
      Origin = 'OBRAT'
      Size = 30
    end
  end
  object dsSM: TDataSource
    DataSet = sqlSM
    Left = 615
    Top = 236
  end
  object memTipPosiljanja: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'ID'
        DataType = ftInteger
      end
      item
        Name = 'NAZIV'
        DataType = ftString
        Size = 25
      end
      item
        Name = 'SORT'
        DataType = ftInteger
      end
      item
        Name = 'ZA_VIR'
        DataType = ftInteger
      end>
    IndexDefs = <>
    IndexFieldNames = 'SORT'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvPersistent, rvSilentMode]
    ResourceOptions.Persistent = True
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 220
    Top = 312
    Content = {
      414442531000000006040000FF00010001FF02FF030400300000006D0065006D
      0054006900700050007200650064006C006F006700650044006F006B0075006D
      0065006E0074006F00760005000A0000005400610062006C0065000600000000
      00070000080032000000090000FF0AFF0B040004000000490044000500040000
      00490044000C00010000000E000D000F00011000011100011200011300011400
      0115000400000049004400FEFF0B04000A0000004E0041005A00490056000500
      0A0000004E0041005A00490056000C00020000000E0016001700190000000F00
      0110000111000112000113000114000115000A0000004E0041005A0049005600
      180014000000FEFF0B04000800000053004F005200540005000800000053004F
      00520054000C00030000000E000D000F00011000011100011200011300011400
      0115000800000053004F0052005400FEFF0B04000C0000005A0041005F005600
      4900520005000C0000005A0041005F005600490052000C00040000000E000D00
      0F000110000111000112000113000114000115000C0000005A0041005F005600
      49005200FEFEFF19FEFF1AFEFF1BFF1C1D0000000000FF1E0000040000000100
      13000000504F4E554442412052455A4552564143494A45020001000000030001
      000000FEFEFF1C1D0001000000FF1E000001000000010015000000504F545244
      495445562052455A4552564143494A45020002000000030001000000FEFEFF1C
      1D0002000000FF1E00000500000001001200000053544F524E4F2052455A4552
      564143494A45020003000000030001000000FEFEFF1C1D000300000020001F00
      FF1E0000020000000100060000004F5354414C4F020005000000030001000000
      FEFEFF1C1D0004000000FF1E0000000000000100130000005653492054495049
      20504F8A494C4A414E4A41020000000000030000000000FEFEFF1C1D00050000
      00FF1E0000060000000100050000005241C8554E020004000000030002000000
      FEFEFF1C1D000400000020001F00FF1E00000E00000001000C000000504F4E55
      444241204D494345020006000000030003000000FEFEFF1C1D00050000002000
      1F00FF1E00000B00000001000E000000504F54524449544556204D4943450200
      07000000030003000000FEFEFF1C1D000600000020001F00FF1E00000F000000
      01000B00000053544F524E4F204D494345020008000000030003000000FEFEFF
      1C1D000900000020001F00FF1E00000C00000001000B0000004F5354414C4F20
      4D494345020009000000030003000000FEFEFF1C1D000A00000020001F00FF1E
      0000070000000100190000005241C8554E204B494F534B205052494A4156412F
      4F444A4156020004000000030002000000FEFEFEFEFEFF21FEFF222300180000
      00FF24FEFEFE0E004D0061006E0061006700650072001E005500700064006100
      7400650073005200650067006900730074007200790012005400610062006C00
      65004C006900730074000A005400610062006C00650008004E0061006D006500
      140053006F0075007200630065004E0061006D0065000A005400610062004900
      4400240045006E0066006F0072006300650043006F006E007300740072006100
      69006E00740073001E004D0069006E0069006D0075006D004300610070006100
      6300690074007900180043006800650063006B004E006F0074004E0075006C00
      6C00140043006F006C0075006D006E004C006900730074000C0043006F006C00
      75006D006E00100053006F007500720063006500490044000E00640074004900
      6E00740033003200100044006100740061005400790070006500140053006500
      6100720063006800610062006C006500120041006C006C006F0077004E007500
      6C006C000800420061007300650014004F0041006C006C006F0077004E007500
      6C006C0012004F0049006E0055007000640061007400650010004F0049006E00
      570068006500720065001A004F0072006900670069006E0043006F006C004E00
      61006D00650018006400740041006E007300690053007400720069006E006700
      0800530069007A006500140053006F007500720063006500530069007A006500
      1C0043006F006E00730074007200610069006E0074004C006900730074001000
      56006900650077004C006900730074000E0052006F0077004C00690073007400
      060052006F0077000A0052006F0077004900440010004F007200690067006900
      6E0061006C0016007200730055006E006300680061006E006700650064001A00
      52006F0077005000720069006F00720053007400610074006500180052006500
      6C006100740069006F006E004C006900730074001C0055007000640061007400
      650073004A006F00750072006E0061006C001200530061007600650050006F00
      69006E0074000E004300680061006E00670065007300}
  end
  object dsTipPosiljanja: TDataSource
    DataSet = memTipPosiljanja
    Left = 219
    Top = 376
  end
  object sqlTipPriloge: TFDQuery
    BeforePost = sqlNastPrilogeBeforePost
    ConnectionName = 'dbRecepc'
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT 1.0 AS TIP_ID, '#39'Rezervacija'#39' AS TIP_NAZIV FROM DUAL '
      'UNION ALL SELECT 3.0 AS TIP_ID, '#39'MICE'#39' AS TIP_NAZIV FROM DUAL ')
    Left = 467
    Top = 174
    object sqlTipPrilogeTIP_ID: TFloatField
      FieldName = 'TIP_ID'
      Origin = 'TIP_ID'
    end
    object sqlTipPrilogeTIP_NAZIV: TStringField
      FieldName = 'TIP_NAZIV'
      Origin = 'TIP_NAZIV'
      Size = 11
    end
  end
  object dsTipPriloge: TDataSource
    DataSet = sqlTipPriloge
    Left = 463
    Top = 236
  end
  object sqlDestinacije: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT DESTINACIJA_ID, FIRMA, NAZIV FROM DESTINACIJE')
    Left = 679
    Top = 174
    object sqlDestinacijeDESTINACIJA_ID: TFloatField
      FieldName = 'DESTINACIJA_ID'
      Origin = 'DESTINACIJA_ID'
      Required = True
    end
    object sqlDestinacijeFIRMA: TStringField
      FieldName = 'FIRMA'
      Origin = 'FIRMA'
      Size = 15
    end
    object sqlDestinacijeNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 50
    end
  end
  object dsDestinacije: TDataSource
    DataSet = sqlDestinacije
    Left = 683
    Top = 236
  end
  object sqlPonudbaRez_html: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with OSN as'
      '('
      'select R.REZERVACIJA_ID, R.DOLOCILO_ID,'
      '       R.DATUM_ZAC, R.DATUM_KON, R.DNI, R.DATUM_OD, R.DATUM_DO,'
      '       R.OBRAT_ID, R.TIP_PROSTOR_ID,'
      '       R.KOLIKO_SOB, R.KOLIKO_OSEB, R.KOL_ODRASLI,'
      '       R.KOL_OTROK_1, R.POP_ID_1, R.POP_PROC_1, R.POP_ZNES_1,'
      '       R.KOL_OTROK_2, R.POP_ID_2, R.POP_PROC_2, R.POP_ZNES_2,'
      '       R.KOL_OTROK_3, R.POP_ID_3, R.POP_PROC_3, R.POP_ZNES_3,'
      '       R.POPUST_CENE,'
      '       R.VRSTA_STORITVE, R.STORITEV_ID, R.POGODBA_ID,'
      '       R.KOLICINA,'
      '       R.CENA,'
      '       coalesce(STORITEV.CENA_NA_SOBO,0) CENA_NA_SOBO'
      'from'
      '('
      '    select RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      
        '           RD.DATUM_ZAC, RD.DATUM_KON, RD.DATUM_KON-RD.DATUM_ZAC' +
        ' as DNI,'
      '           RSD.DATUM DATUM_OD,'
      
        '           case when RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_S' +
        'TORITVE = 1'
      '                then RSD.DATUM+1'
      '                else RSD.DATUM end DATUM_DO,'
      '           RD.OBRAT_ID, RD.TIP_PROSTORA TIP_PROSTOR_ID,'
      '           RD.KOLIKO_SOB, RD.KOLIKO_OSEB,'
      '           RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                          - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                          - coalesce(RD.KOLIKO_OTROK_2,0) KOL_OD' +
        'RASLI,'
      
        '           case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIK' +
        'O_OTROK,0)   else 0 end KOL_OTROK_1, RD.POPUST_ID   POP_ID_1, co' +
        'alesce(RD.POPUST_PROC,0)   POP_PROC_1, coalesce(RD.POPUST_ZNES,0' +
        ')   POP_ZNES_1,'
      
        '           case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIK' +
        'O_OTROK_1,0) else 0 end KOL_OTROK_2, RD.POPUST_ID_1 POP_ID_2, co' +
        'alesce(RD.POPUST_PROC_1,0) POP_PROC_2, coalesce(RD.POPUST_ZNES_1' +
        ',0) POP_ZNES_2,'
      
        '           case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIK' +
        'O_OTROK_2,0) else 0 end KOL_OTROK_3, RD.POPUST_ID_2 POP_ID_3, co' +
        'alesce(RD.POPUST_PROC_2,0) POP_PROC_3, coalesce(RD.POPUST_ZNES_2' +
        ',0) POP_ZNES_3,'
      '           RSD.AG_POPUST_ODS Popust_cene,'
      '           RSD.VRSTA_STORITVE VRSTA_STORITVE,'
      '           RSD.STORITEV_ID STORITEV_ID,'
      '           RSD.POGODBA_ID POGODBA_ID,'
      
        '           case when (RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_' +
        'STORITVE=1) and DATUM.DATUM between RD.DATUM_ZAC and RD.DATUM_KO' +
        'N-1'
      '                then RSD.KOLICINA'
      
        '                else case when DATUM.DATUM=RSD.DATUM then RSD.KO' +
        'LICINA else 0 end'
      '           end KOLICINA,'
      '           coalesce(RSD.CENA, 0) as CENA'
      '    from REZERV_DOLOCILA RD'
      
        '         inner join DATUM on DATUM.DATUM between RD.DATUM_ZAC an' +
        'd RD.DATUM_KON'
      
        '         inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJ' +
        'A_ID = RD.REZERVACIJA_ID'
      
        '                                              and RSD.DOLOCILO_I' +
        'D = RD.DOLOCILO_ID'
      
        '                                              and RSD.DATUM = DA' +
        'TUM.DATUM'
      
        '         inner join REZERVACIJA REZ on REZ.REZERVACIJA_ID = RD.R' +
        'EZERVACIJA_ID'
      '    where '
      '      --  RD.REZERVACIJA_ID = :RezId'
      '      --and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '      --and (RD.VERZIJA = :Verzija or '#39'*'#39' = :Verzija)'
      
        '      RD.POGODBA_ID = :POGODBA_ID AND COALESCE(RD.NAR_PARTNER_ID' +
        ', REZ.NAR_PARTNER_ID) = :PLACNIK_ID'
      '      and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      '    ) R'
      
        '  inner join STORITEV on R.VRSTA_STORITVE = STORITEV.VRSTA_STORI' +
        'TVE'
      '                     and R.STORITEV_ID = STORITEV.STORITEV_ID'
      'where KOLICINA<>0'
      ')  --END with OSN as'
      
        'select REZERVACIJA_ID, VRSTA_STORITVE, STORITEV_ID, '#39' '#39' AS NAZIV' +
        ', POGODBA_ID,'
      '       DATUM_OD, DATUM_DO,'
      '       DNI,'
      '       sum(OSEB) OSEB,'
      '       POPUST, POPUST_proc,'
      '       CENA,'
      '       sum(VRED) VRED'
      'from ('
      #9'select OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA e' +
        'nd OSEB,'
      #9#9'   0.0 as POPUST,'
      #9#9'   0.0 as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      #9#9'   round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      #9#9'   sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      #9#9#9#9#9'then KOLIKO_SOB * CENA'
      
        #9#9#9#9#9'else case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLIC' +
        'INA end * CENA end) as VRED'
      #9'from OSN'
      #9'where KOL_ODRASLI > 0'
      #9'group by OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA en' +
        'd,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      #9'union all'
      #9'select OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA e' +
        'nd OSEB,'
      #9#9'   0.0 as POPUST,'
      #9#9'   0.0 as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      #9#9'   round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      #9#9'   sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      #9#9#9#9#9'then KOLIKO_SOB * CENA'
      
        #9#9#9#9#9'else case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLIC' +
        'INA end * CENA end) as VRED'
      #9'from OSN'
      
        #9'where KOL_ODRASLI = 0 and KOL_OTROK_1 = 0 and KOL_OTROK_2 = 0 a' +
        'nd KOL_OTROK_3 = 0 and KOLICINA > 0'
      #9'group by OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA en' +
        'd,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      #9'union all'
      #9'select OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA e' +
        'nd OSEB,'
      #9#9'   0.0 as POPUST,'
      #9#9'   0.0 as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      #9#9'   round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      #9#9'   sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      #9#9#9#9#9'then KOLIKO_SOB * CENA'
      
        #9#9#9#9#9'else case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLIC' +
        'INA end * CENA end) as VRED'
      #9'from OSN'
      
        #9'where KOL_ODRASLI = 0 and (KOL_OTROK_1 <> 0 or KOL_OTROK_2 <> 0' +
        ' or KOL_OTROK_3 <> 0) and CENA_NA_SOBO=1'
      #9'group by OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA en' +
        'd,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      #9'union all'
      #9'select OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA e' +
        'nd OSEB,'
      
        #9#9'   case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_1 el' +
        'se 0 end POPUST,'
      
        #9#9'   case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 end ' +
        'as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      
        #9#9#9#9'   round(sum(case when POP_ZNES_1<>0 then POP_ZNES_1 when CE' +
        'NA_NA_SOBO = 0 then CENA * ((100-POP_PROC_1) / 100) else 0 end) ' +
        '/ count(KOLICINA), 5) as CENA,'
      
        #9#9'   sum(KOL_OTROK_1 * case when POP_ZNES_1<>0 then POP_ZNES_1 w' +
        'hen CENA_NA_SOBO = 0 then CENA * ((100-POP_PROC_1) / 100) else 0' +
        ' end) as VRED'
      #9'from OSN'
      
        #9'where KOL_OTROK_1 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_1<>0) o' +
        'r (CENA_NA_SOBO=0))'
      #9'group by OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA en' +
        'd,'
      
        #9#9#9' case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_1 els' +
        'e 0 end,'
      #9#9#9' case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 end,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      #9'union all'
      #9'select OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA e' +
        'nd OSEB,'
      
        #9#9'   case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_2 el' +
        'se 0 end POPUST,'
      
        #9#9'   case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 end ' +
        'as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      
        #9#9'   round(sum(case when POP_ZNES_2<>0 then POP_ZNES_2 when CENA' +
        '_NA_SOBO = 0 then CENA * ((100-POP_PROC_2) / 100) else 0 end) / ' +
        'count(KOLICINA), 5) as CENA,'
      
        #9#9'   sum(KOL_OTROK_2 * case when POP_ZNES_2<>0 then POP_ZNES_2 w' +
        'hen CENA_NA_SOBO = 0 then CENA * ((100-POP_PROC_2) / 100) else 0' +
        ' end) as VRED'
      #9'from OSN'
      
        #9'where KOL_OTROK_2 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_2<>0) o' +
        'r (CENA_NA_SOBO=0))'
      #9'group by OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA en' +
        'd,'
      
        #9#9#9' case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_2 els' +
        'e 0 end,'
      #9#9#9' case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 end,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      #9'union all'
      #9'select OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA e' +
        'nd OSEB,'
      
        #9#9'   case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_3 el' +
        'se 0 end POPUST,'
      
        #9#9'   case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 end ' +
        'as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      
        #9#9'   round(sum(case when POP_ZNES_3<>0 then POP_ZNES_3 when CENA' +
        '_NA_SOBO = 0 then CENA * ((100-POP_PROC_3) / 100) else 0 end) / ' +
        'count(KOLICINA), 5) as CENA,'
      
        #9#9'   sum(KOL_OTROK_3 * case when POP_ZNES_3<>0 then POP_ZNES_3 w' +
        'hen CENA_NA_SOBO = 0 then CENA * ((100-POP_PROC_3) / 100) else 0' +
        ' end) as VRED'
      #9'from OSN'
      
        #9'where KOL_OTROK_3 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_3<>0) o' +
        'r (CENA_NA_SOBO=0))'
      #9'group by OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA en' +
        'd,'
      
        #9#9#9' case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_3 els' +
        'e 0 end,'
      #9#9#9' case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 end,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      #9'union all'
      #9'select OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA e' +
        'nd OSEB,'
      
        #9#9'   case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_1 el' +
        'se 0 end POPUST,'
      
        #9#9'   case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 end ' +
        'as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      #9#9'   0.0 as CENA,'
      #9#9'   0.0 as VRED'
      #9'from OSN'
      #9'where KOL_OTROK_1 > 0 and CENA_NA_SOBO=1 and POP_ZNES_1=0'
      #9'group by OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA en' +
        'd,'
      
        #9#9#9' case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_1 els' +
        'e 0 end,'
      #9#9#9' case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 end,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      #9'union all'
      #9'select OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA e' +
        'nd OSEB,'
      
        #9#9'   case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_2 el' +
        'se 0 end POPUST,'
      
        #9#9'   case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 end ' +
        'as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      #9#9'   0.0 as CENA,'
      #9#9'   0.0 as VRED'
      #9'from OSN'
      #9'where KOL_OTROK_2 > 0 and CENA_NA_SOBO=1 and POP_ZNES_2=0'
      #9'group by OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA en' +
        'd,'
      
        #9#9#9' case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_2 els' +
        'e 0 end,'
      #9#9#9' case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 end,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      #9'union all'
      #9'select OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA e' +
        'nd OSEB,'
      
        #9#9'   case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_3 el' +
        'se 0 end POPUST,'
      
        #9#9'   case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 end ' +
        'as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      #9#9'   0.0 as CENA,'
      #9#9'   0.0 as VRED'
      #9'from OSN'
      #9'where KOL_OTROK_3 > 0 and CENA_NA_SOBO=1 and POP_ZNES_3=0'
      #9'group by OBRAT_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA en' +
        'd,'
      
        #9#9#9' case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_3 els' +
        'e 0 end,'
      #9#9#9' case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 end,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      ') S'
      'group by REZERVACIJA_ID, OBRAT_ID, '
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         DATUM_OD, DATUM_DO, DNI, POPUST, POPUST_PROC, POPUST_CE' +
        'NE, CENA'
      
        'order by OBRAT_ID, VRSTA_STORITVE, STORITEV_ID, POPUST_PROC, POP' +
        'UST_CENE, DATUM_OD, CENA desc')
    Left = 648
    Top = 541
    ParamData = <
      item
        Name = 'POGODBA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLACNIK_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object sqlPonTT_osn: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with OSN as'
      '('
      'select OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       sum(KOLIKO_OSEB) as StOseb,'
      '       sum(RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                          - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                          - coalesce(RD.KOLIKO_OTROK_2,0)) KOL_O' +
        'DRASLI,'
      '       sum(coalesce(RD.KOLIKO_OTROK,0))   KOL_OTROK_1,'
      '       sum(coalesce(RD.KOLIKO_OTROK_1,0)) KOL_OTROK_2,'
      '       sum(coalesce(RD.KOLIKO_OTROK_2,0)) KOL_OTROK_3,'
      '       99.0 as STAROST_ODRASLI,'
      '       RD.STAROST_1, RD.STAROST_2, RD.STAROST_3'
      'from REZERV_DOLOCILA RD'
      'where REZERVACIJA_ID = :RezId'
      '  and (DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and (VERZIJA = :Verzija or '#39'*'#39' = :Verzija)'
      '  and coalesce(STATUS,'#39' '#39') <> '#39'S'#39
      'group by OBRAT_ID, DATUM_ZAC, DATUM_KON,'
      '         RD.STAROST_1, RD.STAROST_2, RD.STAROST_3'
      ')'
      'select OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       sum(KOLIKO) AS StOseb,'
      '       coalesce(STORITEV_ID, :Def_S_id) AS STORITEV_ID'
      'from ('
      'select OSN.OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       KOL_ODRASLI as KOLIKO,'
      '       STAROST_ODRASLI as STAROST,'
      '       TT.STORITEV_ID'
      'from OSN'
      '     left outer join'
      
        '         (select C.OBRAT_ID, S.STORITEV_ID, S.PLANSKA_CENA L_OD,' +
        ' S.MINIMALNACENA L_DO'
      '            from CENIK C'
      
        '                 inner join STORITEV S on S.STORITEV_ID = C.STOR' +
        'ITEV_ID'
      
        '                                      and S.VRSTA_STORITVE = C.V' +
        'RSTA_STORITVE'
      
        '                                      and (S.KRITERIJ_ID_1 in (:' +
        'KRITERIJ_replace) or 0 in (:KRITERIJ_replace) )'
      
        '                                      and S.TTOBRACUN is not nul' +
        'l'
      '                                      and S.MAX_POPUST = 0'
      '            where C.VRSTA_STORITVE=4'
      
        '              and :DATUM_ZAC between C.DAT_VELJ_OD AND C.DAT_VEL' +
        'J_DO'
      '              and C.POGODBA_ID = 999999'
      
        '          ) TT on OSN.OBRAT_ID = TT.OBRAT_ID and OSN.STAROST_ODR' +
        'ASLI between TT.L_OD and TT.L_DO'
      'where KOL_ODRASLI > 0'
      'union all'
      'select OSN.OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       KOL_OTROK_1 as KOLIKO,'
      '       STAROST_1 as STAROST,'
      '       TT.STORITEV_ID'
      'from OSN'
      '     left outer join'
      
        '         (select C.OBRAT_ID, S.STORITEV_ID, S.PLANSKA_CENA L_OD,' +
        ' S.MINIMALNACENA L_DO'
      '            from CENIK C'
      
        '                 inner join STORITEV S on S.STORITEV_ID = C.STOR' +
        'ITEV_ID'
      
        '                                      and S.VRSTA_STORITVE = C.V' +
        'RSTA_STORITVE'
      
        '                                      and (S.KRITERIJ_ID_1 in (:' +
        'KRITERIJ_replace) or 0 in (:KRITERIJ_replace) )'
      
        '                                      and S.TTOBRACUN is not nul' +
        'l'
      '                                      and S.MAX_POPUST = 0'
      '            where C.VRSTA_STORITVE=4'
      
        '              and :DATUM_ZAC between C.DAT_VELJ_OD AND C.DAT_VEL' +
        'J_DO'
      '              and C.POGODBA_ID = 999999'
      
        '          ) TT on OSN.OBRAT_ID = TT.OBRAT_ID and OSN.STAROST_1 b' +
        'etween TT.L_OD and TT.L_DO-1'
      'where coalesce(KOL_OTROK_1,0) > 0'
      'union all'
      'select OSN.OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       KOL_OTROK_2 as KOLIKO,'
      '       STAROST_2 as STAROST,'
      '       TT.STORITEV_ID'
      'from OSN'
      '     left outer join'
      
        '         (select C.OBRAT_ID, S.STORITEV_ID, S.PLANSKA_CENA L_OD,' +
        ' S.MINIMALNACENA L_DO'
      '            from CENIK C'
      
        '                 inner join STORITEV S on S.STORITEV_ID = C.STOR' +
        'ITEV_ID'
      
        '                                      and S.VRSTA_STORITVE = C.V' +
        'RSTA_STORITVE'
      
        '                                      and (S.KRITERIJ_ID_1 in (:' +
        'KRITERIJ_replace) or 0 in (:KRITERIJ_replace) )'
      
        '                                      and S.TTOBRACUN is not nul' +
        'l'
      '                                      and S.MAX_POPUST = 0'
      '            where C.VRSTA_STORITVE=4'
      
        '              and :DATUM_ZAC between C.DAT_VELJ_OD AND C.DAT_VEL' +
        'J_DO'
      '              and C.POGODBA_ID = 999999'
      
        '          ) TT on OSN.OBRAT_ID = TT.OBRAT_ID and OSN.STAROST_2 b' +
        'etween TT.L_OD and TT.L_DO-1'
      'where coalesce(KOL_OTROK_2,0) > 0'
      'union all'
      'select OSN.OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       KOL_OTROK_3 as KOLIKO,'
      '       STAROST_3 as STAROST,'
      '       TT.STORITEV_ID'
      'from OSN'
      '     left outer join'
      
        '         (select C.OBRAT_ID, S.STORITEV_ID, S.PLANSKA_CENA L_OD,' +
        ' S.MINIMALNACENA L_DO'
      '            from CENIK C'
      
        '                 inner join STORITEV S on S.STORITEV_ID = C.STOR' +
        'ITEV_ID'
      
        '                                      and S.VRSTA_STORITVE = C.V' +
        'RSTA_STORITVE'
      
        '                                      and (S.KRITERIJ_ID_1 in (:' +
        'KRITERIJ_replace) or 0 in (:KRITERIJ_replace) )'
      
        '                                      and S.TTOBRACUN is not nul' +
        'l'
      '                                      and S.MAX_POPUST = 0'
      '            where C.VRSTA_STORITVE=4'
      
        '              and :DATUM_ZAC between C.DAT_VELJ_OD AND C.DAT_VEL' +
        'J_DO'
      '              and C.POGODBA_ID = 999999'
      
        '          ) TT on OSN.OBRAT_ID = TT.OBRAT_ID and OSN.STAROST_3 b' +
        'etween TT.L_OD and TT.L_DO-1'
      'where coalesce(KOL_OTROK_3,0) > 0'
      ') XY  '
      
        'group by OBRAT_ID, DATUM_ZAC, DATUM_KON, coalesce(STORITEV_ID, :' +
        'Def_S_id)'
      'order by coalesce(STORITEV_ID, :Def_S_id)')
    Left = 852
    Top = 417
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VERZIJA'
        ParamType = ptInput
      end
      item
        Name = 'DEF_S_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'KRITERIJ_REPLACE'
        ParamType = ptInput
      end
      item
        Name = 'DATUM_ZAC'
        DataType = ftDate
        ParamType = ptInput
      end>
  end
  object sqlPonudbaTT: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with OSN as'
      '('
      'select OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       sum(KOLIKO_OSEB) as StOseb,'
      '       sum(RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                          - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                          - coalesce(RD.KOLIKO_OTROK_2,0)) KOL_O' +
        'DRASLI,'
      '       sum(coalesce(RD.KOLIKO_OTROK,0))   KOL_OTROK_1,'
      '       sum(coalesce(RD.KOLIKO_OTROK_1,0)) KOL_OTROK_2,'
      '       sum(coalesce(RD.KOLIKO_OTROK_2,0)) KOL_OTROK_3,'
      '       99.0 as STAROST_ODRASLI,'
      '       RD.STAROST_1, RD.STAROST_2, RD.STAROST_3'
      'from REZERV_DOLOCILA RD'
      'where REZERVACIJA_ID = :RezId'
      '  and (DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and (VERZIJA = :Verzija or '#39'*'#39' = :Verzija)'
      '  and coalesce(STATUS,'#39' '#39') <> '#39'S'#39
      'group by OBRAT_ID, DATUM_ZAC, DATUM_KON,'
      '         RD.STAROST_1, RD.STAROST_2, RD.STAROST_3'
      ')'
      'select OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       sum(KOLIKO) StOseb,'
      '       coalesce(STORITEV_ID, :Def_S_id) STORITEV_ID'
      'from ('
      'select OSN.OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       KOL_ODRASLI as KOLIKO,'
      '       STAROST_ODRASLI as STAROST,'
      '       TT.STORITEV_ID'
      'from OSN'
      '     left outer join'
      
        '         (select C.OBRAT_ID, S.STORITEV_ID, S.PLANSKA_CENA L_OD,' +
        ' S.MINIMALNACENA L_DO'
      '            from CENIK C'
      
        '                 inner join STORITEV S on S.STORITEV_ID = C.STOR' +
        'ITEV_ID'
      
        '                                      and S.VRSTA_STORITVE = C.V' +
        'RSTA_STORITVE'
      
        '                                      and (S.KRITERIJ_ID_1 in (:' +
        'KRITERIJ_replace) or 0 in (:KRITERIJ_replace) )'
      
        '                                      and S.TTOBRACUN is not nul' +
        'l'
      '                                      and S.MAX_POPUST = 0'
      '            where C.VRSTA_STORITVE=4'
      
        '              and :DATUM_ZAC between C.DAT_VELJ_OD AND C.DAT_VEL' +
        'J_DO'
      '              and C.POGODBA_ID = 999999'
      
        '          ) TT on OSN.OBRAT_ID = TT.OBRAT_ID and OSN.STAROST_ODR' +
        'ASLI between TT.L_OD and TT.L_DO'
      'where KOL_ODRASLI > 0'
      'union all'
      'select OSN.OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       KOL_OTROK_1 as KOLIKO,'
      '       STAROST_1 as STAROST,'
      '       TT.STORITEV_ID'
      'from OSN'
      '     left outer join'
      
        '         (select C.OBRAT_ID, S.STORITEV_ID, S.PLANSKA_CENA L_OD,' +
        ' S.MINIMALNACENA L_DO'
      '            from CENIK C'
      
        '                 inner join STORITEV S on S.STORITEV_ID = C.STOR' +
        'ITEV_ID'
      
        '                                      and S.VRSTA_STORITVE = C.V' +
        'RSTA_STORITVE'
      
        '                                      and (S.KRITERIJ_ID_1 in (:' +
        'KRITERIJ_replace) or 0 in (:KRITERIJ_replace) )'
      
        '                                      and S.TTOBRACUN is not nul' +
        'l'
      '                                      and S.MAX_POPUST = 0'
      '            where C.VRSTA_STORITVE=4'
      
        '              and :DATUM_ZAC between C.DAT_VELJ_OD AND C.DAT_VEL' +
        'J_DO'
      '              and C.POGODBA_ID = 999999'
      
        '          ) TT on OSN.OBRAT_ID = TT.OBRAT_ID and OSN.STAROST_1 b' +
        'etween TT.L_OD and TT.L_DO-1'
      'where coalesce(KOL_OTROK_1,0) > 0'
      'union all'
      'select OSN.OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       KOL_OTROK_2 as KOLIKO,'
      '       STAROST_2 as STAROST,'
      '       TT.STORITEV_ID'
      'from OSN'
      '     left outer join'
      
        '         (select C.OBRAT_ID, S.STORITEV_ID, S.PLANSKA_CENA L_OD,' +
        ' S.MINIMALNACENA L_DO'
      '            from CENIK C'
      
        '                 inner join STORITEV S on S.STORITEV_ID = C.STOR' +
        'ITEV_ID'
      
        '                                      and S.VRSTA_STORITVE = C.V' +
        'RSTA_STORITVE'
      
        '                                      and (S.KRITERIJ_ID_1 in (:' +
        'KRITERIJ_replace) or 0 in (:KRITERIJ_replace) )'
      
        '                                      and S.TTOBRACUN is not nul' +
        'l'
      '                                      and S.MAX_POPUST = 0'
      '            where C.VRSTA_STORITVE=4'
      
        '              and :DATUM_ZAC between C.DAT_VELJ_OD AND C.DAT_VEL' +
        'J_DO'
      '              and C.POGODBA_ID = 999999'
      
        '          ) TT on OSN.OBRAT_ID = TT.OBRAT_ID and OSN.STAROST_2 b' +
        'etween TT.L_OD and TT.L_DO-1'
      'where coalesce(KOL_OTROK_2,0) > 0'
      'union all'
      'select OSN.OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       KOL_OTROK_3 as KOLIKO,'
      '       STAROST_3 as STAROST,'
      '       TT.STORITEV_ID'
      'from OSN'
      '     left outer join'
      
        '         (select C.OBRAT_ID, S.STORITEV_ID, S.PLANSKA_CENA L_OD,' +
        ' S.MINIMALNACENA L_DO'
      '            from CENIK C'
      
        '                 inner join STORITEV S on S.STORITEV_ID = C.STOR' +
        'ITEV_ID'
      
        '                                      and S.VRSTA_STORITVE = C.V' +
        'RSTA_STORITVE'
      
        '                                      and (S.KRITERIJ_ID_1 in (:' +
        'KRITERIJ_replace) or 0 in (:KRITERIJ_replace) )'
      
        '                                      and S.TTOBRACUN is not nul' +
        'l'
      '                                      and S.MAX_POPUST = 0'
      '            where C.VRSTA_STORITVE=4'
      
        '              and :DATUM_ZAC between C.DAT_VELJ_OD AND C.DAT_VEL' +
        'J_DO'
      '              and C.POGODBA_ID = 999999'
      
        '          ) TT on OSN.OBRAT_ID = TT.OBRAT_ID and OSN.STAROST_3 b' +
        'etween TT.L_OD and TT.L_DO-1'
      'where coalesce(KOL_OTROK_3,0) > 0'
      ') X '
      
        'group by OBRAT_ID, DATUM_ZAC, DATUM_KON, coalesce(STORITEV_ID, :' +
        'Def_S_id)'
      'order by coalesce(STORITEV_ID, :Def_S_id)')
    Left = 856
    Top = 510
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VERZIJA'
        ParamType = ptInput
      end
      item
        Name = 'DEF_S_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'KRITERIJ_REPLACE'
        ParamType = ptInput
      end
      item
        Name = 'DATUM_ZAC'
        DataType = ftDate
        ParamType = ptInput
      end>
    object sqlPonudbaTTOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
    end
    object sqlPonudbaTTDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
      Origin = 'DATUM_ZAC'
    end
    object sqlPonudbaTTDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'
      Origin = 'DATUM_KON'
    end
    object sqlPonudbaTTSTOSEB: TFloatField
      FieldName = 'STOSEB'
      Origin = 'STOSEB'
    end
    object sqlPonudbaTTSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
      Origin = 'STORITEV_ID'
    end
  end
  object sqlPonudbaRez_html_osn: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, VRSTA_STORITVE,' +
        ' STORITEV_ID, '#39#39' AS NAZIV, POGODBA_ID,'
      
        '/*DATUM_REPLACE*/ MIN(DATUM_OD) AS DATUM_OD, MAX(DATUM_DO) AS DA' +
        'TUM_DO, /*DATUM_REPLACE*/'
      '       --DNI,'
      '       SUM(DNI) AS DNI,'
      '       sum(OSEB) OSEB,'
      '       POPUST, POPUST_proc,'
      '       CENA,'
      '       sum(VRED) VRED'
      'from ('
      #9'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA e' +
        'nd OSEB,'
      #9#9'   0.0 as POPUST,'
      #9#9'   0.0 as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      #9#9'   round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      #9#9'   sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      #9#9#9#9#9'then KOLIKO_SOB * CENA'
      
        #9#9#9#9#9'else case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLIC' +
        'INA end * CENA end) as VRED'
      #9'from OSN'
      #9'where KOL_ODRASLI > 0'
      #9'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA en' +
        'd,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      #9'union all'
      #9'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA e' +
        'nd OSEB,'
      #9#9'   0.0 as POPUST,'
      #9#9'   0.0 as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      #9#9'   round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      #9#9'   sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      #9#9#9#9#9'then KOLIKO_SOB * CENA'
      
        #9#9#9#9#9'else case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLIC' +
        'INA end * CENA end) as VRED'
      #9'from OSN'
      
        #9'where KOL_ODRASLI = 0 and KOL_OTROK_1 = 0 and KOL_OTROK_2 = 0 a' +
        'nd KOL_OTROK_3 = 0 and KOLICINA > 0'
      #9'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA en' +
        'd,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      #9'union all'
      #9'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA e' +
        'nd OSEB,'
      #9#9'   0.0 as POPUST,'
      #9#9'   0.0 as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      #9#9'   round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      #9#9'   sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      #9#9#9#9#9'then KOLIKO_SOB * CENA'
      
        #9#9#9#9#9'else case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLIC' +
        'INA end * CENA end) as VRED'
      #9'from OSN'
      
        #9'where KOL_ODRASLI = 0 and (KOL_OTROK_1 <> 0 or KOL_OTROK_2 <> 0' +
        ' or KOL_OTROK_3 <> 0) and CENA_NA_SOBO=1'
      #9'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA en' +
        'd,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      #9'union all'
      #9'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA e' +
        'nd OSEB,'
      
        #9#9'   case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_1 el' +
        'se 0 end POPUST,'
      
        #9#9'   case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 end ' +
        'as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      
        #9#9#9#9'   round(sum(case when POP_ZNES_1<>0 then POP_ZNES_1 when CE' +
        'NA_NA_SOBO = 0 then CENA * ((100-POP_PROC_1) / 100) else 0 end) ' +
        '/ count(KOLICINA), 5) as CENA,'
      
        #9#9'   sum(KOL_OTROK_1 * case when POP_ZNES_1<>0 then POP_ZNES_1 w' +
        'hen CENA_NA_SOBO = 0 then CENA * ((100-POP_PROC_1) / 100) else 0' +
        ' end) as VRED'
      #9'from OSN'
      
        #9'where KOL_OTROK_1 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_1<>0) o' +
        'r (CENA_NA_SOBO=0))'
      #9'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA en' +
        'd,'
      
        #9#9#9' case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_1 els' +
        'e 0 end,'
      #9#9#9' case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 end,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      #9'union all'
      #9'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA e' +
        'nd OSEB,'
      
        #9#9'   case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_2 el' +
        'se 0 end POPUST,'
      
        #9#9'   case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 end ' +
        'as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      
        #9#9'   round(sum(case when POP_ZNES_2<>0 then POP_ZNES_2 when CENA' +
        '_NA_SOBO = 0 then CENA * ((100-POP_PROC_2) / 100) else 0 end) / ' +
        'count(KOLICINA), 5) as CENA,'
      
        #9#9'   sum(KOL_OTROK_2 * case when POP_ZNES_2<>0 then POP_ZNES_2 w' +
        'hen CENA_NA_SOBO = 0 then CENA * ((100-POP_PROC_2) / 100) else 0' +
        ' end) as VRED'
      #9'from OSN'
      
        #9'where KOL_OTROK_2 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_2<>0) o' +
        'r (CENA_NA_SOBO=0))'
      #9'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA en' +
        'd,'
      
        #9#9#9' case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_2 els' +
        'e 0 end,'
      #9#9#9' case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 end,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      #9'union all'
      #9'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA e' +
        'nd OSEB,'
      
        #9#9'   case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_3 el' +
        'se 0 end POPUST,'
      
        #9#9'   case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 end ' +
        'as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      
        #9#9'   round(sum(case when POP_ZNES_3<>0 then POP_ZNES_3 when CENA' +
        '_NA_SOBO = 0 then CENA * ((100-POP_PROC_3) / 100) else 0 end) / ' +
        'count(KOLICINA), 5) as CENA,'
      
        #9#9'   sum(KOL_OTROK_3 * case when POP_ZNES_3<>0 then POP_ZNES_3 w' +
        'hen CENA_NA_SOBO = 0 then CENA * ((100-POP_PROC_3) / 100) else 0' +
        ' end) as VRED'
      #9'from OSN'
      
        #9'where KOL_OTROK_3 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_3<>0) o' +
        'r (CENA_NA_SOBO=0))'
      #9'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA en' +
        'd,'
      
        #9#9#9' case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_3 els' +
        'e 0 end,'
      #9#9#9' case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 end,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      #9'union all'
      #9'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA e' +
        'nd OSEB,'
      
        #9#9'   case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_1 el' +
        'se 0 end POPUST,'
      
        #9#9'   case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 end ' +
        'as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      #9#9'   0.0 as CENA,'
      #9#9'   0.0 as VRED'
      #9'from OSN'
      #9'where KOL_OTROK_1 > 0 and CENA_NA_SOBO=1 and POP_ZNES_1=0'
      #9'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA en' +
        'd,'
      
        #9#9#9' case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_1 els' +
        'e 0 end,'
      #9#9#9' case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 end,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      #9'union all'
      #9'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA e' +
        'nd OSEB,'
      
        #9#9'   case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_2 el' +
        'se 0 end POPUST,'
      
        #9#9'   case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 end ' +
        'as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      #9#9'   0.0 as CENA,'
      #9#9'   0.0 as VRED'
      #9'from OSN'
      #9'where KOL_OTROK_2 > 0 and CENA_NA_SOBO=1 and POP_ZNES_2=0'
      #9'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA en' +
        'd,'
      
        #9#9#9' case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_2 els' +
        'e 0 end,'
      #9#9#9' case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 end,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      #9'union all'
      #9'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9'   VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      #9#9'   min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      #9#9'   count(KOLICINA) DNI,'
      
        #9#9'   case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA e' +
        'nd OSEB,'
      
        #9#9'   case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_3 el' +
        'se 0 end POPUST,'
      
        #9#9'   case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 end ' +
        'as POPUST_PROC,'
      #9#9'   POPUST_CENE,'
      #9#9'   0.0 as CENA,'
      #9#9'   0.0 as VRED'
      #9'from OSN'
      #9'where KOL_OTROK_3 > 0 and CENA_NA_SOBO=1 and POP_ZNES_3=0'
      #9'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      #9#9#9' VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        #9#9#9' case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA en' +
        'd,'
      
        #9#9#9' case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_3 els' +
        'e 0 end,'
      #9#9#9' case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 end,'
      #9#9#9' POPUST_CENE,'
      #9#9#9' CENA, DATUM_OD'
      ') S'
      'group by OBRAT_ID, REZERVACIJA_ID, '
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '         --DATUM_OD, DATUM_DO, DNI, '
      '         POPUST, POPUST_PROC, POPUST_CENE, CENA, TIP_PROSTOR_ID'
      
        '--order by OBRAT_ID, REZERVACIJA_ID, VRSTA_STORITVE, STORITEV_ID' +
        ', POPUST_PROC, POPUST_CENE, DATUM_OD, CENA desc'
      '--OSTALE_STORITVE_REPLACE ')
    Left = 524
    Top = 473
    object FloatField1: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Origin = 'VRSTA_STORITVE'
    end
    object FloatField2: TFloatField
      FieldName = 'STORITEV_ID'
      Origin = 'STORITEV_ID'
    end
    object FloatField3: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'DATUM_OD'
      Origin = 'DATUM_OD'
    end
    object DateTimeField2: TDateTimeField
      FieldName = 'DATUM_DO'
      Origin = 'DATUM_DO'
    end
    object FloatField4: TFloatField
      FieldName = 'DNI'
      Origin = 'DNI'
    end
    object FloatField5: TFloatField
      FieldName = 'OSEB'
      Origin = 'OSEB'
    end
    object FloatField6: TFloatField
      FieldName = 'POPUST'
      Origin = 'POPUST'
    end
    object FloatField7: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object FloatField8: TFloatField
      FieldName = 'VRED'
      Origin = 'VRED'
    end
  end
  object sqlPonubdaDodatno: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select RSD.NAZIV, RSD.KOLICINA, RSD.CENA'
      'from REZERV_STORITVE_DODATNO RSD'
      
        '     inner join REZERV_DOLOCILA RD on RD.REZERVACIJA_ID = RSD.RE' +
        'ZERVACIJA_ID and RD.DOLOCILO_ID = RSD.DOLOCILO_ID'
      'where RSD.REZERVACIJA_ID = :RezId'
      '  and (RSD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and (RD.VERZIJA = :Verzija or '#39'*'#39' = :Verzija)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39)
    Left = 988
    Top = 413
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VERZIJA'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    object sqlPonubdaDodatnoNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 50
    end
    object sqlPonubdaDodatnoKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
      Required = True
    end
    object sqlPonubdaDodatnoCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
      Required = True
    end
  end
  object sqlPonubdaOpombe: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select'
      '  CAST(SUBSTR(HIS_OPOMBE.OPOMBA, 1, 100) AS CHAR(100)) as NAZIV,'
      '  HIS_OPOMBE.KOLICINA,'
      '  HIS_OPOMBE.CENA'
      'from REZERV_DOLOCILA RD'
      
        '     inner join REZERVACIJA R on R.REZERVACIJA_ID = RD.REZERVACI' +
        'JA_ID'
      '     inner join HIS_OPOMBE on  ('
      
        '       (HIS_OPOMBE.IZVOR_ID = 1 AND HIS_OPOMBE.ID = RD.POGODBA_I' +
        'D) OR'
      
        '       (HIS_OPOMBE.IZVOR_ID = 2 AND HIS_OPOMBE.ID = R.POGODBA_ID' +
        ') OR'
      
        '       (HIS_OPOMBE.IZVOR_ID = 3 AND HIS_OPOMBE.ID = RD.REZERVACI' +
        'JA_ID AND COALESCE(HIS_OPOMBE.ID_D,0)=0) OR'
      
        '       (HIS_OPOMBE.IZVOR_ID = 4 AND HIS_OPOMBE.ID = RD.REZERVACI' +
        'JA_ID AND HIS_OPOMBE.ID_D = RD.DOLOCILO_ID) OR'
      '       (HIS_OPOMBE.IZVOR_ID = 6 AND HIS_OPOMBE.ID = RD.GOST_ID)'
      '     )  and HIS_OPOMBE.PONUDBA = 1'
      '        and HIS_OPOMBE.V_UPORABI = 1'
      'where RD.REZERVACIJA_ID = :RezId'
      '  and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      '  and (RD.VERZIJA = :Verzija or '#39'*'#39' = :Verzija)')
    Left = 988
    Top = 509
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VERZIJA'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    object sqlPonubdaOpombeNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      FixedChar = True
      Size = 100
    end
    object sqlPonubdaOpombeKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
    end
    object sqlPonubdaOpombeCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
  end
  object sqlPonubdaRez_html_osn_MsSql: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, VRSTA_STORITVE,' +
        ' STORITEV_ID, '#39#39' AS NAZIV, POGODBA_ID,'
      
        '/*DATUM_REPLACE*/ MIN(CAST(DATUM_OD AS DATETIME)) AS DATUM_OD, M' +
        'AX(DATUM_DO) AS DATUM_DO, /*DATUM_REPLACE*/'
      '       SUM(CAST(DNI AS FLOAT)) AS DNI,'
      '       sum(OSEB) OSEB,'
      '       POPUST, POPUST_proc,'
      '       CENA,'
      '       sum(VRED) VRED'
      'from ('
      'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       0.0 as POPUST,'
      '       0.0 as POPUST_PROC,'
      '       POPUST_CENE,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      'where KOL_ODRASLI > 0'
      'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       0.0 as POPUST,'
      '       0.0 as POPUST_PROC,'
      '       POPUST_CENE,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      
        'where KOL_ODRASLI = 0 and KOL_OTROK_1 = 0 and KOL_OTROK_2 = 0 an' +
        'd KOL_OTROK_3 = 0 and KOLICINA > 0'
      'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       0.0 as POPUST,'
      '       0.0 as POPUST_PROC,'
      '       POPUST_CENE,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      
        'where KOL_ODRASLI = 0 and (KOL_OTROK_1 <> 0 or KOL_OTROK_2 <> 0 ' +
        'or KOL_OTROK_3 <> 0) and CENA_NA_SOBO=1'
      'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_1 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      
        '       round(sum(case when POP_ZNES_1<>0 then POP_ZNES_1 when CE' +
        'NA_NA_SOBO = 0 then CENA * ((100-POP_PROC_1) / 100) else 0 end) ' +
        '/ count(KOLICINA), 5) as CENA,'
      
        '       sum(KOL_OTROK_1 * case when POP_ZNES_1<>0 then POP_ZNES_1' +
        ' when CENA_NA_SOBO = 0 then CENA * ((100-POP_PROC_1) / 100) else' +
        ' 0 end) as VRED'
      'from OSN'
      
        'where KOL_OTROK_1 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_1<>0) or' +
        ' (CENA_NA_SOBO=0))'
      'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_' +
        '1 else 0 end,'
      
        '         case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_2 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      
        '       round(sum(case when POP_ZNES_2<>0 then POP_ZNES_2 when CE' +
        'NA_NA_SOBO = 0 then CENA * ((100-POP_PROC_2) / 100) else 0 end) ' +
        '/ count(KOLICINA), 5) as CENA,'
      
        '       sum(KOL_OTROK_2 * case when POP_ZNES_2<>0 then POP_ZNES_2' +
        ' when CENA_NA_SOBO = 0 then CENA * ((100-POP_PROC_2) / 100) else' +
        ' 0 end) as VRED'
      'from OSN'
      
        'where KOL_OTROK_2 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_2<>0) or' +
        ' (CENA_NA_SOBO=0))'
      'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_' +
        '2 else 0 end,'
      
        '         case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_3 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      
        '       round(sum(case when POP_ZNES_3<>0 then POP_ZNES_3 when CE' +
        'NA_NA_SOBO = 0 then CENA * ((100-POP_PROC_3) / 100) else 0 end) ' +
        '/ count(KOLICINA), 5) as CENA,'
      
        '       sum(KOL_OTROK_3 * case when POP_ZNES_3<>0 then POP_ZNES_3' +
        ' when CENA_NA_SOBO = 0 then CENA * ((100-POP_PROC_3) / 100) else' +
        ' 0 end) as VRED'
      'from OSN'
      
        'where KOL_OTROK_3 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_3<>0) or' +
        ' (CENA_NA_SOBO=0))'
      'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_' +
        '3 else 0 end,'
      
        '         case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_1 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      '       0.0 as CENA,'
      '       0.0 as VRED'
      'from OSN'
      'where KOL_OTROK_1 > 0 and CENA_NA_SOBO=1 and POP_ZNES_1=0'
      'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_' +
        '1 else 0 end,'
      
        '         case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_2 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      '       0.0 as CENA,'
      '       0.0 as VRED'
      'from OSN'
      'where KOL_OTROK_2 > 0 and CENA_NA_SOBO=1 and POP_ZNES_2=0'
      'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_' +
        '2 else 0 end,'
      
        '         case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_3 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      '       0.0 as CENA,'
      '       0.0 as VRED'
      'from OSN'
      'where KOL_OTROK_3 > 0 and CENA_NA_SOBO=1 and POP_ZNES_3=0'
      'group by OBRAT_ID, TIP_PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_' +
        '3 else 0 end,'
      
        '         case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      ') S'
      'group by OBRAT_ID, REZERVACIJA_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '         --DATUM_OD, DATUM_DO, DNI, '
      '         POPUST, POPUST_PROC, POPUST_CENE, CENA, TIP_PROSTOR_ID'
      
        '--order by OBRAT_ID, REZERVACIJA_ID, VRSTA_STORITVE, STORITEV_ID' +
        ', POPUST_PROC, POPUST_CENE, DATUM_OD, CENA desc'
      '--OSTALE_STORITVE_REPLACE')
    Left = 704
    Top = 473
  end
  object sqlPonudbaRez_html_prefix: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with OSN as'
      '('
      'select R.REZERVACIJA_ID, R.DOLOCILO_ID,'
      '       R.DATUM_ZAC, R.DATUM_KON, R.DNI, R.DATUM_OD, R.DATUM_DO,'
      '       R.OBRAT_ID, R.TIP_PROSTOR_ID,'
      '       R.KOLIKO_SOB, R.KOLIKO_OSEB, R.KOL_ODRASLI,'
      '       R.KOL_OTROK_1, R.POP_ID_1, R.POP_PROC_1, R.POP_ZNES_1,'
      '       R.KOL_OTROK_2, R.POP_ID_2, R.POP_PROC_2, R.POP_ZNES_2,'
      '       R.KOL_OTROK_3, R.POP_ID_3, R.POP_PROC_3, R.POP_ZNES_3,'
      '       R.POPUST_CENE,'
      '       R.VRSTA_STORITVE, R.STORITEV_ID, R.POGODBA_ID,'
      '       R.KOLICINA,'
      '       R.CENA,'
      '       coalesce(STORITEV.CENA_NA_SOBO,0) CENA_NA_SOBO'
      'from'
      '('
      '    select RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      
        '           RD.DATUM_ZAC, RD.DATUM_KON, RD.DATUM_KON-RD.DATUM_ZAC' +
        ' as DNI,'
      '           RSD.DATUM DATUM_OD,'
      
        '           case when RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_S' +
        'TORITVE = 1'
      '                then RSD.DATUM+1'
      '                else RSD.DATUM end DATUM_DO,'
      '           RD.OBRAT_ID, RD.TIP_PROSTORA TIP_PROSTOR_ID,'
      '           RD.KOLIKO_SOB, RD.KOLIKO_OSEB,'
      '           RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                          - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                          - coalesce(RD.KOLIKO_OTROK_2,0) KOL_OD' +
        'RASLI,'
      
        '           case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIK' +
        'O_OTROK,0)   else 0 end KOL_OTROK_1, RD.POPUST_ID   POP_ID_1, co' +
        'alesce(RD.POPUST_PROC,0)   POP_PROC_1, coalesce(RD.POPUST_ZNES,0' +
        ')   POP_ZNES_1,'
      
        '           case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIK' +
        'O_OTROK_1,0) else 0 end KOL_OTROK_2, RD.POPUST_ID_1 POP_ID_2, co' +
        'alesce(RD.POPUST_PROC_1,0) POP_PROC_2, coalesce(RD.POPUST_ZNES_1' +
        ',0) POP_ZNES_2,'
      
        '           case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIK' +
        'O_OTROK_2,0) else 0 end KOL_OTROK_3, RD.POPUST_ID_2 POP_ID_3, co' +
        'alesce(RD.POPUST_PROC_2,0) POP_PROC_3, coalesce(RD.POPUST_ZNES_2' +
        ',0) POP_ZNES_3,'
      '           RSD.AG_POPUST_ODS Popust_cene,'
      '           RSD.VRSTA_STORITVE VRSTA_STORITVE,'
      '           RSD.STORITEV_ID STORITEV_ID,'
      '           RSD.POGODBA_ID POGODBA_ID,'
      
        '           case when (RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_' +
        'STORITVE=1) and DATUM.DATUM between RD.DATUM_ZAC and RD.DATUM_KO' +
        'N-1'
      '                then RSD.KOLICINA'
      
        '                else case when DATUM.DATUM=RSD.DATUM then RSD.KO' +
        'LICINA else 0 end'
      '           end KOLICINA,'
      '           coalesce(RSD.CENA, 0) as CENA'
      '    from REZERV_DOLOCILA RD'
      
        '         inner join DATUM on DATUM.DATUM between RD.DATUM_ZAC an' +
        'd RD.DATUM_KON'
      
        '         inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJ' +
        'A_ID = RD.REZERVACIJA_ID'
      
        '                                              and RSD.DOLOCILO_I' +
        'D = RD.DOLOCILO_ID'
      
        '                                              and RSD.DATUM = DA' +
        'TUM.DATUM'
      
        '         inner join REZERVACIJA REZ on REZ.REZERVACIJA_ID = RD.R' +
        'EZERVACIJA_ID'
      '    where '
      
        '      --/*?FILTER_REZERVACIJA_DOLOCILO*/ RD.REZERVACIJA_ID = :Re' +
        'zId and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId) and (RD.VERZIJA ' +
        '= :Verzija or '#39'*'#39' = :Verzija)'
      
        '      /*?FILTER_POGODBA_PLACNIK*/ RD.POGODBA_ID = :POGODBA_ID AN' +
        'D COALESCE(RD.NAR_PARTNER_ID, REZ.NAR_PARTNER_ID) = :PLACNIK_ID'
      '      and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      '    ) R'
      
        '  inner join STORITEV on R.VRSTA_STORITVE = STORITEV.VRSTA_STORI' +
        'TVE'
      '                     and R.STORITEV_ID = STORITEV.STORITEV_ID'
      'where KOLICINA<>0'
      ')'
      ' ')
    Left = 528
    Top = 401
    ParamData = <
      item
        Name = 'POGODBA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLACNIK_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object sqlPonudbaRez_html_prefix_MsSql: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with OSN as'
      '('
      'select R.REZERVACIJA_ID, R.DOLOCILO_ID,'
      
        '       R.DATUM_ZAC, R.DATUM_KON, CAST(R.DNI AS FLOAT) AS DNI, R.' +
        'DATUM_OD, R.DATUM_DO,'
      '       R.OBRAT_ID, R.TIP_PROSTOR_ID,'
      '       R.KOLIKO_SOB, R.KOLIKO_OSEB, R.KOL_ODRASLI,'
      '       R.KOL_OTROK_1, R.POP_ID_1, R.POP_PROC_1, R.POP_ZNES_1,'
      '       R.KOL_OTROK_2, R.POP_ID_2, R.POP_PROC_2, R.POP_ZNES_2,'
      '       R.KOL_OTROK_3, R.POP_ID_3, R.POP_PROC_3, R.POP_ZNES_3,'
      '       R.POPUST_CENE,'
      '       R.VRSTA_STORITVE, R.STORITEV_ID, R.POGODBA_ID,'
      '       R.KOLICINA,'
      '       R.CENA,'
      '       coalesce(STORITEV.CENA_NA_SOBO,0) CENA_NA_SOBO'
      'from'
      '('
      'select RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      
        '       RD.DATUM_ZAC, RD.DATUM_KON, CAST((RD.DATUM_KON-RD.DATUM_Z' +
        'AC) AS FLOAT) as DNI,'
      '       RSD.DATUM DATUM_OD,'
      
        '       case when RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_STORI' +
        'TVE = 1'
      '            then CAST(CAST(RSD.DATUM AS DATE) AS DATETIME)+1'
      '            else RSD.DATUM end DATUM_DO,'
      '       RD.OBRAT_ID, RD.TIP_PROSTORA TIP_PROSTOR_ID,'
      '       RD.KOLIKO_SOB, RD.KOLIKO_OSEB,'
      '       RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                      - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                      - coalesce(RD.KOLIKO_OTROK_2,0) KOL_ODRASL' +
        'I,'
      
        '       case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIKO_OT' +
        'ROK,0)   else 0 end KOL_OTROK_1, RD.POPUST_ID   POP_ID_1, coales' +
        'ce(RD.POPUST_PROC,0)   POP_PROC_1, coalesce(RD.POPUST_ZNES,0)   ' +
        'POP_ZNES_1,'
      
        '       case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIKO_OT' +
        'ROK_1,0) else 0 end KOL_OTROK_2, RD.POPUST_ID_1 POP_ID_2, coales' +
        'ce(RD.POPUST_PROC_1,0) POP_PROC_2, coalesce(RD.POPUST_ZNES_1,0) ' +
        'POP_ZNES_2,'
      
        '       case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIKO_OT' +
        'ROK_2,0) else 0 end KOL_OTROK_3, RD.POPUST_ID_2 POP_ID_3, coales' +
        'ce(RD.POPUST_PROC_2,0) POP_PROC_3, coalesce(RD.POPUST_ZNES_2,0) ' +
        'POP_ZNES_3,'
      '       RSD.AG_POPUST_ODS Popust_cene,'
      '       RSD.VRSTA_STORITVE VRSTA_STORITVE,'
      '       RSD.STORITEV_ID STORITEV_ID,'
      '       RSD.POGODBA_ID POGODBA_ID,'
      
        '       case when (RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_STOR' +
        'ITVE=1) and DATUM.DATUM between RD.DATUM_ZAC and RD.DATUM_KON-1'
      '            then RSD.KOLICINA'
      
        '            else case when DATUM.DATUM=RSD.DATUM then RSD.KOLICI' +
        'NA else 0 end'
      '       end KOLICINA,'
      '       coalesce(RSD.CENA, 0) as CENA'
      'from REZERV_DOLOCILA RD'
      
        '     inner join DATUM on DATUM.DATUM between RD.DATUM_ZAC and RD' +
        '.DATUM_KON'
      
        '     inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJA_ID' +
        ' = RD.REZERVACIJA_ID'
      
        '                                          and RSD.DOLOCILO_ID = ' +
        'RD.DOLOCILO_ID'
      
        '                                          and RSD.DATUM = DATUM.' +
        'DATUM'
      
        '      inner join REZERVACIJA REZ on REZ.REZERVACIJA_ID = RD.REZE' +
        'RVACIJA_ID'
      'where '
      
        '      --/*?FILTER_REZERVACIJA_DOLOCILO*/ RD.REZERVACIJA_ID = :Re' +
        'zId and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId) and (RD.VERZIJA ' +
        '= :Verzija or '#39'*'#39' = :Verzija)'
      
        '      /*?FILTER_POGODBA_PLACNIK*/ RD.POGODBA_ID = :POGODBA_ID AN' +
        'D COALESCE(RD.NAR_PARTNER_ID, REZ.NAR_PARTNER_ID) = :PLACNIK_ID'
      '      and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      ') R'
      
        '  inner join STORITEV on R.VRSTA_STORITVE = STORITEV.VRSTA_STORI' +
        'TVE'
      '                     and R.STORITEV_ID = STORITEV.STORITEV_ID'
      'where KOLICINA<>0'
      ')')
    Left = 704
    Top = 401
    ParamData = <
      item
        Name = 'POGODBA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLACNIK_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object sqlMicePlacniki: TFDQuery
    ConnectionName = 'dbRecepc'
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT 0.0 AS PLACNIK_ID, '#39'Vsi pla'#269'niki'#39' AS PLACNIK_NAZIV FROM D' +
        'UAL'
      
        'UNION SELECT PLACNIK_ID, PARTNER.NAZIV || '#39' ('#39' || PLACNIK_ID || ' +
        #39')'#39' AS PLACNIK_NAZIV FROM MICE_VR '
      
        '    LEFT JOIN PARTNER ON MICE_VR.PLACNIK_ID = PARTNER.PARTNER_ID' +
        ' WHERE MICE_VR.MICEGL_AI = :MICEGL_AI AND COALESCE(MICE_VR.PONUD' +
        'BA_DANE,0) = 1')
    Left = 899
    Top = 18
    ParamData = <
      item
        Name = 'MICEGL_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlMicePlacnikiPLACNIK_ID: TFloatField
      FieldName = 'PLACNIK_ID'
      Origin = 'PLACNIK_ID'
    end
    object sqlMicePlacnikiPLACNIK_NAZIV: TStringField
      FieldName = 'PLACNIK_NAZIV'
      Origin = 'PLACNIK_NAZIV'
      Size = 80
    end
  end
  object dsMicePlacniki: TDataSource
    DataSet = sqlMicePlacniki
    Left = 899
    Top = 76
  end
  object sqlRezPlacniki: TFDQuery
    ConnectionName = 'dbRecepc'
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT 0.0 AS PLACNIK_ID, '#39'Brez pla'#269'nika'#39' AS PLACNIK_NAZIV FROM ' +
        'DUAL'
      
        'UNION SELECT PLACNIK_ID, PLACNIK_NAZIV || '#39' ('#39' || PLACNIK_ID || ' +
        #39')'#39' AS PLACNIK_NAZIV FROM ('
      
        '    SELECT PLACNIK_ID, TRIM(PARTNER.NAZIV) AS PLACNIK_NAZIV FROM' +
        ' ('
      
        '        SELECT RD.REZERVACIJA_ID, RD.DOLOCILO_ID, R.NAR_PARTNER_' +
        'ID AS PLACNIK_REZ, RD.NAR_PARTNER_ID AS PLACNIK_DOL, (CASE WHEN ' +
        'RD.NAR_PARTNER_ID IS NULL OR RD.NAR_PARTNER_ID = 0 THEN R.NAR_PA' +
        'RTNER_ID ELSE RD.NAR_PARTNER_ID END) AS PLACNIK_ID, RD.VERZIJA '
      '        FROM REZERV_DOLOCILA RD '
      
        '        INNER JOIN REZERVACIJA R ON R.REZERVACIJA_ID = RD.REZERV' +
        'ACIJA_ID'
      '        WHERE RD.REZERVACIJA_ID = :REZERVACIJA_ID'
      
        '        AND ((:VERZIJA = '#39'*'#39' OR :VERZIJA IS NULL) OR RD.VERZIJA ' +
        '= :VERZIJA)'
      '        UNION'
      
        '        SELECT R.REZERVACIJA_ID, 0 AS DOLOCILO_ID, 0 AS PLACNIK_' +
        'REZ, 0 AS PLACNIK_DOL, R.NAR_PARTNER_ID AS PLACNIK_ID, NULL AS V' +
        'ERZIJA '
      '        FROM REZERVACIJA R '
      '        WHERE R.REZERVACIJA_ID = :REZERVACIJA_ID'
      '    ) X'
      '    LEFT JOIN PARTNER ON X.PLACNIK_ID = PARTNER.PARTNER_ID'
      '    WHERE PLACNIK_ID IS NOT NULL'
      ') PL')
    Left = 1015
    Top = 18
    ParamData = <
      item
        Name = 'REZERVACIJA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VERZIJA'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    object sqlRezPlacnikiPLACNIK_ID: TFloatField
      FieldName = 'PLACNIK_ID'
      Origin = 'PLACNIK_ID'
    end
    object sqlRezPlacnikiPLACNIK_NAZIV: TStringField
      FieldName = 'PLACNIK_NAZIV'
      Origin = 'PLACNIK_NAZIV'
      Size = 123
    end
  end
  object dsRezPlacniki: TDataSource
    DataSet = sqlRezPlacniki
    Left = 1015
    Top = 76
  end
end
