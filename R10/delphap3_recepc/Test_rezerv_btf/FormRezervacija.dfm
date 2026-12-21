object frmRezervacije: TfrmRezervacije
  Left = 82
  Top = 72
  Width = 660
  Height = 499
  Caption = 'frmRezervacije'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 40
    Top = 64
    Width = 585
    Height = 201
    DataSource = dsRezervacije
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        FieldName = 'OBRAT_ID'
      end
      item
        FieldName = 'ODJAVA'
      end
      item
        FieldName = 'REZERVACIJA_ID'
      end
      item
        FieldName = 'STATUS'
      end
      item
        FieldName = 'DATUM'
      end
      item
        FieldName = 'PARTNER_ID'
      end
      item
        FieldName = 'POGODBA_ID'
      end
      item
        FieldName = 'OSEBA'
      end
      item
        FieldName = 'NASLOV'
      end
      item
        FieldName = 'POSTA'
      end
      item
        FieldName = 'SPREJEL'
      end
      item
        FieldName = 'OPOMBA'
      end
      item
        FieldName = 'SPOL'
      end
      item
        FieldName = 'SIFRANT'
      end
      item
        FieldName = 'RECEPTOR_ID'
      end
      item
        FieldName = 'OPCIJA_ODG'
      end
      item
        FieldName = 'BRUTO_NETO'
      end
      item
        FieldName = 'PROVIZIJA'
      end
      item
        FieldName = 'PROMOC_PROV'
      end>
  end
  object DBGrid2: TDBGrid
    Left = 40
    Top = 280
    Width = 585
    Height = 137
    DataSource = dsDolocila
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        FieldName = 'ODJAVA'
      end
      item
        FieldName = 'REZERVACIJA_ID'
      end
      item
        FieldName = 'DOLOCILO_ID'
      end
      item
        FieldName = 'OBRAT_ID'
      end
      item
        FieldName = 'DATUM_ZAC'
      end
      item
        FieldName = 'DATUM_KON'
      end
      item
        FieldName = 'PARTNER_ID'
      end
      item
        FieldName = 'OSEBA'
      end
      item
        FieldName = 'VRSTA_PROSTORA'
      end
      item
        FieldName = 'TIP_PROSTORA'
      end
      item
        FieldName = 'KOLIKO_SOB'
      end
      item
        FieldName = 'TIP_OBROK_P'
      end
      item
        FieldName = 'TIP_OBROK_O'
      end
      item
        FieldName = 'OPOMBA_1'
      end
      item
        FieldName = 'STORITEV_ID'
      end
      item
        FieldName = 'SIFRANT'
      end
      item
        FieldName = 'KORISTI_OSEB'
      end
      item
        FieldName = 'PROSTOR_ID'
      end
      item
        FieldName = 'AG_POPUST'
      end
      item
        FieldName = 'VALUTA_ID_POP'
      end
      item
        FieldName = 'RECEPCTOR_ID'
      end
      item
        FieldName = 'KOLIKO_OSEB'
      end
      item
        FieldName = 'TIP_GOSTA_ID'
      end
      item
        FieldName = 'OPOMBA_2'
      end
      item
        FieldName = 'POPUST_PROC'
      end
      item
        FieldName = 'POPUST_ZNES'
      end
      item
        FieldName = 'POGODBA_ID'
      end
      item
        FieldName = 'AKONTACIJA'
      end
      item
        FieldName = 'DATUM_AKONT'
      end
      item
        FieldName = 'VALUTA_ID_AKONT'
      end
      item
        FieldName = 'TAKSA_ID'
      end
      item
        FieldName = 'ZASEDA_LEZ'
      end
      item
        FieldName = 'REZERVA'
      end>
  end
  object DBNavigator1: TDBNavigator
    Left = 48
    Top = 432
    Width = 240
    Height = 25
    DataSource = dsRezervacije
    TabOrder = 2
  end
  object tblRezervacije: TFDTable
    ConnectionName = 'RECEPC_PROD'
    TableName = 'MREZERV'
    Left = 48
    Top = 8
    object tblRezervacijeOBRAT_ID: TSmallintField
      FieldName = 'OBRAT_ID'
    end
    object tblRezervacijeODJAVA: TWordField
      FieldName = 'ODJAVA'
    end
    object tblRezervacijeREZERVACIJA_ID: TIntegerField
      FieldName = 'REZERVACIJA_ID'
    end
    object tblRezervacijeSTATUS: TWordField
      FieldName = 'STATUS'
    end
    object tblRezervacijeDATUM: TDateField
      FieldName = 'DATUM'
    end
    object tblRezervacijePARTNER_ID: TIntegerField
      FieldName = 'PARTNER_ID'
    end
    object tblRezervacijePOGODBA_ID: TIntegerField
      FieldName = 'POGODBA_ID'
    end
    object tblRezervacijeOSEBA: TStringField
      FieldName = 'OSEBA'
      Size = 31
    end
    object tblRezervacijeNASLOV: TStringField
      FieldName = 'NASLOV'
      Size = 31
    end
    object tblRezervacijePOSTA: TStringField
      FieldName = 'POSTA'
      Size = 31
    end
    object tblRezervacijeSPREJEL: TSmallintField
      FieldName = 'SPREJEL'
    end
    object tblRezervacijeOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 30
    end
    object tblRezervacijeSPOL: TWordField
      FieldName = 'SPOL'
    end
    object tblRezervacijeSIFRANT: TWordField
      FieldName = 'SIFRANT'
    end
    object tblRezervacijeRECEPTOR_ID: TSmallintField
      FieldName = 'RECEPTOR_ID'
    end
    object tblRezervacijeOPCIJA_ODG: TDateField
      FieldName = 'OPCIJA_ODG'
    end
    object tblRezervacijeBRUTO_NETO: TWordField
      FieldName = 'BRUTO_NETO'
    end
    object tblRezervacijePROVIZIJA: TFloatField
      FieldName = 'PROVIZIJA'
    end
    object tblRezervacijePROMOC_PROV: TFloatField
      FieldName = 'PROMOC_PROV'
    end
  end
  object dsRezervacije: TDataSource
    DataSet = tblRezervacije
    Left = 152
    Top = 8
  end
  object tblDolocila: TFDTable
    ConnectionName = 'RECEPC_PROD'
    IndexFieldNames = 'REZERVACIJA_ID'
    MasterFields = 'REZERVACIJA_ID'
    MasterSource = dsRezervacije
    TableName = 'VREZERV'
    Left = 288
    Top = 16
    object tblDolocilaODJAVA: TWordField
      FieldName = 'ODJAVA'
    end
    object tblDolocilaREZERVACIJA_ID: TIntegerField
      FieldName = 'REZERVACIJA_ID'
    end
    object tblDolocilaDOLOCILO_ID: TSmallintField
      FieldName = 'DOLOCILO_ID'
    end
    object tblDolocilaOBRAT_ID: TSmallintField
      FieldName = 'OBRAT_ID'
    end
    object tblDolocilaDATUM_ZAC: TDateField
      FieldName = 'DATUM_ZAC'
    end
    object tblDolocilaDATUM_KON: TDateField
      FieldName = 'DATUM_KON'
    end
    object tblDolocilaPARTNER_ID: TIntegerField
      FieldName = 'PARTNER_ID'
    end
    object tblDolocilaOSEBA: TStringField
      FieldName = 'OSEBA'
      Size = 31
    end
    object tblDolocilaVRSTA_PROSTORA: TWordField
      FieldName = 'VRSTA_PROSTORA'
    end
    object tblDolocilaTIP_PROSTORA: TSmallintField
      FieldName = 'TIP_PROSTORA'
    end
    object tblDolocilaKOLIKO_SOB: TWordField
      FieldName = 'KOLIKO_SOB'
    end
    object tblDolocilaTIP_OBROK_P: TWordField
      FieldName = 'TIP_OBROK_P'
    end
    object tblDolocilaTIP_OBROK_O: TWordField
      FieldName = 'TIP_OBROK_O'
    end
    object tblDolocilaOPOMBA_1: TStringField
      FieldName = 'OPOMBA_1'
      Size = 31
    end
    object tblDolocilaSTORITEV_ID: TSmallintField
      FieldName = 'STORITEV_ID'
    end
    object tblDolocilaSIFRANT: TWordField
      FieldName = 'SIFRANT'
    end
    object tblDolocilaKORISTI_OSEB: TWordField
      FieldName = 'KORISTI_OSEB'
    end
    object tblDolocilaPROSTOR_ID: TSmallintField
      FieldName = 'PROSTOR_ID'
    end
    object tblDolocilaAG_POPUST: TFloatField
      FieldName = 'AG_POPUST'
    end
    object tblDolocilaVALUTA_ID_POP: TSmallintField
      FieldName = 'VALUTA_ID_POP'
    end
    object tblDolocilaRECEPCTOR_ID: TSmallintField
      FieldName = 'RECEPCTOR_ID'
    end
    object tblDolocilaKOLIKO_OSEB: TWordField
      FieldName = 'KOLIKO_OSEB'
    end
    object tblDolocilaTIP_GOSTA_ID: TWordField
      FieldName = 'TIP_GOSTA_ID'
    end
    object tblDolocilaOPOMBA_2: TStringField
      FieldName = 'OPOMBA_2'
      Size = 31
    end
    object tblDolocilaPOPUST_PROC: TFloatField
      FieldName = 'POPUST_PROC'
    end
    object tblDolocilaPOPUST_ZNES: TFloatField
      FieldName = 'POPUST_ZNES'
    end
    object tblDolocilaPOGODBA_ID: TIntegerField
      FieldName = 'POGODBA_ID'
    end
    object tblDolocilaAKONTACIJA: TFloatField
      FieldName = 'AKONTACIJA'
    end
    object tblDolocilaDATUM_AKONT: TDateField
      FieldName = 'DATUM_AKONT'
    end
    object tblDolocilaVALUTA_ID_AKONT: TSmallintField
      FieldName = 'VALUTA_ID_AKONT'
    end
    object tblDolocilaTAKSA_ID: TSmallintField
      FieldName = 'TAKSA_ID'
    end
    object tblDolocilaZASEDA_LEZ: TWordField
      FieldName = 'ZASEDA_LEZ'
    end
    object tblDolocilaREZERVA: TStringField
      FieldName = 'REZERVA'
      Size = 10
    end
  end
  object dsDolocila: TDataSource
    DataSet = tblDolocila
    Left = 368
    Top = 16
  end
end
