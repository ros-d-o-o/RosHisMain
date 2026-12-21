object dmRecProdaja: TdmRecProdaja
  OnCreate = dmRecProdajaCreate
  Left = 200
  Top = 108
  Height = 218
  Width = 283
  object tblInverti_btf: TFDTable
    ConnectionName = 'RECEPC_PROD'
    TableName = 'MINVERT'
    Left = 32
    Top = 24
    object tblInverti_btfOBRAT_ID: TSmallintField
      FieldName = 'OBRAT_ID'
    end
    object tblInverti_btfSKUPINA_ID: TSmallintField
      FieldName = 'SKUPINA_ID'
    end
    object tblInverti_btfTIP_PROSTOR_ID: TSmallintField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object tblInverti_btfPROSTOR_ID: TSmallintField
      FieldName = 'PROSTOR_ID'
    end
    object tblInverti_btfLETO: TSmallintField
      FieldName = 'LETO'
    end
    object tblInverti_btfKAPACITETA: TSmallintField
      FieldName = 'KAPACITETA'
    end
    object tblInverti_btfZASEDENO: TStringField
      FieldName = 'ZASEDENO'
      Size = 366
    end
    object tblInverti_btfKAPACITETA_L: TSmallintField
      FieldName = 'KAPACITETA_L'
    end
    object tblInverti_btfZASEDENO_LM: TStringField
      FieldName = 'ZASEDENO_LM'
      Size = 366
    end
    object tblInverti_btfZASEDENO_LZ: TStringField
      FieldName = 'ZASEDENO_LZ'
      Size = 366
    end
    object tblInverti_btfZASEDENO_ZAKUP: TStringField
      FieldName = 'ZASEDENO_ZAKUP'
      Size = 366
    end
  end
  object tblInverti_db: TFDTable
    ConnectionName = 'DBLOKALNO'
    TableName = 'INVERTI.db'
    Left = 128
    Top = 24
    object tblInverti_dbKLJUCNO_POLJE: TFloatField
      FieldName = 'KLJUCNO_POLJE'
    end
    object tblInverti_dbOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblInverti_dbTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object tblInverti_dbPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object tblInverti_dbDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object tblInverti_dbKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
    end
    object tblInverti_dbZASEDENO: TFloatField
      FieldName = 'ZASEDENO'
    end
    object tblInverti_dbKAPACITETA_L: TFloatField
      FieldName = 'KAPACITETA_L'
    end
    object tblInverti_dbZASEDENO_M: TFloatField
      FieldName = 'ZASEDENO_M'
    end
    object tblInverti_dbZASEDENO_Z: TFloatField
      FieldName = 'ZASEDENO_Z'
    end
    object tblInverti_dbREZERVIRANO: TFloatField
      FieldName = 'REZERVIRANO'
    end
    object tblInverti_dbREZERVIRANO_M: TFloatField
      FieldName = 'REZERVIRANO_M'
    end
    object tblInverti_dbREZERVIRANO_Z: TFloatField
      FieldName = 'REZERVIRANO_Z'
    end
    object tblInverti_dbPOTRJENO: TFloatField
      FieldName = 'POTRJENO'
    end
    object tblInverti_dbPOTRJENO_M: TFloatField
      FieldName = 'POTRJENO_M'
    end
    object tblInverti_dbPOTRJENO_Z: TFloatField
      FieldName = 'POTRJENO_Z'
    end
    object tblInverti_dbZAKUPLJENO: TFloatField
      FieldName = 'ZAKUPLJENO'
    end
  end
  object tblRezervacija: TFDTable
    ConnectionName = 'RECEPC_PROD'
    TableName = 'MREZERV'
    Left = 32
    Top = 104
    object tblRezervacijaOBRAT_ID: TSmallintField
      FieldName = 'OBRAT_ID'
    end
    object tblRezervacijaODJAVA: TWordField
      FieldName = 'ODJAVA'
    end
    object tblRezervacijaREZERVACIJA_ID: TIntegerField
      FieldName = 'REZERVACIJA_ID'
    end
    object tblRezervacijaSTATUS: TWordField
      FieldName = 'STATUS'
    end
    object tblRezervacijaDATUM: TDateField
      FieldName = 'DATUM'
    end
    object tblRezervacijaPARTNER_ID: TIntegerField
      FieldName = 'PARTNER_ID'
    end
    object tblRezervacijaPOGODBA_ID: TIntegerField
      FieldName = 'POGODBA_ID'
    end
    object tblRezervacijaOSEBA: TStringField
      FieldName = 'OSEBA'
      Size = 31
    end
    object tblRezervacijaNASLOV: TStringField
      FieldName = 'NASLOV'
      Size = 31
    end
    object tblRezervacijaPOSTA: TStringField
      FieldName = 'POSTA'
      Size = 31
    end
    object tblRezervacijaSPREJEL: TSmallintField
      FieldName = 'SPREJEL'
    end
    object tblRezervacijaOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 30
    end
    object tblRezervacijaSPOL: TWordField
      FieldName = 'SPOL'
    end
    object tblRezervacijaSIFRANT: TWordField
      FieldName = 'SIFRANT'
    end
    object tblRezervacijaRECEPTOR_ID: TSmallintField
      FieldName = 'RECEPTOR_ID'
    end
    object tblRezervacijaOPCIJA_ODG: TDateField
      FieldName = 'OPCIJA_ODG'
    end
    object tblRezervacijaBRUTO_NETO: TWordField
      FieldName = 'BRUTO_NETO'
    end
    object tblRezervacijaPROVIZIJA: TFloatField
      FieldName = 'PROVIZIJA'
    end
    object tblRezervacijaPROMOC_PROV: TFloatField
      FieldName = 'PROMOC_PROV'
    end
  end
  object tblRezervacija_dol: TFDTable
    ConnectionName = 'RECEPC_PROD'
    TableName = 'VREZERV'
    Left = 128
    Top = 104
    object tblRezervacija_dolODJAVA: TWordField
      FieldName = 'ODJAVA'
    end
    object tblRezervacija_dolREZERVACIJA_ID: TIntegerField
      FieldName = 'REZERVACIJA_ID'
    end
    object tblRezervacija_dolDOLOCILO_ID: TSmallintField
      FieldName = 'DOLOCILO_ID'
    end
    object tblRezervacija_dolOBRAT_ID: TSmallintField
      FieldName = 'OBRAT_ID'
    end
    object tblRezervacija_dolDATUM_ZAC: TDateField
      FieldName = 'DATUM_ZAC'
    end
    object tblRezervacija_dolDATUM_KON: TDateField
      FieldName = 'DATUM_KON'
    end
    object tblRezervacija_dolPARTNER_ID: TIntegerField
      FieldName = 'PARTNER_ID'
    end
    object tblRezervacija_dolOSEBA: TStringField
      FieldName = 'OSEBA'
      Size = 31
    end
    object tblRezervacija_dolVRSTA_PROSTORA: TWordField
      FieldName = 'VRSTA_PROSTORA'
    end
    object tblRezervacija_dolTIP_PROSTORA: TSmallintField
      FieldName = 'TIP_PROSTORA'
    end
    object tblRezervacija_dolKOLIKO_SOB: TWordField
      FieldName = 'KOLIKO_SOB'
    end
    object tblRezervacija_dolTIP_OBROK_P: TWordField
      FieldName = 'TIP_OBROK_P'
    end
    object tblRezervacija_dolTIP_OBROK_O: TWordField
      FieldName = 'TIP_OBROK_O'
    end
    object tblRezervacija_dolOPOMBA_1: TStringField
      FieldName = 'OPOMBA_1'
      Size = 31
    end
    object tblRezervacija_dolSTORITEV_ID: TSmallintField
      FieldName = 'STORITEV_ID'
    end
    object tblRezervacija_dolSIFRANT: TWordField
      FieldName = 'SIFRANT'
    end
    object tblRezervacija_dolKORISTI_OSEB: TWordField
      FieldName = 'KORISTI_OSEB'
    end
    object tblRezervacija_dolPROSTOR_ID: TSmallintField
      FieldName = 'PROSTOR_ID'
    end
    object tblRezervacija_dolAG_POPUST: TFloatField
      FieldName = 'AG_POPUST'
    end
    object tblRezervacija_dolVALUTA_ID_POP: TSmallintField
      FieldName = 'VALUTA_ID_POP'
    end
    object tblRezervacija_dolRECEPCTOR_ID: TSmallintField
      FieldName = 'RECEPCTOR_ID'
    end
    object tblRezervacija_dolKOLIKO_OSEB: TWordField
      FieldName = 'KOLIKO_OSEB'
    end
    object tblRezervacija_dolTIP_GOSTA_ID: TWordField
      FieldName = 'TIP_GOSTA_ID'
    end
    object tblRezervacija_dolOPOMBA_2: TStringField
      FieldName = 'OPOMBA_2'
      Size = 31
    end
    object tblRezervacija_dolPOPUST_PROC: TFloatField
      FieldName = 'POPUST_PROC'
    end
    object tblRezervacija_dolPOPUST_ZNES: TFloatField
      FieldName = 'POPUST_ZNES'
    end
    object tblRezervacija_dolPOGODBA_ID: TIntegerField
      FieldName = 'POGODBA_ID'
    end
    object tblRezervacija_dolAKONTACIJA: TFloatField
      FieldName = 'AKONTACIJA'
    end
    object tblRezervacija_dolDATUM_AKONT: TDateField
      FieldName = 'DATUM_AKONT'
    end
    object tblRezervacija_dolVALUTA_ID_AKONT: TSmallintField
      FieldName = 'VALUTA_ID_AKONT'
    end
    object tblRezervacija_dolTAKSA_ID: TSmallintField
      FieldName = 'TAKSA_ID'
    end
    object tblRezervacija_dolZASEDA_LEZ: TWordField
      FieldName = 'ZASEDA_LEZ'
    end
    object tblRezervacija_dolREZERVA: TStringField
      FieldName = 'REZERVA'
      Size = 10
    end
  end
end
