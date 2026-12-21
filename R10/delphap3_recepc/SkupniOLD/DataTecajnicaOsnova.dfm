inherited dmTecajnicaOsnova: TdmTecajnicaOsnova
  Left = 487
  Top = 373
  object tblTecajnica: TwwTable
    AfterPost = tblTecajnicaAfterPost
    OnPostError = tblTecajnicaPostError
    ConnectionName = 'DBRECEPC'
    TableName = 'TECAJNICA'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 80
    Top = 16
    object tblTecajnicaTECAJNICA_ID: TFloatField
      DisplayLabel = '`ifra'
      DisplayWidth = 10
      FieldName = 'TECAJNICA_ID'
      Required = True
    end
    object tblTecajnicaTECAJNICABANKE: TStringField
      DisplayLabel = 'Banka '
      DisplayWidth = 6
      FieldName = 'TECAJNICABANKE'
      Size = 6
    end
    object tblTecajnicaDAT_VELJ_OD: TDateTimeField
      DisplayLabel = 'Velja do'
      DisplayWidth = 10
      FieldName = 'DAT_VELJ_OD'
    end
    object tblTecajnicaDAT_VELJ_DO: TDateTimeField
      DisplayLabel = 'Velja od'
      DisplayWidth = 10
      FieldName = 'DAT_VELJ_DO'
    end
    object tblTecajnicaOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 10
      FieldName = 'OPOMBA'
      Size = 10
    end
    object tblTecajnicaTIP_TECAJNICA: TStringField
      FieldName = 'TIP_TECAJNICA'
      Visible = False
      Size = 2
    end
  end
  object MaxT: TFDQuery
    BeforeOpen = MaxTBeforeOpen
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT MAX(TECAJNICA_ID) as MaxT FROM TECAJNICA'
      'WHERE DAT_VELJ_OD <=:0')
    Params.Data = {010001000130000B080000002C845D40CB420000}
    Left = 80
    Top = 64
    object MaxTMAXT: TFloatField
      FieldName = 'MAXT'

    end
  end
end
