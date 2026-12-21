unit FormSestavljenIzpis;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, CheckLst, Buttons, DB, Mask, ExtCtrls,
  wwdbdatetimepicker, Quickrpt, QRCtrls, Printers, FormQRSestavljen, cxGraphics, 
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, 
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, 
  cxDBData, cxSplitter, cxGridLevel, cxClasses, cxGridCustomView, 
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, 
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, 
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, 
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, 
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer, 
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers, 
  dxPScxExtEditorProducers, dxSkinsdxBarPainter, RzButton, dxPSCore, 
  dxPScxCommon, RzPanel, cxLocalization, ImgList, cxGridExportLink, 
  RzShellDialogs, RzRadChk, RzEdit, cxContainer, cxTextEdit, cxMaskEdit, 
  cxDropDownEdit, cxCalendar, Menus, cxButtons, dxPScxPivotGridLnk, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxNavigator, Vcl.ComCtrls, dxCore, cxDateUtils, System.ImageList,
  dxDateRanges, dxScrollbarAnnotations, dxBarBuiltInMenu, dxPSdxPDFViewerLnk;

type
  TfrmSestavljenIzpis = class(TForm)
    sqlOsnova: TFDQuery;
    PnlSPodaj: TPanel;
    CBPreview: TCheckBox;
    OpenSettings: TOpenDialog;
    SaveSettings: TSaveDialog;
    sqlOsnovaP: TFDQuery;
    sqlOsnovaKat: TFDQuery;
    sqlOsnovaPKat: TFDQuery;
    sqlOsnovaKat_MS: TFDQuery;
    sqlOsnova_MS: TFDQuery;
    sqlOsnovaP_MS: TFDQuery;
    sqlOsnovaPKat_MS: TFDQuery;
    cbLandscape: TCheckBox;
    sqlOsnovaPP: TFDQuery;
    sqlOsnovaPPKat: TFDQuery;
    wwQuery1: TFDQuery;
    w:      TcxGridDBTableView;
    grdLevel1: TcxGridLevel;
    grd:    TcxGrid;
    dss:    TDataSource;
    cxGridPopupMenu1: TcxGridPopupMenu;
    sqlSestavljen: TFDQuery;
    cp: TdxComponentPrinter;
    pl: TdxGridReportLink;
    tb1:    TRzToolbar;
    RzToolButton1: TRzToolButton;
    RzToolButton2: TRzToolButton;
    ImageList1: TImageList;
    save:   TRzSaveDialog;
    s1:     TcxSplitter;
    wColumn1: TcxGridDBColumn;
    g1: TRzGroupBox;
    CBStrm: TRzCheckBox;
    CBDne: TRzCheckBox;
    CBPar: TRzCheckBox;
    CBPlac: TRzCheckBox;
    CBKat: TRzCheckBox;
    GBDne: TRzGroupBox;
    Label12: TLabel;
    Label11: TLabel;
    MEOdDne: TcxDateEdit;
    MEDoDne: TcxDateEdit;
    GBStrm: TRzGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    STOdStrm: TStaticText;
    STDoStrm: TStaticText;
    MEOdStrm: TRzMaskEdit;
    MEDoStrm: TRzMaskEdit;
    GBPar: TRzGroupBox;
    Label10: TLabel;
    Label9: TLabel;
    STOdPar: TStaticText;
    STDoPar: TStaticText;
    MEOdPar: TRzMaskEdit;
    MEDoPar: TRzMaskEdit;
    GBPlac: TRzGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    STOdPlac: TStaticText;
    STDoPlac: TStaticText;
    MEOdPlac: TRzMaskEdit;
    MEDoPlac: TRzMaskEdit;
    GBKat: TRzGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    STOdKat: TStaticText;
    STDoKat: TStaticText;
    MEOdKat: TRzMaskEdit;
    MEDoKat: TRzMaskEdit;
    GBPolja: TRzGroupBox;
    Label15: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    CBPolja: TCheckListBox;
    ListSort: TCheckListBox;
    EdNaslov: TRzEdit;
    cbPromet: TRzCheckBox;
    OKBtn: TcxButton;
    RzButton1: TcxButton;
    CancelBtn: TcxButton;
    BitBtn1: TcxButton;
    RzButton2: TcxButton;
    ShraniBtn: TcxButton;
    NaloziBtn: TcxButton;
    SpeedButton1: TcxButton;
    SpeedButton2: TcxButton;
    SpeedButton3: TcxButton;
    sqlOsnovaPP_MS: TFDQuery;
    wColumn2: TcxGridDBColumn;
    FDQuery1: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure OKBtnClick(Sender: TObject);
    procedure MEOdStrmExit(Sender: TObject);
    procedure MEDoStrmExit(Sender: TObject);
    procedure MEOdStrmChange(Sender: TObject);
    procedure MEDoStrmChange(Sender: TObject);
    procedure CBStrmClick(Sender: TObject);
    procedure CBStrmExit(Sender: TObject);
    procedure CBParExit(Sender: TObject);
    procedure CBParClick(Sender: TObject);
    procedure CBDneClick(Sender: TObject);
    procedure CBDneExit(Sender: TObject);
    procedure MEOdParExit(Sender: TObject);
    procedure MEDoParExit(Sender: TObject);
    procedure MEOdPlacExit(Sender: TObject);
    procedure MEDoPlacExit(Sender: TObject);
    procedure MEOdParChange(Sender: TObject);
    procedure MEDoParChange(Sender: TObject);
    procedure MEOdPlacChange(Sender: TObject);
    procedure MEDoPlacChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: char);
    procedure ShraniBtnClick(Sender: TObject);
    procedure NaloziBtnClick(Sender: TObject);
    procedure MEOdPlacKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure MEDoPlacKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure MEOdParKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure MEDoParKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure MEOdStrmKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure MEDoStrmKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
    procedure MEOdKatChange(Sender: TObject);
    procedure MEDoKatChange(Sender: TObject);
    procedure MEOdKatExit(Sender: TObject);
    procedure MEDoKatExit(Sender: TObject);
    procedure MEOdKatKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure MEDoKatKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure RzButton1Click(Sender: TObject);
    procedure RzButton2Click(Sender: TObject);
    procedure RzToolButton2Click(Sender: TObject);
    procedure RzToolButton1Click(Sender: TObject);
    procedure RzBitBtn1Click(Sender: TObject);

  private
    Visina:   integer;
    Tabelca:  variant;
    Telo_SQL: string;
    Polja_SQL, Pogoj_SQL, Group_Sql, Order_Sql: string;
    MResized: boolean;
    Oracle:   boolean;
    ID_stor:  byte;
    St_Polj:  integer;

    { Private declarations }
    procedure Sestavi_Polja;
    procedure Sestavi_Pogoj;
    procedure Sestavi_Group;
    procedure Sestavi_Order;
    procedure Shrani_setingse;
    procedure Nalozi_setingse(O: boolean);
    function Index_Tabelca(Ime: string): integer;
    procedure Nastavi_Izborne_Panele;
    procedure Pripravi_Report(p: TqrSestavljen);
    function ComponentByName(Ime: string; p: Tqrsestavljen): TComponent;
  public
    { Public declarations }
    procedure Obdelaj(ID: byte);
  end;

var
  frmSestavljenIzpis: TfrmSestavljenIzpis;

const
  Visina_Min = 0;
  Visina_Max = 65;
//      St_Polj    = 11;

implementation

uses
  DataSQL, StrFunc, UnitListeREC, AsciiStandard, OdjavaGlob, Global_params, 
  RecpGlob, UnitKonvertSQL, AppGlob, DataObracun;

{$R *.DFM}

procedure TFrmSestavljenIzpis.Nastavi_Izborne_Panele;
var
  Nova_Visina: integer;
begin

  if CBStrm.Checked then
  begin
//    GBStrm.Height  := Visina_Max;
    GBStrm.Visible := True;
  end
  else
  begin
//    GBStrm.Height  := Visina_Min;
    GBStrm.Visible := False;
  end;
  if CBPar.Checked then
  begin
//    GBPar.Height  := Visina_Max;
    GBPar.Visible := True;
  end
  else
  begin
//    GBPar.Height  := Visina_Min;
    GBPar.Visible := False;
  end;
  if CBPlac.Checked then
  begin
//    GBPlac.Height  := Visina_Max;
    GBPlac.Visible := True;
  end
  else
  begin
//    GBPlac.Height  := Visina_Min;
    GBPlac.Visible := False;
  end;
  if CBDne.Checked then
  begin
//    GBDne.Height  := Visina_Max;
    GBDne.Visible := True;
  end
  else
  begin
//    GBDne.Height  := Visina_Min;
    GBDne.Visible := False;
  end;
  if CBKat.Checked then
  begin
//    GBKat.Height  := Visina_Max;
    GBKat.Visible := True;
  end
  else
  begin
//    GBKat.Height  := Visina_Min;
    GBKat.Visible := False;
  end;


//  Nova_Visina := Visina;
//  if not (CBStrm.Checked) then
//    Nova_Visina := Nova_Visina - (Visina_max - Visina_Min);
//  if not (CBDne.Checked) then
//    Nova_Visina := Nova_Visina - (Visina_max - Visina_Min);
//  if not (CBPar.Checked) then
//    Nova_Visina := Nova_Visina - (Visina_max - Visina_Min);
//  if not (CBPlac.Checked) then
//    Nova_Visina := Nova_Visina - (Visina_max - Visina_Min);
//  if not (CBKat.Checked) then
//    Nova_Visina := Nova_Visina - (Visina_max - Visina_Min);
//
//  if not (MResized) then
//  begin
//    Top    := Top - Round((Nova_Visina - Height) / 2);
//    Height := Nova_Visina;
//  end;

end;


