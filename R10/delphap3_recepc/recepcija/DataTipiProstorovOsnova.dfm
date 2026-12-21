object dmTipiProstorovOsnova: TdmTipiProstorovOsnova
  OnCreate = dmTipiProstorovOsnovaCreate
  Left = 201
  Top = 105
  Height = 150
  Width = 215
  object tblTipiProstorov: TFDTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'VRSTA_PROSTORA;TIP_PROSTOR_ID'
    TableName = 'TIP_PROSTOR'
    Left = 72
    Top = 36
  end
end
