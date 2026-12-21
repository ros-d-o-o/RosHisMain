object frmZgodovinaGosta: TfrmZgodovinaGosta
  Left = 0
  Top = 0
  Caption = 'Zgodovina gosta'
  ClientHeight = 477
  ClientWidth = 1363
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1363
    Height = 36
    Align = alTop
    BevelOuter = bvNone
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1359
    object Label41: TLabel
      Left = 7
      Top = 11
      Width = 31
      Height = 16
      Caption = 'Gost:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object edGostId: TcxTextEdit
      Left = 44
      Top = 6
      TabStop = False
      ParentFont = False
      Properties.ReadOnly = True
      Style.BorderStyle = ebsOffice11
      Style.Font.Charset = EASTEUROPE_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Arial'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Width = 110
    end
    object edImeGosta: TcxTextEdit
      Left = 154
      Top = 6
      TabStop = False
      AutoSize = False
      BeepOnEnter = False
      ParentFont = False
      Properties.CharCase = ecUpperCase
      Properties.ReadOnly = True
      Style.BorderStyle = ebsOffice11
      Style.Font.Charset = EASTEUROPE_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Arial'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 1
      Height = 24
      Width = 290
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 458
    Width = 1363
    Height = 19
    Panels = <>
    ExplicitTop = 457
    ExplicitWidth = 1359
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 422
    Width = 1363
    Height = 36
    Align = alBottom
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 421
    ExplicitWidth = 1359
    DesignSize = (
      1363
      36)
    object btn_zapripaketinfo: TcxButton
      Left = 1269
      Top = 5
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Cancel = True
      Caption = 'Zapri'
      ModalResult = 2
      OptionsImage.ImageIndex = 4
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ExplicitLeft = 1265
    end
  end
  object grdPromGost: TcxGrid
    Left = 0
    Top = 36
    Width = 1363
    Height = 386
    Align = alClient
    BevelInner = bvNone
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    LookAndFeel.Kind = lfStandard
    LookAndFeel.NativeStyle = True
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 1359
    ExplicitHeight = 385
    object grdPromGostDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvNever
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCustomDrawCell = grdPromGostDBTableView1CustomDrawCell
      DataController.DataSource = dsPromGost
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      Styles.Selection = frmStylesRcp.styleCxGridSelection
      object grdPromGostDBTableView1OPERACIJA: TcxGridDBColumn
        DataBinding.FieldName = 'OPERACIJA'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            ContentAlignment = taRightJustify
            Default = True
            ImageIndex = 342
            Kind = bkGlyph
          end>
        Properties.Images = frmStylesRcp.IkoneRcp
        Properties.OnButtonClick = grdPromGostDBTableView1OPERACIJAPropertiesButtonClick
        Options.ShowEditButtons = isebAlways
        Width = 40
      end
      object grdPromGostDBTableView1R_ID: TcxGridDBColumn
        DataBinding.FieldName = 'R_ID'
        FooterAlignmentHorz = taRightJustify
        Options.Editing = False
      end
      object grdPromGostDBTableView1D_ID: TcxGridDBColumn
        DataBinding.FieldName = 'D_ID'
        Visible = False
        Options.Editing = False
      end
      object grdPromGostDBTableView1P_ID: TcxGridDBColumn
        DataBinding.FieldName = 'P_ID'
        Visible = False
        Options.Editing = False
      end
      object grdPromGostDBTableView1HOTEL: TcxGridDBColumn
        DataBinding.FieldName = 'HOTEL'
        Options.Editing = False
        Width = 150
      end
      object grdPromGostDBTableView1PRIHOD: TcxGridDBColumn
        DataBinding.FieldName = 'PRIHOD'
        Options.Editing = False
        Width = 80
      end
      object grdPromGostDBTableView1ODHOD: TcxGridDBColumn
        DataBinding.FieldName = 'ODHOD'
        Options.Editing = False
        Width = 80
      end
      object grdPromGostDBTableView1DNI: TcxGridDBColumn
        DataBinding.FieldName = 'DNI'
        Options.Editing = False
        Width = 40
      end
      object grdPromGostDBTableView1CENA: TcxGridDBColumn
        DataBinding.FieldName = 'CENA'
        Options.Editing = False
        Width = 50
      end
      object grdPromGostDBTableView1OPOMBA: TcxGridDBColumn
        DataBinding.FieldName = 'OPOMBA'
        PropertiesClassName = 'TcxBlobEditProperties'
        Properties.BlobEditKind = bekMemo
        Properties.BlobPaintStyle = bpsText
        Properties.ImmediateDropDownWhenActivated = False
        Properties.ImmediateDropDownWhenKeyPressed = False
        Properties.MemoScrollBars = ssVertical
        Properties.PopupWidth = 400
        Properties.ReadOnly = True
        Width = 400
      end
      object grdPromGostDBTableView1SOBA: TcxGridDBColumn
        Caption = 'Soba'
        DataBinding.FieldName = 'SOBA'
      end
      object grdPromGostDBTableView1TIP_PROSTOR: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_PROSTOR'
        Options.Editing = False
        Width = 160
      end
      object grdPromGostDBTableView1SOB: TcxGridDBColumn
        DataBinding.FieldName = 'SOB'
        Options.Editing = False
        Width = 30
      end
      object grdPromGostDBTableView1OSEB: TcxGridDBColumn
        DataBinding.FieldName = 'OSEB'
        Options.Editing = False
        Width = 30
      end
      object grdPromGostDBTableView1PRIJ: TcxGridDBColumn
        DataBinding.FieldName = 'PRIJ'
        Options.Editing = False
        Width = 30
      end
      object grdPromGostDBTableView1STORITEV: TcxGridDBColumn
        DataBinding.FieldName = 'STORITEV'
        Options.Editing = False
        Width = 160
      end
      object grdPromGostDBTableView1CENIK: TcxGridDBColumn
        DataBinding.FieldName = 'CENIK'
        Options.Editing = False
        Width = 150
      end
      object grdPromGostDBTableView1S_ID: TcxGridDBColumn
        DataBinding.FieldName = 'S_ID'
        Options.Editing = False
        Width = 60
      end
      object grdPromGostDBTableView1POG: TcxGridDBColumn
        DataBinding.FieldName = 'POG'
        Options.Editing = False
        Width = 60
      end
      object grdPromGostDBTableView1IME_GOSTA: TcxGridDBColumn
        DataBinding.FieldName = 'IME_GOSTA'
        Options.Editing = False
        Width = 200
      end
      object grdPromGostDBTableView1PARTNER: TcxGridDBColumn
        DataBinding.FieldName = 'PARTNER'
        Options.Editing = False
        Width = 200
      end
      object grdPromGostDBTableView1STATUS_R: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS_R'
        Options.Editing = False
      end
      object grdPromGostDBTableView1STATUS: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS'
        Options.Editing = False
      end
    end
    object grdPromGostLevel1: TcxGridLevel
      GridView = grdPromGostDBTableView1
    end
  end
  object sqlPromGost: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select /*+ cursor_sharing_exact */'
      '       '#39'R'#39' Operacija,'
      '       RD.REZERVACIJA_ID R_ID, RD.DOLOCILO_ID D_ID, 0.0 P_ID,'
      '       SM.NAZIV Hotel, RD.NAZIV_OSEBA Ime_gosta,'
      
        '       RD.DATUM_ZAC Prihod, RD.DATUM_KON Odhod, RD.DATUM_KON - R' +
        'D.DATUM_ZAC Dni,'
      
        '       TP.NAZIV Tip_prostor, RD.KOLIKO_SOB Sob, RD.KOLIKO_OSEB O' +
        'seb, RD.KORISTI_OSEB Prij, null Soba,'
      
        '       SubStr(LTrim(coalesce(R.OPOMBA,'#39#39') || '#39' '#39' || coalesce(RD.' +
        'OPOMBA,'#39#39')),1,200) Opomba,'
      
        '       case when RS.POGODBA_ID is not null then coalesce(VC.NAZI' +
        'V,'#39'Pogodbeni'#39') end Cenik,'
      '       RS.STORITEV_ID S_ID, S.NAZIV Storitev, RS.CENA Cena,'
      '       R.POGODBA_ID Pog, P.NAZIV Partner, RD.OBRAT_ID,'
      '       R.STATUS Status_R, RD.STATUS Status'
      
        'from REZERV_DOLOCILA RD left outer join REZERV_STORITVE RS on RD' +
        '.REZERVACIJA_ID = RS.REZERVACIJA_ID and'
      
        '                                                              RD' +
        '.DOLOCILO_ID = RS.DOLOCILO_ID and'
      
        '                                                              RS' +
        '.VRSTA_STORITVE = 3'
      
        '                        left outer join STORITEV S on RS.VRSTA_S' +
        'TORITVE = S.VRSTA_STORITVE and'
      
        '                                                      RS.STORITE' +
        'V_ID = S.STORITEV_ID'
      
        '                        left outer join VRSTA_CENIKA VC on RS.PO' +
        'GODBA_ID = VC.CENIK_ID and'
      
        '                                                           VC.RE' +
        'C_ZDR = 1'
      
        '     ,REZERVACIJA R left outer join PARTNER P on R.PARTNER_ID = ' +
        'P.PARTNER_ID'
      '     ,STR_MESTO SM, TIP_PROSTOR TP'
      
        '     ,(select REZERVACIJA_ID,DOLOCILO_ID from REZERV_DOLOCILA wh' +
        'ere GOST_ID = :G_id'
      '       union'
      
        '       select REZERVACIJA_ID,POSTAVKA_ID as DOLOCILO_ID from PRI' +
        'JAVA where GOST_ID = :G_id) RG'
      'where RD.REZERVACIJA_ID = R.REZERVACIJA_ID'
      '  and RD.OBRAT_ID = SM.STR_MESTO_ID'
      '  and RD.TIP_PROSTORA = TP.TIP_PROSTOR_ID'
      '  and nvl(RD.VRSTA_PROSTORA,0) = TP.VRSTA_PROSTORA'
      '  and RD.REZERVACIJA_ID = RG.REZERVACIJA_ID'
      '  and RD.DOLOCILO_ID = RG.DOLOCILO_ID'
      'union'
      'select '#39'P'#39' Operacija,'
      
        '       PR.REZERVACIJA_ID R_ID, PR.POSTAVKA_ID D_ID, PR.PRIJAVA_I' +
        'D P_ID,'
      '       SM.NAZIV Hotel, G.NAZIV Ime_gosta,'
      
        '       Trunc(PR.DAT_PRI) Prihod, PR.DAT_ODH Odhod, PR.DAT_ODH - ' +
        'Trunc(PR.DAT_PRI) Dni,'
      
        '       TP.NAZIV Tip_prostor, 1.0 Sob, 1.0 Oseb, 1.0 Prij, PM.PRO' +
        'STOR_ID Soba,'
      '       SubStr(coalesce(PR.OPOMBA,'#39#39'),1,200) Opomba,'
      
        '       coalesce(VC.NAZIV,'#39'Pogodbeni'#39') Cenik, PM.STORITEV_ID S_ID' +
        ', S.NAZIV Storitev, PM.CENA_SIT Cena,'
      '       PM.POGODBA_ID Pog, P.NAZIV Partner, PR.OBRAT_ID,'
      '       PR.PRIJAVLJEN Status_R, PM.PRIJAVLJEN Status'
      
        'from PRIJAVA PR left outer join PARTNER P on PR.SKUPINA_ID = P.P' +
        'ARTNER_ID'
      
        '     ,PREMESTITEV PM left outer join VRSTA_CENIKA VC on PM.POGOD' +
        'BA_ID = VC.CENIK_ID and VC.REC_ZDR = 1'
      '     ,GOST G, STR_MESTO SM, TIP_PROSTOR TP, STORITEV S'
      'where PR.OBRAT_ID = SM.STR_MESTO_ID'
      '  and PR.GOST_ID = G.GOST_ID'
      '  and PM.VRSTA_STORITVE = S.VRSTA_STORITVE'
      '  and PM.STORITEV_ID = S.STORITEV_ID'
      '  and PM.TIP_PROSTOR_ID = TP.TIP_PROSTOR_ID'
      '  and PM.VRSTA_PROSTORA = TP.VRSTA_PROSTORA'
      '  and PM.VRSTA_STORITVE = 3'
      '  and PM.STATUS = '#39'A'#39
      '  and PR.PRIJAVA_ID = PM.PRIJAVA_ID'
      '  and PR.GOST_ID = :G_id'
      'order by Prihod desc, Operacija')
    Left = 544
    Top = 56
    ParamData = <
      item
        Name = 'G_id'
        DataType = ftFloat
        ParamType = ptInput
        Value = 308980.000000000000000000
      end>
    object sqlPromGostOPERACIJA: TStringField
      DisplayLabel = 'Op.'
      FieldName = 'OPERACIJA'
      Size = 1
    end
    object sqlPromGostR_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'R_ID'
    end
    object sqlPromGostD_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'D_ID'
      Visible = False
    end
    object sqlPromGostP_ID: TFloatField
      FieldName = 'P_ID'
      Visible = False
    end
    object sqlPromGostHOTEL: TStringField
      DisplayLabel = 'Hotel'
      FieldName = 'HOTEL'
      Size = 30
    end
    object sqlPromGostIME_GOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'IME_GOSTA'
      Size = 50
    end
    object sqlPromGostPRIHOD: TDateTimeField
      DisplayLabel = 'Prihod'
      DisplayWidth = 10
      FieldName = 'PRIHOD'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlPromGostODHOD: TDateTimeField
      DisplayLabel = 'Odhod'
      DisplayWidth = 10
      FieldName = 'ODHOD'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlPromGostDNI: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Dni'
      FieldName = 'DNI'
    end
    object sqlPromGostTIP_PROSTOR: TStringField
      DisplayLabel = 'Tip prostora'
      FieldName = 'TIP_PROSTOR'
      Size = 30
    end
    object sqlPromGostSOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Sob'
      FieldName = 'SOB'
    end
    object sqlPromGostOSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Oseb'
      FieldName = 'OSEB'
    end
    object sqlPromGostPRIJ: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prij'
      FieldName = 'PRIJ'
    end
    object sqlPromGostSOBA: TFloatField
      Alignment = taLeftJustify
      FieldName = 'SOBA'
    end
    object sqlPromGostOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 200
      FieldName = 'OPOMBA'
      Size = 200
    end
    object sqlPromGostCENIK: TStringField
      DisplayLabel = 'Cenik'
      FieldName = 'CENIK'
      Size = 30
    end
    object sqlPromGostS_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'S_ID'
    end
    object sqlPromGostSTORITEV: TStringField
      DisplayLabel = 'Storitev'
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlPromGostCENA: TFloatField
      DisplayLabel = 'Cena'
      FieldName = 'CENA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPromGostPOG: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Pog.'
      FieldName = 'POG'
    end
    object sqlPromGostPARTNER: TStringField
      DisplayLabel = 'Partner'
      FieldName = 'PARTNER'
      Size = 80
    end
    object sqlPromGostSTATUS_R: TStringField
      DisplayLabel = 'Stat R.'
      FieldName = 'STATUS_R'
      Size = 1
    end
    object sqlPromGostSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlPromGostOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Visible = False
    end
  end
  object dsPromGost: TDataSource
    DataSet = sqlPromGost
    Left = 610
    Top = 60
  end
  object sqlPromGost_ms: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select '#39'R'#39' Operacija,'
      '       RD.REZERVACIJA_ID R_ID, RD.DOLOCILO_ID D_ID, 0.0 P_ID,'
      '       SM.NAZIV Hotel, RD.NAZIV_OSEBA Ime_gosta,'
      '       RD.DATUM_ZAC Prihod, RD.DATUM_KON Odhod,'
      
        '       CAST(RD.DATUM_KON as FLOAT) -  CAST(RD.DATUM_ZAC AS FLOAT' +
        ') Dni,'
      
        '       TP.NAZIV Tip_prostor, RD.KOLIKO_SOB Sob, RD.KOLIKO_OSEB O' +
        'seb, RD.KORISTI_OSEB Prij, null Soba,'
      
        '       SUBSTRING(LTrim(coalesce(R.OPOMBA,'#39#39') + '#39' '#39' + coalesce(RD' +
        '.OPOMBA,'#39#39')),1,200) Opomba,'
      
        '       case when RS.POGODBA_ID is not null then coalesce(VC.NAZI' +
        'V,'#39'Pogodbeni'#39') end Cenik,'
      '       RS.STORITEV_ID S_ID, S.NAZIV Storitev, RS.CENA Cena,'
      '       R.POGODBA_ID Pog, P.NAZIV Partner, RD.OBRAT_ID,'
      '       R.STATUS Status_R, RD.STATUS Status'
      
        'from REZERV_DOLOCILA RD left outer join REZERV_STORITVE RS on RD' +
        '.REZERVACIJA_ID = RS.REZERVACIJA_ID and'
      
        '                                                              RD' +
        '.DOLOCILO_ID = RS.DOLOCILO_ID and'
      
        '                                                              RS' +
        '.VRSTA_STORITVE = 3'
      
        '                        left outer join STORITEV S on RS.VRSTA_S' +
        'TORITVE = S.VRSTA_STORITVE and'
      
        '                                                      RS.STORITE' +
        'V_ID = S.STORITEV_ID'
      
        '                        left outer join VRSTA_CENIKA VC on RS.PO' +
        'GODBA_ID = VC.CENIK_ID and'
      
        '                                                           VC.RE' +
        'C_ZDR = 1'
      
        '     ,REZERVACIJA R left outer join PARTNER P on R.PARTNER_ID = ' +
        'P.PARTNER_ID'
      '     ,STR_MESTO SM, TIP_PROSTOR TP'
      
        '     ,(select REZERVACIJA_ID,DOLOCILO_ID from REZERV_DOLOCILA wh' +
        'ere GOST_ID = :G_id'
      '       union'
      
        '       select REZERVACIJA_ID,POSTAVKA_ID as DOLOCILO_ID from PRI' +
        'JAVA where GOST_ID = :G_id) RG'
      'where RD.REZERVACIJA_ID = R.REZERVACIJA_ID'
      '  and RD.OBRAT_ID = SM.STR_MESTO_ID'
      '  and RD.TIP_PROSTORA = TP.TIP_PROSTOR_ID'
      '  and IsNull(RD.VRSTA_PROSTORA,0) = TP.VRSTA_PROSTORA'
      '  and RD.REZERVACIJA_ID = RG.REZERVACIJA_ID'
      '  and RD.DOLOCILO_ID = RG.DOLOCILO_ID'
      'union'
      'select '#39'P'#39' Operacija,'
      
        '       PR.REZERVACIJA_ID R_ID, PR.POSTAVKA_ID D_ID, PR.PRIJAVA_I' +
        'D P_ID,'
      '       SM.NAZIV Hotel, G.NAZIV Ime_gosta,'
      
        '       CAST(ROUND(CAST(PR.DAT_PRI AS FLOAT),0,1) AS DATETIME) Pr' +
        'ihod, PR.DAT_ODH Odhod,'
      
        '       CAST(PR.DAT_ODH as FLOAT) -  ROUND(CAST(PR.DAT_PRI AS FLO' +
        'AT),0,1)  Dni,'
      
        '       TP.NAZIV Tip_prostor, 1.0 Sob, 1.0 Oseb, 1.0 Prij, PM.PRO' +
        'STOR_ID Soba,'
      '       SUBSTRING(coalesce(PR.OPOMBA,'#39#39'),1,200) Opomba,'
      
        '       coalesce(VC.NAZIV,'#39'Pogodbeni'#39') Cenik, PM.STORITEV_ID S_ID' +
        ', S.NAZIV Storitev, PM.CENA_SIT Cena,'
      '       PM.POGODBA_ID Pog, P.NAZIV Partner, PR.OBRAT_ID,'
      '       PR.PRIJAVLJEN Status_R, PM.PRIJAVLJEN Status'
      
        'from PRIJAVA PR left outer join PARTNER P on PR.SKUPINA_ID = P.P' +
        'ARTNER_ID'
      
        '     ,PREMESTITEV PM left outer join VRSTA_CENIKA VC on PM.POGOD' +
        'BA_ID = VC.CENIK_ID and VC.REC_ZDR = 1'
      '     ,GOST G, STR_MESTO SM, TIP_PROSTOR TP, STORITEV S'
      'where PR.OBRAT_ID = SM.STR_MESTO_ID'
      '  and PR.GOST_ID = G.GOST_ID'
      '  and PM.VRSTA_STORITVE = S.VRSTA_STORITVE'
      '  and PM.STORITEV_ID = S.STORITEV_ID'
      '  and PM.TIP_PROSTOR_ID = TP.TIP_PROSTOR_ID'
      '  and PM.VRSTA_PROSTORA = TP.VRSTA_PROSTORA'
      '  and PM.VRSTA_STORITVE = 3'
      '  and PM.STATUS = '#39'A'#39
      '  and PR.PRIJAVA_ID = PM.PRIJAVA_ID'
      '  and PR.GOST_ID = :G_id'
      'order by Prihod desc, Operacija')
    Left = 694
    Top = 56
    ParamData = <
      item
        Name = 'G_id'
        DataType = ftFloat
        Value = '308980'
      end
      item
        Name = 'G_id'
        DataType = ftFloat
      end
      item
        Name = 'G_id'
        DataType = ftFloat
      end>
  end
  object sqlPom_mOpombe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select /*+ cursor_sharing_exact */'
      '       '#39'R'#39' Operacija,'
      '       RD.REZERVACIJA_ID R_ID, RD.DOLOCILO_ID D_ID, 0.0 P_ID,'
      '       SM.NAZIV Hotel, RD.NAZIV_OSEBA Ime_gosta,'
      
        '       RD.DATUM_ZAC Prihod, RD.DATUM_KON Odhod, RD.DATUM_KON - R' +
        'D.DATUM_ZAC Dni,'
      
        '       TP.NAZIV Tip_prostor, RD.KOLIKO_SOB Sob, RD.KOLIKO_OSEB O' +
        'seb, RD.KORISTI_OSEB Prij, null Soba,'
      
        '       SUBSTR(GET_OPOMBE_D_TXT(RD.REZERVACIJA_ID,RD.DOLOCILO_ID,' +
        '2),1,200) Opomba,'
      
        '       case when RS.POGODBA_ID is not null then coalesce(VC.NAZI' +
        'V,'#39'Pogodbeni'#39') end Cenik,'
      '       RS.STORITEV_ID S_ID, S.NAZIV Storitev, RS.CENA Cena,'
      '       R.POGODBA_ID Pog, P.NAZIV Partner, RD.OBRAT_ID,'
      '       R.STATUS Status_R, RD.STATUS Status'
      
        'from REZERV_DOLOCILA RD left outer join REZERV_STORITVE RS on RD' +
        '.REZERVACIJA_ID = RS.REZERVACIJA_ID and'
      
        '                                                              RD' +
        '.DOLOCILO_ID = RS.DOLOCILO_ID and'
      
        '                                                              RS' +
        '.VRSTA_STORITVE = 3'
      
        '                        left outer join STORITEV S on RS.VRSTA_S' +
        'TORITVE = S.VRSTA_STORITVE and'
      
        '                                                      RS.STORITE' +
        'V_ID = S.STORITEV_ID'
      
        '                        left outer join VRSTA_CENIKA VC on RS.PO' +
        'GODBA_ID = VC.CENIK_ID and'
      
        '                                                           VC.RE' +
        'C_ZDR = 1'
      
        '     ,REZERVACIJA R left outer join PARTNER P on R.PARTNER_ID = ' +
        'P.PARTNER_ID'
      '     ,STR_MESTO SM, TIP_PROSTOR TP'
      
        '     ,(select REZERVACIJA_ID,DOLOCILO_ID from REZERV_DOLOCILA wh' +
        'ere GOST_ID = :G_id'
      '       union'
      
        '       select REZERVACIJA_ID,POSTAVKA_ID as DOLOCILO_ID from PRI' +
        'JAVA where GOST_ID = :G_id) RG'
      'where RD.REZERVACIJA_ID = R.REZERVACIJA_ID'
      '  and RD.OBRAT_ID = SM.STR_MESTO_ID'
      '  and RD.TIP_PROSTORA = TP.TIP_PROSTOR_ID'
      '  and nvl(RD.VRSTA_PROSTORA,0) = TP.VRSTA_PROSTORA'
      '  and RD.REZERVACIJA_ID = RG.REZERVACIJA_ID'
      '  and RD.DOLOCILO_ID = RG.DOLOCILO_ID'
      'union'
      'select '#39'P'#39' Operacija,'
      
        '       PR.REZERVACIJA_ID R_ID, PR.POSTAVKA_ID D_ID, PR.PRIJAVA_I' +
        'D P_ID,'
      '       SM.NAZIV Hotel, G.NAZIV Ime_gosta,'
      
        '       Trunc(PR.DAT_PRI) Prihod, PR.DAT_ODH Odhod, PR.DAT_ODH - ' +
        'Trunc(PR.DAT_PRI) Dni,'
      
        '       TP.NAZIV Tip_prostor, 1.0 Sob, 1.0 Oseb, 1.0 Prij, PM.PRO' +
        'STOR_ID Soba,'
      '       SUBSTR(GET_OPOMBE_P_TXT(PR.PRIJAVA_ID,2),1,200) Opomba,'
      
        '       coalesce(VC.NAZIV,'#39'Pogodbeni'#39') Cenik, PM.STORITEV_ID S_ID' +
        ', S.NAZIV Storitev, PM.CENA_SIT Cena,'
      '       PM.POGODBA_ID Pog, P.NAZIV Partner, PR.OBRAT_ID,'
      '       PR.PRIJAVLJEN Status_R, PM.PRIJAVLJEN Status'
      
        'from PRIJAVA PR left outer join PARTNER P on PR.SKUPINA_ID = P.P' +
        'ARTNER_ID'
      
        '     ,PREMESTITEV PM left outer join VRSTA_CENIKA VC on PM.POGOD' +
        'BA_ID = VC.CENIK_ID and VC.REC_ZDR = 1'
      '     ,GOST G, STR_MESTO SM, TIP_PROSTOR TP, STORITEV S'
      'where PR.OBRAT_ID = SM.STR_MESTO_ID'
      '  and PR.GOST_ID = G.GOST_ID'
      '  and PM.VRSTA_STORITVE = S.VRSTA_STORITVE'
      '  and PM.STORITEV_ID = S.STORITEV_ID'
      '  and PM.TIP_PROSTOR_ID = TP.TIP_PROSTOR_ID'
      '  and PM.VRSTA_PROSTORA = TP.VRSTA_PROSTORA'
      '  and PM.VRSTA_STORITVE = 3'
      '  and PM.STATUS = '#39'A'#39
      '  and PR.PRIJAVA_ID = PM.PRIJAVA_ID'
      '  and PR.GOST_ID = :G_id'
      'order by Prihod desc, Operacija')
    Left = 776
    Top = 72
    ParamData = <
      item
        Name = 'G_id'
        DataType = ftFloat
        ParamType = ptInput
        Value = 308980.000000000000000000
      end>
  end
end