procedure TfrmSestavljenIzpis.Obdelaj(ID: byte);
begin
  Oracle  := True;
  Id_Stor := ID;
  frmSestavljenIzpis.WindowState := wsMaximized;

  If Id_Stor = 1 Then
  Begin
    if not SestavljeniKat_prm and not VecKategorij_prm Then Begin
        St_polj := 35;
        Visina     := Height;
        Tabelca    := VarArrayCreate([1, 35], varVariant);
        Tabelca[1] := VarArrayOf( [60,'STR.MESTO'       ,'A.OBRAT_ID'       ,'OBRAT'       ,'NE' ,'NE' , 'OBRAT_ID'       , 'A.OBRAT_ID'                   ]);
        Tabelca[2] := VarArrayOf([150,'STR.MESTO NAZIV' ,'A.STRMESTO'       ,'STRMESTO'    ,'NE' ,'NE' , 'OBRAT_ID'       , 'A.OBRAT_ID,A.STRMESTO'        ]);
        Tabelca[3] := VarArrayOf( [60,'IZVOR STR.MESTO' ,'A.STR_MESTO_ID'   ,'STR_MESTO_ID','NE' ,'NE' , 'STR_MESTO_ID'   , 'A.STR_MESTO_ID'               ]);
        Tabelca[4] := VarArrayOf( [150,'IZVOR SM NAZIV' ,'A.STRMESTO_IZVOR' ,'STRMESTO_IZVOR','NE','NE', 'STRMESTO_IZVOR' , 'A.STRMESTO_IZVOR'             ]);
        Tabelca[5] := VarArrayOf([150,'KONTO'           ,'A.KONTO'          ,'KONTO'       ,'NE' ,'NE' , 'KONTO'          , 'A.KONTO'                      ]);
        Tabelca[6] := VarArrayOf( [80,'DATUM'           ,'A.DATUM'          ,'DATUM'       ,'NE' ,'NE' , 'DATUM'          , 'A.DATUM'                      ]);
        Tabelca[7] := VarArrayOf( [80,'DAN V TEDNU'     ,'A.DAN_V_TEDNU'    ,'DAN_V_TEDNU' ,'NE' ,'NE' , 'DAN_V_TEDNU'    , 'A.DAN,A.DAN_V_TEDNU'          ]);
        Tabelca[8] := VarArrayOf( [80,'MESEC'           ,'A.MESEC'          ,'MESEC'       ,'NE' ,'NE' , 'MESEC'          , 'A.MESEC'                      ]);
        Tabelca[9] := VarArrayOf( [80,'LETO'            ,'A.LETO'           ,'LETO'        ,'NE' ,'NE' , 'LETO'           , 'A.LETO'                       ]);
        Tabelca[10]:= VarArrayOf([100,'TIP PROSTORA'    ,'A.TIP_PROSTORA'   ,'TIP_PROSTORA','NE' ,'NE' , 'TIP_PROSTORA'   , 'A.TIP_PROSTORA'               ]);
        Tabelca[11]:= VarArrayOf([100,'TIP GOSTA'       ,'A.TIP_GOST'       ,'TIP_GOST'    ,'NE' ,'NE' , 'TIP_GOST'       , 'A.TIP_GOST'                   ]);
        Tabelca[12]:= VarArrayOf([100,'TIP PROGRAMA'    ,'A.TIP_PROGRAM'    ,'TIP_PROGRAM' ,'NE' ,'NE' , 'TIP_PROGRAM'    , 'A.TIP_PROGRAM'                ]);
        Tabelca[13]:= VarArrayOf([100,'PRODAJNI KANAL'  ,'A.PROD_KANAL'     ,'PROD_KANAL'  ,'NE' ,'NE' , 'PROD_KANAL'     , 'A.PROD_KANAL'                 ]);
        Tabelca[14]:= VarArrayOf([130,'SKUPINA'         ,'A.SKUPINA'        ,'SKUPINA'     ,'NE' ,'NE' , 'SKUPINA'        , 'A.SKUPINA'                    ]);
        Tabelca[15]:= VarArrayOf( [45,'DRŽAVA OZNAKA'   ,'A.DRZ'            ,'DRZ'         ,'NE' ,'NE' , 'DRZ'            , 'A.DRZ'                        ]);
        Tabelca[16]:= VarArrayOf([150,'DRŽAVA NAZIV'    ,'A.DRZAVA'         ,'DRZAVA'      ,'NE' ,'NE' , 'DRZAVA'         , 'A.DRZAVA'                     ]);
        Tabelca[17]:= VarArrayOf([120,'REGIJA'          ,'A.REGIJA'         ,'REGIJA'      ,'NE' ,'NE' , 'REGIJA'         , 'A.REGIJA'                     ]);
        Tabelca[18]:= VarArrayOf([120,'DOMAČI-TUJI'     ,'A.GOSTI'          ,'GOSTI'       ,'NE' ,'NE' , 'GOSTI'          , 'A.GOSTI'                      ]);
        Tabelca[19]:= VarArrayOf([120,'POGODBA'         ,'A.POGODBA_ID'     ,'POGODBA'     ,'NE' ,'NE' , 'POGODBA_ID'     , 'A.POGODBA_ID'                 ]);
        Tabelca[20]:= VarArrayOf([120,'CENIK'           ,'A.CENIK'          ,'CENIK'       ,'NE' ,'NE' , 'CENIK'          , 'A.CENIK'                      ]);
        Tabelca[21]:= VarArrayOf([200,'KRITERIJ NAZIV'  ,'A.KRITERIJ'       ,'KRITERIJ'    ,'NE' ,'NE' , 'KRITERIJ_ID'    , 'A.KRITERIJ,A.KRITERIJ_ID'     ]);
        Tabelca[22]:= VarArrayOf([120,'VRSTA STORITVE'  ,'A.VRSTA_STOR'     ,'VRSTA_STOR'  ,'NE' ,'NE' , 'VRSTA_STORITVE' , 'A.VRSTA_STOR,A.VRSTA_STORITVE']);
        Tabelca[23]:= VarArrayOf([150,'STORITEV NAZIV'  ,'A.STORITEV'       ,'STORITEV'    ,'NE' ,'NE' , 'STORITEV'       , 'A.STORITEV'                   ]);
        Tabelca[24]:= VarArrayOf( [70,'Davek'           ,'A.DAVEK'          ,'DAVEK'       ,'DA' ,'DA' , 'DAVEK'          , 'A.DAVEK'                      ]);
        Tabelca[25]:= VarArrayOf( [70,'Osnova'          ,'A.OSNOVA'         ,'OSNOVA'      ,'DA' ,'DA' , 'OSNOVA'         , 'A.OSNOVA'                     ]);
        Tabelca[26]:= VarArrayOf( [70,'Promet'          ,'A.PROMET'         ,'PROMET'      ,'DA' ,'DA' , 'PROMET'         , 'A.PROMET'                     ]);
        Tabelca[27]:= VarArrayOf( [70,'Popust'          ,'A.POPUST'         ,'POPUST'      ,'DA' ,'DA' , 'POPUST'         , 'A.POPUST'                     ]);
        Tabelca[28]:= VarArrayOf( [70,'Neto pop.'       ,'A.POPUST_N'       ,'POPUST_N'    ,'DA' ,'DA' , 'POPUST_N'       , 'A.POPUST_N'                   ]);
        Tabelca[29]:= VarArrayOf( [70,'Znesek'          ,'A.ZNESEK'         ,'ZNESEK'      ,'DA' ,'DA' , 'ZNESEK'         , 'A.ZNESEK'                     ]);
        Tabelca[30]:= VarArrayOf( [50,'Količina'        ,'A.KOLICINA'       ,'KOLICINA'    ,'DA' ,'DA' , 'KOLICINA'       , 'A.KOLICINA'                   ]);
        Tabelca[31]:= VarArrayOf( [50,'Nočitve'         ,'A.ST_NOCITEV'     ,'ST_NOCITEV'  ,'DA' ,'DA' , 'ST_NOCITEV'     , 'A.ST_NOCITEV'                 ]);
        Tabelca[32]:= VarArrayOf( [50,'Davek %'         ,'A.DAVEK_PROC'     ,'DAVEK_PROC'  ,'NE' ,'DA' , 'DAVEK_PROC'     , 'A.DAVEK_PROC'                 ]);
        Tabelca[33]:= VarArrayOf( [50,'Cena'            ,'case SUM(A.KOLICINA) when 0 then 0 else SUM(A.ZNESEK)/SUM(A.KOLICINA) end','CENA','NE' ,'DA' , 'CENA', 'CENA'  ]);
        Tabelca[34]:= VarArrayOf( [50,'Povp.n.cena'     ,'case SUM(A.ST_NOCITEV) when 0 then 0 else SUM(A.OSNOVA)/SUM(A.ST_NOCITEV) end','NCENA','NE' ,'DA' , 'NCENA', 'CENA' ]);
        Tabelca[35]:= VarArrayOf( [50,'Popust %'        ,'case SUM(A.ZNESEK) when 0 then 0 else ROUND(SUM(A.POPUST)*100/SUM(A.ZNESEK),2) end','POP_P','NE' ,'DA' , 'POP_P', 'CENA' ]);
    End
    Else Begin
        St_polj := 38;
        Visina     := Height;
        Tabelca    := VarArrayCreate([1, 38], varVariant);
        Tabelca[1] := VarArrayOf( [60,'STR.MESTO'       ,'A.OBRAT_ID'       ,'OBRAT'       ,'NE' ,'NE' , 'OBRAT_ID'       , 'A.OBRAT_ID'                   ]);
        Tabelca[2] := VarArrayOf([150,'STR.MESTO NAZIV' ,'A.STRMESTO'       ,'STRMESTO'    ,'NE' ,'NE' , 'OBRAT_ID'       , 'A.OBRAT_ID,A.STRMESTO'        ]);
        Tabelca[3] := VarArrayOf([150,'KATEGORIJA.NAZIV','A.KATEGORIJA'     ,'KATEGORIJA'  ,'NE' ,'NE' , 'KATEGORIJA_ID'  , 'A.KATEGORIJA_ID,A.KATEGORIJA' ]);
        Tabelca[4] := VarArrayOf( [60,'IZVOR STR.MESTO' ,'A.STR_MESTO_ID'   ,'STR_MESTO_ID','NE' ,'NE' , 'STR_MESTO_ID'   , 'A.STR_MESTO_ID'               ]);
        Tabelca[5] := VarArrayOf( [150,'IZVOR SM NAZIV' ,'A.STRMESTO_IZVOR' ,'STRMESTO_IZVOR','NE','NE', 'STRMESTO_IZVOR' , 'A.STRMESTO_IZVOR'             ]);
        Tabelca[6] := VarArrayOf([150,'KONTO'           ,'A.KONTO'          ,'KONTO'       ,'NE' ,'NE' , 'KONTO'          , 'A.KONTO'                      ]);
        Tabelca[7] := VarArrayOf( [80,'DATUM'           ,'A.DATUM'          ,'DATUM'       ,'NE' ,'NE' , 'DATUM'          , 'A.DATUM'                      ]);
        Tabelca[8] := VarArrayOf( [80,'DAN V TEDNU'     ,'A.DAN_V_TEDNU'    ,'DAN_V_TEDNU' ,'NE' ,'NE' , 'DAN_V_TEDNU'    , 'A.DAN,A.DAN_V_TEDNU'          ]);
        Tabelca[9] := VarArrayOf( [80,'MESEC'           ,'A.MESEC'          ,'MESEC'       ,'NE' ,'NE' , 'MESEC'          , 'A.MESEC'                      ]);
        Tabelca[10] := VarArrayOf( [80,'LETO'            ,'A.LETO'           ,'LETO'        ,'NE' ,'NE' , 'LETO'           , 'A.LETO'                       ]);
        Tabelca[11]:= VarArrayOf([100,'TIP PROSTORA'    ,'A.TIP_PROSTORA'   ,'TIP_PROSTORA','NE' ,'NE' , 'TIP_PROSTORA'   , 'A.TIP_PROSTORA'               ]);
        Tabelca[12]:= VarArrayOf([100,'TIP GOSTA'       ,'A.TIP_GOST'       ,'TIP_GOST'    ,'NE' ,'NE' , 'TIP_GOST'       , 'A.TIP_GOST'                   ]);
        Tabelca[13]:= VarArrayOf([100,'TIP PROGRAMA'    ,'A.TIP_PROGRAM'    ,'TIP_PROGRAM' ,'NE' ,'NE' , 'TIP_PROGRAM'    , 'A.TIP_PROGRAM'                ]);
        Tabelca[14]:= VarArrayOf([100,'PRODAJNI KANAL'  ,'A.PROD_KANAL'     ,'PROD_KANAL'  ,'NE' ,'NE' , 'PROD_KANAL'     , 'A.PROD_KANAL'                 ]);
        Tabelca[15]:= VarArrayOf([130,'SKUPINA'         ,'A.SKUPINA'        ,'SKUPINA'     ,'NE' ,'NE' , 'SKUPINA'        , 'A.SKUPINA'                    ]);
        Tabelca[16]:= VarArrayOf( [45,'DRŽAVA OZNAKA'   ,'A.DRZ'            ,'DRZ'         ,'NE' ,'NE' , 'DRZ'            , 'A.DRZ'                        ]);
        Tabelca[17]:= VarArrayOf([150,'DRŽAVA NAZIV'    ,'A.DRZAVA'         ,'DRZAVA'      ,'NE' ,'NE' , 'DRZAVA'         , 'A.DRZAVA'                     ]);
        Tabelca[18]:= VarArrayOf([120,'REGIJA'          ,'A.REGIJA'         ,'REGIJA'      ,'NE' ,'NE' , 'REGIJA'         , 'A.REGIJA'                     ]);
        Tabelca[19]:= VarArrayOf([120,'DOMAČI-TUJI'     ,'A.GOSTI'          ,'GOSTI'       ,'NE' ,'NE' , 'GOSTI'          , 'A.GOSTI'                      ]);
        Tabelca[20]:= VarArrayOf([120,'KRITERIJ NAZIV'  ,'A.KRITERIJ'       ,'KRITERIJ'    ,'NE' ,'NE' , 'KRITERIJ_ID'    , 'A.KRITERIJ,A.KRITERIJ_ID'     ]);
        Tabelca[21]:= VarArrayOf([120,'POGODBA'         ,'A.POGODBA_ID'     ,'POGODBA'     ,'NE' ,'NE' , 'POGODBA_ID'     , 'A.POGODBA_ID'                 ]);
        Tabelca[22]:= VarArrayOf([120,'CENIK'           ,'A.CENIK'          ,'CENIK'       ,'NE' ,'NE' , 'CENIK'          , 'A.CENIK'                      ]);
        Tabelca[23]:= VarArrayOf([120,'VRSTA STORITVE'  ,'A.VRSTA_STOR'     ,'VRSTA_STOR'  ,'NE' ,'NE' , 'VRSTA_STORITVE' , 'A.VRSTA_STOR,A.VRSTA_STORITVE']);
        Tabelca[24]:= VarArrayOf([150,'STORITEV NAZIV'  ,'A.STORITEV'       ,'STORITEV'    ,'NE' ,'NE' , 'STORITEV'       , 'A.STORITEV'                   ]);
        Tabelca[25]:= VarArrayOf( [70,'Davek'           ,'A.DAVEK'          ,'DAVEK'       ,'DA' ,'DA' , 'DAVEK'          , 'A.DAVEK'                      ]);
        Tabelca[26]:= VarArrayOf( [70,'Osnova'          ,'A.OSNOVA'         ,'OSNOVA'      ,'DA' ,'DA' , 'OSNOVA'         , 'A.OSNOVA'                     ]);
        Tabelca[27]:= VarArrayOf( [70,'Promet'          ,'A.PROMET'         ,'PROMET'      ,'DA' ,'DA' , 'PROMET'         , 'A.PROMET'                     ]);
        Tabelca[28]:= VarArrayOf( [70,'Popust'          ,'A.POPUST'         ,'POPUST'      ,'DA' ,'DA' , 'POPUST'         , 'A.POPUST'                     ]);
        Tabelca[29]:= VarArrayOf( [70,'Neto pop.'       ,'A.POPUST_N'       ,'POPUST_N'    ,'DA' ,'DA' , 'POPUST_N'       , 'A.POPUST_N'                   ]);
        Tabelca[30]:= VarArrayOf( [70,'Znesek'          ,'A.ZNESEK'         ,'ZNESEK'      ,'DA' ,'DA' , 'ZNESEK'         , 'A.ZNESEK'                     ]);
        Tabelca[31]:= VarArrayOf( [50,'Količina'        ,'A.KOLICINA'       ,'KOLICINA'    ,'DA' ,'DA' , 'KOLICINA'       , 'A.KOLICINA'                   ]);
        Tabelca[32]:= VarArrayOf( [50,'Nočitve'         ,'A.ST_NOCITEV'     ,'ST_NOCITEV'  ,'DA' ,'DA' , 'ST_NOCITEV'     , 'A.ST_NOCITEV'                 ]);
//        Tabelca[32]:= VarArrayOf( [50,'Sob'             ,'A.ST_SOB'         ,'ST_SOB'      ,'DA' ,'DA' , 'ST_NOCITEV'     , 'A.ST_SOB'                     ]);
        Tabelca[33]:= VarArrayOf( [50,'Sob'             ,'A.ST_SOB'         ,'ST_SOB'      ,'DA' ,'DA' , 'ST_SOB'         , 'A.ST_SOB'                     ]);
        Tabelca[34]:= VarArrayOf( [50,'Davek %'         ,'A.DAVEK_PROC'     ,'DAVEK_PROC'  ,'NE' ,'DA' , 'DAVEK_PROC'     , 'A.DAVEK_PROC'                 ]);
        Tabelca[35]:= VarArrayOf( [50,'Cena'            ,'case SUM(A.KOLICINA) when 0 then 0 else SUM(A.ZNESEK)/SUM(A.KOLICINA) end','CENA','NE' ,'DA' , 'CENA', 'CENA'    ]);
