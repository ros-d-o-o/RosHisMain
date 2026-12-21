inherited dmDolocilaOsnova1: TdmDolocilaOsnova1
  inherited tblDolocila: TFDTable
    BeforeEdit = tblDolocilaBeforeEdit
    BeforePost = tblDolocilaBeforePost
    BeforeDelete = tblDolocilaBeforeDelete
    OnNewRecord = nil
    object tblDolocilaNazivpartnerja: TStringField [0]
      FieldName = 'Naziv partnerja'
      Lookup = True
      LookupDataSet = dmPartnerjiOsnova.tblPartnerji
      LookupKeyFields = 'PARTNER_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'PARTNER_ID'
      Size = 30
    end
    object tblDolocilaNazivtipagosta: TStringField [1]
      DisplayLabel = 'Tip gosta'
      FieldName = 'Naziv tipa gosta'
      Lookup = True
      LookupDataSet = dmGosti.tblTipGostaLookup
      LookupKeyFields = 'TIP_GOST_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TIP_GOST_ID'
      Size = 30
    end
    object tblDolocilaNazivtipaprostora: TStringField [2]
      DisplayLabel = 'Tip prostora'
      FieldName = 'Naziv tipa prostora'
      Lookup = True
      LookupDataSet = dmProstori.tblTip_prostor
      LookupKeyFields = 'TIP_PROSTOR_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TIP_PROSTORA'
      Size = 30
    end
    object tblDolocilaNazivpopusta: TStringField [3]
      DisplayLabel = 'Popust'
      FieldName = 'Naziv popusta'
      Lookup = True
      LookupDataSet = dmPopusti.tblPopustiLookup
      LookupKeyFields = 'POPUST_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'POPUST_ID'
      Visible = False
      Size = 30
    end
    object tblDolocilaNazivvalutepopusta: TStringField [4]
      DisplayWidth = 4
      FieldName = 'Naziv valute popusta'
      Lookup = True
      LookupDataSet = dmValuteOsnova.tblValute
      LookupKeyFields = 'VALUTA_ID'
      LookupResultField = 'OZNAKA'
      KeyFields = 'POP_VALUTA_ID'
      Size = 3
    end
    object tblDolocilaNazivvaluteakontacije: TStringField [5]
      DisplayWidth = 4
      FieldName = 'Naziv valute akontacije'
      Lookup = True
      LookupDataSet = dmValuteOsnova.tblValute
      LookupKeyFields = 'VALUTA_ID'
      LookupResultField = 'OZNAKA'
      KeyFields = 'AKONT_VALUTA_ID'
      Size = 3
    end
    inherited tblDolocilaPOPUST_ID: TFloatField
      OnChange = tblDolocilaPOPUST_IDChange
    end
  end
  object dsDolocila: TDataSource
    DataSet = tblDolocila
    Left = 124
    Top = 40
  end
end
