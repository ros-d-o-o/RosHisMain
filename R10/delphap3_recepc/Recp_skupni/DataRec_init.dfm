object dmRec_init: TdmRec_init
  OldCreateOrder = True
  OnCreate = dmRec_initCreate
  Height = 150
  Width = 183
  object tblRec_init: TFDTable
    ConnectionName = 'DBLOKALNO'
    TableName = 'REC_INIT'
    Left = 72
    Top = 32
    object tblRec_initINIT_ID: TFloatField
      FieldName = 'INIT_ID'
    end
    object tblRec_initDEF_OBRAT: TFloatField
      FieldName = 'DEF_OBRAT'
    end
    object tblRec_initOTROK_STAR: TFloatField
      FieldName = 'OTROK_STAR'
    end
  end
end