//        Tabelca[35]:= VarArrayOf( [50,'Povp.n.cena'     ,'decode(SUM(A.KOLICINA),0,0,SUM(A.OSNOVA)/SUM(A.KOLICINA))','NCENA','NE' ,'DA' , 'NCENA', 'CENA' ]);
        Tabelca[36]:= VarArrayOf( [50,'Povp.n.cena'     ,'case SUM(A.ST_NOCITEV) when 0 then 0 else SUM(A.OSNOVA)/SUM(A.ST_NOCITEV) end','NCENA','NE' ,'DA' , 'NCENA', 'CENA' ]);
        Tabelca[37]:= VarArrayOf( [50,'Cena sobe'       ,'case SUM(A.ST_SOB) when 0 then 0 else SUM(A.OSNOVA)/SUM(A.ST_SOB) end','NCENAS','NE' ,'DA' , 'NCENAS', 'CENA' ]);
        Tabelca[38]:= VarArrayOf( [50,'Popust %'        ,'case SUM(A.ZNESEK) when 0 then 0 else ROUND(SUM(A.POPUST)*100/SUM(A.ZNESEK),2) end','POP_P','NE' ,'DA' , 'POP_P', 'CENA' ]);
    End;
  End
  Else Begin
    if MsSql then begin
        St_polj := 46;
        Visina     := Height;
        Tabelca    := VarArrayCreate([1, 46], varVariant);
        Tabelca[1] := VarArrayOf( [60,'STR.MESTO'       ,'A.OBRAT_ID'       ,'OBRAT'       ,'NE' ,'NE' , 'OBRAT_ID'       , 'A.OBRAT_ID'                   ]);
        Tabelca[2] := VarArrayOf([150,'STR.MESTO NAZIV' ,'A.STRMESTO'       ,'STRMESTO'    ,'NE' ,'NE' , 'OBRAT_ID'       , 'A.OBRAT_ID,A.STRMESTO'        ]);
        Tabelca[3] := VarArrayOf([150,'KATEGORIJA.NAZIV','A.KATEGORIJA'     ,'KATEGORIJA'  ,'NE' ,'NE' , 'KATEGORIJA_ID'  , 'A.KATEGORIJA_ID,A.KATEGORIJA' ]);
        Tabelca[4] := VarArrayOf( [60,'IZVOR STR.MESTO' ,'A.STR_MESTO_ID'   ,'STR_MESTO_ID','NE' ,'NE' , 'STR_MESTO_ID'   , 'A.STR_MESTO_ID'               ]);
        Tabelca[5] := VarArrayOf( [150,'IZVOR SM NAZIV' ,'A.STRMESTO_IZVOR' ,'STRMESTO_IZVOR','NE','NE', 'STRMESTO_IZVOR' , 'A.STRMESTO_IZVOR'             ]);
        Tabelca[6] := VarArrayOf([150,'KONTO'           ,'A.KONTO'          ,'KONTO'       ,'NE' ,'NE' , 'KONTO'          , 'A.KONTO'                      ]);
        Tabelca[7] := VarArrayOf( [80,'DATUM'           ,'A.DATUM'          ,'DATUM'       ,'NE' ,'NE' , 'DATUM'          , 'A.DATUM'                      ]);
        Tabelca[8] := VarArrayOf( [80,'DAN V TEDNU'     ,'A.DAN_V_TEDNU'    ,'DAN_V_TEDNU' ,'NE' ,'NE' , 'DAN_V_TEDNU'    , 'A.DAN,A.DAN_V_TEDNU'          ]);
        Tabelca[9] := VarArrayOf( [80,'MESEC'           ,'A.MESEC'          ,'MESEC'       ,'NE' ,'NE' , 'MESEC'          , 'A.MESEC'                      ]);
        Tabelca[10] := VarArrayOf( [80,'LETO'            ,'A.LETO'           ,'LETO'        ,'NE' ,'NE' , 'LETO'           , 'A.LETO'                       ]);
        Tabelca[11]:= VarArrayOf([100,'TIP PROSTORA'    ,'A.TIP_PROSTORA'   ,'TIP_PROSTORA','NE' ,'NE' , 'TIP_PROSTORA'   , 'A.TIP_PROSTORA'               ]);
        Tabelca[12]:= VarArrayOf([100,'TIP GOSTA'       ,'A.TIP_GOST'       ,'TIP_GOST'    ,'NE' ,'NE' , 'TIP_GOST'       , 'A.TIP_GOST'                   ]);
        Tabelca[13]:= VarArrayOf([100,'TIP PROGRAMA'    ,'A.TIP_PROGRAM'    ,'TIP_PROGRAM' ,'NE' ,'NE' , 'TIP_PROGRAM'    , 'A.TIP_PROGRAM'                ]);
        Tabelca[14]:= VarArrayOf([100,'PRODAJNI KANAL'  ,'A.PROD_KANAL'     ,'PROD_KANAL'  ,'NE' ,'NE' , 'PROD_KANAL'     , 'A.PROD_KANAL'                 ]);
        Tabelca[15]:= VarArrayOf([130,'SKUPINA'         ,'A.SKUPINA'        ,'SKUPINA'     ,'NE' ,'NE' , 'SKUPINA'        , 'A.SKUPINA'                    ]);
        Tabelca[16]:= VarArrayOf([130,'PLAČNIK'         ,'A.PLACNIK'        ,'PLACNIK'     ,'NE' ,'NE' , 'PLACNIK'        , 'A.PLACNIK'                    ]);
        Tabelca[17]:= VarArrayOf([130,'DAV. ZAVEZANCI'  ,'A.ZAVEZANEC'      ,'ZAVEZANEC'   ,'NE' ,'NE' , 'ZAVEZANEC'      , 'A.ZAVEZANEC'                  ]);
        Tabelca[18]:= VarArrayOf([130,'VRSTA PLAČILA'   ,'A.VRSTA_PLACILA'  ,'VRSTA_PLACILA','NE' ,'NE', 'VRSTA_PLACILA'  , 'A.VRSTA_PLACILA'              ]);
        Tabelca[19]:= VarArrayOf([130,'TIP PLAČILA'     ,'A.TIP_PLACILA'    ,'TIP_PLACILA' ,'NE' ,'NE' , 'TIP_PLACILA'    , 'A.TIP_PLACILA'                ]);
        Tabelca[20]:= VarArrayOf( [45,'DRŽAVA OZNAKA'   ,'A.DRZ'            ,'DRZ'         ,'NE' ,'NE' , 'DRZ'            , 'A.DRZ'                        ]);
        Tabelca[21]:= VarArrayOf([150,'DRŽAVA NAZIV'    ,'A.DRZAVA'         ,'DRZAVA'      ,'NE' ,'NE' , 'DRZAVA'         , 'A.DRZAVA'                     ]);
        Tabelca[22]:= VarArrayOf([120,'REGIJA'          ,'A.REGIJA'         ,'REGIJA'      ,'NE' ,'NE' , 'REGIJA'         , 'A.REGIJA'                     ]);
        Tabelca[23]:= VarArrayOf([200,'PRODAJNIK'       ,'A.OSEBJE'         ,'OSEBJE'      ,'NE' ,'NE' , 'OSEBJE'         , 'A.OSEBJE'                     ]);
        Tabelca[24]:= VarArrayOf([80, 'OS.PODROČJE'     ,'A.OSEBJE_PODROCJE','OSEBJE_PODROCJE','NE','NE','OSEBJE_PODROCJE', 'A.OSEBJE_PODROCJE'            ]);
        Tabelca[25]:= VarArrayOf([200,'SKRBNIK POG.'    ,'A.SKRBNIK'        ,'SKRBNIK'     ,'NE' ,'NE' , 'SKRBNIK'        , 'A.SKRBNIK'                    ]);
        Tabelca[26]:= VarArrayOf([200,'AGENT'           ,'A.AGENT'          ,'AGENT'       ,'NE' ,'NE' , 'AGENT'          , 'A.AGENT'                      ]);
        Tabelca[27]:= VarArrayOf([120,'DOMAČI-TUJI'     ,'A.GOSTI'          ,'GOSTI'       ,'NE' ,'NE' , 'GOSTI'          , 'A.GOSTI'                      ]);
        Tabelca[28]:= VarArrayOf([120,'KRITERIJ NAZIV'  ,'A.KRITERIJ'       ,'KRITERIJ'    ,'NE' ,'NE' , 'KRITERIJ_ID'    , 'A.KRITERIJ,A.KRITERIJ_ID'     ]);
        Tabelca[29]:= VarArrayOf([120,'POGODBA'         ,'A.POGODBA_ID'     ,'POGODBA'     ,'NE' ,'NE' , 'POGODBA_ID'     , 'A.POGODBA_ID'                 ]);
        Tabelca[30]:= VarArrayOf([120,'CENIK'           ,'A.CENIK'          ,'CENIK'       ,'NE' ,'NE' , 'CENIK'          , 'A.CENIK'                      ]);
        Tabelca[31]:= VarArrayOf([120,'VRSTA STORITVE'  ,'A.VRSTA_STOR'     ,'VRSTA_STOR'  ,'NE' ,'NE' , 'VRSTA_STORITVE' , 'A.VRSTA_STOR,A.VRSTA_STORITVE']);
        Tabelca[32]:= VarArrayOf([150,'STORITEV NAZIV'  ,'A.STORITEV'       ,'STORITEV'    ,'NE' ,'NE' , 'STORITEV'       , 'A.STORITEV'                   ]);
        Tabelca[33]:= VarArrayOf( [70,'Davek'           ,'A.DAVEK'          ,'DAVEK'       ,'DA' ,'DA' , 'DAVEK'          , 'A.DAVEK'                      ]);
        Tabelca[34]:= VarArrayOf( [70,'Osnova'          ,'A.OSNOVA'         ,'OSNOVA'      ,'DA' ,'DA' , 'OSNOVA'         , 'A.OSNOVA'                     ]);
        Tabelca[35]:= VarArrayOf( [70,'Promet'          ,'A.PROMET'         ,'PROMET'      ,'DA' ,'DA' , 'PROMET'         , 'A.PROMET'                     ]);
        Tabelca[36]:= VarArrayOf( [70,'Popust'          ,'A.POPUST'         ,'POPUST'      ,'DA' ,'DA' , 'POPUST'         , 'A.POPUST'                     ]);
        Tabelca[37]:= VarArrayOf( [70,'Neto pop.'       ,'A.POPUST_N'       ,'POPUST_N'    ,'DA' ,'DA' , 'POPUST_N'       , 'A.POPUST_N'                   ]);
        Tabelca[38]:= VarArrayOf( [70,'Storitve'        ,'A.STORITVE'       ,'STORITVE'    ,'DA' ,'DA' , 'STORITVE'       , 'A.STORITVE'                   ]);
        Tabelca[39]:= VarArrayOf( [50,'Količina'        ,'A.KOLICINA'       ,'KOLICINA'    ,'DA' ,'DA' , 'KOLICINA'       , 'A.KOLICINA'                   ]);
        Tabelca[40]:= VarArrayOf( [50,'Nočitve'         ,'A.ST_NOCITEV'     ,'ST_NOCITEV'  ,'DA' ,'DA' , 'ST_NOCITEV'     , 'A.ST_NOCITEV'                 ]);
        Tabelca[41]:= VarArrayOf( [50,'Sob'             ,'A.ST_SOB'         ,'ST_SOB'      ,'DA' ,'DA' , 'ST_SOB'         , 'A.ST_SOB'                     ]);
        Tabelca[42]:= VarArrayOf( [50,'Davek %'         ,'A.DAVEK_PROC'     ,'DAVEK_PROC'  ,'NE' ,'DA' , 'DAVEK_PROC'     , 'A.DAVEK_PROC'                 ]);
        Tabelca[43]:= VarArrayOf( [50,'Cena'            ,'case SUM(A.KOLICINA) when 0 then 0 else SUM(A.STORITVE)/SUM(A.KOLICINA) end','CENA','NE' ,'DA' , 'CENA', 'CENA'  ]);
        Tabelca[44]:= VarArrayOf( [50,'Povp.n.cena'     ,'case SUM(A.ST_NOCITEV) when 0 then 0 else SUM(A.OSNOVA)/SUM(A.ST_NOCITEV) end','NCENA','NE' ,'DA' , 'NCENA', 'CENA'  ]);
        Tabelca[45]:= VarArrayOf( [50,'Cena sobe'       ,'case SUM(A.ST_SOB) when 0 then 0 else SUM(A.OSNOVA)/SUM(A.ST_SOB) end','NCENAS','NE' ,'DA' , 'NCENAS', 'CENA' ]);
        Tabelca[46]:= VarArrayOf( [50,'Popust %'        ,'case SUM(A.STORITVE) when 0 then 0 else ROUND(SUM(A.POPUST)*100/SUM(A.STORITVE),2) end','POP_P','NE' ,'DA' , 'POP_P', 'CENA' ]);
    end
    else if not SestavljeniKat_prm and not VecKategorij_prm Then Begin
        St_polj := 43;
        Visina     := Height;
        Tabelca    := VarArrayCreate([1, 43], varVariant);
        Tabelca[1] := VarArrayOf( [60,'STR.MESTO'       ,'A.OBRAT_ID'       ,'OBRAT'       ,'NE' ,'NE' , 'OBRAT_ID'       , 'A.OBRAT_ID'                   ]);
        Tabelca[2] := VarArrayOf([150,'STR.MESTO NAZIV' ,'A.STRMESTO'       ,'STRMESTO'    ,'NE' ,'NE' , 'OBRAT_ID'       , 'A.OBRAT_ID,A.STRMESTO'        ]);
        Tabelca[3] := VarArrayOf( [60,'IZVOR STR.MESTO' ,'A.STR_MESTO_ID'   ,'STR_MESTO_ID','NE' ,'NE' , 'STR_MESTO_ID'   , 'A.STR_MESTO_ID'               ]);
        Tabelca[4] := VarArrayOf( [150,'IZVOR SM NAZIV' ,'A.STRMESTO_IZVOR' ,'STRMESTO_IZVOR','NE','NE', 'STRMESTO_IZVOR' , 'A.STRMESTO_IZVOR'             ]);
        Tabelca[5] := VarArrayOf([150,'KONTO'           ,'A.KONTO'          ,'KONTO'       ,'NE' ,'NE' , 'KONTO'          , 'A.KONTO'                      ]);
        Tabelca[6] := VarArrayOf( [80,'DATUM'           ,'A.DATUM'          ,'DATUM'       ,'NE' ,'NE' , 'DATUM'          , 'A.DATUM'                      ]);
        Tabelca[7] := VarArrayOf( [80,'DAN V TEDNU'     ,'A.DAN_V_TEDNU'    ,'DAN_V_TEDNU' ,'NE' ,'NE' , 'DAN_V_TEDNU'    , 'A.DAN,A.DAN_V_TEDNU'          ]);
        Tabelca[8] := VarArrayOf( [80,'MESEC'           ,'A.MESEC'          ,'MESEC'       ,'NE' ,'NE' , 'MESEC'          , 'A.MESEC'                      ]);
        Tabelca[9] := VarArrayOf( [80,'LETO'            ,'A.LETO'           ,'LETO'        ,'NE' ,'NE' , 'LETO'           , 'A.LETO'                       ]);
        Tabelca[10]:= VarArrayOf([100,'TIP PROSTORA'    ,'A.TIP_PROSTORA'   ,'TIP_PROSTORA','NE' ,'NE' , 'TIP_PROSTORA'   , 'A.TIP_PROSTORA'               ]);
        Tabelca[11] := VarArrayOf([100,'TIP GOSTA'      ,'A.TIP_GOST'       ,'TIP_GOST'    ,'NE' ,'NE' , 'TIP_GOST'       , 'A.TIP_GOST'                   ]);
        Tabelca[12]:= VarArrayOf([100,'TIP PROGRAMA'    ,'A.TIP_PROGRAM'    ,'TIP_PROGRAM' ,'NE' ,'NE' , 'TIP_PROGRAM'    , 'A.TIP_PROGRAM'                ]);
        Tabelca[13]:= VarArrayOf([100,'PRODAJNI KANAL'  ,'A.PROD_KANAL'     ,'PROD_KANAL'  ,'NE' ,'NE' , 'PROD_KANAL'     , 'A.PROD_KANAL'                 ]);
        Tabelca[14]:= VarArrayOf([130,'SKUPINA'         ,'A.SKUPINA'        ,'SKUPINA'     ,'NE' ,'NE' , 'SKUPINA'        , 'A.SKUPINA'                    ]);
        Tabelca[15]:= VarArrayOf([130,'PLAČNIK'         ,'A.PLACNIK'        ,'PLACNIK'     ,'NE' ,'NE' , 'PLACNIK'        , 'A.PLACNIK'                    ]);
        Tabelca[16]:= VarArrayOf([130,'DAV. ZAVEZANCI'  ,'A.ZAVEZANEC'      ,'ZAVEZANEC'   ,'NE' ,'NE' , 'ZAVEZANEC'      , 'A.ZAVEZANEC'                  ]);
        Tabelca[17]:= VarArrayOf([130,'VRSTA PLAČILA'   ,'A.VRSTA_PLACILA'  ,'VRSTA_PLACILA','NE' ,'NE', 'VRSTA_PLACILA'  , 'A.VRSTA_PLACILA'              ]);
        Tabelca[18]:= VarArrayOf([130,'TIP PLAČILA'     ,'A.TIP_PLACILA'    ,'TIP_PLACILA' ,'NE' ,'NE' , 'TIP_PLACILA'    , 'A.TIP_PLACILA'                ]);
        Tabelca[19]:= VarArrayOf( [45,'DRŽAVA OZNAKA'   ,'A.DRZ'            ,'DRZ'         ,'NE' ,'NE' , 'DRZ'            , 'A.DRZ'                        ]);
        Tabelca[20]:= VarArrayOf([150,'DRŽAVA NAZIV'    ,'A.DRZAVA'         ,'DRZAVA'      ,'NE' ,'NE' , 'DRZAVA'         , 'A.DRZAVA'                     ]);
        Tabelca[21]:= VarArrayOf([120,'REGIJA'          ,'A.REGIJA'         ,'REGIJA'      ,'NE' ,'NE' , 'REGIJA'         , 'A.REGIJA'                     ]);
        Tabelca[22]:= VarArrayOf([200,'OSEBJE'          ,'A.OSEBJE'         ,'OSEBJE'      ,'NE' ,'NE' , 'OSEBJE'         , 'A.OSEBJE'                     ]);
        Tabelca[23]:= VarArrayOf([80, 'OS.PODROČJE'     ,'A.OSEBJE_PODROCJE','OSEBJE_PODROCJE','NE','NE','OSEBJE_PODROCJE', 'A.OSEBJE_PODROCJE'            ]);
        Tabelca[24]:= VarArrayOf([120,'DOMAČI-TUJI'     ,'A.GOSTI'          ,'GOSTI'       ,'NE' ,'NE' , 'GOSTI'          , 'A.GOSTI'                      ]);
        Tabelca[25]:= VarArrayOf([120,'KRITERIJ NAZIV'  ,'A.KRITERIJ'       ,'KRITERIJ'    ,'NE' ,'NE' , 'KRITERIJ_ID'    , 'A.KRITERIJ,A.KRITERIJ_ID'     ]);
        Tabelca[26]:= VarArrayOf([120,'POGODBA'         ,'A.POGODBA_ID'     ,'POGODBA'     ,'NE' ,'NE' , 'POGODBA_ID'     , 'A.POGODBA_ID'                 ]);
        Tabelca[27]:= VarArrayOf([120,'CENIK'           ,'A.CENIK'          ,'CENIK'       ,'NE' ,'NE' , 'CENIK'          , 'A.CENIK'                      ]);
        Tabelca[28]:= VarArrayOf([120,'VRSTA STORITVE'  ,'A.VRSTA_STOR'     ,'VRSTA_STOR'  ,'NE' ,'NE' , 'VRSTA_STORITVE' , 'A.VRSTA_STOR,A.VRSTA_STORITVE']);
        Tabelca[29]:= VarArrayOf([150,'STORITEV NAZIV'  ,'A.STORITEV'       ,'STORITEV'    ,'NE' ,'NE' , 'STORITEV'       , 'A.STORITEV'                   ]);
        Tabelca[30]:= VarArrayOf( [70,'Davek'           ,'A.DAVEK'          ,'DAVEK'       ,'DA' ,'DA' , 'DAVEK'          , 'A.DAVEK'                      ]);
        Tabelca[31]:= VarArrayOf( [70,'Osnova'          ,'A.OSNOVA'         ,'OSNOVA'      ,'DA' ,'DA' , 'OSNOVA'         , 'A.OSNOVA'                     ]);
        Tabelca[32]:= VarArrayOf( [70,'Promet'          ,'A.PROMET'         ,'PROMET'      ,'DA' ,'DA' , 'PROMET'         , 'A.PROMET'                     ]);
        Tabelca[33]:= VarArrayOf( [70,'Popust'          ,'A.POPUST'         ,'POPUST'      ,'DA' ,'DA' , 'POPUST'         , 'A.POPUST'                     ]);
        Tabelca[34]:= VarArrayOf( [70,'Neto pop.'       ,'A.POPUST_N'       ,'POPUST_N'    ,'DA' ,'DA' , 'POPUST_N'       , 'A.POPUST_N'                   ]);
        Tabelca[35]:= VarArrayOf( [70,'Storitve'        ,'A.STORITVE'       ,'STORITVE'    ,'DA' ,'DA' , 'STORITVE'       , 'A.STORITVE'                   ]);
        Tabelca[36]:= VarArrayOf( [50,'Količina'        ,'A.KOLICINA'       ,'KOLICINA'    ,'DA' ,'DA' , 'KOLICINA'       , 'A.KOLICINA'                   ]);
        Tabelca[37]:= VarArrayOf( [50,'Nočitve'         ,'A.ST_NOCITEV'     ,'ST_NOCITEV'  ,'DA' ,'DA' , 'ST_NOCITEV'     , 'A.ST_NOCITEV'                 ]);
        Tabelca[38]:= VarArrayOf( [50,'Sob'             ,'A.ST_SOB'         ,'ST_SOB'      ,'DA' ,'DA' , 'ST_SOB'         , 'A.ST_SOB'                     ]);
        Tabelca[39]:= VarArrayOf( [50,'Davek %'         ,'A.DAVEK_PROC'     ,'DAVEK_PROC'  ,'NE' ,'DA' , 'DAVEK_PROC'     , 'A.DAVEK_PROC'                 ]);
        Tabelca[40]:= VarArrayOf( [50,'Cena'            ,'case SUM(A.KOLICINA) when 0 then 0 else SUM(A.STORITVE)/SUM(A.KOLICINA) end','CENA','NE' ,'DA' , 'CENA', 'CENA'  ]);
        Tabelca[41]:= VarArrayOf( [50,'Povp.n.cena'     ,'case SUM(A.ST_NOCITEV) when 0 then 0 else SUM(A.OSNOVA)/SUM(A.ST_NOCITEV) end','NCENA','NE' ,'DA' , 'NCENA', 'CENA'  ]);
        Tabelca[42]:= VarArrayOf( [50,'Cena sobe'       ,'case SUM(A.ST_SOB) when 0 then 0 else SUM(A.OSNOVA)/SUM(A.ST_SOB) end','NCENAS','NE' ,'DA' , 'NCENAS', 'CENA' ]);
        Tabelca[43]:= VarArrayOf( [50,'Popust %'        ,'case SUM(A.STORITVE) when 0 then 0 else ROUND(SUM(A.POPUST)*100/SUM(A.STORITVE),2) end','POP_P','NE' ,'DA' , 'POP_P', 'CENA' ]);
    End
    Else Begin
        St_polj := 44;
        Visina     := Height;
        Tabelca    := VarArrayCreate([1, 44], varVariant);
        Tabelca[1] := VarArrayOf( [60,'STR.MESTO'       ,'A.OBRAT_ID'       ,'OBRAT'       ,'NE' ,'NE' , 'OBRAT_ID'       , 'A.OBRAT_ID'                   ]);
        Tabelca[2] := VarArrayOf([150,'STR.MESTO NAZIV' ,'A.STRMESTO'       ,'STRMESTO'    ,'NE' ,'NE' , 'OBRAT_ID'       , 'A.OBRAT_ID,A.STRMESTO'        ]);
        Tabelca[3] := VarArrayOf([150,'KATEGORIJA.NAZIV','A.KATEGORIJA'     ,'KATEGORIJA'  ,'NE' ,'NE' , 'KATEGORIJA_ID'  , 'A.KATEGORIJA_ID,A.KATEGORIJA' ]);
        Tabelca[4] := VarArrayOf( [60,'IZVOR STR.MESTO' ,'A.STR_MESTO_ID'   ,'STR_MESTO_ID','NE' ,'NE' , 'STR_MESTO_ID'   , 'A.STR_MESTO_ID'               ]);
        Tabelca[5] := VarArrayOf( [150,'IZVOR SM NAZIV' ,'A.STRMESTO_IZVOR' ,'STRMESTO_IZVOR','NE','NE', 'STRMESTO_IZVOR' , 'A.STRMESTO_IZVOR'             ]);
        Tabelca[6] := VarArrayOf([150,'KONTO'           ,'A.KONTO'          ,'KONTO'       ,'NE' ,'NE' , 'KONTO'          , 'A.KONTO'                      ]);
        Tabelca[7] := VarArrayOf( [80,'DATUM'           ,'A.DATUM'          ,'DATUM'       ,'NE' ,'NE' , 'DATUM'          , 'A.DATUM'                      ]);
        Tabelca[8] := VarArrayOf( [80,'DAN V TEDNU'     ,'A.DAN_V_TEDNU'    ,'DAN_V_TEDNU' ,'NE' ,'NE' , 'DAN_V_TEDNU'    , 'A.DAN,A.DAN_V_TEDNU'          ]);
        Tabelca[9] := VarArrayOf( [80,'MESEC'           ,'A.MESEC'          ,'MESEC'       ,'NE' ,'NE' , 'MESEC'          , 'A.MESEC'                      ]);
        Tabelca[10] := VarArrayOf( [80,'LETO'            ,'A.LETO'           ,'LETO'        ,'NE' ,'NE' , 'LETO'           , 'A.LETO'                       ]);
        Tabelca[11]:= VarArrayOf([100,'TIP PROSTORA'    ,'A.TIP_PROSTORA'   ,'TIP_PROSTORA','NE' ,'NE' , 'TIP_PROSTORA'   , 'A.TIP_PROSTORA'               ]);
        Tabelca[12]:= VarArrayOf([100,'TIP GOSTA'       ,'A.TIP_GOST'       ,'TIP_GOST'    ,'NE' ,'NE' , 'TIP_GOST'       , 'A.TIP_GOST'                   ]);
        Tabelca[13]:= VarArrayOf([100,'TIP PROGRAMA'    ,'A.TIP_PROGRAM'    ,'TIP_PROGRAM' ,'NE' ,'NE' , 'TIP_PROGRAM'    , 'A.TIP_PROGRAM'                ]);
        Tabelca[14]:= VarArrayOf([100,'PRODAJNI KANAL'  ,'A.PROD_KANAL'     ,'PROD_KANAL'  ,'NE' ,'NE' , 'PROD_KANAL'     , 'A.PROD_KANAL'                 ]);
        Tabelca[15]:= VarArrayOf([130,'SKUPINA'         ,'A.SKUPINA'        ,'SKUPINA'     ,'NE' ,'NE' , 'SKUPINA'        , 'A.SKUPINA'                    ]);
        Tabelca[16]:= VarArrayOf([130,'PLAČNIK'         ,'A.PLACNIK'        ,'PLACNIK'     ,'NE' ,'NE' , 'PLACNIK'        , 'A.PLACNIK'                    ]);
        Tabelca[17]:= VarArrayOf([130,'DAV. ZAVEZANCI'  ,'A.ZAVEZANEC'      ,'ZAVEZANEC'   ,'NE' ,'NE' , 'ZAVEZANEC'      , 'A.ZAVEZANEC'                  ]);
        Tabelca[18]:= VarArrayOf([130,'VRSTA PLAČILA'   ,'A.VRSTA_PLACILA'  ,'VRSTA_PLACILA','NE' ,'NE', 'VRSTA_PLACILA'  , 'A.VRSTA_PLACILA'              ]);
        Tabelca[19]:= VarArrayOf([130,'TIP PLAČILA'     ,'A.TIP_PLACILA'    ,'TIP_PLACILA' ,'NE' ,'NE' , 'TIP_PLACILA'    , 'A.TIP_PLACILA'                ]);
        Tabelca[20]:= VarArrayOf( [45,'DRŽAVA OZNAKA'   ,'A.DRZ'            ,'DRZ'         ,'NE' ,'NE' , 'DRZ'            , 'A.DRZ'                        ]);
        Tabelca[21]:= VarArrayOf([150,'DRŽAVA NAZIV'    ,'A.DRZAVA'         ,'DRZAVA'      ,'NE' ,'NE' , 'DRZAVA'         , 'A.DRZAVA'                     ]);
        Tabelca[22]:= VarArrayOf([120,'REGIJA'          ,'A.REGIJA'         ,'REGIJA'      ,'NE' ,'NE' , 'REGIJA'         , 'A.REGIJA'                     ]);
        Tabelca[23]:= VarArrayOf([200,'OSEBJE'          ,'A.OSEBJE'         ,'OSEBJE'      ,'NE' ,'NE' , 'OSEBJE'         , 'A.OSEBJE'                     ]);
        Tabelca[24]:= VarArrayOf([80, 'OS.PODROČJE'     ,'A.OSEBJE_PODROCJE','OSEBJE_PODROCJE','NE','NE','OSEBJE_PODROCJE', 'A.OSEBJE_PODROCJE'            ]);
        Tabelca[25]:= VarArrayOf([120,'DOMAČI-TUJI'     ,'A.GOSTI'          ,'GOSTI'       ,'NE' ,'NE' , 'GOSTI'          , 'A.GOSTI'                      ]);
        Tabelca[26]:= VarArrayOf([120,'KRITERIJ NAZIV'  ,'A.KRITERIJ'       ,'KRITERIJ'    ,'NE' ,'NE' , 'KRITERIJ_ID'    , 'A.KRITERIJ,A.KRITERIJ_ID'     ]);
        Tabelca[27]:= VarArrayOf([120,'POGODBA'         ,'A.POGODBA_ID'     ,'POGODBA'     ,'NE' ,'NE' , 'POGODBA_ID'     , 'A.POGODBA_ID'                 ]);
        Tabelca[28]:= VarArrayOf([120,'CENIK'           ,'A.CENIK'          ,'CENIK'       ,'NE' ,'NE' , 'CENIK'          , 'A.CENIK'                      ]);
        Tabelca[29]:= VarArrayOf([120,'VRSTA STORITVE'  ,'A.VRSTA_STOR'     ,'VRSTA_STOR'  ,'NE' ,'NE' , 'VRSTA_STORITVE' , 'A.VRSTA_STOR,A.VRSTA_STORITVE']);
        Tabelca[30]:= VarArrayOf([150,'STORITEV NAZIV'  ,'A.STORITEV'       ,'STORITEV'    ,'NE' ,'NE' , 'STORITEV'       , 'A.STORITEV'                   ]);
        Tabelca[31]:= VarArrayOf( [70,'Davek'           ,'A.DAVEK'          ,'DAVEK'       ,'DA' ,'DA' , 'DAVEK'          , 'A.DAVEK'                      ]);
        Tabelca[32]:= VarArrayOf( [70,'Osnova'          ,'A.OSNOVA'         ,'OSNOVA'      ,'DA' ,'DA' , 'OSNOVA'         , 'A.OSNOVA'                     ]);
        Tabelca[33]:= VarArrayOf( [70,'Promet'          ,'A.PROMET'         ,'PROMET'      ,'DA' ,'DA' , 'PROMET'         , 'A.PROMET'                     ]);
        Tabelca[34]:= VarArrayOf( [70,'Popust'          ,'A.POPUST'         ,'POPUST'      ,'DA' ,'DA' , 'POPUST'         , 'A.POPUST'                     ]);
        Tabelca[35]:= VarArrayOf( [70,'Neto pop.'       ,'A.POPUST_N'       ,'POPUST_N'    ,'DA' ,'DA' , 'POPUST_N'       , 'A.POPUST_N'                   ]);
        Tabelca[36]:= VarArrayOf( [70,'Storitve'        ,'A.STORITVE'       ,'STORITVE'    ,'DA' ,'DA' , 'STORITVE'       , 'A.STORITVE'                   ]);
        Tabelca[37]:= VarArrayOf( [50,'Količina'        ,'A.KOLICINA'       ,'KOLICINA'    ,'DA' ,'DA' , 'KOLICINA'       , 'A.KOLICINA'                   ]);
        Tabelca[38]:= VarArrayOf( [50,'Nočitve'         ,'A.ST_NOCITEV'     ,'ST_NOCITEV'  ,'DA' ,'DA' , 'ST_NOCITEV'     , 'A.ST_NOCITEV'                 ]);
        Tabelca[39]:= VarArrayOf( [50,'Sob'             ,'A.ST_SOB'         ,'ST_SOB'      ,'DA' ,'DA' , 'ST_SOB'         , 'A.ST_SOB'                     ]);
        Tabelca[40]:= VarArrayOf( [50,'Davek %'         ,'A.DAVEK_PROC'     ,'DAVEK_PROC'  ,'NE' ,'DA' , 'DAVEK_PROC'     , 'A.DAVEK_PROC'                 ]);
        Tabelca[41]:= VarArrayOf( [50,'Cena'            ,'case SUM(A.KOLICINA) when 0 then 0 else SUM(A.STORITVE)/SUM(A.KOLICINA) end','CENA','NE' ,'DA' , 'CENA', 'CENA'  ]);
        Tabelca[42]:= VarArrayOf( [50,'Povp.n.cena'     ,'case SUM(A.ST_NOCITEV) when 0 then 0 else SUM(A.OSNOVA)/SUM(A.ST_NOCITEV) end','NCENA','NE' ,'DA' , 'NCENA', 'CENA'  ]);
        Tabelca[43]:= VarArrayOf( [50,'Cena sobe'       ,'case SUM(A.ST_SOB) when 0 then 0 else SUM(A.OSNOVA)/SUM(A.ST_SOB) end','NCENAS','NE' ,'DA' , 'NCENAS', 'CENA' ]);
        Tabelca[44]:= VarArrayOf( [50,'Popust %'        ,'case SUM(A.STORITVE) when 0 then 0 else ROUND(SUM(A.POPUST)*100/SUM(A.STORITVE),2) end','POP_P','NE' ,'DA' , 'POP_P', 'CENA' ]);
    End;
  End;

  Showmodal;
