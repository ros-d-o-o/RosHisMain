object dmDrzaveSkupni: TdmDrzaveSkupni
  OldCreateOrder = True
  OnCreate = DataModuleCreate
  Height = 208
  Width = 284
  object sqlDrzava: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT OZNAKA, NAZIV, DRZAVA_ID FROM DRZAVA ORDER BY OZNAKA ASC')
    Left = 26
    Top = 16
    object sqlDrzavaDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object sqlDrzavaOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlDrzavaNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 40
    end
  end
  object dsDrzava: TDataSource
    DataSet = sqlDrzava
    Left = 24
    Top = 86
  end
end
