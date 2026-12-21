object dmHotel: TdmHotel
  OnCreate = dmHotelCreate
  Left = 423
  Top = 138
  Height = 150
  Width = 215
  object Ime_SQL: TFDQuery
    ConnectionName = 'DBRECEPC'
    Left = 48
    Top = 16
  end
  object Knizi_SQL: TFDQuery
    ConnectionName = 'DBRECEPC'
    Left = 136
    Top = 48
  end
end
