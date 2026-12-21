object dmSobeRezervacije: TdmSobeRezervacije
  OldCreateOrder = True
  Height = 177
  Width = 253
  object dsSobeRezervacije: TwwDataSource
    DataSet = sqlSobeRezervacije
    Left = 172
    Top = 16
  end
  object sqlSobeRezervacije: TFDQuery
    BeforeEdit = sqlSobeRezervacijeBeforeEdit
    BeforePost = sqlSobeRezervacijeBeforePost
    AfterPost = sqlSobeRezervacijeAfterPost
    BeforeDelete = sqlSobeRezervacijeBeforeDelete
    OnCalcFields = sqlSobeRezervacijeCalcFields
    OnNewRecord = sqlSobeRezervacijeNewRecord
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 
      'REZERVACIJA_ID;DOLOCILO_ID;VRSTA_PROSTORA;TIP_PROSTOR_ID;PROSTOR' +
      '_ID'
    SQL.Strings = (
      'SELECT * FROM REZERV_PROSTORI'
      'WHERE REZERVACIJA_ID = :1 AND DOLOCILO_ID = :2')
    Left = 176
    Top = 72
    ParamData = <
      item
        Name = '1'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = '2'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2
      end>
    object sqlSobeRezervacijePROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      DisplayWidth = 5
      FieldName = 'PROSTOR_ID'
    end
    object sqlSobeRezervacijeKOLIKO_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Oseb'
      DisplayWidth = 4
      FieldName = 'KOLIKO_OSEB'
    end
    object sqlSobeRezervacijeNAZIV_OSEBA: TStringField
      DisplayLabel = 'Gost'
      DisplayWidth = 30
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlSobeRezervacijeOpis_Lege: TStringField
      DisplayLabel = 'Opis lege sobe'
      DisplayWidth = 25
      FieldKind = fkCalculated
      FieldName = 'Opis_Lege'
      Size = 100
      Calculated = True
    end
    object sqlSobeRezervacijeOprema: TStringField
      DisplayWidth = 25
      FieldKind = fkCalculated
      FieldName = 'Oprema'
      Size = 100
      Calculated = True
    end
    object sqlSobeRezervacijeGOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'GOST_ID'
      Visible = False
    end
    object sqlSobeRezervacijeVRSTA_PROSTORA: TFloatField
      DisplayWidth = 10
      FieldName = 'VRSTA_PROSTORA'
      Visible = False
    end
    object sqlSobeRezervacijeREZERVACIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'REZERVACIJA_ID'
      Visible = False
    end
    object sqlSobeRezervacijeDOLOCILO_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'DOLOCILO_ID'
      Visible = False
    end
    object sqlSobeRezervacijeTIP_PROSTOR_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object sqlSobeRezervacijeKORISTI_OSEB: TFloatField
      DisplayWidth = 10
      FieldName = 'KORISTI_OSEB'
      Visible = False
    end
    object sqlSobeRezervacijeDATUM_UPDATE: TDateTimeField
      DisplayWidth = 10
      FieldName = 'DATUM_UPDATE'
      Visible = False
    end
    object sqlSobeRezervacijeNazivprostora: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'Naziv prostora'
      Visible = False
      Size = 30
      Calculated = True
    end
    object sqlSobeRezervacijeFIKSIRANA: TFloatField
      DisplayWidth = 10
      FieldName = 'FIKSIRANA'
      Visible = False
    end
    object sqlSobeRezervacijeREZERV_PROSTORI_AI: TFloatField
      FieldName = 'REZERV_PROSTORI_AI'
      Origin = 'REZERV_PROSTORI_AI'
    end
  end
  object sqlSobeRez: TFDQuery
    ConnectionName = 'DBRECEPC'
    UpdateOptions.KeyFields = 'VRSTA_PROSTORA;TIP_PROSTOR_ID;PROSTOR_ID'
    SQL.Strings = (
      
        'select VRSTA_PROSTORA,TIP_PROSTOR_ID,PROSTOR_ID,KOLIKO_OSEB, FIK' +
        'SIRANA'
      'from REZERV_PROSTORI'
      'where REZERVACIJA_ID = :Rez'
      '  and DOLOCILO_ID = :Dol'
      '')
    Left = 46
    Top = 78
    ParamData = <
      item
        Name = 'Rez'
        DataType = ftInteger
      end
      item
        Name = 'Dol'
        DataType = ftInteger
      end>
    object sqlSobeRezVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
    end
    object sqlSobeRezTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlSobeRezPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlSobeRezKOLIKO_OSEB: TFloatField
      FieldName = 'KOLIKO_OSEB'
    end
    object sqlSobeRezFIKSIRANA: TFloatField
      FieldName = 'FIKSIRANA'
    end
  end
end