end;

procedure TfrmSestavljenIzpis.FormShow(Sender: TObject);
var
  Pogoj, Stavek: string;
  I: integer;
begin
  if Id_Stor = 1 then
    frmSestavljenIzpis.Caption := frmSestavljenIzpis.Caption + ' - KORIŠČANA REALIZACIJA'
  else
    frmSestavljenIzpis.Caption := frmSestavljenIzpis.Caption + ' - PLAČANA REALIZACIJA';

//  frmSestavljenIzpis.WindowState := wsMaximized;

  CBPolja.Items.Clear;
  CBPolja.Items.Clear;
  if Id_Stor = 1 then
  begin
    CBPlac.Visible := False;
    if SestavljeniKat_prm then
    begin
      CBKat.Left     := 115;
      CBKat.Visible  := True;
      CBKat.TabOrder := 1;
      CBStrm.Visible := False;
      CBStrm.Checked := False;
      //     CBStrm.Enabled := False;
    end
    else
    begin
      if VecKategorij_prm then
      begin
        CBKat.Visible  := True;
        CBKat.Left     := 318;
        CBStrm.Checked := True;
        CBStrm.Visible := True;
        CBStrm.Enabled := True;
      end
      else
      begin
        CBKat.Visible  := False;
        CBStrm.Checked := True;
        CBStrm.Visible := True;
        CBStrm.Enabled := True;
      end;
    end;
  end
  else
  begin
    CBPlac.Visible := True;
    if SestavljeniKat_prm then
    begin
      CBKat.Left     := 115;
      CBKat.Visible  := True;
      CBKat.TabOrder := 1;
      CBStrm.Visible := False;
      CBStrm.Checked := False;
      //     CBStrm.Enabled := False;
    end
    else
    begin
      if VecKategorij_prm then
      begin
        CBKat.Visible := True;
      end
      else
      begin
        CBKat.Visible  := False;
        CBStrm.Checked := True;
        CBStrm.Visible := True;
        CBStrm.Enabled := True;
      end;
    end;
  end;
  for I := 1 to St_Polj do
  begin
    CBPolja.Items.Add(Tabelca[I][1]);
  end;

  if MEOdStrm.Enabled then
  begin
   {if KontrolaOce_prm then
     dmSQL.Query( ' SELECT MIN(STR_MESTO_ID) As MINA, MAX(STR_MESTO_ID) As MAXA FROM STR_MESTO '+
                  ' WHERE TIP_STR_MESTO = 14 and OCE_STR_MESTO_ID='+IntToStr(OceObrat),'DBRECEPC')
   else
     dmSQL.Query( ' SELECT MIN(STR_MESTO_ID) As MINA, MAX(STR_MESTO_ID) As MAXA FROM STR_MESTO '+
                  ' WHERE TIP_STR_MESTO = 14','DBRECEPC');}
    Stavek := ' SELECT MIN(STR_MESTO_ID) As MINA, MAX(STR_MESTO_ID) As MAXA FROM STR_MESTO '
      + ' WHERE TIP_STR_MESTO = 14';
    if KontrolaOce_prm then
      Stavek := Stavek + ' and OCE_STR_MESTO_ID = ' + IntToStr(RecpGlob.OceObrat);
    if KontrolaFirma_prm then
      Stavek := Stavek + ' and FIRMA = ' + IntToStr(RecpGlob.FirmaObrat);

    dmSQL.Query(Stavek, 'DBRECEPC');


    MeOdStrm.Text := IntToStr(dmSQL.SQL.FieldByName('MINA').AsInteger);
    MeDoStrm.Text := IntToStr(dmSQL.SQL.FieldByName('MAXA').AsInteger);
    MeOdStrmExit(Sender);
    MeDoStrmExit(Sender);
  end;

  if MEOdPar.Enabled then
  begin
    dmSQL.Query(' SELECT MIN(PARTNER_ID) As MINA, MAX(PARTNER_ID) As MAXA FROM PARTNER ',
      'DBRECEPC');
    MeOdPar.Text := IntToStr(dmSQL.SQL.FieldByName('MINA').AsInteger);
    MeDoPar.Text := IntToStr(dmSQL.SQL.FieldByName('MAXA').AsInteger);
    MeOdParExit(Sender);
    MeDoParExit(Sender);
  end;

  if MEOdPlac.Enabled then
  begin
    dmSQL.Query(' SELECT MIN(PARTNER_ID) As MINA, MAX(PARTNER_ID) As MAXA FROM PARTNER ',
      'DBRECEPC');
    MeOdPlac.Text := IntToStr(dmSQL.SQL.FieldByName('MINA').AsInteger);
    MeDoPlac.Text := IntToStr(dmSQL.SQL.FieldByName('MAXA').AsInteger);
    MeOdPlacExit(Sender);
    MeDoPlacExit(Sender);
  end;

  if MEOdKat.Enabled then
  begin
    dmSQL.Query(
      ' SELECT MIN(KATEGORIJA_ID) As MINA, MAX(KATEGORIJA_ID) As MAXA FROM KATEGORIJA ',
      'DBRECEPC');
    MeOdKat.Text := IntToStr(dmSQL.SQL.FieldByName('MINA').AsInteger);
    MeDoKat.Text := IntToStr(dmSQL.SQL.FieldByName('MAXA').AsInteger);
    MeOdKatExit(Sender);
    MeDoKatExit(Sender);
  end;

  if MEOdDne.Enabled then
  begin
    MEOdDne.Date := Date - 30;
    MEDoDne.Date := Date;
  end;

  Nastavi_Izborne_Panele;

