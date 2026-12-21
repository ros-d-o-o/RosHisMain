object dmPartner: TdmPartner
  OnCreate = dmPartnerCreate
  Height = 230
  Width = 163
  object ListaPartner: TwwLookupDialog
    Selected.Strings = (
      'NAZIV'#9'40'#9'Naziv'
      'PARTNER_ID'#9'8'#9#352'ifra'
      'ZIRO'#9'20'#9#381'iro'
      'NAS_ULICA'#9'25'#9'Naslov'
      'NAZIVPOSTA'#9'20'#9'Kraj'
      'PROVIZIJA'#9'6'#9'Provizija'
      'DAVCNAST'#9'24'#9'Dav'#269'na '#353't.'#9'F')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    Options = [opShowOKCancel, opGroupControls]
    GridOptions = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = wstblPartner
    Caption = 'Pregled partnerjev'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    OnInitDialog = ListaPartnerInitDialog
    Left = 40
    Top = 16
  end
  object dsPartner: TwwDataSource
    DataSet = wstblPartner
    Left = 40
    Top = 112
  end
  object wstblPartner: TFDQuery
    BeforeOpen = wstblPartnerBeforeOpen
    ConnectionName = 'DBRECEPC'
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'select PARTNER_ID,'
      '       OCE_PARTNER_ID,'
      '       TIP_PARTNER,'
      '       NAZIV,'
      '       NAS_ULICA,'
      '       POSTA_ID,'
      '       NAZIVPOSTA,'
      '       DAVCNASTEVILKA,'
      '       DRZAVA_ID,'
      '       OBCINA_ID,'
      '       ZZZS_OE_IZP,'
      '       TEL,'
      '       FAX,'
      '       KON_OSEBA,'
      '       ZIRO,'
      '       SKLIC,'
      '       RABAT,'
      '       NAC_OBRACUN,'
      '       PROVIZIJA,'
      '       KLAVZULA,'
      '       KONTO_DOB,'
      '       KONTO_KUP,'
      '       VRS_PROMET_DOB,'
      '       VRS_PROMET_KUP,'
      '       DOB_ROK_PLA,'
      '       KATEGORIJA_ID,'
      '       EMAIL,'
      '       OPOMBA,'
      '       NAZIVMEMO,'
      '       DAT_PP,'
      '       DAT_ZP,'
      '       IZVOR,'
      '       TIP_DAVCNEGA_ZAV,'
      '       DAVCNAST,'
      '       V_UPORABI'
      'from PARTNER'
      'where PARTNER_ID=:TekociPart')
    Left = 38
    Top = 66
    ParamData = <
      item
        Name = 'TekociPart'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object wstblPartnerNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 40
      FieldName = 'NAZIV'
      Size = 80
    end
    object wstblPartnerPARTNER_ID: TFloatField
      DisplayLabel = #352'ifra'
      DisplayWidth = 8
      FieldName = 'PARTNER_ID'
    end
    object wstblPartnerZIRO: TStringField
      DisplayLabel = #381'iro'
      DisplayWidth = 20
      FieldName = 'ZIRO'
      Size = 22
    end
    object wstblPartnerNAS_ULICA: TStringField
      DisplayLabel = 'Naslov'
      DisplayWidth = 25
      FieldName = 'NAS_ULICA'
      Size = 80
    end
    object wstblPartnerNAZIVPOSTA: TStringField
      DisplayLabel = 'Kraj'
      DisplayWidth = 20
      FieldName = 'NAZIVPOSTA'
      Size = 80
    end
    object wstblPartnerPROVIZIJA: TFloatField
      DisplayLabel = 'Provizija'
      DisplayWidth = 6
      FieldName = 'PROVIZIJA'
    end
    object wstblPartnerDAVCNAST: TStringField
      DisplayLabel = 'Dav'#269'na '#353't.'
      DisplayWidth = 24
      FieldName = 'DAVCNAST'
      Size = 24
    end
    object wstblPartnerOCE_PARTNER_ID: TFloatField
      FieldName = 'OCE_PARTNER_ID'
      Visible = False
    end
    object wstblPartnerTIP_PARTNER: TFloatField
      FieldName = 'TIP_PARTNER'
      Visible = False
    end
    object wstblPartnerPOSTA_ID: TStringField
      FieldName = 'POSTA_ID'
      Visible = False
      Size = 9
    end
    object wstblPartnerFAX: TStringField
      DisplayWidth = 30
      FieldName = 'FAX'
      Size = 30
    end
    object wstblPartnerTEL: TStringField
      DisplayWidth = 30
      FieldName = 'TEL'
      Size = 30
    end
    object wstblPartnerDAVCNASTEVILKA: TFloatField
      FieldName = 'DAVCNASTEVILKA'
      Visible = False
    end
    object wstblPartnerDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
      Visible = False
    end
    object wstblPartnerOBCINA_ID: TFloatField
      FieldName = 'OBCINA_ID'
      Visible = False
    end
    object wstblPartnerZZZS_OE_IZP: TStringField
      FieldName = 'ZZZS_OE_IZP'
      Visible = False
      Size = 5
    end
    object wstblPartnerKON_OSEBA: TStringField
      FieldName = 'KON_OSEBA'
      Visible = False
      Size = 50
    end
    object wstblPartnerSKLIC: TStringField
      FieldName = 'SKLIC'
      Visible = False
      Size = 22
    end
    object wstblPartnerRABAT: TFloatField
      FieldName = 'RABAT'
      Visible = False
    end
    object wstblPartnerNAC_OBRACUN: TFloatField
      FieldName = 'NAC_OBRACUN'
      Visible = False
    end
    object wstblPartnerKLAVZULA: TFloatField
      FieldName = 'KLAVZULA'
      Visible = False
    end
    object wstblPartnerKONTO_DOB: TStringField
      FieldName = 'KONTO_DOB'
      Visible = False
      Size = 8
    end
    object wstblPartnerKONTO_KUP: TStringField
      FieldName = 'KONTO_KUP'
      Visible = False
      Size = 8
    end
    object wstblPartnerVRS_PROMET_DOB: TFloatField
      FieldName = 'VRS_PROMET_DOB'
      Visible = False
    end
    object wstblPartnerVRS_PROMET_KUP: TFloatField
      FieldName = 'VRS_PROMET_KUP'
      Visible = False
    end
    object wstblPartnerDOB_ROK_PLA: TFloatField
      FieldName = 'DOB_ROK_PLA'
      Visible = False
    end
    object wstblPartnerKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
      Visible = False
    end
    object wstblPartnerEMAIL: TStringField
      DisplayWidth = 50
      FieldName = 'EMAIL'
      Visible = False
      Size = 50
    end
    object wstblPartnerOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Visible = False
      Size = 80
    end
    object wstblPartnerNAZIVMEMO: TStringField
      FieldName = 'NAZIVMEMO'
      Visible = False
      Size = 240
    end
    object wstblPartnerDAT_PP: TDateTimeField
      FieldName = 'DAT_PP'
      Visible = False
    end
    object wstblPartnerDAT_ZP: TDateTimeField
      FieldName = 'DAT_ZP'
      Visible = False
    end
    object wstblPartnerIZVOR: TStringField
      FieldName = 'IZVOR'
      Visible = False
      Size = 10
    end
    object wstblPartnerTIP_DAVCNEGA_ZAV: TFloatField
      FieldName = 'TIP_DAVCNEGA_ZAV'
      Visible = False
    end
  end
end
