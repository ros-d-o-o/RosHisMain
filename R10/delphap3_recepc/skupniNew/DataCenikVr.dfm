inherited dmCenikVr: TdmCenikVr
  Left = 343
  Top = 243
  Height = 149
  Width = 308
  object sqlCenikVr: TFDQuery
    BeforeOpen = sqlCenikVrBeforeOpen
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT *  FROM CENIKVR'
      'WHERE CENIK_ID=:Cenik ')
    Params.Data = {010001000543656E696B00030400000000000000}
    Left = 216
    Top = 40
  end
  object ProviderCenikVr: TProvider
    DataSet = sqlCenikVr
    Left = 152
    Top = 40
  end
  object dsCenikVr: TwwDataSource
    DataSet = tblCenikVr
    Left = 88
    Top = 40
  end
  object tblCenikVr: TwwClientDataSet
    ProviderName = 'ProviderCenikVr'
    AfterPost = tblCenikVrAfterPost
    AfterDelete = tblCenikVrAfterDelete
    OnNewRecord = tblCenikVrNewRecord
    OnReconcileError = tblCenikVrReconcileError
    ValidateWithMask = True
    Left = 32
    Top = 40
    object tblCenikVrNIVO4_ID: TFloatField
      DisplayLabel = 'Nivo 4'
      DisplayWidth = 9
      FieldName = 'NIVO4_ID'
    end
    object tblCenikVrNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 40
      FieldName = 'NAZIV'
      Size = 50
    end
    object tblCenikVrEm: TIntegerField
      DisplayWidth = 4
      FieldName = 'Em'
      LookupDataSet = dmNivo4.tblNivo4
      LookupKeyFields = 'NIVO4_ID'
      LookupResultField = 'ENOTA_MERE_ID'
      KeyFields = 'NIVO4_ID'
      ReadOnly = True
      Lookup = True
    end
    object tblCenikVrNazivem: TStringField
      DisplayWidth = 10
      FieldName = 'Naziv em'
      LookupDataSet = dmNivo4.tblNivo4
      LookupKeyFields = 'NIVO4_ID'
      LookupResultField = 'Naziv EM'
      KeyFields = 'NIVO4_ID'
      ReadOnly = True
      Size = 10
      Lookup = True
    end
    object tblCenikVrCENA1: TFloatField
      DisplayLabel = 'Cena 1'
      DisplayWidth = 10
      FieldName = 'CENA1'
      DisplayFormat = '#,###,###,##0.00'
      EditFormat = '########.##'
    end
    object tblCenikVrCENA2: TFloatField
      DisplayLabel = 'Cena 2'
      DisplayWidth = 10
      FieldName = 'CENA2'
      DisplayFormat = '#,###,###,##0.00'
      EditFormat = '########.##'
    end
    object tblCenikVrPLU: TFloatField
      DisplayLabel = 'Plu'
      DisplayWidth = 5
      FieldName = 'PLU'
    end
    object tblCenikVrTARIFA_ID: TFloatField
      DisplayLabel = 'Tarifa'
      DisplayWidth = 4
      FieldName = 'TARIFA_ID'
    end
    object tblCenikVrnazivtarife: TStringField
      DisplayWidth = 20
      FieldName = 'naziv tarife'
      LookupDataSet = dmNivo4.tblNivo4
      LookupKeyFields = 'NIVO4_ID'
      LookupResultField = 'Naziv Tarife'
      KeyFields = 'NIVO4_ID'
      Lookup = True
    end
    object tblCenikVrReceptura: TIntegerField
      DisplayWidth = 9
      FieldName = 'Receptura'
      LookupDataSet = dmNivo4.tblNivo4
      LookupKeyFields = 'NIVO4_ID'
      LookupResultField = 'SIFRA_RECEPTURE'
      KeyFields = 'NIVO4_ID'
      ReadOnly = True
      Lookup = True
    end
    object tblCenikVrNAZIV_ZA_RAC: TStringField
      DisplayLabel = 'Kratek naziv'
      DisplayWidth = 20
      FieldName = 'NAZIV_ZA_RAC'
      Visible = False
    end
    object tblCenikVrCENIK_ID: TFloatField
      DisplayLabel = 'Cenik'
      FieldName = 'CENIK_ID'
      Visible = False
    end
    object tblCenikVrVALUTA1_ID: TFloatField
      DisplayLabel = 'Valuta1'
      FieldName = 'VALUTA1_ID'
      Visible = False
    end
    object tblCenikVrVALUTA2_ID: TFloatField
      DisplayLabel = 'Valuta 2'
      FieldName = 'VALUTA2_ID'
      Visible = False
    end
    object tblCenikVrSTROSKOVNO_ID: TFloatField
      DisplayLabel = 'Strm'
      FieldName = 'STROSKOVNO_ID'
      Visible = False
    end
    object tblCenikVrDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DATUM'
      Visible = False
    end
  end
end
