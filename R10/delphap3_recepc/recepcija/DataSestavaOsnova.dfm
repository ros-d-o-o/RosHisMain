object dmSestavaOsnova: TdmSestavaOsnova
  OnCreate = dmSestavaOsnovaCreate
  Left = 303
  Top = 87
  Height = 150
  Width = 215
  object tblSestava: TFDTable
    BeforeEdit = tblSestavaBeforeEdit
    BeforePost = tblSestavaBeforePost
    BeforeCancel = tblSestavaBeforeCancel
    BeforeDelete = tblSestavaBeforeDelete
    OnCalcFields = tblSestavaCalcFields
    OnNewRecord = tblSestavaNewRecord
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'CENIK_AI;VRSTA_STORITVE;STORITEV_ID'
    TableName = 'CENIK_SEST'
    Left = 39
    Top = 21
    object tblSestavaCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object tblSestavaVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object tblSestavaNazivVrste: TStringField
      FieldName = 'Naziv vrste'
      Size = 15
      Calculated = True
    end
    object tblSestavaSTORITEV_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'STORITEV_ID'
    end
    object tblSestavaKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object tblSestavaIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'
    end
    object tblSestavaSES_CENIK_AI: TFloatField
      FieldName = 'SES_CENIK_AI'
    end
    object tblSestavaDOVOLJEN_POPUST: TFloatField
      FieldName = 'DOVOLJEN_POPUST'
    end
    object tblSestavaOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
    end
  end
end
