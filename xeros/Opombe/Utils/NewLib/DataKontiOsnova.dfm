inherited dmKontiOsnova: TdmKontiOsnova
  object tblKonti: TFDTable
    ConnectionName = 'FINANCNO'
    TableName = 'konti'
    Left = 56
    Top = 32
    object tblKontiSifrakonta: TStringField
      FieldName = 'Sifra konta'
      Size = 6
    end
    object tblKontiNazivkonta: TStringField
      FieldName = 'Naziv konta'
      Size = 30
    end
    object tblKontiVrstaanalitike: TStringField
      FieldName = 'Vrsta analitike'
      Size = 2
    end
    object tblKontiValuta: TStringField
      FieldName = 'Valuta'
      Size = 3
    end
    object tblKontiNacinotvoritve: TSmallintField
      FieldName = 'Nacin otvoritve'
    end
    object tblKontiStranknjizenja: TStringField
      FieldName = 'Stran knjizenja'
      Size = 1
    end
    object tblKontiSTRMsevnasa: TStringField
      FieldName = 'STRM se vnasa'
      Size = 1
    end
  end
end
