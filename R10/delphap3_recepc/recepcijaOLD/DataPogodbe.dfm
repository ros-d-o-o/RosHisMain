inherited dmPogodbe: TdmPogodbe
  Height = 198
  Width = 218
  inherited tblPogodbe: TFDTable
    BeforeInsert = tblPogodbeBeforeInsert
    BeforeEdit = tblPogodbeBeforeEdit
    BeforePost = tblPogodbeBeforePost
    Left = 46
    inherited tblPogodbePOGODBA_ID: TFloatField
      DisplayLabel = 'Pogodba'
    end
    inherited tblPogodbePOG_PARTNER_ID: TFloatField
      DisplayLabel = 'Partner'
    end
    inherited tblPogodbeNAR_PARTNER_ID: TFloatField
      DisplayLabel = 'Naro'#269'ilnica'
    end
    inherited tblPogodbeDAT_POGODBA: TDateTimeField
      DisplayLabel = 'Datum pogodbe'
    end
    inherited tblPogodbeDAT_VELJ_OD: TDateTimeField
      DisplayLabel = 'Velja od'
    end
    inherited tblPogodbeDAT_VELJ_DO: TDateTimeField
      DisplayLabel = 'Velja do'
    end
    inherited tblPogodbeKON_OSEBA: TStringField
      DisplayLabel = 'Kontaktna oseba'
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