end;

procedure TFrmSestavljenIzpis.MEOdStrmChange(Sender: TObject);
begin
  STOdStrm.Caption := '';

end;

procedure TFrmSestavljenIzpis.MEDoStrmChange(Sender: TObject);
begin
  STDoStrm.Caption := '';

end;

procedure TFrmSestavljenIzpis.MEOdStrmExit(Sender: TObject);
begin
  dmSQL.Query('select naziv from str_mesto where TIP_STR_MESTO = 14 and str_mesto_id=' +
    Trim(MeOdStrm.Text), 'dbRecepc');
  if not dmSQL.Prazno then
    STOdStrm.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
  if STOdStrm.Caption = '' then
  begin
    if not Visible then
      Exit;
    STOdStrm.Caption := 'Napačno izbrano STRM';
    MeOdStrm.SetFocus;
    MeOdStrm.SelectAll;
  end;

end;

procedure TFrmSestavljenIzpis.MEDoStrmExit(Sender: TObject);
begin
  dmSQL.Query('select naziv from str_mesto where TIP_STR_MESTO = 14 and str_mesto_id=' +
    Trim(MeDoStrm.Text), 'dbRecepc');
  if not dmSQL.Prazno then
    STDoStrm.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
  if STDoStrm.Caption = '' then
  begin
    if not Visible then
      Exit;
    STDoStrm.Caption := 'Napačno izbrano STRM';
    MeDoStrm.SetFocus;
    MeDoStrm.SelectAll;
  end;

end;

procedure TfrmSestavljenIzpis.FormCreate(Sender: TObject);
var
  Stavek: string;
begin

{  Begin
   Visina     := Height;
   Tabelca    := VarArrayCreate([1, 11], varVariant);

     Tabelca[1] := VarArrayOf([50 ,'OBRAT_ID'     ,'A.OBRAT_ID'                                       ,'OBRAT'      ,'NE' ,'NE' ]);
     Tabelca[2] := VarArrayOf([120 ,'KRITERIJ'     ,'A.KRITERIJ'                                       ,'KRITERIJ'   ,'NE' ,'NE' ]);
     Tabelca[3] := VarArrayOf([120 ,'VRSTA_STOR'     ,'A.VRSTA_STOR'                                       ,'VRSTA_STOR'   ,'NE' ,'NE' ]);
     Tabelca[4] := VarArrayOf([100 ,'TIP_GOSTA'    ,'A.TIP_GOST'                                      ,'TIP_GOST'  ,'NE' ,'NE' ]);
     Tabelca[5] := VarArrayOf([130 ,'SKUPINA'      ,'A.SKUPINA'                                        ,'SKUPINA'    ,'NE' ,'NE' ]);
     Tabelca[6] := VarArrayOf([45 ,'DRŽAVA'       ,'A.DRZ'                                            ,'DRZAVA'     ,'NE' ,'NE' ]);
     Tabelca[7] := VarArrayOf([150 ,'STORITEV'     ,'A.STORITEV'                                       ,'STORITEV'   ,'NE' ,'NE' ]);
     Tabelca[8]:= VarArrayOf( [70 ,'ZNESEK'       ,'A.ZNESEK'                                         ,'ZNESEK'     ,'DA' ,'DA' ]);
     Tabelca[9] := VarArrayOf([70,'N_ZNESEK'     ,'A.N_ZNESEK'                                       ,'N_ZNESEK'   ,'DA' ,'DA' ]);
     Tabelca[10]:= VarArrayOf( [45 ,'KOLI��INA'     ,'A.KOLICINA'                                       ,'KOLICINA'   ,'DA' ,'DA' ]);
     Tabelca[11]:= VarArrayOf( [45 ,'NOČITVE'      ,'A.ST_NOCITEV'                                     ,'ST_NOCITEV' ,'DA' ,'DA' ]);
  End;}

  // SQL
  //   Tabelca[1] := VarArrayOf([50 ,'DATUM'        ,'A.DATUM'                                          ,'DATUM'      ,'NE' ,'NE' ]);
  //   Tabelca[2] := VarArrayOf([150 ,'KUPEC'       ,'CAST(CAST(A.PARTNER_ID AS INTEGER)AS CHAR(13))+CAST(CAST(CASE ISNULL(A.PARTNER_ID,0) WHEN 0 THEN A.DAVCNASTEVILKA ELSE B.DAVCNASTEVILKA  END AS INTEGER) AS CHAR(15)) + CASE ISNULL(A.PARTNER_ID,0)WHEN 0 THEN A.PARTNER_NAZIV ELSE B.NAZIV END'        ,'KUPEC'     ,'NE' ,'NE' ]);
  //   Tabelca[3] := VarArrayOf([80 ,'TARIFA'       ,'CAST(CAST(A.TARIFA_ID AS INTEGER) AS CHAR(5))+D.NAZIV'             ,'TARIFA'     ,'NE' ,'NE' ]);
  //   Tabelca[4] := VarArrayOf([90 ,'PLAČILO'      ,'CAST(CAST(A.PLACILO_ID AS INTEGER) AS CHAR(5))+E.NAZIV'            ,'PLACILO'    ,'NE' ,'NE' ]);
  //   Tabelca[5] := VarArrayOf([60 ,'TIP'          ,'CASE A.TIP_DAVZAC WHEN 1 THEN ''GOT-NZ'' WHEN 2 THEN ''GOT-DZ'' WHEN 3 THEN ''NEGOT-DZ'' ELSE ''GOT-NZ'' END '        ,'TIP'      ,'NE' ,'NE' ]);
  //   Tabelca[6] := VarArrayOf([100 ,'STR. MESTO'  ,'CAST(CAST(A.STR_MESTO_ID AS INTEGER) AS CHAR(13))+C.NAZIV'          ,'STRM'       ,'NE' ,'NE' ]);
  //   Tabelca[7]:= VarArrayOf( [70,'OSNOVA'        ,'A.ZNESEK_Z_DDV-A.ZNESEK_DAVKA'                    ,'OSNOVA'     ,'DA' ,'DA' ]);
  //   Tabelca[8]:= VarArrayOf( [70,'ZNESEK'        ,'A.ZNESEK_Z_DDV'                                   ,'ZNESEK'     ,'DA' ,'DA' ]);
  //   Tabelca[9]:= VarArrayOf( [70,'DDV'           ,'A.ZNESEK_DAVKA'                                   ,'DDV'        ,'DA' ,'DA' ]);
  //   Tabelca[10] := VarArrayOf([70 ,'NAROČILNICA' ,'A.ST_NAROCILNICE'                                 ,'NARO'       ,'NE' ,'NE' ]);

  if MsSQL then
  begin
    sqlOsnova.SQL.Text     := sqlOsnova_MS.SQL.Text;
    sqlOsnovaP.SQL.Text    := sqlOsnovaP_MS.SQL.Text;
    sqlOsnovaPP.SQL.Text    := sqlOsnovaPP_MS.SQL.Text;
    sqlOsnovaKat.SQL.Text  := sqlOsnovaKat_MS.SQL.Text;
    sqlOsnovaPKat.SQL.Text := sqlOsnovaPKat_MS.SQL.Text;
  end;

  if DrzavaDomaci_prm <> 1 then
  begin
    if MsSQL then
    begin
      Stavek := sqlOsnova.SQL.Text;
      sqlOsnova.SQL.Text := Replace(Stavek, 'DRZAVA_ID WHEN 1',
        'DRZAVA_ID WHEN ' + IntToStr(DrzavaDomaci_prm), False);
      Stavek := sqlOsnovaP.SQL.Text;
      sqlOsnovaP.SQL.Text :=
        Replace(Stavek, 'DRZAVA_ID WHEN 1', 'DRZAVA_ID WHEN ' +
        IntToStr(DrzavaDomaci_prm), False);
      Stavek := sqlOsnovaKat.SQL.Text;
      sqlOsnovaKat.SQL.Text :=
        Replace(Stavek, 'DRZAVA_ID WHEN 1', 'DRZAVA_ID WHEN ' +
        IntToStr(DrzavaDomaci_prm), False);
      Stavek := sqlOsnovaPKat.SQL.Text;
      sqlOsnovaPKat.SQL.Text :=
        Replace(Stavek, 'DRZAVA_ID WHEN 1', 'DRZAVA_ID WHEN ' +
        IntToStr(DrzavaDomaci_prm), False);
    end
    else
    begin
      Stavek := sqlOsnova.SQL.Text;
      sqlOsnova.SQL.Text := Replace(Stavek, 'DRZAVA_ID,1', 'DRZAVA_ID,' +
        IntToStr(DrzavaDomaci_prm), False);
      Stavek := sqlOsnovaP.SQL.Text;
      sqlOsnovaP.SQL.Text :=
        Replace(Stavek, 'DRZAVA_ID,1', 'DRZAVA_ID,' + IntToStr(DrzavaDomaci_prm), False);
      Stavek := sqlOsnovaKat.SQL.Text;
      sqlOsnovaKat.SQL.Text :=
        Replace(Stavek, 'DRZAVA_ID,1', 'DRZAVA_ID,' + IntToStr(DrzavaDomaci_prm), False);
      Stavek := sqlOsnovaPKat.SQL.Text;
      sqlOsnovaPKat.SQL.Text :=
        Replace(Stavek, 'DRZAVA_ID,1', 'DRZAVA_ID,' + IntToStr(DrzavaDomaci_prm), False);
      Stavek := sqlOsnovaPP.SQL.Text;
      sqlOsnovaPP.SQL.Text :=
        Replace(Stavek, 'DRZAVA_ID,1', 'DRZAVA_ID,' + IntToStr(DrzavaDomaci_prm), False);
      Stavek := sqlOsnovaPPKat.SQL.Text;
      sqlOsnovaPPKat.SQL.Text :=
        Replace(Stavek, 'DRZAVA_ID,1', 'DRZAVA_ID,' + IntToStr(DrzavaDomaci_prm), False);
    end;
  end;

  if MAX_POG_CENIK <> 999000 then
  begin
    Stavek := sqlOsnova.SQL.Text;
    sqlOsnova.SQL.Text := Replace(Stavek, '999000', IntToStr(MAX_POG_CENIK), False);
    Stavek := sqlOsnovaP.SQL.Text;
    sqlOsnovaP.SQL.Text := Replace(Stavek, '999000', IntToStr(MAX_POG_CENIK), False);
    Stavek := sqlOsnovaKat.SQL.Text;
    sqlOsnovaKat.SQL.Text := Replace(Stavek, '999000', IntToStr(MAX_POG_CENIK), False);
    Stavek := sqlOsnovaPKat.SQL.Text;
    sqlOsnovaPKat.SQL.Text := Replace(Stavek, '999000', IntToStr(MAX_POG_CENIK), False);
    Stavek := sqlOsnovaPP.SQL.Text;
    sqlOsnovaPP.SQL.Text := Replace(Stavek, '999000', IntToStr(MAX_POG_CENIK), False);
    Stavek := sqlOsnovaPPKat.SQL.Text;
    sqlOsnovaPPKat.SQL.Text := Replace(Stavek, '999000', IntToStr(MAX_POG_CENIK), False);
  end;
