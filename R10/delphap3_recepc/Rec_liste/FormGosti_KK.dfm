object frmGosti_KK: TfrmGosti_KK
  Left = 124
  Top = 191
  ActiveControl = pnl_KK
  Caption = 'Gosti - Kreditna Kartica'
  ClientHeight = 469
  ClientWidth = 1150
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 450
    Width = 1150
    Height = 19
    Panels = <>
    ExplicitTop = 449
    ExplicitWidth = 1146
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1150
    Height = 69
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    Visible = False
    ExplicitWidth = 1146
    object Label2: TLabel
      Left = 6
      Top = 40
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object EditObrat: TEdit
      Left = 49
      Top = 38
      Width = 301
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditObrat'
    end
    object Panel4: TPanel
      Left = 0
      Top = 0
      Width = 1150
      Height = 32
      Align = alTop
      BevelOuter = bvNone
      Caption = 'Seznam Gostov s Podano KK'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
      ExplicitWidth = 1146
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 414
    Width = 1150
    Height = 36
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitTop = 413
    ExplicitWidth = 1146
    DesignSize = (
      1150
      36)
    object btnCancel: TButton
      Left = 1064
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Zapri'
      ImageIndex = 4
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 2
      TabOrder = 0
      ExplicitLeft = 1060
    end
  end
  object grdGosti_KK: TcxGrid
    Left = 0
    Top = 69
    Width = 1150
    Height = 345
    Align = alClient
    BevelInner = bvNone
    BevelOuter = bvNone
    TabOrder = 3
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.NativeStyle = True
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 1146
    ExplicitHeight = 344
    object grdGosti_KKDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvNever
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsGosti_KK
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
      OptionsView.GroupByBox = False
      object grdGosti_KKDBTableView1Column1: TcxGridDBColumn
        Caption = 'Vsebina KK'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            ImageIndex = 342
            Kind = bkGlyph
          end>
        Properties.Images = frmStylesRcp.IkoneRcp
        Properties.ViewStyle = vsButtonsOnly
        Properties.OnButtonClick = grdGosti_KKDBTableView1Column1PropertiesButtonClick
        Options.ShowEditButtons = isebAlways
        Width = 79
      end
      object grdGosti_KKDBTableView1VIR: TcxGridDBColumn
        Caption = 'Vir'
        DataBinding.FieldName = 'VIR'
      end
      object grdGosti_KKDBTableView1ID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
      end
      object grdGosti_KKDBTableView1IME_GOSTA: TcxGridDBColumn
        Caption = 'Ime gosta'
        DataBinding.FieldName = 'IME_GOSTA'
      end
      object grdGosti_KKDBTableView1NASLOV: TcxGridDBColumn
        Caption = 'Naslov'
        DataBinding.FieldName = 'NASLOV'
      end
      object grdGosti_KKDBTableView1KRAJ: TcxGridDBColumn
        Caption = 'Kraj'
        DataBinding.FieldName = 'KRAJ'
      end
      object grdGosti_KKDBTableView1DRZAVA: TcxGridDBColumn
        Caption = 'Dr'#382'ava'
        DataBinding.FieldName = 'DRZAVA'
      end
      object grdGosti_KKDBTableView1OBRAT: TcxGridDBColumn
        Caption = 'Obrat'
        DataBinding.FieldName = 'OBRAT'
      end
      object grdGosti_KKDBTableView1PRIHOD: TcxGridDBColumn
        Caption = 'Prihod'
        DataBinding.FieldName = 'PRIHOD'
      end
      object grdGosti_KKDBTableView1ODHOD: TcxGridDBColumn
        Caption = 'Odhod'
        DataBinding.FieldName = 'ODHOD'
      end
    end
    object grdGosti_KKLevel1: TcxGridLevel
      GridView = grdGosti_KKDBTableView1
    end
  end
  object pnl_KK: TROS_L_okno
    Left = 358
    Top = 131
    Width = 411
    Height = 150
    OnShow = pnl_KKShow
    TabOrder = 4
    object Panel1: TPanel
      Left = 1
      Top = 99
      Width = 405
      Height = 30
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 0
      DesignSize = (
        405
        30)
      object btn_zapripaketinfo: TcxButton
        Left = 325
        Top = 1
        Width = 75
        Height = 25
        Anchors = [akRight, akBottom]
        Cancel = True
        Caption = 'Zapri'
        OptionsImage.ImageIndex = 4
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        TabOrder = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        OnClick = btn_zapripaketinfoClick
      end
    end
    object Panel8: TPanel
      Left = 1
      Top = 1
      Width = 405
      Height = 98
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 1
      object Label3: TLabel
        Left = 12
        Top = 71
        Width = 66
        Height = 16
        Caption = 'Veljavnost:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label4: TLabel
        Left = 12
        Top = 11
        Width = 51
        Height = 16
        Caption = #352'tevilka:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label5: TLabel
        Left = 12
        Top = 42
        Width = 30
        Height = 16
        Caption = 'CVC:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object edCVC: TcxTextEdit
        Left = 84
        Top = 38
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
        TabOrder = 0
        Height = 24
        Width = 110
      end
      object edSt: TcxTextEdit
        Left = 84
        Top = 8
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
        TabOrder = 1
        Width = 290
      end
      object edDat: TcxTextEdit
        Left = 84
        Top = 68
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
        TabOrder = 2
        Width = 110
      end
    end
  end
  object dsGosti_KK: TwwDataSource
    DataSet = sqlGosti_KK
    Left = 474
    Top = 32
  end
  object sqlGosti_KK: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select '#39'Gost'#39' VIR,'
      '       GOST.GOST_ID ID, '
      '       GOST.NAZIV IME_GOSTA,'
      
        '       GOST.NAS_ULICA NASLOV, SUBSTR((GOST.NAS_POSTA || '#39' '#39' || G' +
        'OST.NAS_KRAJ),1,40) KRAJ, '
      '       DRZAVA.NAZIV DRZAVA, '
      '       null OBRAT,'
      '       null PRIHOD, null ODHOD, '
      '       GOST.KREDIT_KARD KK_1, null KK_2,'
      '       GOST.KREDIT_KARD_2 KK_VELJ '
      'from GOST, DRZAVA  '
      'where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      
        '  and (coalesce(GOST.KREDIT_KARD,'#39' '#39') <> '#39' '#39' OR coalesce(GOST.KR' +
        'EDIT_KARD_2,'#39' '#39') <> '#39' '#39')'
      '  and (GOST.GOST_ID = :Gost_id OR :Gost_id = 0)'
      'union'
      'select '#39'Prijava'#39' VIR,'
      '       GOST.GOST_ID ID,'
      '       GOST.NAZIV IME_GOSTA,'
      
        '       GOST.NAS_ULICA NASLOV, SUBSTR((GOST.NAS_POSTA || '#39' '#39' || G' +
        'OST.NAS_KRAJ),1,40) KRAJ, '
      '       DRZAVA.NAZIV DRZAVA,'
      '       STR_MESTO.NAZIV OBRAT,'
      '       Trunc(PRIJAVA.DAT_PRI) PRIHOD, PRIJAVA.DAT_ODH ODHOD, '
      '       PRIJAVA.KK_1, PRIJAVA.KK_2,'
      '       PRIJAVA.KK_VELJ   '
      'from PRIJAVA, GOST, DRZAVA, STR_MESTO'
      'where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID'
      '  and PRIJAVA.OBRAT_ID = STR_MESTO.STR_MESTO_ID'
      
        '  and (coalesce(PRIJAVA.KK_1,'#39' '#39') <> '#39' '#39' OR coalesce(PRIJAVA.KK_' +
        '2,'#39' '#39') <> '#39' '#39' OR coalesce(PRIJAVA.KK_VELJ,'#39' '#39') <> '#39' '#39')'
      '  and PRIJAVA.OBRAT_ID between :OdObr and :DoObr'
      '  and (PRIJAVA.GOST_ID = :Gost_id OR :Gost_id = 0)'
      'union  '
      'select '#39'Rezerv'#39' VIR,'
      '       REZERVACIJA.REZERVACIJA_ID ID, '
      '       REZERVACIJA.NAZIV_OSEBA IME_GOSTA,'
      
        '       REZERVACIJA.NAS_ULICA NASLOV, SUBSTR((REZERVACIJA.POSTA_I' +
        'D || '#39' '#39' || REZERVACIJA.NAS_POSTA),1,40) KRAJ,'
      '       DRZAVA.NAZIV DRZAVA,'
      '       STR_MESTO.NAZIV OBRAT,'
      '       RD.PRIHOD, RD.ODHOD,  '
      '       REZERVACIJA.KK_1, REZERVACIJA.KK_2, REZERVACIJA.KK_VELJ'
      'from REZERVACIJA, STR_MESTO, DRZAVA,'
      
        '     (select REZERVACIJA_ID, Min(DATUM_ZAC) Prihod, Min(DATUM_KO' +
        'N) Odhod from REZERV_DOLOCILA group by REZERVACIJA_ID) RD'
      'where REZERVACIJA.REZERVACIJA_ID = RD.REZERVACIJA_ID'
      '  and REZERVACIJA.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)'
      '  and REZERVACIJA.OBRAT_ID = STR_MESTO.STR_MESTO_ID '
      
        '  and (coalesce(REZERVACIJA.KK_1,'#39' '#39') <> '#39' '#39' OR coalesce(REZERVA' +
        'CIJA.KK_2,'#39' '#39') <> '#39' '#39' OR coalesce(REZERVACIJA.KK_VELJ,'#39' '#39') <> '#39' ' +
        #39')'
      '  and REZERVACIJA.OBRAT_ID between :OdObr and :DoObr'
      
        '  and (REZERVACIJA.REZERVACIJA_ID in (select REZERVACIJA_ID from' +
        ' REZERV_DOLOCILA where nvl(STATUS,'#39' '#39')<>'#39'S'#39' and GOST_ID=:Gost_id'
      '                                     union '
      
        '                                     select REZERVACIJA_ID from ' +
        'PRIJAVA where PRIJAVLJEN<>'#39'S'#39' and REZERVACIJA_ID<>0 and GOST_ID=' +
        ':Gost_id)'
      '      OR :Gost_id = 0)  '
      '')
    Left = 404
    Top = 32
    ParamData = <
      item
        Name = 'Gost_id'
        ParamType = ptInput
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
        ParamType = ptInput
        Value = '111001'
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        ParamType = ptInput
        Value = '111001'
      end>
    object sqlGosti_KKVIR: TStringField
      FieldName = 'VIR'
      Visible = False
      Size = 7
    end
    object sqlGosti_KKID: TFloatField
      FieldName = 'ID'
      Visible = False
    end
    object sqlGosti_KKIME_GOSTA: TStringField
      FieldName = 'IME_GOSTA'
      Visible = False
      Size = 50
    end
    object sqlGosti_KKNASLOV: TStringField
      FieldName = 'NASLOV'
      Visible = False
      Size = 30
    end
    object sqlGosti_KKKRAJ: TStringField
      FieldName = 'KRAJ'
      Visible = False
      Size = 40
    end
    object sqlGosti_KKDRZAVA: TStringField
      FieldName = 'DRZAVA'
      Visible = False
      Size = 40
    end
    object sqlGosti_KKOBRAT: TStringField
      FieldName = 'OBRAT'
      Visible = False
      Size = 30
    end
    object sqlGosti_KKPRIHOD: TDateTimeField
      FieldName = 'PRIHOD'
      Visible = False
    end
    object sqlGosti_KKODHOD: TDateTimeField
      FieldName = 'ODHOD'
      Visible = False
    end
    object sqlGosti_KKKK_1: TStringField
      FieldName = 'KK_1'
      Visible = False
      Size = 150
    end
    object sqlGosti_KKKK_2: TStringField
      FieldName = 'KK_2'
      Visible = False
      Size = 50
    end
    object sqlGosti_KKKK_VELJ: TStringField
      FieldName = 'KK_VELJ'
      Visible = False
      Size = 50
    end
  end
end
