object dmPremestitve: TdmPremestitve
  Left = 389
  Top = 92
  Height = 216
  Width = 215
  object sqlPremestitve: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DISTINCT PRIJAVA_ID FROM PREMESTITEV '
      'WHERE '
      'PROSTOR_ID=:0  AND'
      'DAT_KON >= SYSDATE-10 AND'
      'STATUS ='#39'A'#39' AND'
      'PRIJAVLJEN='#39'D'#39
      '')
    Params.Data = {01000100013000030400611B00000001}
    Left = 64
    Top = 8
    object sqlPremestitvePRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'

    end
  end
  object sqlPrijave: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DISTINCT GOST_ID FROM PRIJAVA'
      'WHERE '
      'PRIJAVA_ID=:0 AND'
      'PRIJAVLJEN='#39'D'#39)
    Params.Data = {01000100013000030400000000000000}
    Left = 64
    Top = 64
  end
  object sqlGosti: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT NAZIV, GOST_ID, OPOMBA FROM GOST'
      'WHERE '
      'GOST_ID IN '
      '(SELECT DISTINCT GOST_ID FROM PRIJAVA'
      'WHERE '
      'PRIJAVA_ID>=:0  AND '
      'PRIJAVA_ID<=:1  AND'
      'PRIJAVLJEN='#39'D'#39')'
      '')
    Params.Data = {010002000130000304004E06000000010131000304004F0600000001}
    Left = 64
    Top = 120
  end
  object dsGosti: TDataSource
    DataSet = sqlGosti
    Left = 128
    Top = 120
  end
  object dsPremestitve: TDataSource
    DataSet = sqlPremestitve
    Left = 136
    Top = 16
  end
  object dsPrijave: TDataSource
    DataSet = sqlPrijave
    Left = 136
    Top = 64
  end
end