end;

procedure TfrmSestavljenIzpis.SpeedButton1Click(Sender: TObject);
var
  I, J:  integer;
  Je_Ze: boolean;
begin
  inherited;

  for I := 0 to CBPolja.Items.Count - 1 do
  begin
    if CBPolja.Selected[I] then
    begin
      Je_Ze := False;
      for J := 0 to ListSort.Items.Count - 1 do
        if ListSort.Items[J] = CBPolja.Items[I] then
          Je_Ze := True;

      if not Je_Ze then
        ListSort.Items.Add(CBPolja.Items[I]);
    end;
  end;

end;

procedure TfrmSestavljenIzpis.SpeedButton2Click(Sender: TObject);
var
  I: integer;
begin
  inherited;
  for I := 0 to ListSort.Items.Count - 1 do
  begin
    if ListSort.Selected[I] then
    begin
      ListSort.Items.Delete(I);
      Exit;
    end;
  end;

end;

procedure TfrmSestavljenIzpis.SpeedButton3Click(Sender: TObject);
var
  I: integer;
begin
  inherited;
  for I := 0 to ListSort.Items.Count - 1 do
  begin
    ListSort.Items.Delete(0);
  end;

end;

function TfrmSestavljenIzpis.Index_Tabelca(Ime: string): integer;
var
  I: integer;
begin
  Result := 0;
  for I := 1 to St_Polj do
    if Tabelca[I][1] = Ime then
    begin
      Result := I;
      Break;
    end;

end;

procedure TfrmSestavljenIzpis.Sestavi_Polja;
var
  I: integer;
begin
  Polja_Sql := '';
  for I := 0 to CBPolja.Items.Count - 1 do
    if CBPolja.Checked[I] then
    begin
      if Polja_SQL <> '' then
        Polja_SQL := Polja_SQL + ',';
      if (Tabelca[Index_Tabelca(CBPolja.Items[I])][4] = 'NE') //Or(CBAnalitika.Checked)
      then
        Polja_SQL := Polja_SQL + Tabelca[Index_Tabelca(CBPolja.Items[I])]
          [2] + ' AS ' + Tabelca[Index_Tabelca(CBPolja.Items[I])][3]
      else
        Polja_SQL := Polja_SQL + ' SUM(' + Tabelca[Index_Tabelca(CBPolja.Items[I])]
          [2] + ') AS ' + Tabelca[Index_Tabelca(CBPolja.Items[I])][3];
    end;
  for I := 0 to ListSort.Items.Count - 1 do
    if ListSort.Checked[I] then
    begin
      if Polja_SQL <> '' then
        Polja_SQL := Polja_SQL + ',';
      if (Tabelca[Index_Tabelca(ListSort.Items[I])][4] = 'NE') //Or(CBAnalitika.Checked)
      then
        Polja_SQL := Polja_SQL + Tabelca[Index_Tabelca(ListSort.Items[I])]
          [2] + ' AS ' + Tabelca[Index_Tabelca(ListSort.Items[I])][3]
      else
        Polja_SQL := Polja_SQL + ' SUM(' + Tabelca[Index_Tabelca(ListSort.Items[I])]
          [2] + ') AS ' + Tabelca[Index_Tabelca(ListSort.Items[I])][3];
    end;
end;

procedure TfrmSestavljenIzpis.Sestavi_Pogoj;
begin
  if CBPar.Checked then
  begin
    if Pogoj_SQL = '' then
      Pogoj_SQL := ' WHERE '
    else
      Pogoj_SQL := Pogoj_SQL + ' AND ';
    Pogoj_SQL := Pogoj_SQL + ' (A.PARTNER_ID BETWEEN ' + Trim(MEOdPar.Text) +
      ' AND ' + Trim(MEDoPar.Text) + ') ';
  end;

  if CBPlac.Checked then
  begin
    if Pogoj_SQL = '' then
      Pogoj_SQL := ' WHERE '
    else
      Pogoj_SQL := Pogoj_SQL + ' AND ';
    Pogoj_SQL := Pogoj_SQL + ' (A.PLACNIK_ID BETWEEN ' + Trim(MEOdPlac.Text) +
      ' AND ' + Trim(MEDoPlac.Text) + ') ';
  end;

  if CBStrm.Checked then
  begin
    if Pogoj_SQL = '' then
      Pogoj_SQL := ' WHERE '
    else
      Pogoj_SQL := Pogoj_SQL + ' AND ';
    Pogoj_SQL := Pogoj_SQL + ' (A.OBRAT_ID BETWEEN ' + Trim(MEOdStrm.Text) +
      ' AND ' + Trim(MEDoStrm.Text) + ') ';
  end;

  if CBKat.Checked then
  begin
    if Pogoj_SQL = '' then
      Pogoj_SQL := ' WHERE '
    else
      Pogoj_SQL := Pogoj_SQL + ' AND ';
    Pogoj_SQL := Pogoj_SQL + ' (A.KATEGORIJA_ID BETWEEN ' + Trim(
      MEOdKat.Text) + ' AND ' + Trim(MEDoKat.Text) + ') ';
  end;

  if cbPromet.Checked then
  begin
    if Pogoj_SQL = '' then
      Pogoj_SQL := ' WHERE '
    else
      Pogoj_SQL := Pogoj_SQL + ' AND ';
    Pogoj_SQL := Pogoj_SQL + ' (A.PROMET_DA_NE = ''D'') ';
  end;

end;

procedure TfrmSestavljenIzpis.Sestavi_Group;
var
  I:      integer;
  Je_Sum: boolean;
begin
  Je_Sum    := False;
  Group_Sql := '';
  for I := 0 to CBPolja.Items.Count - 1 do
    if (CBPolja.Checked[I]) and (Tabelca[Index_Tabelca(CBPolja.Items[I])]
      [4] = 'DA') then
      Je_Sum := True;

  for I := 0 to CBPolja.Items.Count - 1 do
    if (CBPolja.Checked[I]) and (Tabelca[Index_Tabelca(CBPolja.Items[I])]
      [4] = 'DA') then
      Je_Sum := True;

  if not (Je_Sum) then
  begin
    Exit;
  end;

  //  If CBAnalitika.Checked Then Exit;
  for I := 0 to CBPolja.Items.Count - 1 do
    if (CBPolja.Checked[I]) and (Tabelca[Index_Tabelca(CBPolja.Items[I])][4] = 'NE') then
    begin
      if Group_Sql <> '' then
        Group_Sql := Group_Sql + ','
      else
        Group_Sql := ' GROUP BY ';
      Group_Sql := Group_Sql + Tabelca[Index_Tabelca(CBPolja.Items[I])][7];
    end;
  for I := 0 to ListSort.Items.Count - 1 do
    if (ListSort.Checked[I]) and (Tabelca[Index_Tabelca(ListSort.Items[I])]
      [4] = 'NE') then
    begin
      if Group_Sql <> '' then
        Group_Sql := Group_Sql + ','
      else
        Group_Sql := ' GROUP BY ';
      Group_Sql := Group_Sql + Tabelca[Index_Tabelca(ListSort.Items[I])][7];
    end;

end;

procedure TfrmSestavljenIzpis.Sestavi_Order;
var
  I: integer;
begin
  ORder_Sql := '';

  for I := 0 to ListSort.Items.Count - 1 do
  begin
    if ORder_Sql <> '' then
      ORder_Sql := ORder_Sql + ','
    else
      ORder_Sql := ' ORDER BY ';
    if (Tabelca[Index_Tabelca(ListSort.Items[I])][4] = 'NE') then
      ORder_Sql := ORder_Sql + Tabelca[Index_Tabelca(ListSort.Items[I])][6]
    else
      ORder_Sql := ORder_Sql + Tabelca[Index_Tabelca(ListSort.Items[I])][6] + ' DESC ';
  end;
end;


procedure TfrmSestavljenIzpis.OKBtnClick(Sender: TObject);
var
  I, J, g: integer;
  nt:      string;
  sum:     boolean;
begin
{ If Oracle Then
 Telo_SQL:= 'SELECT <POLJA> FROM PREMESTITEV A <POGOJ> <GROUP> <ORDER>'
 Else
 Telo_SQL:= 'SELECT <POLJA> FROM NACPLAC E, '+
            'STR_MESTO C, '+
            'TARIFA D, '+
            'DAVEKOBRA A LEFT OUTER JOIN PARTNER B ON A.PARTNER_ID=B.PARTNER_ID <POGOJ> <GROUP> <ORDER>';}

  for I := 0 to ListSort.Items.Count - 1 do
    if ListSort.Checked[I] then
      for J := 0 to CBPolja.Items.Count - 1 do
        if CBPolja.Items[J] = ListSort.Items[I] then
          CBPolja.Checked[J] := False;
  for I := 0 to ListSort.Items.Count - 1 do
    if not (ListSort.Checked[I]) then
      for J := 0 to CBPolja.Items.Count - 1 do
        if CBPolja.Items[J] = ListSort.Items[I] then
          CBPolja.Checked[J] := True;

  Pogoj_SQL := '';

  try
    Sestavi_Polja;
    Sestavi_Pogoj;
    Sestavi_Group;
    Sestavi_Order;

(*     if Id_Stor = 1 Then
     Begin
       if not SestavljeniKat_prm Then
        Telo_SQL:= 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnova.SQL.Text + ') A ' + Pogoj_Sql + Group_Sql + Order_Sql
       Else
        Telo_SQL:= 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaKat.SQL.Text + ') A ' + Pogoj_Sql + Group_Sql + Order_Sql;
     End
     Else
     Begin
       if not SestavljeniKat_prm Then
         Telo_SQL:= 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaP.SQL.Text + ') A ' + Pogoj_Sql + Group_Sql + Order_Sql
       Else
         Telo_SQL:= 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaPKat.SQL.Text + ') A ' + Pogoj_Sql + Group_Sql + Order_Sql;
     End;
    Except
    End;
    Try
     sqlSestavljen.close;
    Except
    End; *)

    if Id_Stor = 1 then
    begin
      if not SestavljeniKat_prm then
        Telo_SQL := 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnova.SQL.Text +
          ') A ' + Pogoj_Sql + Group_Sql + Order_Sql
      else
        Telo_SQL := 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaKat.SQL.Text +
          ') A ' + Pogoj_Sql + Group_Sql + Order_Sql;
    end
    else
    begin
      if not SestavljeniKat_prm then
      begin
        if Obrac_PoPlacilih_prm then
          Telo_SQL := 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaPP.SQL.Text +
            ') A ' + Pogoj_Sql + Group_Sql + Order_Sql
        else
          Telo_SQL := 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaP.SQL.Text +
            ') A ' + Pogoj_Sql + Group_Sql + Order_Sql;
      end
      else
      begin
        if Obrac_PoPlacilih_prm then
          Telo_SQL := 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaPPKat.SQL.Text +
            ') A ' + Pogoj_Sql + Group_Sql + Order_Sql
        else
          Telo_SQL := 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaPKat.SQL.Text +
            ') A ' + Pogoj_Sql + Group_Sql + Order_Sql;
      end;
    end;
  except
  end;
  try
    sqlSestavljen.Close;
  except
  end;


  sqlSestavljen.SQL.Clear;
  sqlSestavljen.SQL.Add(Telo_SQL);

  //    FrmDelam.Prikaz('Zbiram podatke');
  try
    sqlSestavljen.ParamByName('DatumOd').AsDateTime := MEOdDne.Date;
    sqlSestavljen.ParamByName('DatumDo').AsDateTime := MEDoDne.Date;

    sqlSestavljen.Prepare;
    sqlSestavljen.Open;
    //     MessageDlg(Telo_SQL, mtInformation,  [mbOk], 0);  //prikaz stavka
  except
    ShowMessage('Napaka pri sestavi povpraševanja');
  end;

  {    FrmDelam.Zapri;}

  for i := 0 to sqlsestavljen.FieldCount - 1 do
  begin
    if (sqlsestavljen.Fields[i] is TIntegerField) then
      TIntegerField(sqlSestavljen.Fields[i]).displayFormat := '###,##0.00'
    else if (sqlsestavljen.Fields[i] is TFloatField) then
      TFloatField(sqlSestavljen.Fields[i]).displayFormat := '###,##0.00';

  end;




  s1.CloseSplitter;
  tb1.Show;
  grd.Visible := True;
  w.BeginUpdate(lsimImmediate);
  w.ClearItems;
  w.DataController.CreateAllItems(False);

  //group in sort
  g := 0;
  for i := 0 to Listsort.Count - 1 do
  begin
    nt := Tabelca[Index_Tabelca(ListSort.Items[i])][3];


    for j := 0 to w.ColumnCount - 1 do
      if w.Columns[j].DataBinding.FieldName = nt then
      begin
        if listsort.Checked[i] then
        begin
          w.Columns[j].GroupIndex := g;
          w.Columns[j].Visible := false;
          Inc(g, 1);
        end;


        w.Columns[j].SortOrder := soAscending;
        w.Columns[j].Caption   := Tabelca[Index_Tabelca(ListSort.Items[i])][1];

      end;
  end;

 //sume in nazivi polj
  for i := 0 to CBPolja.Count - 1 do
  begin
    nt := Tabelca[Index_Tabelca(CBPolja.Items[i])][3];
    if Tabelca[Index_Tabelca(CBPolja.Items[i])][4] = 'DA' then
      sum := True
    else
      sum := False;

    for j := 0 to w.ColumnCount - 1 do
      if w.Columns[j].DataBinding.FieldName = nt then
      begin
        w.Columns[j].Caption := Tabelca[Index_Tabelca(CBPolja.Items[i])][1];
        if sum then
        begin
          w.Columns[j].Summary.FooterKind   := skSum;
          w.Columns[j].Summary.FooterFormat := '###,##0.00';

          w.Columns[j].Summary.GroupFooterKind   := skSum;
          w.Columns[j].Summary.GroupFooterFormat := '###,##0.00';
        end;
      end;

  end;


  w.EndUpdate;

  w.ViewData.Expand(True);



  //    Try
  //    if QRSestavljen=nil then

  //    QRSestavljen:=TQRSestavljen.Create(self);
  //     Pripravi_Report(QRSestavljen);
  //    Except
  //    on e:Exception do
  //     ShowMessage('Napaka pri sestavi poročila '+e.Message);
  ////     QRSestavljen.Free;
  ////     QRSestavljen := Nil;
  //    End;

  //    QRSestavljen.QRNaslov.Text := EDNaslov.Text;
  //    QRSestavljen.QRDodText.Caption := '          Od ' + MEOdDne.Text + ' Do ' + MEDoDne.Text;
  //    qrsestavljen.Prepare;
  //    If CBPReview.Checked Then QRSestavljen.PreviewModal
  //                         Else QRSestavljen.Print;
  ////    If cbLandscape.Checked Then QRSestavljen.Page.Orientation := poLandscape
  ////                           Else QRSestavljen.Page.Orientation := poPortrait;

  //    Try
  //     QRSestavljen.Free;
  //    Except
  //    End;


  CBPolja.SetFocus;

