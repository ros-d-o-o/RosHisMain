object dmGosti1: TdmGosti1
  Left = 338
  Top = 208
  Height = 177
  Width = 235
  object tblGosti: TFDQuery
    BeforeOpen = tblGostiBeforeOpen
    ConnectionName = 'dbrecepc'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'SELECT * FROM GOST  WHERE GOST_ID=:tekocigost')
    Params.Data = {010001000A74656B6F6369676F737400030400000000000001}
    Left = 40
    Top = 24
    object tblGostiGOST_ID: TFloatField
      FieldName = 'GOST_ID'

    end
    object tblGostiTIP_GOST: TStringField
      FieldName = 'TIP_GOST'

      Size = 1
    end
    object tblGostiSTALNOST: TStringField
      FieldName = 'STALNOST'

      Size = 1
    end
    object tblGostiNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 50
    end
    object tblGostiSPOL: TStringField
      FieldName = 'SPOL'

      Size = 1
    end
    object tblGostiDAT_ROJSTVA: TDateTimeField
      FieldName = 'DAT_ROJSTVA'

    end
    object tblGostiEMSO: TStringField
      FieldName = 'EMSO'

      Size = 13
    end
    object tblGostiKRAJ_ROJSTVA: TStringField
      FieldName = 'KRAJ_ROJSTVA'

      Size = 30
    end
    object tblGostiNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'

      Size = 30
    end
    object tblGostiNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'

      Size = 9
    end
    object tblGostiNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'

      Size = 30
    end
    object tblGostiOBCINA_ID: TFloatField
      FieldName = 'OBCINA_ID'

    end
    object tblGostiDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'

    end
    object tblGostiPODJETJE: TStringField
      FieldName = 'PODJETJE'

      Size = 40
    end
    object tblGostiPOKLIC_ID: TStringField
      FieldName = 'POKLIC_ID'

      Size = 2
    end
    object tblGostiDEJAVNOST_ID: TStringField
      FieldName = 'DEJAVNOST_ID'

      Size = 10
    end
    object tblGostiSTOPNJA_IZOB: TFloatField
      FieldName = 'STOPNJA_IZOB'

    end
    object tblGostiSTAN: TFloatField
      FieldName = 'STAN'

    end
    object tblGostiTIP_OS_DOK: TStringField
      FieldName = 'TIP_OS_DOK'

      Size = 2
    end
    object tblGostiID_OS_DOK: TStringField
      FieldName = 'ID_OS_DOK'

      Size = 15
    end
    object tblGostiIZD_OS_DOK: TStringField
      FieldName = 'IZD_OS_DOK'

      Size = 25
    end
    object tblGostiDAT_IZD_OS_DOK: TDateTimeField
      FieldName = 'DAT_IZD_OS_DOK'

    end
    object tblGostiDAT_VELJ_OS_DOK: TDateTimeField
      FieldName = 'DAT_VELJ_OS_DOK'

    end
    object tblGostiSPOROCILA: TStringField
      FieldName = 'SPOROCILA'

      Size = 1
    end
    object tblGostiINTERES: TFloatField
      FieldName = 'INTERES'

    end
    object tblGostiOPOMBA: TStringField
      FieldName = 'OPOMBA'

      Size = 30
    end
    object tblGostiSTEVILO_BIVANJ: TFloatField
      FieldName = 'STEVILO_BIVANJ'

    end
    object tblGostiTEL: TStringField
      FieldName = 'TEL'

      Size = 15
    end
    object tblGostiFAX: TStringField
      FieldName = 'FAX'

      Size = 15
    end
    object tblGostiEMAIL: TStringField
      FieldName = 'EMAIL'

      Size = 30
    end
    object tblGostiZZZSSTEV: TStringField
      FieldName = 'ZZZSSTEV'

      Size = 9
    end
    object tblGostiTITULA: TStringField
      FieldName = 'TITULA'

    end
    object tblGostiKREDIT_KARD: TStringField
      FieldName = 'KREDIT_KARD'

    end
    object tblGostiPRIPADNOST: TStringField
      FieldName = 'PRIPADNOST'

    end
    object tblGostiPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'

    end
    object tblGostiODSTOTEK: TFloatField
      FieldName = 'ODSTOTEK'

    end
    object tblGostiPRIIMEK: TStringField
      FieldName = 'PRIIMEK'

      Size = 40
    end
    object tblGostiIME: TStringField
      FieldName = 'IME'

      Size = 40
    end
  end
  object dsGosti: TDataSource
    DataSet = tblGosti
    Left = 104
    Top = 24
  end
  object LocateGost: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM GOST WHERE GOST_ID=:GOST')
    Params.Data = {0100010004474F535400000000}
    Left = 80
    Top = 80
  end
end
