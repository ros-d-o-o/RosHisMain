inherited dmZakupiOsnova: TdmZakupiOsnova
  object tblZakupi: TFDTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'POGODBA_ID;OBRAT_ID;TIP_PROSTOR_ID;DATUM_OD;DATUM_DO'
    TableName = 'ZAKUP'
    Left = 44
    Top = 44
    object tblZakupiPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object tblZakupiDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblZakupiOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblZakupiTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object tblZakupiDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblZakupiPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object tblZakupiSTEVILO: TFloatField
      Alignment = taLeftJustify
      FieldName = 'STEVILO'
    end
    object tblZakupiOPCIJA: TFloatField
      Alignment = taLeftJustify
      FieldName = 'OPCIJA'
    end
    object tblZakupiPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PROSTOR_ID'
    end
  end
end
