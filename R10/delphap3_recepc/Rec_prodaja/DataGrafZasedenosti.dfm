object dmGrafZasedenosti: TdmGrafZasedenosti
  Left = 200
  Top = 108
  Height = 150
  Width = 215
  object sqlZasedenost: TFDQuery
    ConnectionName = 'DBLOKALNO'
    SQL.Strings = (
      'SELECT DATUM,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) ) Rezervirano,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) Zasedeno,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) Potrjeno,'
      '( SUM(ZAKUPLJENO) ) Zakupljeno,'
      '( SUM(KAPACITETA) ) Kapaciteta,'
      '( SUM(KAPACITETA)*1.1 ) Owerbooking'
      'FROM INVERTI'
      
        'WHERE PROSTOR_ID = 0 AND DATUM >=:D_Od AND DATUM <=:D_Do AND OBR' +
        'AT_ID = :Obr'
      'GROUP BY DATUM')
    Params.Data = {
      0100030004445F4F64000B080000003A7206A9CC42000104445F446F000B0800
      0000625825A9CC420001034F627200030400010000000001}
    Left = 88
    Top = 40
  end
end
