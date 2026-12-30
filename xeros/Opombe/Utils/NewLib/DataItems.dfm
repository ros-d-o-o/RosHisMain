inherited dmItems: TdmItems
  object tblItems: TFDQuery
    ConnectionName = 'DBDEMOS'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'SELECT * FROM ITEMS')
    Left = 64
    Top = 44
    object tblItemsOrderNo: TFloatField
      FieldName = 'OrderNo'

      DisplayFormat = #39'#'#39'0000'
    end
    object tblItemsItemNo: TFloatField
      FieldName = 'ItemNo'

    end
    object tblItemsPartNo: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PartNo'

      DisplayFormat = 'PN-00000'
    end
    object tblItemsQty: TIntegerField
      FieldName = 'Qty'

    end
    object tblItemsDiscount: TFloatField
      FieldName = 'Discount'

      DisplayFormat = '#%'
      MaxValue = 100.000000000000000000
    end
  end
end
