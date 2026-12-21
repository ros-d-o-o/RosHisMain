object dmTipiGostov: TdmTipiGostov
  OnCreate = DataModuleCreate
  Left = 239
  Top = 141
  Height = 150
  Width = 171
  object tblTipiGostov: TwwTable
    Active = True
    OnNewRecord = tblTipiGostovNewRecord
    ConnectionName = 'recepcija'
    TableName = 'tip_gost.DB'
    ControlType.Strings = (
      'NAC_OBR_STORITEV;CustomEdit;cmbObracun'
      'VRSTA_CENIK;CustomEdit;cmbCenik')
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 24
    Top = 16
    object tblTipiGostovTIP_GOST_ID: TFloatField
      DisplayLabel = '`ifra'
      DisplayWidth = 6
      FieldName = 'TIP_GOST_ID'
    end
    object tblTipiGostovNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblTipiGostovNAC_OBR_STORITEV: TFloatField
      DisplayLabel = 'Obraun stor.'
      DisplayWidth = 13
      FieldName = 'NAC_OBR_STORITEV'
    end
    object tblTipiGostovVRSTA_CENIK: TFloatField
      DisplayLabel = 'Vrsta cenika'
      DisplayWidth = 13
      FieldName = 'VRSTA_CENIK'
    end
    object tblTipiGostovPREOBLACENJE: TFloatField
      DisplayLabel = 'Posteljnina'
      DisplayWidth = 9
      FieldName = 'PREOBLACENJE'
    end
  end
  object dsTipiGostov: TwwDataSource
    DataSet = tblTipiGostov
    Left = 24
    Top = 72
  end
end
