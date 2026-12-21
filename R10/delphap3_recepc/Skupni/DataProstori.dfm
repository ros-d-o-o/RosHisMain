inherited dmProstori: TdmProstori
  Left = 531
  Top = 119
  inherited tblProstori: TwwTable
    Left = 40
  end
  object dsProstori: TwwDataSource
    DataSet = tblProstori
    Left = 120
    Top = 40
  end
  object SQLProstori: TFDQuery
    ConnectionName = 'DBRECEPC'
    ValidateWithMask = True
    Left = 80
    Top = 8
  end
end
