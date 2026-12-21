inherited dmPlacilaOsnova: TdmPlacilaOsnova
  object tblPlacila: TFDTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'RACUN_ID;RACUN_ZAP;POZICIJA'
    TableName = 'RACUNI_PLACILA'
    Left = 52
    Top = 36
    object tblPlacilaRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object tblPlacilaRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object tblPlacilaPOZICIJA: TFloatField
      FieldName = 'POZICIJA'
    end
    object tblPlacilaTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object tblPlacilaPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object tblPlacilaSTEVILKA: TStringField
      FieldName = 'STEVILKA'
      Size = 30
    end
    object tblPlacilaZNESEK: TFloatField
      FieldName = 'ZNESEK'
    end
    object tblPlacilaNETO_ZNESEK: TFloatField
      FieldName = 'NETO_ZNESEK'
    end
    object tblPlacilaPROVIZIJA: TFloatField
      FieldName = 'PROVIZIJA'
    end
    object tblPlacilaSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object tblPlacilaDATUM_PLAC: TDateTimeField
      FieldName = 'DATUM_PLAC'
    end
    object tblPlacilaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblPlacilaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object tblPlacilaREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object tblPlacilaDEVIZNI_ZNESEK: TFloatField
      FieldName = 'DEVIZNI_ZNESEK'
    end
    object tblPlacilaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object tblPlacilaDATUM_UPDATE: TDateTimeField
      FieldName = 'DATUM_UPDATE'
    end
  end
end
