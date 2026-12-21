inherited dmDolocilaOsnova: TdmDolocilaOsnova
  object tblDolocila: TFDTable
    OnNewRecord = tblDolocilaNewRecord
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'REZERVACIJA_ID;DOLOCILO_ID'
    TableName = 'REZERV_DOLOCILA'
    UpdateOptions.UpdateMode = upWhereKeyOnly
    Left = 56
    Top = 40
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
  end
end
