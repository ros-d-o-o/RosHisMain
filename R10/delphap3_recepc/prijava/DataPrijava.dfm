object dmPrijave: TdmPrijave
  OnCreate = dmPrijavaCreate
  Height = 237
  Width = 251
  object tblPrijave: TFDQuery
    BeforeOpen = tblPrijaveBeforeOpen
    BeforeCancel = tblPrijaveBeforeCancel
    OnNewRecord = tblPrijaveNewRecord
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateChngFields]
    UpdateOptions.KeyFields = 'PRIJAVA_ID'
    SQL.Strings = (
      'SELECT * FROM PRIJAVA WHERE PRIJAVA_ID=:TekocaP')
    Left = 50
    Top = 20
    ParamData = <
      item
        Name = 'TekocaP'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object tblPrijaveOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblPrijavePRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object tblPrijaveGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object tblPrijaveSKUPINA_ID: TFloatField
      FieldName = 'SKUPINA_ID'
    end
    object tblPrijaveTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
    end
    object tblPrijaveREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object tblPrijavePOSTAVKA_ID: TFloatField
      FieldName = 'POSTAVKA_ID'
    end
    object tblPrijaveDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
      EditMask = '!90/90/0000;1;_'
    end
    object tblPrijaveDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
      EditMask = '!90/90/0000;1;_'
    end
    object tblPrijaveTIP_OBROK_P: TStringField
      FieldName = 'TIP_OBROK_P'
      Size = 1
    end
    object tblPrijaveTIP_OBROK_O: TStringField
      FieldName = 'TIP_OBROK_O'
      Size = 1
    end
    object tblPrijaveALI_ZASEDA_LEZ: TStringField
      FieldName = 'ALI_ZASEDA_LEZ'
      Size = 1
    end
    object tblPrijaveOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object tblPrijavePRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object tblPrijaveFIKSNA_CENA: TStringField
      FieldName = 'FIKSNA_CENA'
      Size = 1
    end
    object tblPrijaveTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
    end
    object tblPrijaveOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 255
    end
    object tblPrijaveDATUM_PRIHODA: TDateTimeField
      FieldName = 'DATUM_PRIHODA'
    end
    object tblPrijaveZAPORED_DT_ID: TFloatField
      FieldName = 'ZAPORED_DT_ID'
    end
    object tblPrijaveTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
    end
    object tblPrijavePLACILO_ID: TFloatField
      FieldName = 'PLACILO_ID'
    end
    object tblPrijaveDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
    end
    object tblPrijaveDATUM_ODHODA: TDateTimeField
      FieldName = 'DATUM_ODHODA'
    end
    object tblPrijavePRIPADNOST: TStringField
      FieldName = 'PRIPADNOST'
      Size = 10
    end
    object tblPrijaveNOSILEC_ID: TFloatField
      FieldName = 'NOSILEC_ID'
    end
    object tblPrijaveKK_1: TStringField
      FieldName = 'KK_1'
      Size = 150
    end
    object tblPrijaveKK_2: TStringField
      FieldName = 'KK_2'
      Size = 50
    end
    object tblPrijaveKK_VELJ: TStringField
      FieldName = 'KK_VELJ'
      Size = 50
    end
    object tblPrijavePOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object tblPrijaveURA_Z: TFloatField
      FieldName = 'URA_Z'
      Origin = 'URA_Z'
    end
    object tblPrijaveURA_K: TFloatField
      FieldName = 'URA_K'
      Origin = 'URA_K'
    end
    object tblPrijaveURA_V: TFloatField
      FieldName = 'URA_V'
      Origin = 'URA_V'
    end
    object tblPrijaveREGTABLICA: TStringField
      DisplayLabel = 'Reg. oznaka'
      FieldName = 'REGTABLICA'
      Origin = 'REGTABLICA'
      Size = 100
    end
  end
  object dsPrijave: TwwDataSource
    DataSet = tblPrijave
    Left = 124
    Top = 20
  end
  object sqlDokument: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select 0 as TIP_PLACILO_ID,'#39'NI GARANCIJE        '#39' as TIP_PLACILO' +
        ' from dual'
      'union'
      
        'select 1 as TIP_PLACILO_ID,'#39'Gotovina            '#39' as TIP_PLACILO' +
        ' from dual'
      'union'
      
        'select 2 as TIP_PLACILO_ID,'#39'Kreditna kartica    '#39' as TIP_PLACILO' +
        ' from dual'
      'union'
      
        'select 3 as TIP_PLACILO_ID,'#39'Naro'#269'ilnica         '#39' as TIP_PLACILO' +
        ' from dual'
      'union'
      
        'select 4 as TIP_PLACILO_ID,'#39'Voucher eviden'#269'ni   '#39' as TIP_PLACILO' +
        ' from dual'
      'order by TIP_PLACILO_ID'
      '')
    Left = 38
    Top = 106
    object sqlDokumentTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object sqlDokumentTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'
    end
  end
  object dsDokument: TDataSource
    DataSet = sqlDokument
    Left = 132
    Top = 108
  end
end
