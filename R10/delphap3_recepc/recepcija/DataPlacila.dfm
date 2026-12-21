inherited dmPlacila: TdmPlacila
  Left = 151
  Top = 149
  Width = 307
  inherited tblPlacila: TFDTable
    BeforePost = tblPlacilaBeforePost
    OnCalcFields = tblPlacilaCalcFields
    OnNewRecord = tblPlacilaNewRecord
    IndexFieldNames = 'REZERVACIJA_ID'
    MasterFields = 'REZERVACIJA_ID'
    Left = 60
    object tblPlacilaNazivtipaplacila: TStringField [4]
      FieldName = 'Naziv tipa placila'
      LookupDataSet = tblTipiPlacil
      LookupKeyFields = 'TIP_PLACILO_ID'
      LookupResultField = 'TIP_PLACILO'
      KeyFields = 'TIP_PLACILO_ID'
      Size = 30
      Lookup = True
    end
    object tblPlacilaNazivpartnerja: TStringField [6]
      FieldName = 'Naziv partnerja'
      Size = 30
      Calculated = True
    end
    inherited tblPlacilaZNESEK: TFloatField
      DisplayFormat = '##,###,##0.00'
      EditFormat = '########.##'
    end
    inherited tblPlacilaNETO_ZNESEK: TFloatField
      DisplayFormat = '##,###,##0.00'
      EditFormat = '########.##'
    end
    inherited tblPlacilaDEVIZNI_ZNESEK: TFloatField
      DisplayFormat = '##,###,##0.00'
      EditFormat = '########.##'
    end
    object tblPlacilaKraticavalute: TStringField [18]
      FieldName = 'Kratica valute'
      LookupDataSet = dmValutaIzbira.sqlValuta
      LookupKeyFields = 'VALUTA_ID'
      LookupResultField = 'OZNAKA'
      KeyFields = 'VALUTA_ID'
      Size = 3
      Lookup = True
    end
  end
  object dsPlacila: TDataSource
    DataSet = tblPlacila
    Left = 124
    Top = 36
  end
  object tblTipiPlacil: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from PLACILO'
      'order by TIP_PLACILO_ID')
    Left = 216
    Top = 36
    object tblTipiPlacilTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'

    end
    object tblTipiPlacilTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'

    end
    object tblTipiPlacilKNJ_SIFRA: TStringField
      FieldName = 'KNJ_SIFRA'

      Size = 15
    end
    object tblTipiPlacilMETODA: TFloatField
      FieldName = 'METODA'

    end
    object tblTipiPlacilTIP_PARTNER: TFloatField
      FieldName = 'TIP_PARTNER'

    end
    object tblTipiPlacilZAVEZANEC: TFloatField
      FieldName = 'ZAVEZANEC'

    end
  end
end
