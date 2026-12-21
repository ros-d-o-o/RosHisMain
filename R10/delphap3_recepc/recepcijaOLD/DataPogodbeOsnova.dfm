object dmPogodbeOsnova: TdmPogodbeOsnova
  OldCreateOrder = True
  OnCreate = dmPogodbeOsnovaCreate
  Height = 138
  Width = 203
  object tblPogodbe: TFDTable
    BeforeCancel = tblPogodbeBeforeCancel
    BeforeDelete = tblPogodbeBeforeDelete
    OnNewRecord = tblPogodbeNewRecord
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'POGODBA_ID'
    TableName = 'POGODBA'
    UpdateOptions.UpdateMode = upWhereKeyOnly
    Left = 48
    Top = 28
    object tblPogodbePOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object tblPogodbePOG_PARTNER_ID: TFloatField
      FieldName = 'POG_PARTNER_ID'
    end
    object tblPogodbeNAR_PARTNER_ID: TFloatField
      FieldName = 'NAR_PARTNER_ID'
    end
    object tblPogodbeDAT_POGODBA: TDateTimeField
      FieldName = 'DAT_POGODBA'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblPogodbeDAT_VELJ_OD: TDateTimeField
      FieldName = 'DAT_VELJ_OD'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblPogodbeDAT_VELJ_DO: TDateTimeField
      FieldName = 'DAT_VELJ_DO'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblPogodbeNAC_OBRAC_PRO: TStringField
      FieldName = 'NAC_OBRAC_PRO'
      Size = 3
    end
    object tblPogodbeZNE_PROVIZIJA1: TFloatField
      FieldName = 'ZNE_PROVIZIJA1'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '########.##'
    end
    object tblPogodbeZNE_PROVIZIJA2: TFloatField
      FieldName = 'ZNE_PROVIZIJA2'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '########.##'
    end
    object tblPogodbeKON_OSEBA: TStringField
      FieldName = 'KON_OSEBA'
      Size = 30
    end
    object tblPogodbeSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object tblPogodbeOPOMBE: TStringField
      DisplayWidth = 255
      FieldName = 'OPOMBE'
      Size = 255
    end
    object tblPogodbeOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object tblPogodbeOPOMBA2: TMemoField
      FieldName = 'OPOMBA2'
      BlobType = ftMemo
      Size = 1000
    end
    object tblPogodbeOCE_STRM_ID: TFloatField
      FieldName = 'OCE_STRM_ID'
    end
    object tblPogodbeNAC_OBR_TT: TFloatField
      FieldName = 'NAC_OBR_TT'
    end
    object tblPogodbeROK_PLACILA: TFloatField
      FieldName = 'ROK_PLACILA'
    end
    object tblPogodbeCENIK_ID: TFloatField
      FieldName = 'CENIK_ID'
    end
    object tblPogodbeTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
    end
    object tblPogodbeTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
    end
    object tblPogodbeTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
    end
    object tblPogodbeWEB: TFloatField
      FieldName = 'WEB'
    end
    object tblPogodbeZNESEK: TFloatField
      FieldName = 'ZNESEK'
    end
    object tblPogodbeNAC_OBR: TFloatField
      FieldName = 'NAC_OBR'
    end
    object tblPogodbeINTERVAL_OBR: TFloatField
      FieldName = 'INTERVAL_OBR'
    end
    object tblPogodbeMAX_KART: TFloatField
      FieldName = 'MAX_KART'
    end
    object tblPogodbePRIJAVNINA: TFloatField
      FieldName = 'PRIJAVNINA'
    end
    object tblPogodbeDAT_MAX_VPIS: TDateTimeField
      FieldName = 'DAT_MAX_VPIS'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblPogodbeDN_AI: TFloatField
      FieldName = 'DN_AI'
    end
  end
end
