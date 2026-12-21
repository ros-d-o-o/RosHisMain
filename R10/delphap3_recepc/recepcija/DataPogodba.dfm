object dmPogodba: TdmPogodba
  OldCreateOrder = False
  Height = 176
  Width = 233
  object tblPogodbe: TFDTable
    BeforeInsert = tblPogodbeBeforeInsert
    BeforeEdit = tblPogodbeBeforeEdit
    BeforePost = tblPogodbeBeforePost
    BeforeCancel = tblPogodbeBeforeCancel
    BeforeDelete = tblPogodbeBeforeDelete
    OnNewRecord = tblPogodbeNewRecord
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'POGODBA_ID'
    TableName = 'POGODBA'
    UpdateOptions.UpdateMode = upWhereKeyOnly
    Left = 48
    Top = 28
    object tblPogodbePOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object tblPogodbePOG_PARTNER_ID: TFloatField
      FieldName = 'POG_PARTNER_ID'
    end
    object tblPogodbeNAR_PARTNER_ID: TFloatField
      FieldName = 'NAR_PARTNER_ID'
    end
    object tblPogodbeDAT_POGODBA: TDateTimeField
      FieldName = 'DAT_POGODBA'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblPogodbeDAT_VELJ_OD: TDateTimeField
      FieldName = 'DAT_VELJ_OD'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblPogodbeDAT_VELJ_DO: TDateTimeField
      FieldName = 'DAT_VELJ_DO'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblPogodbeNAC_OBRAC_PRO: TStringField
      FieldName = 'NAC_OBRAC_PRO'
      Size = 3
    end
    object tblPogodbeZNE_PROVIZIJA1: TFloatField
      FieldName = 'ZNE_PROVIZIJA1'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '########.##'
    end
    object tblPogodbeZNE_PROVIZIJA2: TFloatField
      FieldName = 'ZNE_PROVIZIJA2'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '########.##'
    end
    object tblPogodbeKON_OSEBA: TStringField
      FieldName = 'KON_OSEBA'
      Size = 30
    end
    object tblPogodbeSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object tblPogodbeOPOMBE: TStringField
      DisplayWidth = 255
      FieldName = 'OPOMBE'
      Size = 255
    end
    object tblPogodbeOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object tblPogodbeOPOMBA2: TMemoField
      FieldName = 'OPOMBA2'
      BlobType = ftMemo
      Size = 1000
    end
    object tblPogodbeOCE_STRM_ID: TFloatField
      FieldName = 'OCE_STRM_ID'
    end
    object tblPogodbeNAC_OBR_TT: TFloatField
      FieldName = 'NAC_OBR_TT'
    end
    object tblPogodbeROK_PLACILA: TFloatField
      FieldName = 'ROK_PLACILA'
    end
    object tblPogodbeCENIK_ID: TFloatField
      FieldName = 'CENIK_ID'
    end
    object tblPogodbeTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
    end
    object tblPogodbeTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
    end
    object tblPogodbeTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
    end
    object tblPogodbeWEB: TFloatField
      FieldName = 'WEB'
    end
    object tblPogodbeZNESEK: TFloatField
      FieldName = 'ZNESEK'
    end
    object tblPogodbeNAC_OBR: TFloatField
      FieldName = 'NAC_OBR'
    end
    object tblPogodbeINTERVAL_OBR: TFloatField
      FieldName = 'INTERVAL_OBR'
    end
    object tblPogodbeMAX_KART: TFloatField
      FieldName = 'MAX_KART'
    end
    object tblPogodbePRIJAVNINA: TFloatField
      FieldName = 'PRIJAVNINA'
    end
    object tblPogodbeDAT_MAX_VPIS: TDateTimeField
      FieldName = 'DAT_MAX_VPIS'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblPogodbeDN_AI: TFloatField
      FieldName = 'DN_AI'
    end
    object tblPogodbePOT_DOKUMENT_1: TStringField
      FieldName = 'POT_DOKUMENT_1'
      Size = 250
    end
    object tblPogodbePOT_DOKUMENT_2: TStringField
      FieldName = 'POT_DOKUMENT_2'
      Size = 250
    end
    object tblPogodbePOT_DOKUMENT_3: TStringField
      FieldName = 'POT_DOKUMENT_3'
      Size = 250
    end
    object tblPogodbePOT_DOKUMENT_4: TStringField
      FieldName = 'POT_DOKUMENT_4'
      Size = 250
    end
    object tblPogodbePOT_DOKUMENT_5: TStringField
      FieldName = 'POT_DOKUMENT_5'
      Size = 250
    end
    object tblPogodbePOT_DOKUMENT_6: TStringField
      FieldName = 'POT_DOKUMENT_6'
      Size = 250
    end
  end
  object dsPogodbe: TDataSource
    DataSet = tblPogodbe
    Left = 128
    Top = 28
  end
  object sqlPogodbe: TFDQuery
    OnCalcFields = sqlPogodbeCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select POGODBA.POGODBA_ID,POGODBA.POG_PARTNER_ID,'
      '       PARTNER.NAZIV,nvl(DRZAVA.OZNAKA,'#39'SI'#39') as Drzava,'
      
        '       POGODBA.DAT_POGODBA,POGODBA.DAT_VELJ_OD,POGODBA.DAT_VELJ_' +
        'DO,'
      
        '       POGODBA.KON_OSEBA, POGODBA.OPOMBE, POGODBA.OPOMBA2, POGOD' +
        'BA.STATUS, OSEBJE.NAZIV as Prodajnik,'
      '       PARTNER.KATEGORIJA_ID POZOR '
      'from POGODBA,PARTNER,DRZAVA,OSEBJE'
      'where POGODBA.POG_PARTNER_ID = PARTNER.PARTNER_ID'
      '  and POGODBA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  and PARTNER.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)')
    Left = 44
    Top = 96
    object sqlPogodbePOGODBA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Pogodba'
      FieldName = 'POGODBA_ID'
    end
    object sqlPogodbePOG_PARTNER_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Partner'
      FieldName = 'POG_PARTNER_ID'
    end
    object sqlPogodbeNAZIV: TStringField
      DisplayLabel = 'Naziv partnerja'
      FieldName = 'NAZIV'
      Size = 80
    end
    object sqlPogodbeDRZAVA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      FieldName = 'DRZAVA'
      Size = 5
    end
    object sqlPogodbeDAT_POGODBA: TDateTimeField
      DisplayLabel = 'Datum pogodbe'
      FieldName = 'DAT_POGODBA'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object sqlPogodbeDAT_VELJ_OD: TDateTimeField
      DisplayLabel = 'Velja od'
      FieldName = 'DAT_VELJ_OD'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object sqlPogodbeDAT_VELJ_DO: TDateTimeField
      DisplayLabel = 'Velja do'
      FieldName = 'DAT_VELJ_DO'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object sqlPogodbeKON_OSEBA: TStringField
      DisplayLabel = 'Opis pogodbe'
      FieldName = 'KON_OSEBA'
      Size = 30
    end
    object sqlPogodbeOPOMBE: TStringField
      DisplayLabel = 'Opomba'
      FieldName = 'OPOMBE'
      Size = 255
    end
    object sqlPogodbeOPOMBA2: TMemoField
      FieldName = 'OPOMBA2'
      Visible = False
      BlobType = ftMemo
      Size = 1000
    end
    object sqlPogodbeSoba: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Soba'
      Calculated = True
    end
    object sqlPogodbeSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlPogodbePRODAJNIK: TStringField
      DisplayLabel = 'Prodajnik'
      FieldName = 'PRODAJNIK'
      Size = 50
    end
    object sqlPogodbePOZOR: TFloatField
      FieldName = 'POZOR'
    end
  end
  object dsSqlPogodbe: TDataSource
    DataSet = sqlPogodbe
    Left = 124
    Top = 96
  end
end
