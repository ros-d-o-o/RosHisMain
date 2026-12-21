object dmValutaIzbira: TdmValutaIzbira
  OldCreateOrder = True
  OnCreate = dmValutaIzbiraCreate
  Height = 130
  Width = 186
  object sqlValuta: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select VALUTA_ID, OZNAKA, NAZIV, EM'
      'from VALUTA'
      'order by VALUTA_ID')
    ValidateWithMask = True
    Left = 42
    Top = 30
  end
  object dsValuta: TwwDataSource
    DataSet = sqlValuta
    Left = 108
    Top = 30
  end
end
