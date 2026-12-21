object frmZgodovinaGosta: TfrmZgodovinaGosta
  Left = 0
  Top = 0
  Caption = 'Zgodovina gosta'
  ClientHeight = 372
  ClientWidth = 1363
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1363
    Height = 31
    Align = alTop
    TabOrder = 0
    object Label41: TLabel
      Left = 10
      Top = 8
      Width = 22
      Height = 13
      Caption = 'Gost'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object edGostId: TcxTextEdit
      Left = 38
      Top = 3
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
      Left = 148
      Top = 3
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
    Top = 353
    Width = 1363
    Height = 19
    Panels = <>
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 329
    Width = 1363
    Height = 24
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object btn_zapripaketinfo: TcxButton
      Left = 1249
      Top = 1
      Width = 113
      Height = 22
      Align = alRight
      Cancel = True
      Caption = 'Zapri Informacije'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ModalResult = 2
      ParentFont = False
      TabOrder = 0
      Glyph.Data = {
        36050000424D3605000000000000360400002800000010000000100000000100
        08000000000000010000120B0000120B0000000100000000000000000000FFFF
        FF00FF00FF00D2D6D6008AA6FE009AB2FE005276FA007A96FE0092AAFA004266
        F2006A86F600869EFA004662E6005E76E600768AEA003652E200263ACE002E42
        CE004A5AD2005262D20002029A003636CA00EAEAEA00AAAAAA00000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000020202020214
        141414141402020202020202021414100F09090F101414020202020214100909
        0909090909091014020202141009151509090909151509101402021409151616
        1509091516161509140214110615171616151516161715061114140C06061517
        16161616171506060C1414060A0A0A1503030303150A0A0A0614140A0A0A0A15
        03030303150A0A0A0A14140D0707150303171703031507070D1414120B150303
        171515170303150B121402140B151717150404151717150B1402021412081515
        0808080815150812140202021413080505050505050813140202020202141413
        0E04040E13141402020202020202021414141414140202020202}
    end
  end
  object grdPromGost: TcxGrid
    Left = 0
    Top = 31
    Width = 1363
    Height = 298
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object grdPromGostDBTableView1: TcxGridDBTableView
      FilterBox.Visible = fvNever
      OnCustomDrawCell = grdPromGostDBTableView1CustomDrawCell
      DataController.DataSource = dsPromGost
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object grdPromGostDBTableView1OPERACIJA: TcxGridDBColumn
        DataBinding.FieldName = 'OPERACIJA'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            ContentAlignment = taRightJustify
            Default = True
            Glyph.Data = {
              36050000424D3605000000000000360400002800000010000000100000000100
              08000000000000010000330B0000330B00000001000000000000840000006B18
              00008C21000084291000B54A10008C3921009C422100734A290094633900B563
              390094634200CE734200CEAD8C00E7C6AD00FFDEB500FFE7CE00FFEFD600FFEF
              E700FFF7EF00FF00FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00131313131313
              1313131313131313131313131313080713131313131313131313131313131007
              0713131313131313131313131313110C0707131313131313131313131313110F
              0C070707070713131313131308070F10100E0E0F0C080707131313080D0D0F10
              0A0504090F0E0C070713080D0F11101010050210100F0E0C07070D0F11101010
              1005021010100F0E0C07121111101010030502101010100F0F07121211111010
              0A0301101010100F0F070F12121111101010101010100F120C08130F12121111
              11060B10100F120C081313130F141212120000100F100C081313131313130F12
              1210100E0C081313131313131313131313131313131313131313}
            Kind = bkGlyph
          end>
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
        Options.Editing = False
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
        DataType = ftFloat
        Name = 'G_id'
        ParamType = ptUnknown
        Value = '308980'
      end
      item
        DataType = ftFloat
        Name = 'G_id'
        ParamType = ptUnknown
      end
      item
        DataType = ftFloat
        Name = 'G_id'
        ParamType = ptUnknown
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
        DataType = ftFloat
        Name = 'G_id'
        ParamType = ptUnknown
        Value = '308980'
      end
      item
        DataType = ftFloat
        Name = 'G_id'
        ParamType = ptUnknown
      end
      item
        DataType = ftFloat
        Name = 'G_id'
        ParamType = ptUnknown
      end>
  end
end
