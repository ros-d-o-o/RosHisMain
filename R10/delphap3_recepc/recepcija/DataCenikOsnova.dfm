object dmCenikOsnova: TdmCenikOsnova
  OldCreateOrder = True
  OnCreate = dmCenikOsnovaCreate
  Height = 150
  Width = 215
  object tblCenik: TFDTable
    BeforePost = tblCenikBeforePost
    BeforeCancel = tblCenikBeforeCancel
    BeforeDelete = tblCenikBeforeDelete
    OnCalcFields = tblCenikCalcFields
    OnNewRecord = tblCenikNewRecord
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'POGODBA_ID;OBRAT_ID;DAT_VELJ_OD;VRSTA_STORITVE;STORITEV_ID'
    TableName = 'CENIK'
    Left = 40
    Top = 24
    object tblCenikPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object tblCenikOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblCenikDAT_VELJ_OD: TDateTimeField
      FieldName = 'DAT_VELJ_OD'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblCenikVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object tblCenikNazivVrste: TStringField
      FieldKind = fkCalculated
      FieldName = 'Naziv vrste'
      Size = 15
      Calculated = True
    end
    object tblCenikSTORITEV_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'STORITEV_ID'
    end
    object tblCenikNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblCenikDAT_VELJ_DO: TDateTimeField
      FieldName = 'DAT_VELJ_DO'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblCenikCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object tblCenikTT_VKLJUCENA: TFloatField
      FieldName = 'TT_VKLJUCENA'
      Visible = False
    end
    object tblCenikWEB: TFloatField
      FieldName = 'WEB'
      Visible = False
    end
  end
end
