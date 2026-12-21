object dmOsebniDokumenti: TdmOsebniDokumenti
  OldCreateOrder = True
  OnCreate = DataModuleCreate
  Height = 208
  Width = 284
  object sqlOsebniDokumenti: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT NAZIV, DOKUMENT_TIP'
      'FROM OSEBNI_DOKUMENTI'
      'WHERE COALESCE(V_UPORABI,0) <> 2'
      'ORDER BY DOKUMENT_ID'
      '')
    Left = 62
    Top = 12
    object sqlOsebniDokumentiNAZIV: TStringField
      DisplayLabel = 'Naziv dokumenta'
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 60
    end
    object sqlOsebniDokumentiDOKUMENT_TIP: TStringField
      DisplayLabel = 'Tip'
      FieldName = 'DOKUMENT_TIP'
      Origin = 'DOKUMENT_TIP'
      Size = 3
    end
  end
  object dsOsebniDokumenti: TDataSource
    DataSet = sqlOsebniDokumenti
    Left = 60
    Top = 86
  end
end
