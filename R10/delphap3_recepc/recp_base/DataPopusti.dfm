object dmPopusti: TdmPopusti
  OnCreate = DataModuleCreate
  Left = 342
  Top = 136
  Height = 150
  Width = 171
  object tblPopusti: TwwTable
    OnNewRecord = tblPopustiNewRecord
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'POPUST_ID'
    TableName = 'POPUST'
    ControlType.Strings = (
      'STATUS;CustomEdit;cmbStatus'
      'VRSTA;CustomEdit;cmbVrsta'
      'DODATNO_L;CustomEdit;cmbDodLez')
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 24
    Top = 16
    object tblPopustiPOPUST_ID: TFloatField
      DisplayLabel = '`ifra'
      DisplayWidth = 5
      FieldName = 'POPUST_ID'
      Required = True
    end
    object tblPopustiNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Required = True
      Size = 30
    end
    object tblPopustiODSTOTEK: TFloatField
      DisplayLabel = 'Odstotek'
      DisplayWidth = 8
      FieldName = 'ODSTOTEK'
    end
    object tblPopustiZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      DisplayWidth = 8
      FieldName = 'ZNESEK'
    end
    object tblPopustiSTATUS: TFloatField
      DisplayLabel = 'Status'
      DisplayWidth = 12
      FieldName = 'STATUS'
    end
    object tblPopustiVRSTA: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 9
      FieldName = 'VRSTA'
      Size = 1
    end
    object tblPopustiLETO_OD: TFloatField
      DisplayLabel = 'Od leta/at.dni'
      DisplayWidth = 6
      FieldName = 'LETO_OD'
    end
    object tblPopustiLETO_DO: TFloatField
      DisplayLabel = 'Do leta'
      DisplayWidth = 6
      FieldName = 'LETO_DO'
    end
    object tblPopustiDODATNO_L: TStringField
      DisplayLabel = 'Dod. le~iae'
      DisplayWidth = 1
      FieldName = 'DODATNO_L'
      Size = 1
    end
  end
  object dsPopusti: TwwDataSource
    DataSet = tblPopusti
    Left = 24
    Top = 64
  end
end
