inherited frmRez_KK: TfrmRez_KK
  Caption = 'Rezervacija KK'
  ClientHeight = 212
  ClientWidth = 1079
  Font.Height = -13
  Font.Name = 'Tahoma'
  OnClose = FormClose
  OnShow = FormShow
  ExplicitWidth = 1091
  ExplicitHeight = 250
  TextHeight = 16
  inherited StatusBar: TStatusBar
    Top = 193
    Width = 1079
    ExplicitTop = 192
    ExplicitWidth = 1075
  end
  inherited pnlButtons: TPanel
    Top = 158
    Width = 1079
    ExplicitTop = 157
    ExplicitWidth = 1075
    inherited btnOk: TButton
      Visible = False
    end
    inherited btnCancel: TButton
      Caption = 'Zapri'
    end
  end
  object Panel1: TPanel
    Left = 991
    Top = 41
    Width = 88
    Height = 117
    Align = alRight
    TabOrder = 2
    ExplicitLeft = 987
    ExplicitHeight = 116
    object btnDodajanjePlacila: TButton
      Left = 6
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Dodaj'
      ImageIndex = 0
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      OnClick = btnDodajanjePlacilaClick
    end
    object btnSpreminjanjePlacila: TButton
      Left = 6
      Top = 31
      Width = 75
      Height = 25
      Caption = 'Uredi'
      ImageIndex = 137
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 1
      OnClick = btnSpreminjanjePlacilaClick
    end
    object btnBrisanjePlacila: TButton
      Left = 6
      Top = 62
      Width = 75
      Height = 25
      Caption = 'Bri'#353'i'
      ImageIndex = 10
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      OnClick = btnBrisanjePlacilaClick
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 41
    Width = 991
    Height = 117
    Align = alClient
    TabOrder = 3
    ExplicitWidth = 987
    ExplicitHeight = 116
    object cxGrid1DBTableView1: TcxGridDBTableView
      OnKeyDown = cxGrid1DBTableView1KeyDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsRez_KK
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      object cxGrid1DBTableView1NazivPlacila: TcxGridDBColumn
        DataBinding.FieldName = 'NazivPlacila'
        Width = 155
      end
      object cxGrid1DBTableView1NazivPartner: TcxGridDBColumn
        DataBinding.FieldName = 'NazivPartner'
        Width = 178
      end
      object cxGrid1DBTableView1ZNESEK: TcxGridDBColumn
        DataBinding.FieldName = 'ZNESEK'
        Width = 84
      end
      object cxGrid1DBTableView1STEVILKA: TcxGridDBColumn
        DataBinding.FieldName = 'STEVILKA'
        Width = 207
      end
      object cxGrid1DBTableView1DATUM_UPDATE: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM_UPDATE'
      end
      object cxGrid1DBTableView1Vrsta_rezKK_opis: TcxGridDBColumn
        DataBinding.FieldName = 'Vrsta_rezKK_opis'
      end
      object cxGrid1DBTableView1RACUN_ID: TcxGridDBColumn
        DataBinding.FieldName = 'RACUN_ID'
      end
      object cxGrid1DBTableView1DATUM_PLAC: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM_PLAC'
      end
      object cxGrid1DBTableView1RACUN_ZAP: TcxGridDBColumn
        DataBinding.FieldName = 'RACUN_ZAP'
        Visible = False
      end
      object cxGrid1DBTableView1POZICIJA: TcxGridDBColumn
        DataBinding.FieldName = 'POZICIJA'
        Visible = False
      end
      object cxGrid1DBTableView1REZERVACIJA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'REZERVACIJA_ID'
        Visible = False
      end
      object cxGrid1DBTableView1TIP_PLACILO_ID: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_PLACILO_ID'
        Visible = False
      end
      object cxGrid1DBTableView1PARTNER_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PARTNER_ID'
        Visible = False
      end
      object cxGrid1DBTableView1NETO_ZNESEK: TcxGridDBColumn
        DataBinding.FieldName = 'NETO_ZNESEK'
        Visible = False
      end
      object cxGrid1DBTableView1DEVIZNI_ZNESEK: TcxGridDBColumn
        DataBinding.FieldName = 'DEVIZNI_ZNESEK'
        Visible = False
      end
      object cxGrid1DBTableView1DEVIZNI_NETO_ZNESEK: TcxGridDBColumn
        DataBinding.FieldName = 'DEVIZNI_NETO_ZNESEK'
        Visible = False
      end
      object cxGrid1DBTableView1PROVIZIJA: TcxGridDBColumn
        DataBinding.FieldName = 'PROVIZIJA'
        Visible = False
      end
      object cxGrid1DBTableView1STATUS: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS'
        Visible = False
      end
      object cxGrid1DBTableView1OBRAT_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_ID'
        Visible = False
      end
      object cxGrid1DBTableView1OSEBA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OSEBA_ID'
        Visible = False
      end
      object cxGrid1DBTableView1VALUTA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'VALUTA_ID'
        Visible = False
      end
      object cxGrid1DBTableView1TECAJ: TcxGridDBColumn
        DataBinding.FieldName = 'TECAJ'
        Visible = False
      end
      object cxGrid1DBTableView1PRIJAVA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PRIJAVA_ID'
        Visible = False
      end
      object cxGrid1DBTableView1VRSTA_REZKK: TcxGridDBColumn
        DataBinding.FieldName = 'VRSTA_REZKK'
        Visible = False
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1079
    Height = 41
    Align = alTop
    Caption = 'Rezervacija sredstev kreditne kartice'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
    ExplicitWidth = 1075
  end
  object sqlRez_KK: TFDQuery
    OnCalcFields = sqlRez_KKCalcFields
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.KeyFields = 'RACUN_ID;RACUN_ZAP;POZICIJA'
    SQL.Strings = (
      
        'select RP.RACUN_ID, RP.RACUN_ZAP, RP.POZICIJA, RP.REZERVACIJA_ID' +
        ','
      '       RP.TIP_PLACILO_ID, RP.PRIJAVA_ID, RP.VRSTA_REZKK,'
      '       RP.PARTNER_ID, RP.STEVILKA, RP.STEVILKA_RACUNA_EMA,'
      
        '       RP.ZNESEK, RP.NETO_ZNESEK, RP.DEVIZNI_ZNESEK, RP.DEVIZNI_' +
        'NETO_ZNESEK,'
      '       RP.PROVIZIJA, RP.STATUS,'
      '       RP.OBRAT_ID, RP.OSEBA_ID, RP.VALUTA_ID, RP.TECAJ,'
      '       RP.DATUM_UPDATE, RP.DATUM_PLAC, RP.ACQTRANSREF'
      'from RACUNI_PLACILA RP'
      'where RP.REZERVACIJA_ID = :P_id'
      '  and RP.TIP_PLACILO_ID = :KK')
    Left = 448
    Top = 90
    ParamData = <
      item
        Name = 'P_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'KK'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlRez_KKRACUN_ID: TFloatField
      DisplayLabel = 'Ra'#269'un'
      FieldName = 'RACUN_ID'
      Origin = 'RACUN_ID'
      Required = True
    end
    object sqlRez_KKRACUN_ZAP: TFloatField
      DisplayLabel = 'Ra'#269'un zap.'
      FieldName = 'RACUN_ZAP'
      Origin = 'RACUN_ZAP'
      Required = True
      Visible = False
    end
    object sqlRez_KKPOZICIJA: TFloatField
      FieldName = 'POZICIJA'
      Origin = 'POZICIJA'
      Required = True
      Visible = False
    end
    object sqlRez_KKREZERVACIJA_ID: TFloatField
      DisplayLabel = #352't. rezervacije'
      FieldName = 'REZERVACIJA_ID'
      Origin = 'REZERVACIJA_ID'
      Visible = False
    end
    object sqlRez_KKTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
      Origin = 'TIP_PLACILO_ID'
      Visible = False
    end
    object sqlRez_KKNazivPlacila: TStringField
      DisplayLabel = 'Naziv pla'#269'ila'
      FieldKind = fkCalculated
      FieldName = 'NazivPlacila'
      Size = 30
      Calculated = True
    end
    object sqlRez_KKPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
      Visible = False
    end
    object sqlRez_KKNazivPartner: TStringField
      DisplayLabel = 'Partner'
      FieldKind = fkCalculated
      FieldName = 'NazivPartner'
      Calculated = True
    end
    object sqlRez_KKSTEVILKA: TStringField
      DisplayLabel = #352'tevilka'
      FieldName = 'STEVILKA'
      Origin = 'STEVILKA'
      Size = 36
    end
    object sqlRez_KKZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
      DisplayFormat = '#######0.00'
      EditFormat = '#######0.00'
    end
    object sqlRez_KKNETO_ZNESEK: TFloatField
      FieldName = 'NETO_ZNESEK'
      Origin = 'NETO_ZNESEK'
      Visible = False
    end
    object sqlRez_KKDEVIZNI_ZNESEK: TFloatField
      FieldName = 'DEVIZNI_ZNESEK'
      Origin = 'DEVIZNI_ZNESEK'
      Visible = False
    end
    object sqlRez_KKDEVIZNI_NETO_ZNESEK: TFloatField
      FieldName = 'DEVIZNI_NETO_ZNESEK'
      Origin = 'DEVIZNI_NETO_ZNESEK'
      Visible = False
    end
    object sqlRez_KKDATUM_UPDATE: TDateTimeField
      DisplayLabel = 'Datum vpisa'
      FieldName = 'DATUM_UPDATE'
      Origin = 'DATUM_UPDATE'
    end
    object sqlRez_KKDATUM_PLAC: TDateTimeField
      DisplayLabel = 'Datum ra'#269'una'
      FieldName = 'DATUM_PLAC'
      Origin = 'DATUM_PLAC'
    end
    object sqlRez_KKPROVIZIJA: TFloatField
      FieldName = 'PROVIZIJA'
      Origin = 'PROVIZIJA'
      Visible = False
    end
    object sqlRez_KKSTATUS: TFloatField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Visible = False
    end
    object sqlRez_KKOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      Visible = False
    end
    object sqlRez_KKOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
      Visible = False
    end
    object sqlRez_KKVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Origin = 'VALUTA_ID'
      Visible = False
    end
    object sqlRez_KKTECAJ: TFloatField
      FieldName = 'TECAJ'
      Origin = 'TECAJ'
      Visible = False
    end
    object sqlRez_KKSTEVILKA_RACUNA_EMA: TFloatField
      FieldName = 'STEVILKA_RACUNA_EMA'
      Origin = 'STEVILKA_RACUNA_EMA'
    end
    object sqlRez_KKACQTRANSREF: TStringField
      FieldName = 'ACQTRANSREF'
      Origin = 'ACQTRANSREF'
      Size = 60
    end
    object sqlRez_KKPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
      Visible = False
    end
    object sqlRez_KKVRSTA_REZKK: TFloatField
      FieldName = 'VRSTA_REZKK'
      Origin = 'VRSTA_REZKK'
      Visible = False
    end
    object sqlRez_KKVrsta_rezKK_opis: TStringField
      DisplayLabel = 'Vrsta rezervacije'
      FieldKind = fkCalculated
      FieldName = 'Vrsta_rezKK_opis'
      Calculated = True
    end
  end
  object dsRez_KK: TDataSource
    DataSet = sqlRez_KK
    Left = 624
    Top = 90
  end
  object sqlOsn: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select RP.RACUN_ID, RP.RACUN_ZAP, RP.POZICIJA, RP.REZERVACIJA_ID' +
        ','
      '       RP.TIP_PLACILO_ID, RP.PRIJAVA_ID, RP.VRSTA_REZKK,'
      '       RP.PARTNER_ID, RP.STEVILKA, RP.STEVILKA_RACUNA_EMA,'
      
        '       RP.ZNESEK, RP.NETO_ZNESEK, RP.DEVIZNI_ZNESEK, RP.DEVIZNI_' +
        'NETO_ZNESEK,'
      '       RP.PROVIZIJA, RP.STATUS,'
      '       RP.OBRAT_ID, RP.OSEBA_ID, RP.VALUTA_ID, RP.TECAJ,'
      '       RP.DATUM_UPDATE, RP.DATUM_PLAC, RP.ACQTRANSREF'
      'from RACUNI_PLACILA RP')
    Left = 528
    Top = 90
  end
end
