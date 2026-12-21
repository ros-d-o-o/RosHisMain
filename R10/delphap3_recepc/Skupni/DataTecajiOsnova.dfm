inherited dmTecajiOsnova: TdmTecajiOsnova
  Left = 362
  Top = 385
  object sqlTecaji: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT (NAK_TEC_EFE/EM) as Nakupni, '
      '(NAK_TEC_CEK/EM) as NakupniCek,'
      '(SRE_TEC/EM) as SrednjiBS,'
      '(PRO_TEC_EFE/EM) as Prodajni,'
      '(PRO_TEC_CEK/EM) as ProdajniCek'
      'FROM TECAJ'
      'WHERE'
      'TECAJNICA_ID=:0 AND VALUTA_ID=:1')
    Params.Data = {01000200013000030400000000000000013100030400000000000000}
    Left = 128
    Top = 40
    object sqlTecajiNAKUPNI: TFloatField
      FieldName = 'NAKUPNI'

    end
    object sqlTecajiNAKUPNICEK: TFloatField
      FieldName = 'NAKUPNICEK'

    end
    object sqlTecajiSREDNJIBS: TFloatField
      FieldName = 'SREDNJIBS'

    end
    object sqlTecajiPRODAJNI: TFloatField
      FieldName = 'PRODAJNI'

    end
    object sqlTecajiPRODAJNICEK: TFloatField
      FieldName = 'PRODAJNICEK'

    end
  end
  object tblTecaji: TwwTable
    AfterPost = tblTecajiAfterPost
    OnPostError = tblTecajiPostError
    ConnectionName = 'DBRECEPC'
    TableName = 'TECAJ'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 64
    Top = 40
    object tblTecajiTECAJNICA_ID: TFloatField
      DisplayLabel = 'Teajnica'
      DisplayWidth = 10
      FieldName = 'TECAJNICA_ID'
      Required = True
    end
    object tblTecajiVALUTA_ID: TFloatField
      DisplayLabel = 'Valuta'
      DisplayWidth = 10
      FieldName = 'VALUTA_ID'
      Required = True
    end
    object tblTecajiEM: TFloatField
      DisplayLabel = 'Em'
      DisplayWidth = 10
      FieldName = 'EM'
    end
    object tblTecajiNAK_TEC_EFE: TFloatField
      DisplayLabel = 'Nakupni gotovina'
      DisplayWidth = 10
      FieldName = 'NAK_TEC_EFE'
      DisplayFormat = '###,##0.0000'
    end
    object tblTecajiNAK_TEC_CEK: TFloatField
      DisplayLabel = 'Nakupni eki'
      DisplayWidth = 10
      FieldName = 'NAK_TEC_CEK'
      DisplayFormat = '###,##0.0000'
    end
    object tblTecajiSRE_TEC: TFloatField
      DisplayLabel = 'Srednji BS'
      DisplayWidth = 10
      FieldName = 'SRE_TEC'
      DisplayFormat = '###,##0.0000'
    end
    object tblTecajiPRO_TEC_EFE: TFloatField
      DisplayLabel = 'Prodajni gotovina'
      DisplayWidth = 10
      FieldName = 'PRO_TEC_EFE'
      DisplayFormat = '###,##0.0000'
    end
    object tblTecajiPRO_TEC_CEK: TFloatField
      DisplayLabel = 'Prodajni eki'
      DisplayWidth = 10
      FieldName = 'PRO_TEC_CEK'
      DisplayFormat = '###,##0.0000'
    end
  end
end
