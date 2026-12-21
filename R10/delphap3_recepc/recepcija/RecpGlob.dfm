object dmRecpGlob: TdmRecpGlob
  OnCreate = dmRecpGlobCreate
  Height = 150
  Width = 215
  object tblStrMesta: TFDTable
    ConnectionName = 'DBRECEPC'
    UpdateOptions.UpdateTableName = 'STR_MESTO'
    TableName = 'STR_MESTO'
    Left = 40
    Top = 32
    object tblStrMestaSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'
    end
    object tblStrMestaNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblStrMestaTIP_STR_MESTO: TFloatField
      FieldName = 'TIP_STR_MESTO'
    end
    object tblStrMestaOCE_STR_MESTO_ID: TFloatField
      FieldName = 'OCE_STR_MESTO_ID'
    end
  end
  object sqlStatusRez: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select STATUS, OPIS_1, OPIS_2, ZASEDA, OPCIJA, OBLIKA_OPCIJE'
      'from STATUS_REZ'
      'order by ID'
      '')
    Left = 132
    Top = 38
    object sqlStatusRezSTATUS: TStringField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Size = 1
    end
    object sqlStatusRezOPIS_1: TStringField
      FieldName = 'OPIS_1'
      Origin = 'OPIS_1'
    end
    object sqlStatusRezOPIS_2: TStringField
      FieldName = 'OPIS_2'
      Origin = 'OPIS_2'
    end
    object sqlStatusRezZASEDA: TStringField
      FieldName = 'ZASEDA'
      Origin = 'ZASEDA'
      Size = 1
    end
    object sqlStatusRezOPCIJA: TFloatField
      FieldName = 'OPCIJA'
      Origin = 'OPCIJA'
    end
    object sqlStatusRezOBLIKA_OPCIJE: TFloatField
      FieldName = 'OBLIKA_OPCIJE'
      Origin = 'OBLIKA_OPCIJE'
    end
  end
  object sqlStatusRezObr: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select SRO.TIP_GOST_ID, SRO.OPCIJA'
      'from STATUS_REZ SR'
      '     inner join STATUS_REZ_OBRAT SRO'
      '       on SRO.ID = SR.ID'
      '      and SRO.OBRAT_ID = :Obrat'
      
        '      and (coalesce(SRO.TIP_GOST_ID,0)=0 OR SRO.TIP_GOST_ID=:Tip' +
        'Gost)'
      'where STATUS = :Status'
      'order by coalesce(SRO.TIP_GOST_ID,0) desc'
      '')
    Left = 132
    Top = 94
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TIPGOST'
        ParamType = ptInput
      end
      item
        Name = 'STATUS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    object sqlStatusRezObrTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
      Origin = 'TIP_GOST_ID'
    end
    object sqlStatusRezObrOPCIJA: TFloatField
      FieldName = 'OPCIJA'
      Origin = 'OPCIJA'
    end
  end
end
