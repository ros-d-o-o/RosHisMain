object dmImena: TdmImena
  OldCreateOrder = True
  OnCreate = dmImenaCreate
  Height = 150
  Width = 215
  object tblVrsteStoritev: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select VRSTA_STORITVE, NAZIV from VRSTA_STORITVE'
      'where VRSTA_STORITVE<>99'
      'order by VRSTA_STORITVE')
    Left = 84
    Top = 30
  end
end
