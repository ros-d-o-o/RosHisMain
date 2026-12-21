object dmProstoriZaIzbiro: TdmProstoriZaIzbiro
  OnCreate = dmProstoriZaIzbiroCreate
  OnDestroy = dmProstoriZaIzbiroDestroy
  Left = 200
  Top = 108
  Height = 150
  Width = 215
  object tblProstori: TFDTable
    OnCalcFields = tblProstoriCalcFields
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID'
    TableName = 'PROSTOR'
    Left = 56
    Top = 32
    object tblProstoriOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object tblProstoriVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
      Visible = False
    end
    object tblProstoriPROSTOR_ID: TFloatField
      DisplayLabel = 'Prostor'
      FieldName = 'PROSTOR_ID'
    end
    object tblProstoriTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object tblProstoriSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'
      Visible = False
      DisplayFormat = 'Status'
    end
    object tblProstoriOpisstatusa: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 10
      FieldName = 'Opis statusa'
      Size = 15
      Calculated = True
    end
    object tblProstoriNADSTROPJE: TFloatField
      DisplayLabel = 'Nadstropje'
      DisplayWidth = 8
      FieldName = 'NADSTROPJE'
    end
    object tblProstoriOPIS_LEGE: TStringField
      DisplayLabel = 'Lega'
      FieldName = 'OPIS_LEGE'
      Size = 30
    end
    object tblProstoriOPREMA: TStringField
      DisplayLabel = 'Oprema'
      FieldName = 'OPREMA'
      Size = 30
    end
    object tblProstoriBIVANJE: TFloatField
      FieldName = 'BIVANJE'
      Visible = False
    end
    object tblProstoriTEL: TFloatField
      FieldName = 'TEL'
    end
    object tblProstoriKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
    end
  end
  object dsProstori: TDataSource
    DataSet = tblProstori
    Left = 120
    Top = 32
  end
end