end;

procedure TfrmSestavljenIzpis.CBStrmClick(Sender: TObject);
begin
  Nastavi_Izborne_Panele;
end;

procedure TfrmSestavljenIzpis.CBStrmExit(Sender: TObject);
begin
  Nastavi_Izborne_Panele;
end;

procedure TfrmSestavljenIzpis.CBParExit(Sender: TObject);
begin
  Nastavi_Izborne_Panele;
end;

procedure TfrmSestavljenIzpis.CBParClick(Sender: TObject);
begin
  Nastavi_Izborne_Panele;
end;

procedure TfrmSestavljenIzpis.CBDneClick(Sender: TObject);
begin
  Nastavi_Izborne_Panele;
end;

procedure TfrmSestavljenIzpis.CBDneExit(Sender: TObject);
begin
  Nastavi_Izborne_Panele;
end;

procedure TfrmSestavljenIzpis.MEOdParExit(Sender: TObject);
begin
  dmSQL.Query('select naziv from partner where partner_id=' +
    Trim(MeOdPar.Text), 'dbRecepc');
  if not dmSQL.Prazno then
    STOdPar.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
  if STOdPar.Caption = '' then
  begin
    if not Visible then
      Exit;
    STOdPar.Caption := 'Napačno izbran Partner';
    MeOdPar.SetFocus;
    MeOdPar.SelectAll;
  end;

end;

procedure TfrmSestavljenIzpis.MEDoParExit(Sender: TObject);
begin
  dmSQL.Query('select naziv from partner where partner_id=' +
    Trim(MeDoPar.Text), 'dbRecepc');
  if not dmSQL.Prazno then
    STDoPar.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
  if STDoPar.Caption = '' then
  begin
    if not Visible then
      Exit;
    STDoPar.Caption := 'Napačno izbran Partner';
    MeDoPar.SetFocus;
    MeDoPar.SelectAll;
  end;

end;

procedure TfrmSestavljenIzpis.MEOdPlacExit(Sender: TObject);
begin
  dmSQL.Query('select naziv from partner where partner_id=' +
    Trim(MeOdPlac.Text), 'dbRecepc');
  if not dmSQL.Prazno then
    STOdPlac.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
  if STOdPlac.Caption = '' then
  begin
    if not Visible then
      Exit;
    STOdPlac.Caption := 'Napačno izbran Partner';
    MeOdPlac.SetFocus;
    MeOdPlac.SelectAll;
  end;

end;

procedure TfrmSestavljenIzpis.MEDoPlacExit(Sender: TObject);
begin
  dmSQL.Query('select naziv from partner where partner_id=' +
    Trim(MeDoPlac.Text), 'dbRecepc');
  if not dmSQL.Prazno then
    STDoPlac.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
  if STDoPlac.Caption = '' then
  begin
    if not Visible then
      Exit;
    STDoPlac.Caption := 'Napačno izbran Partner';
    MeDoPlac.SetFocus;
    MeDoPlac.SelectAll;
  end;

end;


procedure TfrmSestavljenIzpis.MEOdParChange(Sender: TObject);
begin
  STOdPar.Caption := '';
end;

procedure TfrmSestavljenIzpis.MEDoParChange(Sender: TObject);
begin
  STDoPar.Caption := '';
end;

procedure TfrmSestavljenIzpis.MEOdPlacChange(Sender: TObject);
begin
  STOdPlac.Caption := '';
end;

procedure TfrmSestavljenIzpis.MEDoPlacChange(Sender: TObject);
begin
  STDoPlac.Caption := '';
end;

procedure TfrmSestavljenIzpis.FormKeyPress(Sender: TObject; var Key: char);
begin
  {if ActiveControl = DBMemo1 then Exit;}

  if Key = #13 then
  begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

function TFrmSestavljenIzpis.ComponentByName(Ime: string; p: Tqrsestavljen): TComponent;
var
  I: integer;
begin
  Result := nil;
  for I := 0 to p.ComponentCount - 1 do
  begin
    if (p.Components[I] as TComponent).Name = Ime then
      Result := p.Components[I];
  end;
end;


procedure TFrmSestavljenIzpis.Pripravi_Report(p: Tqrsestavljen);
var
  Stevec: integer;
  I:      integer;
  Pos:    integer;
  PodStevec: integer;
  J:      integer;
  Group:  boolean;
begin

  p.DataSet := sqlSestavljen;
  p.QRNaslov.Text := 'Sestavljen izpis';
  p.QRDodText.Caption := '';
  Stevec := 1;
  Pos := 0;
  for I := 0 to CBPolja.Items.Count - 1 do
    if (CBPolja.Checked[I]) and (Tabelca[Index_Tabelca(CBPolja.Items[I])][5] = 'NE') then
    begin
      with ComponentByName('QRDBText' + IntToStr(Stevec), p) as TQRDBText do
      begin
        Top      := 0;
        DataSet  := sqlSestavljen;
        DataField := Tabelca[Index_Tabelca(CBPolja.Items[I])][3];
        AutoSize := False;
        Width    := Tabelca[Index_Tabelca(CBPolja.Items[I])][0];
        Left     := Pos;
        WordWrap := False;
      end;
      with ComponentByName('QRLabel' + IntToStr(Stevec), p) as TQRLabel do
      begin
        Top      := 0;
        AutoSize := False;
        Width    := Tabelca[Index_Tabelca(CBPolja.Items[I])][0];
        Caption  := Tabelca[Index_Tabelca(CBPolja.Items[I])][1];
        Inc(Stevec);
        Left     := Pos;
        Pos      := Pos + Tabelca[Index_Tabelca(CBPolja.Items[I])][0];
        WordWrap := False;
      end;
    end;

  if cbLandscape.Checked then
    Pos := 1045
  else
    Pos := p.Detail.Width;

  for I := 0 to CBPolja.Items.Count - 1 do
    if (CBPolja.Checked[I]) and (Tabelca[Index_Tabelca(CBPolja.Items[I])][5] = 'DA') then
    begin
      with ComponentByName('QRDBText' + IntToStr(Stevec), p) as TQRDBText do
      begin
        Top      := 0;
        DataSet  := sqlSestavljen;
        DataField := Tabelca[Index_Tabelca(CBPolja.Items[I])][3];
        AutoSize := False;
        Left     := Pos - Tabelca[Index_Tabelca(CBPolja.Items[I])][0];
        Width    := Tabelca[Index_Tabelca(CBPolja.Items[I])][0];
        Alignment := taRightJustify;
        Mask     := '###,##0.00';
        WordWrap := False;
      end;
      with ComponentByName('QRLabel' + IntToStr(Stevec), p) as TQRLabel do
      begin
        Top      := 0;
        AutoSize := False;
        Width    := Tabelca[Index_Tabelca(CBPolja.Items[I])][0];
        Caption  := Tabelca[Index_Tabelca(CBPolja.Items[I])][1];
        Alignment := taRightJustify;
        Inc(Stevec);
        Left     := Pos - Tabelca[Index_Tabelca(CBPolja.Items[I])][0];
        Pos      := Pos - Tabelca[Index_Tabelca(CBPolja.Items[I])][0];
        WordWrap := False;
      end;
    end;


  Stevec := 1;
  for I := 0 to ListSort.Items.Count - 1 do
    if (ListSort.Checked[I]) and (Stevec < 6) then
    begin
      with ComponentByName('G' + IntToStr(Stevec), p) as TQRGroup do
      begin
        Expression := 'sqlSestavljen.' + Tabelca[Index_Tabelca(ListSort.Items[I])][3];
        Height     := 25;
      end;

      with ComponentByName('F' + IntToStr(Stevec), p) as TQRBand do
      begin
        Height := 25;
      end;

      with ComponentByName('QRLbText' + IntToStr(Stevec), p) as TQRLabel do
      begin
        Top  := 0;
        Left := ((Stevec - 1) * 3);
        if Tabelca[Index_Tabelca(ListSort.Items[I])][1] = 'Davek %' then
          Caption := 'Skupaj davek  %'
        else
          Caption := 'Skupaj ';
      end;

      with ComponentByName('QRExprText' + IntToStr(Stevec), p) as TQRDBText do
      begin
        if Tabelca[Index_Tabelca(ListSort.Items[I])][1] = 'Davek %' then
          Left := 75 + ((Stevec - 1) * 3)
        else
          Left := 35 + ((Stevec - 1) * 3);
        Top := 0;
        DataSet   := sqlSestavljen;
        DataField := Tabelca[Index_Tabelca(ListSort.Items[I])][3];
        AutoSize  := False;
        Width     := 150;
        WordWrap  := False;
      end;

      PodStevec := 1;
      if cbLandscape.Checked then
        Pos := 1045
      else
        Pos := p.Detail.Width;

      for J := 0 to CBPolja.Items.Count - 1 do
        if (CBPolja.Checked[J]) and (Tabelca[Index_Tabelca(CBPolja.Items[J])]
          [4] = 'DA') then
        begin
          with ComponentByName('QRExpr' + IntToStr(Stevec) + '_' +
              IntToStr(PodStevec), p) as TQRExpr do
          begin
            Top      := 0;
            Expression := 'SUM(sqlSestavljen.' + Tabelca[Index_Tabelca(CBPolja.Items[J])]
              [3] + ')';
            ResetAfterPrint := True;
            AutoSize := False;
            Left     := Pos - Tabelca[Index_Tabelca(CBPolja.Items[J])][0];
            Width    := Tabelca[Index_Tabelca(CBPolja.Items[J])][0];
            Alignment := taRightJustify;
            Mask     := '###,##0.00';
            WordWrap := False;
          end;
          with ComponentByName('QRExprS' + '_' + IntToStr(PodStevec), p) as TQRExpr do
          begin
            Top      := 8;
            Expression := 'SUM(sqlSestavljen.' + Tabelca[Index_Tabelca(CBPolja.Items[J])]
              [3] + ')';
            ResetAfterPrint := True;
            AutoSize := False;
            Left     := Pos - Tabelca[Index_Tabelca(CBPolja.Items[J])][0];
            Width    := Tabelca[Index_Tabelca(CBPolja.Items[J])][0];
            Alignment := taRightJustify;
            Mask     := '###,##0.00';
            WordWrap := False;
            Pos      := Pos - Tabelca[Index_Tabelca(CBPolja.Items[J])][0];
            Inc(PodStevec);
          end;
        end;

      with ComponentByName('Text' + IntToStr(Stevec), p) as TQRDBText do
      begin
        Top      := 10;
        Left     := (Stevec - 1) * 3;
        DataSet  := sqlSestavljen;
        DataField := Tabelca[Index_Tabelca(ListSort.Items[I])][3];
        AutoSize := False;
        Width    := 300;
        WordWrap := False;
        Inc(Stevec);
      end;
    end;


  Group := False;
  for I := 0 to ListSort.Items.Count - 1 do
    if (ListSort.Checked[I]) then
      Group := True;
  if not Group then
  begin
    Podstevec := 1;

    if cbLandscape.Checked then
      Pos := 1045
    else
      Pos := p.Detail.Width;

    for J := 0 to CBPolja.Items.Count - 1 do
      if (CBPolja.Checked[J]) and (Tabelca[Index_Tabelca(CBPolja.Items[J])]
        [4] = 'DA') then
      begin
        with ComponentByName('QRExprS' + '_' + IntToStr(PodStevec), p) as TQRExpr do
        begin
          Top      := 8;
          Expression := 'SUM(sqlSestavljen.' + Tabelca[Index_Tabelca(CBPolja.Items[J])]
            [3] + ')';
          ResetAfterPrint := True;
          AutoSize := False;
          Left     := Pos - Tabelca[Index_Tabelca(CBPolja.Items[J])][0];
          Width    := Tabelca[Index_Tabelca(CBPolja.Items[J])][0];
          Alignment := taRightJustify;
          Mask     := '###,##0.00';
          WordWrap := False;
          Pos      := Pos - Tabelca[Index_Tabelca(CBPolja.Items[J])][0];
          Inc(PodStevec);
        end;
      end;
  end;

end;

procedure TfrmSestavljenIzpis.RzBitBtn1Click(Sender: TObject);
begin
  frmSestavljenIzpis.OnShow(Sender);
end;

procedure TfrmSestavljenIzpis.RzButton1Click(Sender: TObject);
begin
  pl.ReportTitle.Text := EDNaslov.Text;
  pl.ReportTitle.Text := pl.ReportTitle.Text + 'Od ' + MEOdDne.Text +
    ' Do ' + MEDoDne.Text;


  if cbLandscape.Checked then
  pl.PrinterPage.Orientation:=poLandscape else pl.PrinterPage.Orientation:=poPortrait;
  if CBPreview.Checked then
  pl.Preview(True) else pl.Print(true,nil) ;
