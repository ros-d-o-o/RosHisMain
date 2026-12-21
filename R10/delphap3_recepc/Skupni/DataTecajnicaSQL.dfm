inherited dmTecajiSQL: TdmTecajiSQL
  Left = 361
  Top = 185
  object sqlTecaji: TFDQuery
    ConnectionName = 'SKUPNI'
    SQL.Strings = (
      'SELECT TECAJNICA_ID, VALUTA_ID, EM, NAK_TEC_EFE, NAK_TEC_CEK,'
      'SRE_TEC, PRO_TEC_EFE, PRO_TEC_CEK'
      'FROM TECAJ'
      
        'WHERE TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) as MaxT FROM TECAJN' +
        'ICA'
      'WHERE DAT_VELJ_OD <=SYSDATE)')
    ValidateWithMask = True
    Left = 32
    Top = 72
  end
end
