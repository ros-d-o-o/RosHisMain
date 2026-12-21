object dmIzbiraPartnerja: TdmIzbiraPartnerja
  OnCreate = dmIzbiraPartnerjaCreate
  Left = 200
  Top = 108
  Height = 150
  Width = 215
  object sqlIzbiraPartnerja: TFDQuery
    ConnectionName = 'SKUPNI'
    Params.Data = {0100010009504152544E45524F440001020030000000}
    SQL.Strings = (
      'SELECT PARTNER."NAZIV" , PARTNER."NAS_ULICA" , '
      ' PARTNER."POSTA_ID" , '
      ' PARTNER."NAZIVPOSTA" , PARTNER."TEL" , '
      ' PARTNER."FAX" , PARTNER."KON_OSEBA" , '
      ' PARTNER."PARTNER_ID"'
      'FROM "PARTNER" PARTNER'
      'WHERE ( PARTNER."NAZIV" >= :PARTNEROD )'
      'ORDER BY'
      ' PARTNER."NAZIV"')
    Left = 40
    Top = 40
    object sqlIzbiraPartnerjaPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlIzbiraPartnerjaNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 40
    end
    object sqlIzbiraPartnerjaNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object sqlIzbiraPartnerjaPOSTA_ID: TStringField
      FieldName = 'POSTA_ID'
      Size = 9
    end
    object sqlIzbiraPartnerjaNAZIVPOSTA: TStringField
      FieldName = 'NAZIVPOSTA'
      Size = 30
    end
    object sqlIzbiraPartnerjaTEL: TStringField
      FieldName = 'TEL'
      Size = 15
    end
    object sqlIzbiraPartnerjaFAX: TStringField
      FieldName = 'FAX'
      Size = 15
    end
    object sqlIzbiraPartnerjaKON_OSEBA: TStringField
      FieldName = 'KON_OSEBA'
      Size = 40
    end
  end
  object dsIzbiraPartnerja: TDataSource
    DataSet = sqlIzbiraPartnerja
    Left = 140
    Top = 40
  end
end
