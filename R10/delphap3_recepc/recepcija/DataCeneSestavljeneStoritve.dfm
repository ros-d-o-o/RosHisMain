inherited dmCeneSestavljeneStoritve: TdmCeneSestavljeneStoritve
  Left = 297
  Top = 120
  inherited tblCene: TFDTable
    OnCalcFields = tblCeneCalcFields
    IndexFieldNames = 'CENIK_AI;VALUTA_ID'
    inherited tblCeneVrsta: TStringField
      Visible = True
    end
    inherited tblCeneStoritev: TStringField
      Visible = True
    end
    inherited tblCeneKolicina: TFloatField
      Visible = True
    end
    inherited tblCeneIzpis: TStringField
      Visible = True
    end
    inherited tblCeneCENIK_AI: TFloatField
      Visible = False
    end
  end
end
