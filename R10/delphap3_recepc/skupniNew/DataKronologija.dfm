inherited dmKronologija: TdmKronologija
  Left = 428
  Top = 202
  Height = 180
  Width = 264
  inherited tblAi: TFDQuery
    ConnectionName = 'dbKronolog'
    Left = 96
    Top = 88
  end
  object SQL_Kronologija: TFDQuery
    ConnectionName = 'dbKronolog'
    SQL.Strings = (
      'insert into KRONOLOGIJA'
      '  (KRONOLOG_AI,OBRAT_ID, DATUM_URA, OSEBA_ID, OPIS_OPERACIJE)'
      'values'
      
        '  (:KRONOLOG_AI,:OBRAT_ID, :DATUM_URA, :OSEBA_ID, :OPIS_OPERACIJ' +
        'E)')
    Params.Data = {
      010005000B4B524F4E4F4C4F475F414900030400000000000000084F42524154
      5F49440003040000000000000009444154554D5F555241000B080000002C845D
      40CB420000084F534542415F4944000304000000000000000E4F5049535F4F50
      45524143494A450001020030000000}
    Left = 48
    Top = 32
  end
  object SQL_kron_last: TFDQuery
    ConnectionName = 'dbKronolog'
    SQL.Strings = (
      'select MAX(KRONOLOG_AI) as ZadnjiAI from KRONOLOGIJA')
    Left = 144
    Top = 32
    object SQL_kron_lastZADNJIAI: TFloatField
      FieldName = 'ZADNJIAI'
    end
  end
end
