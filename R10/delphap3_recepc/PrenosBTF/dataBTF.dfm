object dmBTF: TdmBTF
  OnCreate = dmBTFCreate
  Left = 363
  Top = 197
  Height = 198
  Width = 334
  object tblPartnerji: TFDTable
    ConnectionName = 'DATKUDO'
    TableName = 'Datkudo'
    Left = 32
    Top = 16
    object tblPartnerjipartner_ID: TIntegerField
      FieldName = 'partner_ID'
    end
    object tblPartnerjinaziv: TStringField
      FieldName = 'naziv'
      Size = 24
    end
    object tblPartnerjinaziv2: TStringField
      FieldName = 'naziv2'
      Size = 24
    end
    object tblPartnerjinaslov: TStringField
      FieldName = 'naslov'
      Size = 24
    end
    object tblPartnerjimesto_posta: TStringField
      FieldName = 'mesto_posta'
      Size = 24
    end
    object tblPartnerjitelefon: TStringField
      FieldName = 'telefon'
      Size = 13
    end
    object tblPartnerjifax: TStringField
      FieldName = 'fax'
      Size = 13
    end
    object tblPartnerjiziro_racun: TStringField
      FieldName = 'ziro_racun'
      Size = 24
    end
    object tblPartnerjisklicna_stevilka: TStringField
      FieldName = 'sklicna_stevilka'
      Size = 24
    end
    object tblPartnerjikontaktna_oseba: TStringField
      FieldName = 'kontaktna_oseba'
      Size = 22
    end
    object tblPartnerjirok_placila: TWordField
      FieldName = 'rok_placila'
    end
    object tblPartnerjitip_partner: TWordField
      FieldName = 'tip_partner'
    end
    object tblPartnerjiopomba: TStringField
      FieldName = 'opomba'
      Size = 24
    end
    object tblPartnerjirabat: TFloatField
      FieldName = 'rabat'
    end
    object tblPartnerjirazno: TStringField
      FieldName = 'razno'
      Size = 4
    end
    object tblPartnerjikonto: TStringField
      FieldName = 'konto'
      Size = 6
    end
    object tblPartnerjivrsta_prometa: TWordField
      FieldName = 'vrsta_prometa'
    end
    object tblPartnerjikonto_kupci: TStringField
      FieldName = 'konto_kupci'
      Size = 6
    end
    object tblPartnerjiVP_kupci: TWordField
      FieldName = 'VP_kupci'
    end
    object tblPartnerjiobmocna_enota: TWordField
      FieldName = 'obmocna_enota'
    end
    object tblPartnerjidrzava: TStringField
      FieldName = 'drzava'
      Size = 15
    end
    object tblPartnerjitip_obracuna: TWordField
      FieldName = 'tip_obracuna'
    end
    object tblPartnerjiprovizija: TFloatField
      FieldName = 'provizija'
    end
    object tblPartnerjiklavzula: TWordField
      FieldName = 'klavzula'
    end
    object tblPartnerjinaziv3: TStringField
      FieldName = 'naziv3'
      Size = 40
    end
    object tblPartnerjinaziv4: TStringField
      FieldName = 'naziv4'
      Size = 40
    end
    object tblPartnerjinaziv5: TStringField
      FieldName = 'naziv5'
      Size = 40
    end
  end
  object dsDatkudo: TDataSource
    DataSet = tblPartnerji
    Left = 100
    Top = 16
  end
  object tblGostje: TFDTable
    ConnectionName = 'DATKUDO'
    TableName = 'mGostje'
    Left = 184
    Top = 16
    object tblGostjeDomaciTuj: TWordField
      FieldName = 'DomaciTuj'
    end
    object tblGostjeGost_id: TIntegerField
      FieldName = 'Gost_id'
    end
    object tblGostjeStalen: TWordField
      FieldName = 'Stalen'
    end
    object tblGostjeImeGosta: TStringField
      FieldName = 'ImeGosta'
      Size = 31
    end
    object tblGostjeSpol: TWordField
      FieldName = 'Spol'
    end
    object tblGostjeDatumRojstva: TDateField
      FieldName = 'DatumRojstva'
    end
    object tblGostjeKrajRojstva: TStringField
      FieldName = 'KrajRojstva'
      Size = 31
    end
    object tblGostjeNaslov: TStringField
      FieldName = 'Naslov'
      Size = 31
    end
    object tblGostjePosta: TStringField
      FieldName = 'Posta'
      Size = 31
    end
    object tblGostjeOpomba: TStringField
      FieldName = 'Opomba'
      Size = 31
    end
    object tblGostjeDrzava_id: TSmallintField
      FieldName = 'Drzava_id'
    end
    object tblGostjeOznakaDrzave: TStringField
      FieldName = 'OznakaDrzave'
      LookupDataSet = tblDrzave
      LookupKeyFields = 'Drzava_ID'
      LookupResultField = 'Oznaka'
      KeyFields = 'Drzava_id'
      Lookup = True
    end
    object tblGostjeListina: TWordField
      FieldName = 'Listina'
    end
    object tblGostjeStevListine: TStringField
      FieldName = 'StevListine'
      Size = 24
    end
    object tblGostjeIzdana: TStringField
      FieldName = 'Izdana'
      Size = 24
    end
    object tblGostjeDatumIzdaje: TDateField
      FieldName = 'DatumIzdaje'
    end
    object tblGostjeDatumVeljavnosti: TDateField
      FieldName = 'DatumVeljavnosti'
    end
    object tblGostjeEMSO: TStringField
      FieldName = 'EMSO'
      Size = 13
    end
    object tblGostjePopust: TStringField
      FieldName = 'Popust'
      Size = 5
    end
    object tblGostjeKrajBivanja: TStringField
      FieldName = 'KrajBivanja'
      Size = 31
    end
    object tblGostjeSporocila: TWordField
      FieldName = 'Sporocila'
    end
    object tblGostjeInteres: TWordField
      FieldName = 'Interes'
    end
  end
  object dsGostje: TDataSource
    DataSet = tblGostje
    Left = 252
    Top = 20
  end
  object tblDrzave: TFDTable
    ConnectionName = 'DATKUDO'
    TableName = 'mSifrant'
    Left = 184
    Top = 80
    object tblDrzaveDrzava_ID: TSmallintField
      FieldName = 'Drzava_ID'
    end
    object tblDrzaveOznaka: TStringField
      FieldName = 'Oznaka'
      Size = 11
    end
    object tblDrzaveOpis: TStringField
      FieldName = 'Opis'
      Size = 31
    end
  end
end
