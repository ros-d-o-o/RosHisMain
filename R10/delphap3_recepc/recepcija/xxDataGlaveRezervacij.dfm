inherited dmGlaveRezervacij: TdmGlaveRezervacij
  OnCreate = dmGlaveRezervacijCreate
  Left = 598
  Top = 216
  Height = 247
  Width = 443
  inherited tblGlaveRezervacij: TwwTable
    AutoCalcFields = False
    BeforeInsert = tblGlaveRezervacijBeforeInsert
    BeforeEdit = tblGlaveRezervacijBeforeEdit
    BeforePost = tblGlaveRezervacijBeforePost
    Left = 52
    inherited tblGlaveRezervacijPARTNER_ID: TFloatField
      OnChange = tblGlaveRezervacijPARTNER_IDChange
    end
    inherited tblGlaveRezervacijPOSTA_ID: TStringField
      OnChange = tblGlaveRezervacijPOSTA_IDChange
    end
    inherited tblGlaveRezervacijZNE_PROVIZIJA1: TFloatField
      DisplayFormat = '#0.00'
      EditFormat = '##.##'
    end
    inherited tblGlaveRezervacijZNE_PROVIZIJA2: TFloatField
      DisplayFormat = '#0.00'
      EditFormat = '##.##'
    end
  end
  object dsGlaveRezervacij: TwwDataSource
    DataSet = tblGlaveRezervacij
    Left = 164
    Top = 32
  end
  object sqlGlaveRezervacij: TFDQuery
    OnCalcFields = sqlGlaveRezervacijCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT REZERV_DOLOCILA."REZERVACIJA_ID" ,'
      ' REZERV_DOLOCILA."DOLOCILO_ID" ,'
      ' REZERV_DOLOCILA."DATUM_ZAC" ,'
      
        ' REZERV_DOLOCILA."DATUM_KON" , REZERVACIJA."DAT_OPCIJA", REZERVA' +
        'CIJA."NAS_ZNAK",'
      
        ' REZERVACIJA.STATUS as STATUS_R, REZERVACIJA.DAT_REZERVACIJA, RE' +
        'ZERVACIJA.POGODBA_ID,'
      
        ' REZERV_DOLOCILA."NAZIV_OSEBA",REZERV_DOLOCILA."OBRAT_ID",REZERV' +
        '_DOLOCILA."KOLIKO_SOB",'
      ' REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB,'
      
        ' REZERV_DOLOCILA.KOLIKO_OTROK + REZERV_DOLOCILA.KOLIKO_OTROK_1 +' +
        ' REZERV_DOLOCILA.KOLIKO_OTROK_2 as KOLIKO_OTROK,'
      
        ' REZERV_DOLOCILA.TIP_OBROK_P, REZERV_DOLOCILA.TIP_OBROK_O, REZER' +
        'V_DOLOCILA.OBROKI,'
      
        ' REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as Naziv_TG, REZERV' +
        '_DOLOCILA.TIP_PROGRAM_ID,'
      
        ' REZERV_DOLOCILA."STATUS", REZERVACIJA."PARTNER_ID", REZERVACIJA' +
        '.NAR_PARTNER_ID, REZERV_DOLOCILA."TIP_PROSTORA",'
      
        ' REZERV_DOLOCILA."OSEBA_ID", REZERV_DOLOCILA.DATUM_UPDATE, REZER' +
        'VACIJA."OSEBA_ID" as OSEBA_ID_R, REZERVACIJA.NOSILEC_ID,'
      ' REZERV_DOLOCILA.OPOMBA'
      
        'FROM "REZERV_DOLOCILA" REZERV_DOLOCILA , "REZERVACIJA" REZERVACI' +
        'JA , TIP_GOST'
      'WHERE'
      
        '  ( REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID ' +
        ')'
      '  AND '
      '  ( REZERV_DOLOCILA."OBRAT_ID" = :TEKOCI )'
      'ORDER BY'
      ' REZERV_DOLOCILA."REZERVACIJA_ID", REZERV_DOLOCILA."DOLOCILO_ID"')
    Params.Data = {010001000654454B4F434900030400000000000000}
    Left = 50
    Top = 92
    object sqlGlaveRezervacijREZERVACIJA_ID: TFloatField
      DisplayLabel = 'Rezervacija'
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlGlaveRezervacijDOLOCILO_ID: TFloatField
      DisplayLabel = 'Dolocilo'
      FieldName = 'DOLOCILO_ID'
    end
    object sqlGlaveRezervacijStat_Rez: TStringField
      FieldName = 'Stat_Rez'
      Calculated = True
    end
    object sqlGlaveRezervacijSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlGlaveRezervacijDAT_REZERVACIJA: TDateTimeField
      DisplayLabel = 'Datum_rez'
      FieldName = 'DAT_REZERVACIJA'

    end
    object sqlGlaveRezervacijDAT_OPCIJA: TDateTimeField
      DisplayLabel = 'Datum_opcije'
      FieldName = 'DAT_OPCIJA'

    end
    object sqlGlaveRezervacijDATUM_ZAC: TDateTimeField
      DisplayLabel = 'Zaetek'
      FieldName = 'DATUM_ZAC'
    end
    object sqlGlaveRezervacijDATUM_KON: TDateTimeField
      DisplayLabel = 'Konec'
      FieldName = 'DATUM_KON'
    end
    object sqlGlaveRezervacijNAZIV_OSEBA: TStringField
      DisplayLabel = 'Oseba'
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlGlaveRezervacijPARTNER_ID: TFloatField
      DisplayLabel = 'Skupina'
      FieldName = 'PARTNER_ID'
    end
    object sqlGlaveRezervacijNAZIV: TStringField
      DisplayLabel = 'Naziv skupine'
      FieldName = 'NAZIV'
      Size = 30
      Calculated = True
    end
    object sqlGlaveRezervacijObrat: TStringField
      FieldName = 'Obrat'
      Calculated = True
    end
    object sqlGlaveRezervacijTIP_PROSTORA: TFloatField
      DisplayLabel = 'Tip prostora'
      FieldName = 'TIP_PROSTORA'

    end
    object sqlGlaveRezervacijNAZIVTIPA: TStringField
      DisplayLabel = 'Naziv tipa'
      DisplayWidth = 30
      FieldName = 'NAZIVTIPA'
      LookupDataSet = dmTipiProstorov.tblTipiProstorov
      LookupKeyFields = 'TIP_PROSTOR_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TIP_PROSTORA'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object sqlGlaveRezervacijKOLIKO_SOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Sob'
      FieldName = 'KOLIKO_SOB'

    end
    object sqlGlaveRezervacijKOLIKO_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Oseb'
      FieldName = 'KOLIKO_OSEB'

    end
    object sqlGlaveRezervacijKOLIKO_OTROK: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Otrok'
      FieldName = 'KOLIKO_OTROK'

    end
    object sqlGlaveRezervacijSteviloOseb: TStringField
      FieldName = 'SteviloOseb'
      Visible = False
      Calculated = True
    end
    object sqlGlaveRezervacijFizicnaSoba: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'FizicnaSoba'
      Calculated = True
    end
    object sqlGlaveRezervacijPOGODBA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Pogodba'
      FieldName = 'POGODBA_ID'

    end
    object sqlGlaveRezervacijOpisPogodbe: TStringField
      DisplayLabel = 'Opis pogodbe'
      FieldName = 'OpisPogodbe'
      Calculated = True
    end
    object sqlGlaveRezervacijPlacnik: TStringField
      FieldName = 'Placnik'
      Calculated = True
    end
    object sqlGlaveRezervacijZadnjasprememba: TStringField
      FieldName = 'Zadnja sprememba'
      Size = 30
      Calculated = True
    end
    object sqlGlaveRezervacijDATUM_UPDATE: TDateTimeField
      DisplayLabel = 'Datum spremembe'
      FieldName = 'DATUM_UPDATE'

    end
    object sqlGlaveRezervacijPrviVpis: TStringField
      DisplayLabel = 'Prvi Vpis'
      FieldName = 'PrviVpis'
      Calculated = True
    end
    object sqlGlaveRezervacijNosilecPogodbe: TStringField
      DisplayLabel = 'Nosilec Pogodbe'
      FieldName = 'NosilecPogodbe'
      Calculated = True
    end
    object sqlGlaveRezervacijOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      FieldName = 'OPOMBA'

      Size = 255
    end
    object sqlGlaveRezervacijNAZIV_TG: TStringField
      DisplayLabel = 'Tip gosta'
      FieldName = 'NAZIV_TG'

      Size = 30
    end
    object sqlGlaveRezervacijTIP_OBROK_P: TStringField
      DisplayLabel = 'Prva storitev'
      FieldName = 'TIP_OBROK_P'

      Size = 1
    end
    object sqlGlaveRezervacijTIP_OBROK_O: TStringField
      DisplayLabel = 'Zadnja storitev'
      FieldName = 'TIP_OBROK_O'

      Size = 1
    end
    object sqlGlaveRezervacijPostrezba: TStringField
      FieldName = 'Postrezba'
      Calculated = True
    end
    object sqlGlaveRezervacijTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'

      Visible = False
    end
    object sqlGlaveRezervacijTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'

      Visible = False
    end
    object sqlGlaveRezervacijNAS_ZNAK: TStringField
      FieldName = 'NAS_ZNAK'

      Visible = False
    end
    object sqlGlaveRezervacijOSEBA_ID_R: TFloatField
      FieldName = 'OSEBA_ID_R'

      Visible = False
    end
    object sqlGlaveRezervacijZnesekAk: TFloatField
      FieldName = 'ZnesekAk'
      Visible = False
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlGlaveRezervacijRacunAk: TStringField
      FieldName = 'RacunAk'
      Visible = False
      Calculated = True
    end
    object sqlGlaveRezervacijDatumAk: TDateField
      FieldName = 'DatumAk'
      Visible = False
      Calculated = True
    end
    object sqlGlaveRezervacijNAR_PARTNER_ID: TFloatField
      FieldName = 'NAR_PARTNER_ID'

      Visible = False
    end
    object sqlGlaveRezervacijOBROKI: TStringField
      FieldName = 'OBROKI'

      Visible = False
      Size = 3
    end
    object sqlGlaveRezervacijSTATUS_R: TStringField
      FieldName = 'STATUS_R'

      Visible = False
      Size = 1
    end
    object sqlGlaveRezervacijOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'

      Visible = False
    end
    object sqlGlaveRezervacijOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'

      Visible = False
    end
    object sqlGlaveRezervacijKORISTI_OSEB: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KORISTI_OSEB'

      Visible = False
    end
    object sqlGlaveRezervacijNOSILEC_ID: TFloatField
      FieldName = 'NOSILEC_ID'

    end
  end
  object dsGlaveRezervacijSQL: TDataSource
    DataSet = sqlGlaveRezervacij
    Left = 164
    Top = 92
  end
  object SaveExcel: TSaveDialog
    DefaultExt = 'csv'
    Filter = 'Excel csv|*.csv'
    Options = [ofReadOnly, ofOverwritePrompt, ofHideReadOnly, ofPathMustExist]
    Left = 277
    Top = 14
  end
end
