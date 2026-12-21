inherited dmDolocilaOsnova: TdmDolocilaOsnova
  Width = 389
  object tblDolocila: TClientDataSet
    Aggregates = <>
    IndexFieldNames = 'REZERVACIJA_ID;DOLOCILO_ID'
    Params = <>
    ProviderName = 'ProviderDolocila'
    Left = 78
    Top = 36
    object tblDolocilaREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      Required = True
    end
    object tblDolocilaDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
      Required = True
    end
    object tblDolocilaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblDolocilaDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblDolocilaDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblDolocilaPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object tblDolocilaPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object tblDolocilaGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object tblDolocilaALI_ZASEDA_LEZ: TStringField
      FieldName = 'ALI_ZASEDA_LEZ'
      Size = 1
    end
    object tblDolocilaVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
    end
    object tblDolocilaTIP_PROSTORA: TFloatField
      FieldName = 'TIP_PROSTORA'
    end
    object tblDolocilaTIP_OBROK_P: TStringField
      FieldName = 'TIP_OBROK_P'
      Size = 1
    end
    object tblDolocilaTIP_OBROK_O: TStringField
      FieldName = 'TIP_OBROK_O'
      Size = 1
    end
    object tblDolocilaTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
    end
    object tblDolocilaPOPUST_ZNES: TFloatField
      FieldName = 'POPUST_ZNES'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblDolocilaPOP_VALUTA_ID: TFloatField
      FieldName = 'POP_VALUTA_ID'
    end
    object tblDolocilaAKONTACIJA: TFloatField
      FieldName = 'AKONTACIJA'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '########.##'
    end
    object tblDolocilaAKONT_VALUTA_ID: TFloatField
      FieldName = 'AKONT_VALUTA_ID'
    end
    object tblDolocilaDATUM_AKONT: TDateTimeField
      FieldName = 'DATUM_AKONT'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblDolocilaTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object tblDolocilaKOLIKO_SOB: TFloatField
      FieldName = 'KOLIKO_SOB'
    end
    object tblDolocilaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object tblDolocilaOPOMBA: TStringField
      DisplayWidth = 255
      FieldName = 'OPOMBA'
      Size = 255
    end
    object tblDolocilaNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object tblDolocilaKOLIKO_OSEB: TFloatField
      FieldName = 'KOLIKO_OSEB'
    end
    object tblDolocilaKORISTI_OSEB: TFloatField
      FieldName = 'KORISTI_OSEB'
    end
    object tblDolocilaSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object tblDolocilaSPOL: TStringField
      FieldName = 'SPOL'
      Size = 1
    end
    object tblDolocilaTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
    end
    object tblDolocilaDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object tblDolocilaOBROKI: TStringField
      FieldName = 'OBROKI'
      Size = 3
    end
    object tblDolocilaDATUM_UPDATE: TDateTimeField
      FieldName = 'DATUM_UPDATE'
    end
    object tblDolocilaOPOMBA_Z: TStringField
      FieldName = 'OPOMBA_Z'
      Size = 150
    end
    object tblDolocilaURA_PRIHODA: TDateTimeField
      FieldName = 'URA_PRIHODA'
    end
    object tblDolocilaDIETA: TStringField
      FieldName = 'DIETA'
      Size = 1
    end
    object tblDolocilaFLAMBE: TStringField
      FieldName = 'FLAMBE'
      Size = 1
    end
    object tblDolocilaKOLIKO_OTROK: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KOLIKO_OTROK'
    end
    object tblDolocilaPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
    end
    object tblDolocilaPOPUST_PROC: TFloatField
      FieldName = 'POPUST_PROC'
      DisplayFormat = '##0.00'
      EditFormat = '##0.00'
    end
    object tblDolocilaTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
    end
    object tblDolocilaNAC_OBR_TT: TFloatField
      FieldName = 'NAC_OBR_TT'
    end
    object tblDolocilaSTATUS_GOSTA: TStringField
      FieldName = 'STATUS_GOSTA'
      Size = 3
    end
    object tblDolocilaOSEBA_ID_STAT: TFloatField
      FieldName = 'OSEBA_ID_STAT'
    end
    object tblDolocilaKOLIKO_OTROK_1: TFloatField
      FieldName = 'KOLIKO_OTROK_1'
    end
    object tblDolocilaPOPUST_ID_1: TFloatField
      FieldName = 'POPUST_ID_1'
    end
    object tblDolocilaPOPUST_PROC_1: TFloatField
      FieldName = 'POPUST_PROC_1'
    end
    object tblDolocilaKOLIKO_OTROK_2: TFloatField
      FieldName = 'KOLIKO_OTROK_2'
    end
    object tblDolocilaPOPUST_ID_2: TFloatField
      FieldName = 'POPUST_ID_2'
    end
    object tblDolocilaPOPUST_PROC_2: TFloatField
      FieldName = 'POPUST_PROC_2'
    end
    object tblDolocilaTEL: TStringField
      FieldName = 'TEL'
      Size = 50
    end
    object tblDolocilaFAX: TStringField
      FieldName = 'FAX'
      Size = 50
    end
    object tblDolocilaEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 50
    end
    object tblDolocilaSTATUS_D: TStringField
      FieldName = 'STATUS_D'
      Size = 1
    end
    object tblDolocilaDAT_OPCIJA: TDateTimeField
      FieldName = 'DAT_OPCIJA'
    end
    object tblDolocilaPROMO_KODA: TStringField
      FieldName = 'PROMO_KODA'
      Size = 30
    end
    object tblDolocilaPOPUST_ZNES_1: TFloatField
      FieldName = 'POPUST_ZNES_1'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblDolocilaPOPUST_ZNES_2: TFloatField
      FieldName = 'POPUST_ZNES_2'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblDolocilaDATUM_1: TDateTimeField
      FieldName = 'DATUM_1'
    end
    object tblDolocilaDATUM_2: TDateTimeField
      FieldName = 'DATUM_2'
    end
    object tblDolocilaDATUM_3: TDateTimeField
      FieldName = 'DATUM_3'
    end
    object tblDolocilaOPOMBA2: TStringField
      FieldName = 'OPOMBA2'
      Size = 1000
    end
    object tblDolocilaOPOMBA_G: TStringField
      FieldName = 'OPOMBA_G'
      Size = 1000
    end
    object tblDolocilaOPOMBA_Z2: TStringField
      FieldName = 'OPOMBA_Z2'
      Size = 1000
    end
    object tblDolocilaNAC_OBR_PRIJAVNINA: TFloatField
      FieldName = 'NAC_OBR_PRIJAVNINA'
    end
    object tblDolocilaSTAROST_1: TFloatField
      Alignment = taLeftJustify
      FieldName = 'STAROST_1'
    end
    object tblDolocilaSTAROST_2: TFloatField
      Alignment = taLeftJustify
      FieldName = 'STAROST_2'
    end
    object tblDolocilaSTAROST_3: TFloatField
      Alignment = taLeftJustify
      FieldName = 'STAROST_3'
    end
    object tblDolocilaVERZIJA: TStringField
      FieldName = 'VERZIJA'
      Size = 3
    end
    object tblDolocilaNAR_PARTNER_ID: TFloatField
      FieldName = 'NAR_PARTNER_ID'
      Origin = 'NAR_PARTNER_ID'
    end
    object tblDolocilaDATUM_CREATE: TDateTimeField
      FieldName = 'DATUM_CREATE'
    end
  end
  object sqlDDolocila: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'REZERVACIJA_ID;DOLOCILO_ID'
    SQL.Strings = (
      
        'SELECT * FROM REZERV_DOLOCILA WHERE REZERVACIJA_ID=:TekocaRezerv' +
        'acija')
    Left = 288
    Top = 42
    ParamData = <
      item
        Name = 'TekocaRezervacija'
        DataType = ftInteger
        ParamType = ptInput
        Value = '0'
      end>
    object sqlDDolocilaREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object sqlDDolocilaDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object sqlDDolocilaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
      ProviderFlags = [pfInUpdate]
    end
    object o: TDateTimeField
      FieldName = 'DATUM_KON'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaGOST_ID: TFloatField
      FieldName = 'GOST_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlDDolocilaALI_ZASEDA_LEZ: TStringField
      FieldName = 'ALI_ZASEDA_LEZ'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlDDolocilaVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaTIP_PROSTORA: TFloatField
      FieldName = 'TIP_PROSTORA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaKOLIKO_SOB: TFloatField
      FieldName = 'KOLIKO_SOB'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaKOLIKO_OSEB: TFloatField
      FieldName = 'KOLIKO_OSEB'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaKORISTI_OSEB: TFloatField
      FieldName = 'KORISTI_OSEB'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaTIP_OBROK_P: TStringField
      FieldName = 'TIP_OBROK_P'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlDDolocilaTIP_OBROK_O: TStringField
      FieldName = 'TIP_OBROK_O'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlDDolocilaTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaPOPUST_PROC: TFloatField
      FieldName = 'POPUST_PROC'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaPOPUST_ZNES: TFloatField
      FieldName = 'POPUST_ZNES'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaPOP_VALUTA_ID: TFloatField
      FieldName = 'POP_VALUTA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaAKONTACIJA: TFloatField
      FieldName = 'AKONTACIJA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaAKONT_VALUTA_ID: TFloatField
      FieldName = 'AKONT_VALUTA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaDATUM_AKONT: TDateTimeField
      FieldName = 'DATUM_AKONT'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaOPOMBA: TStringField
      FieldName = 'OPOMBA'
      ProviderFlags = [pfInUpdate]
      Size = 255
    end
    object sqlDDolocilaSTATUS: TStringField
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlDDolocilaSPOL: TStringField
      FieldName = 'SPOL'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlDDolocilaDATUM_UPDATE: TDateTimeField
      FieldName = 'DATUM_UPDATE'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaOBROKI: TStringField
      FieldName = 'OBROKI'
      ProviderFlags = [pfInUpdate]
      Size = 3
    end
    object sqlDDolocilaOPOMBA_Z: TStringField
      FieldName = 'OPOMBA_Z'
      ProviderFlags = [pfInUpdate]
      Size = 150
    end
    object sqlDDolocilaURA_PRIHODA: TDateTimeField
      FieldName = 'URA_PRIHODA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaDIETA: TStringField
      FieldName = 'DIETA'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlDDolocilaFLAMBE: TStringField
      FieldName = 'FLAMBE'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlDDolocilaKOLIKO_OTROK: TFloatField
      FieldName = 'KOLIKO_OTROK'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaNAC_OBR_TT: TFloatField
      FieldName = 'NAC_OBR_TT'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaSTATUS_GOSTA: TStringField
      FieldName = 'STATUS_GOSTA'
      ProviderFlags = [pfInUpdate]
      Size = 3
    end
    object sqlDDolocilaKORISTI_ZDR: TFloatField
      FieldName = 'KORISTI_ZDR'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaOSEBA_ID_STAT: TFloatField
      FieldName = 'OSEBA_ID_STAT'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaKOLIKO_OTROK_1: TFloatField
      FieldName = 'KOLIKO_OTROK_1'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaPOPUST_ID_1: TFloatField
      FieldName = 'POPUST_ID_1'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaPOPUST_PROC_1: TFloatField
      FieldName = 'POPUST_PROC_1'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaKOLIKO_OTROK_2: TFloatField
      FieldName = 'KOLIKO_OTROK_2'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaPOPUST_ID_2: TFloatField
      FieldName = 'POPUST_ID_2'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaPOPUST_PROC_2: TFloatField
      FieldName = 'POPUST_PROC_2'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaTEL: TStringField
      FieldName = 'TEL'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlDDolocilaFAX: TStringField
      FieldName = 'FAX'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlDDolocilaEMAIL: TStringField
      FieldName = 'EMAIL'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlDDolocilaSTATUS_D: TStringField
      FieldName = 'STATUS_D'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlDDolocilaDAT_OPCIJA: TDateTimeField
      FieldName = 'DAT_OPCIJA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaPROMO_KODA: TStringField
      FieldName = 'PROMO_KODA'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlDDolocilaPOPUST_ZNES_1: TFloatField
      FieldName = 'POPUST_ZNES_1'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaPOPUST_ZNES_2: TFloatField
      FieldName = 'POPUST_ZNES_2'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaDATUM_1: TDateTimeField
      FieldName = 'DATUM_1'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaDATUM_2: TDateTimeField
      FieldName = 'DATUM_2'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaDATUM_3: TDateTimeField
      FieldName = 'DATUM_3'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaOPOMBA2: TStringField
      FieldName = 'OPOMBA2'
      Origin = 'OPOMBA2'
      ProviderFlags = [pfInUpdate]
      Size = 1000
    end
    object sqlDDolocilaOPOMBA_G: TStringField
      FieldName = 'OPOMBA_G'
      Origin = 'OPOMBA_G'
      ProviderFlags = [pfInUpdate]
      Size = 1000
    end
    object sqlDDolocilaOPOMBA_Z2: TStringField
      FieldName = 'OPOMBA_Z2'
      Origin = 'OPOMBA_Z2'
      ProviderFlags = [pfInUpdate]
      Size = 1000
    end
    object sqlDDolocilaNAC_OBR_PRIJAVNINA: TFloatField
      FieldName = 'NAC_OBR_PRIJAVNINA'
      Origin = 'NAC_OBR_PRIJAVNINA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaSTAROST_1: TFloatField
      FieldName = 'STAROST_1'
      Origin = 'STAROST_1'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaSTAROST_2: TFloatField
      FieldName = 'STAROST_2'
      Origin = 'STAROST_2'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaSTAROST_3: TFloatField
      FieldName = 'STAROST_3'
      Origin = 'STAROST_3'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaVERZIJA: TStringField
      FieldName = 'VERZIJA'
      ProviderFlags = [pfInUpdate]
      Size = 3
    end
    object sqlDDolocilaNAR_PARTNER_ID: TFloatField
      FieldName = 'NAR_PARTNER_ID'
      Origin = 'NAR_PARTNER_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlDDolocilaDATUM_CREATE: TDateTimeField
      FieldName = 'DATUM_CREATE'
      Origin = 'DATUM_CREATE'
      ProviderFlags = [pfInUpdate]
    end
  end
  object ProviderDolocila: TDataSetProvider
    DataSet = sqlDDolocila
    Left = 180
    Top = 38
  end
end
