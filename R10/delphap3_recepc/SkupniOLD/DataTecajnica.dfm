inherited dmTecajnica: TdmTecajnica
  Left = 492
  Top = 181
  Height = 172
  inherited tblTecajnica: TwwTable
    OnNewRecord = tblTecajnicaNewRecord
    Left = 32
    Top = 32
    inherited tblTecajnicaDAT_VELJ_OD: TDateTimeField
      DisplayFormat = 'mm.dd.yyyy'
    end
    inherited tblTecajnicaDAT_VELJ_DO: TDateTimeField
      DisplayFormat = 'mm.dd.yyyy'
    end
    inherited tblTecajnicaTIP_TECAJNICA: TStringField
      DisplayLabel = 'Tip teajnice'
    end
  end
  inherited MaxT: TFDQuery
    Left = 32
    Top = 88
  end
  object dsTecajnica: TwwDataSource
    DataSet = tblTecajnica
    Left = 104
    Top = 32
  end
  object ZadnjaT: TFDQuery
    ConnectionName = 'SKUPNI'
    SQL.Strings = (
      'SELECT MAX(TECAJNICA_ID) as MaxT FROM TECAJNICA'
      '')
    Left = 104
    Top = 88
    object ZadnjaTMaxT: TFloatField
      FieldName = 'MaxT'

    end
  end
end
