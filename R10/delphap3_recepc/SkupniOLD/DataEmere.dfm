inherited dmEMere: TdmEMere
  Left = 325
  Top = 233
  inherited tblEMere: TwwTable
    AfterPost = tblEMereAfterPost
    OnNewRecord = tblEMereNewRecord
    Left = 32
  end
  object dsEMere: TwwDataSource
    DataSet = tblEMere
    Left = 144
    Top = 24
  end
  object sqlMax: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT MAX(EMERE_ID) AS ZADNJI_ID FROM EMEREDAT'
      '')
    ValidateWithMask = True
    Left = 80
    Top = 64
    object sqlMaxZADNJI_ID: TFloatField
      FieldName = 'ZADNJI_ID'

    end
  end
end
