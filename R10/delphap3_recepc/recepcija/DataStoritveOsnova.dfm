object dmStoritveOsnova: TdmStoritveOsnova
  OldCreateOrder = True
  OnCreate = dmStoritveOsnovaCreate
  Height = 118
  Width = 312
  object tblStoritve: TFDTable
    OnCalcFields = tblStoritveCalcFields
    OnNewRecord = tblStoritveNewRecord
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'VRSTA_STORITVE;STORITEV_ID'
    TableName = 'STORITEV'
    Left = 56
    Top = 18
    object tblStoritveNazivvrste: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Naziv vrste'
      Size = 30
      Calculated = True
    end
    object tblStoritveVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Required = True
      Visible = False
    end
    object tblStoritveSTORITEV_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'STORITEV_ID'
      Required = True
      Visible = False
    end
    object tblStoritveNAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
      Required = True
      Size = 30
    end
    object tblStoritveTIP_OBROK: TStringField
      FieldName = 'TIP_OBROK'
      Visible = False
      Size = 1
    end
    object tblStoritveZZZS_ID: TFloatField
      FieldName = 'ZZZS_ID'
      Visible = False
    end
    object tblStoritveCAS_NORM: TFloatField
      FieldName = 'CAS_NORM'
      Visible = False
    end
    object tblStoritveVEZNASIFRA_ID: TStringField
      FieldName = 'VEZNASIFRA_ID'
      Visible = False
      Size = 15
    end
    object tblStoritveKONTO_ID: TFloatField
      FieldName = 'KONTO_ID'
      Visible = False
    end
    object tblStoritveSTS_AKT: TStringField
      FieldName = 'STS_AKT'
      Required = True
      Visible = False
      Size = 1
    end
    object tblStoritveMAX_POPUST: TFloatField
      FieldName = 'MAX_POPUST'
      Visible = False
    end
    object tblStoritvePLANSKA_CENA: TFloatField
      FieldName = 'PLANSKA_CENA'
      Visible = False
    end
    object tblStoritveMINIMALNACENA: TFloatField
      FieldName = 'MINIMALNACENA'
      Visible = False
    end
    object tblStoritveTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
      Visible = False
    end
    object tblStoritveKRITERIJ_ID_1: TFloatField
      FieldName = 'KRITERIJ_ID_1'
      Visible = False
    end
    object tblStoritveKRITERIJ_ID_2: TFloatField
      FieldName = 'KRITERIJ_ID_2'
      Visible = False
    end
    object tblStoritveKRITERIJ_ID_3: TFloatField
      FieldName = 'KRITERIJ_ID_3'
      Visible = False
    end
    object tblStoritveKRITERIJ_ID_4: TFloatField
      FieldName = 'KRITERIJ_ID_4'
      Visible = False
    end
    object tblStoritvePOPUST_VRSTA: TStringField
      FieldName = 'POPUST_VRSTA'
      Visible = False
      Size = 2
    end
    object tblStoritveNI_POPUST: TFloatField
      FieldName = 'NI_POPUST'
      Visible = False
    end
    object tblStoritveNI_PROVIZIJA: TFloatField
      FieldName = 'NI_PROVIZIJA'
      Visible = False
    end
    object tblStoritveOBLIKA_PAKETA: TFloatField
      FieldName = 'OBLIKA_PAKETA'
      Visible = False
    end
    object tblStoritveM_ACCESS: TFloatField
      FieldName = 'M_ACCESS'
      Visible = False
    end
    object tblStoritveODBITEK_DAN: TFloatField
      FieldName = 'ODBITEK_DAN'
      Visible = False
    end
    object tblStoritveCENA_NA_SOBO: TFloatField
      FieldName = 'CENA_NA_SOBO'
      Visible = False
    end
    object tblStoritveSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'
      Visible = False
    end
    object tblStoritveCENA_SU: TFloatField
      FieldName = 'CENA_SU'
      Visible = False
    end
    object tblStoritveM_HOTEL_OK: TFloatField
      FieldName = 'M_HOTEL_OK'
    end
    object tblStoritveM_ACCESS_OK: TFloatField
      FieldName = 'M_ACCESS_OK'
    end
    object tblStoritveM_ACCESS_VELJA_DO: TDateTimeField
      FieldName = 'M_ACCESS_VELJA_DO'
    end
    object tblStoritveNEAKTIVNO: TStringField
      FieldName = 'NEAKTIVNO'
      Visible = False
      Size = 1
    end
    object tblStoritveMKT_TIP_STORITVE_ID: TFloatField
      FieldName = 'MKT_TIP_STORITVE_ID'
    end
  end
end
