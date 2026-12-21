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
    BeforeDelete = sqlSobeRezervacijeBeforeDelete
    OnCalcFields = sqlSobeRezervacijeCalcFields
    OnNewRecord = sqlSobeRezervacijeNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'SELECT * FROM REZERV_PROSTORI'
      'WHERE REZERVACIJA_ID = :1 AND DOLOCILO_ID = :2')
    ValidateWithMask = True
    Left = 176
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = '1'
        ParamType = ptUnknown
        Value = 1
      end
      item
        DataType = ftInteger
        Name = '2'
        ParamType = ptUnknown
        Value = 2
      end>
    object sqlSobeRezervacijePROSTOR_ID: TFloatField
      DisplayLabel = 'Soba'
      DisplayWidth = 5
      FieldName = 'PROSTOR_ID'

    end
    object sqlSobeRezervacijeKOLIKO_OSEB: TFloatField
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
  end
  object sqlSobeRez: TFDQuery
    ConnectionName = 'DBRECEPC'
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
        DataType = ftInteger
        Name = 'Rez'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Dol'
        ParamType = ptUnknown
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
