inherited dmPrijave: TdmPrijave
  Left = 902
  Top = 148
  Height = 290
  Width = 213
  inherited tblPrijave: TwwTable
    PictureMasks.Strings = (
      
        'DAT_ODH'#9'{0{1,2,3,4,5,6,7,8,9},1#,2#,3{0,1}}.{0{1,2,3,4,5,6,7,8,9' +
        '},1{0,1,2}}.{19##,20##}'#9'T'#9'F')
    Left = 30
    Top = 34
  end
  object dsPrijave: TwwDataSource
    DataSet = tblPrijave
    Left = 104
    Top = 32
  end
  object sqlDokument: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select 0 as TIP_PLACILO_ID,'#39'NI GARANCIJE        '#39' as TIP_PLACILO' +
        ' from dual'
      'union'
      
        'select 1 as TIP_PLACILO_ID,'#39'Gotovina            '#39' as TIP_PLACILO' +
        ' from dual'
      'union'
      
        'select 2 as TIP_PLACILO_ID,'#39'Kreditna kartica    '#39' as TIP_PLACILO' +
        ' from dual'
      'union'
      
        'select 3 as TIP_PLACILO_ID,'#39'Naroilnica         '#39' as TIP_PLACILO' +
        ' from dual'
      'union'
      
        'select 4 as TIP_PLACILO_ID,'#39'Voucher evidenni   '#39' as TIP_PLACILO' +
        ' from dual'
      'order by TIP_PLACILO_ID'
      '')
    Left = 38
    Top = 106
    object sqlDokumentTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'

    end
    object sqlDokumentTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'

    end
  end
  object dsDokument: TDataSource
    DataSet = sqlDokument
    Left = 108
    Top = 110
  end
end
