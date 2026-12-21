inherited dmCeneEnostavneStoritve: TdmCeneEnostavneStoritve
  inherited tblCene: TFDTable
    BeforeInsert = tblCeneBeforeInsert
    BeforeEdit = tblCeneBeforeEdit
    BeforePost = tblCeneBeforePost
    OnCalcFields = tblCeneCalcFields
    Top = 40
    object tblCeneOznakaValute: TStringField [2]
      DisplayLabel = 'Val'
      DisplayWidth = 5
      FieldName = 'OznakaValute'
      Size = 3
      Calculated = True
    end
    inherited tblCeneCENA: TFloatField
      DisplayWidth = 19
      DisplayFormat = '##,###,##0.00'
      EditFormat = '########.##'
    end
  end
  object dsCene: TDataSource
    DataSet = tblCene
    Left = 112
    Top = 32
  end
end