end;

procedure TfrmSestavljenIzpis.RzButton2Click(Sender: TObject);
begin
  with save do
  begin
    filter     := 'xls|*.xls';
    defaultext := 'xls';
    FileName   := Caption + '.xls';
    if Execute then
    begin

      ExportGridToExcel(save.FileName, grd, True, True, True, 'xls');
    end;

  end;
end;

procedure TfrmSestavljenIzpis.RzToolButton1Click(Sender: TObject);
begin
  w.ViewData.Collapse(True);
end;

procedure TfrmSestavljenIzpis.RzToolButton2Click(Sender: TObject);
begin
  w.ViewData.Expand(True);
end;

procedure TfrmSestavljenIzpis.ShraniBtnClick(Sender: TObject);
begin
  if Id_Stor = 1 then
    SaveSettings.Filter := 'Nastavitve za dinamične izpise|*.ssr'
  else
    SaveSettings.Filter := 'Nastavitve za dinamične izpise|*.psr';

  Shrani_setingse;
end;

procedure TfrmSestavljenIzpis.NaloziBtnClick(Sender: TObject);
begin
  if Id_Stor = 1 then
    OpenSettings.Filter := 'Nastavitve za dinamične izpise|*.ssr'
  else
    OpenSettings.Filter := 'Nastavitve za dinamične izpise|*.psr';

  try
    Nalozi_Setingse(True);
    Nastavi_Izborne_Panele;
  except
    Nalozi_Setingse(False);
    Nastavi_Izborne_Panele;
  end;
end;

procedure TFrmSestavljenIzpis.Shrani_setingse;
var
  Datoteka: TextFile;
  I:  integer;
  St: string;
begin
  if PotSestavIzisi_prm<>'' then
    SaveSettings.InitialDir := PotSestavIzisi_prm;

  if not SaveSettings.Execute then
    Exit;

   {$I-}
  System.Assign(Datoteka, SaveSettings.FileName);
  System.Rewrite(Datoteka);
  for I := 0 to ListSort.Items.Count - 1 do
  begin
    if ListSort.Checked[I] then
      Writeln(Datoteka, '+' + ListSort.Items[I])
    else
      Writeln(Datoteka, '-' + ListSort.Items[I]);
  end;
  Writeln(Datoteka, '*');

  for I := 0 to CBPolja.Items.Count - 1 do
  begin
    if CBPolja.Checked[I] then
      Writeln(Datoteka, '+' + CBPolja.Items[I])
    else
      Writeln(Datoteka, '-' + CBPolja.Items[I]);
  end;
  Writeln(Datoteka, '*');
  Writeln(Datoteka, '*');

  try
    St := 'Izbor po datumu=';
    if CBDne.Checked then
      St := St + '1'
    else
      St := st + '0';
    Writeln(Datoteka, St);
  except
  end;
  if SestavljeniKat_prm then
  begin
    try
      St := 'Izbor po STR. mestu=';
      if CBStrm.Checked then
        St := St + '1'
      else
        St := st + '0';
      Writeln(Datoteka, St);
    except
    end;
  end;
  try
    St := 'Izbor po skupini=';
    if CBPar.Checked then
      St := St + '1'
    else
      St := st + '0';
    Writeln(Datoteka, St);
  except
  end;
  try
    St := 'Izbor po placniku=';
    if CBPlac.Checked then
      St := St + '1'
    else
      St := st + '0';
    Writeln(Datoteka, St);
  except
  end;
  try
    St := 'Izbor po kategoriji=';
    if CBKat.Checked then
      St := St + '1'
    else
      St := st + '0';
    Writeln(Datoteka, St);
  except
  end;

  St := 'Naslov=' + EdNaslov.Text;
  Writeln(Datoteka, St);

  Writeln(Datoteka, '*');

  try
    System.CloseFile(Datoteka);
  except
  end;

   {$I+}
end;


procedure TFrmSestavljenIzpis.Nalozi_setingse(O: boolean);
var
  Datoteka: TextFile;
  I:  integer;
  St: string;
begin
  if O then begin
    if PotSestavIzisi_prm<>'' then
      OpenSettings.InitialDir := PotSestavIzisi_prm;

    if not OpenSettings.Execute then
      Exit;
  end;

  System.Assign(Datoteka, OpenSettings.FileName);
  System.Reset(Datoteka);
  ListSort.Items.Clear;

  Readln(Datoteka, St);



  while St[1] <> '*' do
  begin
    if EOF(Datoteka) then
    begin
      ShowMessage('Napaka v strukturi datoteke!');
      System.Close(Datoteka);
      Exit;
    end;

    ListSort.Items.Add(RightStr(St, Length(St) - 1));
    if St[1] = '+' then
      ListSort.Checked[ListSort.Items.IndexOf(RightStr(St, Length(St) - 1))] := True
    else
      ListSort.Checked[ListSort.Items.IndexOf(RightStr(St, Length(St) - 1))] := False;
    Readln(Datoteka, St);
  end;

  Readln(Datoteka, St);

  while St[1] <> '*' do
  begin
    if EOF(Datoteka) then
    begin
      ShowMessage('Napaka v strukturi datoteke!');
      System.Close(Datoteka);
      Exit;
    end;

    if St[1] = '+' then
      CBPolja.Checked[CBPolja.Items.IndexOf(RightStr(St, Length(St) - 1))] := True
    else
      CBPolja.Checked[CBPolja.Items.IndexOf(RightStr(St, Length(St) - 1))] := False;
    Readln(Datoteka, St);
  end;

  Readln(Datoteka, St);
  Readln(Datoteka, St);
  try
    while St[1] <> '*' do
    begin
      if EOF(Datoteka) then
      begin
        System.Close(Datoteka);
        Exit;
      end;
      try
        if UpperCase(LeftStr(St, 15)) = UpperCase('Izbor po datumu') then
          CBDne.Checked := StrToInt(RightStr(St, 1)) = 1;
      except
      end;
      try
        if UpperCase(LeftStr(St, 19)) = UpperCase('Izbor po STR. mestu') then
          CBStrm.Checked := StrToInt(RightStr(St, 1)) = 1;
      except
      end;

      try
        if UpperCase(LeftStr(St, 16)) = UpperCase('Izbor po skupini') then
          CBPar.Checked := StrToInt(RightStr(St, 1)) = 1;
      except
      end;

      try
        if UpperCase(LeftStr(St, 17)) = UpperCase('Izbor po placniku') then
          CBPlac.Checked := StrToInt(RightStr(St, 1)) = 1;
      except
      end;

      try
        if UpperCase(LeftStr(St, 19)) = UpperCase('Izbor po kategoriji') then
          CBKat.Checked := StrToInt(RightStr(St, 1)) = 1;
      except
      end;

      try
        if UpperCase(LeftStr(St, 6)) = UpperCase('Naslov') then
          EdNaslov.Text := RightStr(St, Length(St) - 7);
      except
      end;


      Readln(Datoteka, St);
    end;
  except
  end;

  try
    System.CloseFile(Datoteka);
  except
  end;

end;


procedure TfrmSestavljenIzpis.MEOdPlacKeyDown(Sender: TObject;
  var Key: word; Shift: TShiftState);
var
  Partner: integer;
  Naziv:   string;
begin
  inherited;
  case key of
    VK_F2:
    begin
      Key := 0;
      if ListaPartnerjev(Partner, naziv) then
      begin
        MeOdPlac.Text    := IntToStr(Partner);
        STOdPlac.Caption := Naziv;
      end;
    end;
  end;
end;

procedure TfrmSestavljenIzpis.MEDoPlacKeyDown(Sender: TObject;
  var Key: word; Shift: TShiftState);
var
  Partner: integer;
  Naziv:   string;
begin
  inherited;
  case key of
    VK_F2:
    begin
      Key := 0;
      if ListaPartnerjev(Partner, naziv) then
      begin
        MeDoPlac.Text    := IntToStr(Partner);
        STDoPlac.Caption := Naziv;
      end;
    end;
  end;
end;

procedure TfrmSestavljenIzpis.MEOdParKeyDown(Sender: TObject;
  var Key: word; Shift: TShiftState);
var
  Partner: integer;
  Naziv:   string;
begin
  inherited;
  case key of
    VK_F2:
    begin
      Key := 0;
      if ListaPartnerjev(Partner, naziv) then
      begin
        MeOdPar.Text    := IntToStr(Partner);
        STOdPar.Caption := Naziv;
      end;
    end;
  end;
end;

procedure TfrmSestavljenIzpis.MEDoParKeyDown(Sender: TObject;
  var Key: word; Shift: TShiftState);
var
  Partner: integer;
  Naziv:   string;
begin
  inherited;
  case key of
    VK_F2:
    begin
      Key := 0;
      if ListaPartnerjev(Partner, naziv) then
      begin
        MeDoPar.Text    := IntToStr(Partner);
        STDoPar.Caption := Naziv;
      end;
    end;
  end;
end;


procedure TfrmSestavljenIzpis.MEOdStrmKeyDown(Sender: TObject;
  var Key: word; Shift: TShiftState);
var
  Stevilka: integer;
  Naziv:    string;
begin
  inherited;
  case key of
    VK_F2:
    begin
      Key := 0;
      if ListaSTR_MEST(Stevilka, naziv) then
      begin
        MEOdStrm.Text    := IntToStr(Stevilka);
        StOdStrm.Caption := Naziv;
      end;
    end;
  end;
end;

procedure TfrmSestavljenIzpis.MEDoStrmKeyDown(Sender: TObject;
  var Key: word; Shift: TShiftState);
var
  Stevilka: integer;
  Naziv:    string;
begin
  inherited;
  case key of
    VK_F2:
    begin
      Key := 0;
      if ListaSTR_MEST(Stevilka, naziv) then
      begin
        MEDoStrm.Text    := IntToStr(Stevilka);
        StDoStrm.Caption := Naziv;
      end;
    end;
  end;
end;

procedure TfrmSestavljenIzpis.BitBtn1Click(Sender: TObject);
var
  I, J:   integer;
  ImeDat: string;
begin

  for I := 0 to ListSort.Items.Count - 1 do
    if ListSort.Checked[I] then
      for J := 0 to CBPolja.Items.Count - 1 do
        if CBPolja.Items[J] = ListSort.Items[I] then
          CBPolja.Checked[J] := False;
  for I := 0 to ListSort.Items.Count - 1 do
    if not (ListSort.Checked[I]) then
      for J := 0 to CBPolja.Items.Count - 1 do
        if CBPolja.Items[J] = ListSort.Items[I] then
          CBPolja.Checked[J] := True;

  Pogoj_SQL := '';

  try
    Sestavi_Polja;
    Sestavi_Pogoj;
    Sestavi_Group;
    Sestavi_Order;

    if Id_Stor = 1 then
    begin
      if not SestavljeniKat_prm then
        Telo_SQL := 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnova.SQL.Text +
          ') A ' + Pogoj_Sql + Group_Sql + Order_Sql
      else
        Telo_SQL := 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaKat.SQL.Text +
          ') A ' + Pogoj_Sql + Group_Sql + Order_Sql;
    end
    else
    begin
      if not SestavljeniKat_prm then
      begin
        if Obrac_PoPlacilih_prm then
          Telo_SQL := 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaPP.SQL.Text +
            ') A ' + Pogoj_Sql + Group_Sql + Order_Sql
        else
          Telo_SQL := 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaP.SQL.Text +
            ') A ' + Pogoj_Sql + Group_Sql + Order_Sql;
      end
      else
      begin
        if Obrac_PoPlacilih_prm then
          Telo_SQL := 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaPPKat.SQL.Text +
            ') A ' + Pogoj_Sql + Group_Sql + Order_Sql
        else
          Telo_SQL := 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaPKat.SQL.Text +
            ') A ' + Pogoj_Sql + Group_Sql + Order_Sql;
      end;
    end;
  except
  end;
  try
    sqlSestavljen.Close;
  except
  end;

  sqlSestavljen.SQL.Clear;
  sqlSestavljen.SQL.Add(Telo_SQL);

  try
    sqlSestavljen.ParamByName('DatumOd').AsDateTime := MEOdDne.Date;
    sqlSestavljen.ParamByName('DatumDo').AsDateTime := MEDoDne.Date;

    sqlSestavljen.Prepare;
    sqlSestavljen.Open;
  except
    ShowMessage('Napaka pri sestavi povpraševanja');
  end;

  try

    if IzbiraPoti_prm then
    begin
      if dmObracun.PodajImeExcel(PotGosti_prm, EDNaslov.Text, ImeDat) then
      begin
        SaveToAscii(sqlSestavljen, ImeDat, True, True);
        SplosnoSporocilo('Postopek je zaključen');
      end;
    end
    else
    begin
      SaveToAscii(sqlSestavljen, PotGosti_prm + EDNaslov.Text + '.CSV', True, True);
      SplosnoSporocilo('Postopek je zaključen');
    end;

  except
    ShowMessage('Napaka Excel');
  end;

  //  Try
  //     p.Free;
  //  Except
  //  End;

end;

procedure TfrmSestavljenIzpis.MEOdKatChange(Sender: TObject);
begin
  STOdKat.Caption := '';

end;

procedure TfrmSestavljenIzpis.MEDoKatChange(Sender: TObject);
begin
  STDoKat.Caption := '';

end;

procedure TfrmSestavljenIzpis.MEOdKatExit(Sender: TObject);
begin
  dmSQL.Query('select naziv from kategorija where kategorija_id=' +
    Trim(MeOdKat.Text), 'dbRecepc');
  if not dmSQL.Prazno then
    STOdKat.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
  if STOdKat.Caption = '' then
  begin
    if not Visible then
      Exit;
    STOdKat.Caption := 'Napačno izbrano STRM';
    MeOdKat.SetFocus;
    MeOdKat.SelectAll;
  end;

end;

procedure TfrmSestavljenIzpis.MEDoKatExit(Sender: TObject);
begin
  dmSQL.Query('select naziv from kategorija where kategorija_id=' +
    Trim(MeDoKat.Text), 'dbRecepc');
  if not dmSQL.Prazno then
    STDoKat.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
  if STDoKat.Caption = '' then
  begin
    if not Visible then
      Exit;
    STDoKat.Caption := 'Napačno izbrano STRM';
    MeDoKat.SetFocus;
    MeDoKat.SelectAll;
  end;

end;

procedure TfrmSestavljenIzpis.MEOdKatKeyDown(Sender: TObject;
  var Key: word; Shift: TShiftState);
var
  Kategorija: integer;
  Naziv:      string;
begin
  inherited;
  case key of
    VK_F2:
    begin
      Key := 0;
      if ListaKATEGORIJ(Kategorija, naziv) then
      begin
        MEOdKat.Text    := IntToStr(Kategorija);
        StOdKat.Caption := Naziv;
      end;
    end;
  end;

end;

procedure TfrmSestavljenIzpis.MEDoKatKeyDown(Sender: TObject;
  var Key: word; Shift: TShiftState);
var
  Kategorija: integer;
  Naziv:      string;
begin
  inherited;
  case key of
    VK_F2:
    begin
      Key := 0;
      if ListaKATEGORIJ(Kategorija, naziv) then
      begin
        MEDoKat.Text    := IntToStr(Kategorija);
        StDoKat.Caption := Naziv;
      end;
    end;
  end;

end;


end.

