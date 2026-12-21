inherited dmTecaji: TdmTecaji
  Left = 416
  Top = 343
  inherited sqlTecaji: TFDQuery
    Left = 152
  end
  inherited tblTecaji: TwwTable
    IndexFieldNames = 'TECAJNICA_ID'
    MasterFields = 'TECAJNICA_ID'
    MasterSource = dmTecajnica.dsTecajnica
    Left = 32
  end
  object dsTecaji: TwwDataSource
    DataSet = tblTecaji
    Left = 88
    Top = 40
  end
end
