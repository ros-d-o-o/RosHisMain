unit FormSestavljenIzpis;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, checklst, Buttons, Db, Wwquery, Mask, ExtCtrls, 
  wwdbdatetimepicker, Quickrpt, QRCtrls, Printers, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmSestavljenIzpis = class(TForm)
    GBPolja: TGroupBox;
    CBPolja: TCheckListBox;
    ListSort: TCheckListBox;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    sqlSestavljen: TFDQuery;
    sqlOsnova: TFDQuery;
    GroupBox1: TGroupBox;
    CBStrm: TCheckBox;
    CBDne: TCheckBox;
    CBPar: TCheckBox;
    GBStrm: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    MEOdStrm: TMaskEdit;
    STOdStrm: TStaticText;
    MEDoStrm: TMaskEdit;
    STDoStrm: TStaticText;
    GBDne: TGroupBox;
    Label12: TLabel;
    Label11: TLabel;
    GBPar: TGroupBox;
    Label10: TLabel;
    Label9: TLabel;
    MEOdPar: TMaskEdit;
    STOdPar: TStaticText;
    MEDoPar: TMaskEdit;
    STDoPar: TStaticText;
    PnlSPodaj: TPanel;
    OKBtn: TBitBtn;
    CancelBtn: TBitBtn;
    CBPreview: TCheckBox;
    MEOdDne: TwwDBDateTimePicker;
    MEDoDne: TwwDBDateTimePicker;
    Label15: TLabel;
    EdNaslov: TEdit;
    Label7: TLabel;
    Label8: TLabel;
    ShraniBtn: TSpeedButton;
    NaloziBtn: TSpeedButton;
    OpenSettings: TOpenDialog;
    SaveSettings: TSaveDialog;
    cbPromet: TCheckBox;
    sqlOsnovaP: TFDQuery;
    CBPlac: TCheckBox;
    GBPlac: TGroupBox;
    Label1: TLabel;
    MEOdPlac: TMaskEdit;
    STOdPlac: TStaticText;
    Label2: TLabel;
    MEDoPlac: TMaskEdit;
    STDoPlac: TStaticText;
    BitBtn1: TBitBtn;
    sqlOsnovaKat: TFDQuery;
    sqlOsnovaPKat: TFDQuery;
    CBKat: TCheckBox;
    GBKat: TGroupBox;
    Label5: TLabel;
    MEOdKat: TMaskEdit;
    STOdKat: TStaticText;
    Label6: TLabel;
    MEDoKat: TMaskEdit;
    STDoKat: TStaticText;
    sqlOsnovaKat_MS: TFDQuery;
    sqlOsnova_MS: TFDQuery;
    sqlOsnovaP_MS: TFDQuery;
    sqlOsnovaPKat_MS: TFDQuery;
    cbLandscape: TCheckBox;
    sqlOsnovaPP: TFDQuery;
    sqlOsnovaPPKat: TFDQuery;
    wwQuery1: TFDQuery;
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
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure ShraniBtnClick(Sender: TObject);
    procedure NaloziBtnClick(Sender: TObject);
    procedure MEOdPlacKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MEDoPlacKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MEOdParKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MEDoParKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MEOdStrmKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MEDoStrmKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
    procedure MEOdKatChange(Sender: TObject);
    procedure MEDoKatChange(Sender: TObject);
    procedure MEOdKatExit(Sender: TObject);
    procedure MEDoKatExit(Sender: TObject);
    procedure MEOdKatKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MEDoKatKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);

  private
    Visina  : INteger;
    Tabelca : Variant;
    Telo_SQL: String;
    Polja_SQL,
    Pogoj_SQL,
    Group_Sql,
    Order_Sql : String;
    MResized : Boolean;
    Oracle   : Boolean;
    ID_stor : byte;
    St_Polj : Integer;

    { Private declarations }
    Procedure Sestavi_Polja;
    Procedure Sestavi_Pogoj;
    Procedure Sestavi_Group;
    Procedure Sestavi_Order;
    Procedure Shrani_setingse;
    Procedure Nalozi_setingse(O:Boolean);
    Function Index_Tabelca(Ime:String):Integer;
    Procedure Nastavi_Izborne_Panele;
    Procedure Pripravi_Report;
    Function ComponentByName(Ime:String):TComponent;
  public
    { Public declarations }
    procedure Obdelaj(ID : Byte);
  end;

var
  frmSestavljenIzpis: TfrmSestavljenIzpis;
Const Visina_Min = 0;
      Visina_Max = 65;
//      St_Polj    = 11;

implementation

uses
  DataSQL, FormQRSestavljen, StrFunc, UnitListeREC, AsciiStandard, OdjavaGlob, 
  Global_params, RecpGlob, UnitKonvertSQL, AppGlob, DataObracun;

{$R *.DFM}

Procedure TFrmSestavljenIzpis.Nastavi_Izborne_Panele;
 Var  Nova_Visina : Integer;
 Begin

  If CBStrm.Checked Then Begin
                           GBStrm.Height := Visina_Max;
                           GBStrm.visible := True;
                         End
                    Else Begin
                           GBStrm.Height := Visina_Min;
                           GBStrm.visible := False;
                         End;
  If CBPar.Checked  Then Begin
                           GBPar.Height := Visina_Max;
                           GBPar.visible := True;
                         End
                    Else Begin
                           GBPar.Height := Visina_Min;
                           GBPar.Visible := False;
                         End;
  If CBPlac.Checked Then Begin
                           GBPlac.Height := Visina_Max;
                           GBPlac.visible := True;
                         End
                    Else Begin
                           GBPlac.Height := Visina_Min;
                           GBPlac.visible := False;
                         End;
  If CBDne.Checked  Then Begin
                           GBDne.Height := Visina_Max;
                           GBDne.visible := True;
                         End
                    Else Begin
                           GBDne.Height := Visina_Min;
                           GBDne.Visible := False;
                         End;
  If CBKat.Checked  Then Begin
                           GBKat.Height := Visina_Max;
                           GBKat.visible := True;
                         End
                    Else Begin
                           GBKat.Height := Visina_Min;
                           GBKat.visible := False;
                         End;


  Nova_Visina := Visina;
  If Not(CBStrm.Checked) Then Nova_Visina := Nova_Visina -(Visina_max-Visina_Min);
  If Not(CBDne.Checked)  Then Nova_Visina := Nova_Visina -(Visina_max-Visina_Min);
  If Not(CBPar.Checked)  Then Nova_Visina := Nova_Visina -(Visina_max-Visina_Min);
  If Not(CBPlac.Checked) Then Nova_Visina := Nova_Visina -(Visina_max-Visina_Min);
  If Not(CBKat.Checked)  Then Nova_Visina := Nova_Visina -(Visina_max-Visina_Min);

  If Not(MResized) Then
   Begin
    Top := Top-Round((Nova_Visina-Height)/2);
    Height := Nova_Visina;
   End;

 End;


procedure TfrmSestavljenIzpis.Obdelaj(ID : Byte);
begin
  Oracle := True;
  Id_Stor := ID;

  If Id_Stor = 1 Then
  Begin
    if not SestavljeniKat_prm and not VecKategorij_prm Then
      Begin
        St_polj := 34;
        Visina     := Height;
        Tabelca    := VarArrayCreate([1, 34], varVariant);
        Tabelca[1] := VarArrayOf( [60,'STR.MESTO'       ,'A.OBRAT_ID'       ,'OBRAT'       ,'NE' ,'NE' , 'OBRAT_ID'       , 'A.OBRAT_ID'                   ]);
        Tabelca[2] := VarArrayOf([150,'STR.MESTO NAZIV' ,'A.STRMESTO'       ,'STRMESTO'    ,'NE' ,'NE' , 'OBRAT_ID'       , 'A.OBRAT_ID,A.STRMESTO'        ]);
        Tabelca[3] := VarArrayOf( [60,'IZVOR STR.MESTO' ,'A.STR_MESTO_ID'   ,'STR_MESTO_ID','NE' ,'NE' , 'STR_MESTO_ID'   , 'A.STR_MESTO_ID'               ]);
        Tabelca[4] := VarArrayOf( [150,'IZVOR SM NAZIV' ,'A.STRMESTO_IZVOR' ,'STRMESTO_IZVOR','NE','NE', 'STRMESTO_IZVOR' , 'A.STRMESTO_IZVOR'             ]);
        Tabelca[5] := VarArrayOf([150,'KONTO'           ,'A.KONTO'          ,'KONTO'       ,'NE' ,'NE' , 'KONTO'          , 'A.KONTO'                      ]);
        Tabelca[6] := VarArrayOf( [80,'DATUM'           ,'A.DATUM'          ,'DATUM'       ,'NE' ,'NE' , 'DATUM'          , 'A.DATUM'                      ]);
        Tabelca[7] := VarArrayOf( [80,'DAN V TEDNU'     ,'A.DAN_V_TEDNU'    ,'DAN_V_TEDNU' ,'NE' ,'NE' , 'DAN_V_TEDNU'    , 'A.DAN,A.DAN_V_TEDNU'          ]);
        Tabelca[8] := VarArrayOf( [80,'MESEC'           ,'A.MESEC'          ,'MESEC'       ,'NE' ,'NE' , 'MESEC'          , 'A.MESEC'                      ]);
        Tabelca[9] := VarArrayOf( [80,'LETO'            ,'A.LETO'           ,'LETO'        ,'NE' ,'NE' , 'LETO'           , 'A.LETO'                       ]);
        Tabelca[10] := VarArrayOf([100,'TIP GOSTA'       ,'A.TIP_GOST'       ,'TIP_GOST'    ,'NE' ,'NE' , 'TIP_GOST'       , 'A.TIP_GOST'                   ]);
        Tabelca[11]:= VarArrayOf([100,'TIP PROGRAMA'    ,'A.TIP_PROGRAM'    ,'TIP_PROGRAM' ,'NE' ,'NE' , 'TIP_PROGRAM'    , 'A.TIP_PROGRAM'                ]);
        Tabelca[12]:= VarArrayOf([100,'PRODAJNI KANAL'  ,'A.PROD_KANAL'     ,'PROD_KANAL'  ,'NE' ,'NE' , 'PROD_KANAL'     , 'A.PROD_KANAL'                 ]);
        Tabelca[13]:= VarArrayOf([130,'SKUPINA'         ,'A.SKUPINA'        ,'SKUPINA'     ,'NE' ,'NE' , 'SKUPINA'        , 'A.SKUPINA'                    ]);
        Tabelca[14]:= VarArrayOf( [45,'DRŽAVA OZNAKA'   ,'A.DRZ'            ,'DRZ'         ,'NE' ,'NE' , 'DRZ'            , 'A.DRZ'                        ]);
        Tabelca[15]:= VarArrayOf([150,'DRŽAVA NAZIV'    ,'A.DRZAVA'         ,'DRZAVA'      ,'NE' ,'NE' , 'DRZAVA'         , 'A.DRZAVA'                     ]);
        Tabelca[16]:= VarArrayOf([120,'REGIJA'          ,'A.REGIJA'         ,'REGIJA'      ,'NE' ,'NE' , 'REGIJA'         , 'A.REGIJA'                     ]);
        Tabelca[17]:= VarArrayOf([120,'DOMAÈI-TUJI'     ,'A.GOSTI'          ,'GOSTI'       ,'NE' ,'NE' , 'GOSTI'          , 'A.GOSTI'                      ]);
        Tabelca[18]:= VarArrayOf([120,'POGODBA'         ,'A.POGODBA_ID'     ,'POGODBA'     ,'NE' ,'NE' , 'POGODBA_ID'     , 'A.POGODBA_ID'                 ]);
        Tabelca[19]:= VarArrayOf([120,'CENIK'           ,'A.CENIK'          ,'CENIK'       ,'NE' ,'NE' , 'CENIK'          , 'A.CENIK'                      ]);
        Tabelca[20]:= VarArrayOf([200,'KRITERIJ NAZIV'  ,'A.KRITERIJ'       ,'KRITERIJ'    ,'NE' ,'NE' , 'KRITERIJ_ID'    , 'A.KRITERIJ,A.KRITERIJ_ID'     ]);
        Tabelca[21]:= VarArrayOf([120,'VRSTA STORITVE'  ,'A.VRSTA_STOR'     ,'VRSTA_STOR'  ,'NE' ,'NE' , 'VRSTA_STORITVE' , 'A.VRSTA_STOR,A.VRSTA_STORITVE']);
        Tabelca[22]:= VarArrayOf([150,'STORITEV NAZIV'  ,'A.STORITEV'       ,'STORITEV'    ,'NE' ,'NE' , 'STORITEV'       , 'A.STORITEV'                   ]);
        Tabelca[23]:= VarArrayOf( [70,'Davek'           ,'A.DAVEK'          ,'DAVEK'       ,'DA' ,'DA' , 'DAVEK'          , 'A.DAVEK'                      ]);
        Tabelca[24]:= VarArrayOf( [70,'Osnova'          ,'A.OSNOVA'         ,'OSNOVA'      ,'DA' ,'DA' , 'OSNOVA'         , 'A.OSNOVA'                     ]);
        Tabelca[25]:= VarArrayOf( [70,'Promet'          ,'A.PROMET'         ,'PROMET'      ,'DA' ,'DA' , 'PROMET'         , 'A.PROMET'                     ]);
        Tabelca[26]:= VarArrayOf( [70,'Popust'          ,'A.POPUST'         ,'POPUST'      ,'DA' ,'DA' , 'POPUST'         , 'A.POPUST'                     ]);
        Tabelca[27]:= VarArrayOf( [70,'Neto pop.'       ,'A.POPUST_N'       ,'POPUST_N'    ,'DA' ,'DA' , 'POPUST_N'       , 'A.POPUST_N'                   ]);
        Tabelca[28]:= VarArrayOf( [70,'Znesek'          ,'A.ZNESEK'         ,'ZNESEK'      ,'DA' ,'DA' , 'ZNESEK'         , 'A.ZNESEK'                     ]);
        Tabelca[29]:= VarArrayOf( [50,'Kolièina'        ,'A.KOLICINA'       ,'KOLICINA'    ,'DA' ,'DA' , 'KOLICINA'       , 'A.KOLICINA'                   ]);
        Tabelca[30]:= VarArrayOf( [50,'Noèitve'         ,'A.ST_NOCITEV'     ,'ST_NOCITEV'  ,'DA' ,'DA' , 'ST_NOCITEV'     , 'A.ST_NOCITEV'                 ]);
        Tabelca[31]:= VarArrayOf( [50,'Davek %'         ,'A.DAVEK_PROC'     ,'DAVEK_PROC'  ,'NE' ,'DA' , 'DAVEK_PROC'     , 'A.DAVEK_PROC'                 ]);
        Tabelca[32]:= VarArrayOf( [50,'Cena'            ,'case SUM(A.KOLICINA) when 0 then 0 else SUM(A.ZNESEK)/SUM(A.KOLICINA) end','CENA','NE' ,'DA' , 'CENA', 'CENA'  ]);
        Tabelca[33]:= VarArrayOf( [50,'Povp.n.cena'     ,'case SUM(A.ST_NOCITEV) when 0 then 0 else SUM(A.OSNOVA)/SUM(A.ST_NOCITEV) end','NCENA','NE' ,'DA' , 'NCENA', 'CENA' ]);
        Tabelca[34]:= VarArrayOf( [50,'Popust %'        ,'case SUM(A.ZNESEK) when 0 then 0 else ROUND(SUM(A.POPUST)*100/SUM(A.ZNESEK),2) end','POP_P','NE' ,'DA' , 'POP_P', 'CENA' ]);
      End
      Else Begin
        St_polj := 37;
        Visina     := Height;
        Tabelca    := VarArrayCreate([1, 37], varVariant);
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
        Tabelca[11]:= VarArrayOf([100,'TIP GOSTA'       ,'A.TIP_GOST'       ,'TIP_GOST'    ,'NE' ,'NE' , 'TIP_GOST'       , 'A.TIP_GOST'                   ]);
        Tabelca[12]:= VarArrayOf([100,'TIP PROGRAMA'    ,'A.TIP_PROGRAM'    ,'TIP_PROGRAM' ,'NE' ,'NE' , 'TIP_PROGRAM'    , 'A.TIP_PROGRAM'                ]);
        Tabelca[13]:= VarArrayOf([100,'PRODAJNI KANAL'  ,'A.PROD_KANAL'     ,'PROD_KANAL'  ,'NE' ,'NE' , 'PROD_KANAL'     , 'A.PROD_KANAL'                 ]);
        Tabelca[14]:= VarArrayOf([130,'SKUPINA'         ,'A.SKUPINA'        ,'SKUPINA'     ,'NE' ,'NE' , 'SKUPINA'        , 'A.SKUPINA'                    ]);
        Tabelca[15]:= VarArrayOf( [45,'DRŽAVA OZNAKA'   ,'A.DRZ'            ,'DRZ'         ,'NE' ,'NE' , 'DRZ'            , 'A.DRZ'                        ]);
        Tabelca[16]:= VarArrayOf([150,'DRŽAVA NAZIV'    ,'A.DRZAVA'         ,'DRZAVA'      ,'NE' ,'NE' , 'DRZAVA'         , 'A.DRZAVA'                     ]);
        Tabelca[17]:= VarArrayOf([120,'REGIJA'          ,'A.REGIJA'         ,'REGIJA'      ,'NE' ,'NE' , 'REGIJA'         , 'A.REGIJA'                     ]);
        Tabelca[18]:= VarArrayOf([120,'DOMAÈI-TUJI'     ,'A.GOSTI'          ,'GOSTI'       ,'NE' ,'NE' , 'GOSTI'          , 'A.GOSTI'                      ]);
        Tabelca[19]:= VarArrayOf([120,'KRITERIJ NAZIV'  ,'A.KRITERIJ'       ,'KRITERIJ'    ,'NE' ,'NE' , 'KRITERIJ_ID'    , 'A.KRITERIJ,A.KRITERIJ_ID'     ]);
        Tabelca[20]:= VarArrayOf([120,'POGODBA'         ,'A.POGODBA_ID'     ,'POGODBA'     ,'NE' ,'NE' , 'POGODBA_ID'     , 'A.POGODBA_ID'                 ]);
        Tabelca[21]:= VarArrayOf([120,'CENIK'           ,'A.CENIK'          ,'CENIK'       ,'NE' ,'NE' , 'CENIK'          , 'A.CENIK'                      ]);
        Tabelca[22]:= VarArrayOf([120,'VRSTA STORITVE'  ,'A.VRSTA_STOR'     ,'VRSTA_STOR'  ,'NE' ,'NE' , 'VRSTA_STORITVE' , 'A.VRSTA_STOR,A.VRSTA_STORITVE']);
        Tabelca[23]:= VarArrayOf([150,'STORITEV NAZIV'  ,'A.STORITEV'       ,'STORITEV'    ,'NE' ,'NE' , 'STORITEV'       , 'A.STORITEV'                   ]);
        Tabelca[24]:= VarArrayOf( [70,'Davek'           ,'A.DAVEK'          ,'DAVEK'       ,'DA' ,'DA' , 'DAVEK'          , 'A.DAVEK'                      ]);
        Tabelca[25]:= VarArrayOf( [70,'Osnova'          ,'A.OSNOVA'         ,'OSNOVA'      ,'DA' ,'DA' , 'OSNOVA'         , 'A.OSNOVA'                     ]);
        Tabelca[26]:= VarArrayOf( [70,'Promet'          ,'A.PROMET'         ,'PROMET'      ,'DA' ,'DA' , 'PROMET'         , 'A.PROMET'                     ]);
        Tabelca[27]:= VarArrayOf( [70,'Popust'          ,'A.POPUST'         ,'POPUST'      ,'DA' ,'DA' , 'POPUST'         , 'A.POPUST'                     ]);
        Tabelca[28]:= VarArrayOf( [70,'Neto pop.'       ,'A.POPUST_N'       ,'POPUST_N'    ,'DA' ,'DA' , 'POPUST_N'       , 'A.POPUST_N'                   ]);
        Tabelca[29]:= VarArrayOf( [70,'Znesek'          ,'A.ZNESEK'         ,'ZNESEK'      ,'DA' ,'DA' , 'ZNESEK'         , 'A.ZNESEK'                     ]);
        Tabelca[30]:= VarArrayOf( [50,'Kolièina'        ,'A.KOLICINA'       ,'KOLICINA'    ,'DA' ,'DA' , 'KOLICINA'       , 'A.KOLICINA'                   ]);
        Tabelca[31]:= VarArrayOf( [50,'Noèitve'         ,'A.ST_NOCITEV'     ,'ST_NOCITEV'  ,'DA' ,'DA' , 'ST_NOCITEV'     , 'A.ST_NOCITEV'                 ]);
//        Tabelca[32]:= VarArrayOf( [50,'Sob'             ,'A.ST_SOB'         ,'ST_SOB'      ,'DA' ,'DA' , 'ST_NOCITEV'     , 'A.ST_SOB'                     ]);
        Tabelca[32]:= VarArrayOf( [50,'Sob'             ,'A.ST_SOB'         ,'ST_SOB'      ,'DA' ,'DA' , 'ST_SOB'         , 'A.ST_SOB'                     ]);
        Tabelca[33]:= VarArrayOf( [50,'Davek %'         ,'A.DAVEK_PROC'     ,'DAVEK_PROC'  ,'NE' ,'DA' , 'DAVEK_PROC'     , 'A.DAVEK_PROC'                 ]);
        Tabelca[34]:= VarArrayOf( [50,'Cena'            ,'case SUM(A.KOLICINA) when 0 then 0 else SUM(A.ZNESEK)/SUM(A.KOLICINA) end','CENA','NE' ,'DA' , 'CENA', 'CENA'    ]);
//        Tabelca[35]:= VarArrayOf( [50,'Povp.n.cena'     ,'decode(SUM(A.KOLICINA),0,0,SUM(A.OSNOVA)/SUM(A.KOLICINA))','NCENA','NE' ,'DA' , 'NCENA', 'CENA' ]);
        Tabelca[35]:= VarArrayOf( [50,'Povp.n.cena'     ,'case SUM(A.ST_NOCITEV) when 0 then 0 else SUM(A.OSNOVA)/SUM(A.ST_NOCITEV) end','NCENA','NE' ,'DA' , 'NCENA', 'CENA' ]);
        Tabelca[36]:= VarArrayOf( [50,'Cena sobe'       ,'case SUM(A.ST_SOB) when 0 then 0 else SUM(A.OSNOVA)/SUM(A.ST_SOB) end','NCENAS','NE' ,'DA' , 'NCENAS', 'CENA' ]);
        Tabelca[37]:= VarArrayOf( [50,'Popust %'        ,'case SUM(A.ZNESEK) when 0 then 0 else ROUND(SUM(A.POPUST)*100/SUM(A.ZNESEK),2) end','POP_P','NE' ,'DA' , 'POP_P', 'CENA' ]);
      End;
    End
  Else Begin
    if not SestavljeniKat_prm and not VecKategorij_prm Then
      Begin
        St_polj := 39;
        Visina     := Height;
        Tabelca    := VarArrayCreate([1, 39], varVariant);
        Tabelca[1] := VarArrayOf( [60,'STR.MESTO'       ,'A.OBRAT_ID'       ,'OBRAT'       ,'NE' ,'NE' , 'OBRAT_ID'       , 'A.OBRAT_ID'                   ]);
        Tabelca[2] := VarArrayOf([150,'STR.MESTO NAZIV' ,'A.STRMESTO'       ,'STRMESTO'    ,'NE' ,'NE' , 'OBRAT_ID'       , 'A.OBRAT_ID,A.STRMESTO'        ]);
        Tabelca[3] := VarArrayOf( [60,'IZVOR STR.MESTO' ,'A.STR_MESTO_ID'   ,'STR_MESTO_ID','NE' ,'NE' , 'STR_MESTO_ID'   , 'A.STR_MESTO_ID'               ]);
        Tabelca[4] := VarArrayOf( [150,'IZVOR SM NAZIV' ,'A.STRMESTO_IZVOR' ,'STRMESTO_IZVOR','NE','NE', 'STRMESTO_IZVOR' , 'A.STRMESTO_IZVOR'             ]);
        Tabelca[5] := VarArrayOf([150,'KONTO'           ,'A.KONTO'          ,'KONTO'       ,'NE' ,'NE' , 'KONTO'          , 'A.KONTO'                      ]);
        Tabelca[6] := VarArrayOf( [80,'DATUM'           ,'A.DATUM'          ,'DATUM'       ,'NE' ,'NE' , 'DATUM'          , 'A.DATUM'                      ]);
        Tabelca[7] := VarArrayOf( [80,'DAN V TEDNU'     ,'A.DAN_V_TEDNU'    ,'DAN_V_TEDNU' ,'NE' ,'NE' , 'DAN_V_TEDNU'    , 'A.DAN,A.DAN_V_TEDNU'          ]);
        Tabelca[8] := VarArrayOf( [80,'MESEC'           ,'A.MESEC'          ,'MESEC'       ,'NE' ,'NE' , 'MESEC'          , 'A.MESEC'                      ]);
        Tabelca[9] := VarArrayOf( [80,'LETO'            ,'A.LETO'           ,'LETO'        ,'NE' ,'NE' , 'LETO'           , 'A.LETO'                       ]);
        Tabelca[10] := VarArrayOf([100,'TIP GOSTA'      ,'A.TIP_GOST'       ,'TIP_GOST'    ,'NE' ,'NE' , 'TIP_GOST'       , 'A.TIP_GOST'                   ]);
        Tabelca[11]:= VarArrayOf([100,'TIP PROGRAMA'    ,'A.TIP_PROGRAM'    ,'TIP_PROGRAM' ,'NE' ,'NE' , 'TIP_PROGRAM'    , 'A.TIP_PROGRAM'                ]);
        Tabelca[12]:= VarArrayOf([100,'PRODAJNI KANAL'  ,'A.PROD_KANAL'     ,'PROD_KANAL'  ,'NE' ,'NE' , 'PROD_KANAL'     , 'A.PROD_KANAL'                 ]);
        Tabelca[13]:= VarArrayOf([130,'SKUPINA'         ,'A.SKUPINA'        ,'SKUPINA'     ,'NE' ,'NE' , 'SKUPINA'        , 'A.SKUPINA'                    ]);
        Tabelca[14]:= VarArrayOf([130,'PLAÈNIK'         ,'A.PLACNIK'        ,'PLACNIK'     ,'NE' ,'NE' , 'PLACNIK'        , 'A.PLACNIK'                    ]);
        Tabelca[15]:= VarArrayOf([130,'DAV. ZAVEZANCI'  ,'A.ZAVEZANEC'      ,'ZAVEZANEC'   ,'NE' ,'NE' , 'ZAVEZANEC'      , 'A.ZAVEZANEC'                  ]);
        Tabelca[16]:= VarArrayOf([130,'TIP PLAÈILA'     ,'A.TIP_PLACILA'    ,'TIP_PLACILA' ,'NE' ,'NE' , 'TIP_PLACILA'    , 'A.TIP_PLACILA'                ]);
        Tabelca[17]:= VarArrayOf( [45,'DRŽAVA OZNAKA'   ,'A.DRZ'            ,'DRZ'         ,'NE' ,'NE' , 'DRZ'            , 'A.DRZ'                        ]);
        Tabelca[18]:= VarArrayOf([150,'DRŽAVA NAZIV'    ,'A.DRZAVA'         ,'DRZAVA'      ,'NE' ,'NE' , 'DRZAVA'         , 'A.DRZAVA'                     ]);
        Tabelca[19]:= VarArrayOf([120,'REGIJA'          ,'A.REGIJA'         ,'REGIJA'      ,'NE' ,'NE' , 'REGIJA'         , 'A.REGIJA'                     ]);
        Tabelca[20]:= VarArrayOf([200,'OSEBJE'          ,'A.OSEBJE'         ,'OSEBJE'      ,'NE' ,'NE' , 'OSEBJE'         , 'A.OSEBJE'                     ]);
        Tabelca[21]:= VarArrayOf([80, 'OS.PODROÈJE'     ,'A.OSEBJE_PODROCJE','OSEBJE_PODROCJE','NE','NE','OSEBJE_PODROCJE', 'A.OSEBJE_PODROCJE'            ]);
        Tabelca[22]:= VarArrayOf([120,'DOMAÈI-TUJI'     ,'A.GOSTI'          ,'GOSTI'       ,'NE' ,'NE' , 'GOSTI'          , 'A.GOSTI'                      ]);
        Tabelca[23]:= VarArrayOf([120,'KRITERIJ NAZIV'  ,'A.KRITERIJ'       ,'KRITERIJ'    ,'NE' ,'NE' , 'KRITERIJ_ID'    , 'A.KRITERIJ,A.KRITERIJ_ID'     ]);
        Tabelca[24]:= VarArrayOf([120,'POGODBA'         ,'A.POGODBA_ID'     ,'POGODBA'     ,'NE' ,'NE' , 'POGODBA_ID'     , 'A.POGODBA_ID'                 ]);
        Tabelca[25]:= VarArrayOf([120,'CENIK'           ,'A.CENIK'          ,'CENIK'       ,'NE' ,'NE' , 'CENIK'          , 'A.CENIK'                      ]);
        Tabelca[26]:= VarArrayOf([120,'VRSTA STORITVE'  ,'A.VRSTA_STOR'     ,'VRSTA_STOR'  ,'NE' ,'NE' , 'VRSTA_STORITVE' , 'A.VRSTA_STOR,A.VRSTA_STORITVE']);
        Tabelca[27]:= VarArrayOf([150,'STORITEV NAZIV'  ,'A.STORITEV'       ,'STORITEV'    ,'NE' ,'NE' , 'STORITEV'       , 'A.STORITEV'                   ]);
        Tabelca[28]:= VarArrayOf( [70,'Davek'           ,'A.DAVEK'          ,'DAVEK'       ,'DA' ,'DA' , 'DAVEK'          , 'A.DAVEK'                      ]);
        Tabelca[29]:= VarArrayOf( [70,'Osnova'          ,'A.OSNOVA'         ,'OSNOVA'      ,'DA' ,'DA' , 'OSNOVA'         , 'A.OSNOVA'                     ]);
        Tabelca[30]:= VarArrayOf( [70,'Promet'          ,'A.PROMET'         ,'PROMET'      ,'DA' ,'DA' , 'PROMET'         , 'A.PROMET'                     ]);
        Tabelca[31]:= VarArrayOf( [70,'Popust'          ,'A.POPUST'         ,'POPUST'      ,'DA' ,'DA' , 'POPUST'         , 'A.POPUST'                     ]);
        Tabelca[32]:= VarArrayOf( [70,'Neto pop.'       ,'A.POPUST_N'       ,'POPUST_N'    ,'DA' ,'DA' , 'POPUST_N'       , 'A.POPUST_N'                   ]);
        Tabelca[33]:= VarArrayOf( [70,'Storitve'        ,'A.STORITVE'       ,'STORITVE'    ,'DA' ,'DA' , 'STORITVE'       , 'A.STORITVE'                   ]);
        Tabelca[34]:= VarArrayOf( [50,'Kolièina'        ,'A.KOLICINA'       ,'KOLICINA'    ,'DA' ,'DA' , 'KOLICINA'       , 'A.KOLICINA'                   ]);
        Tabelca[35]:= VarArrayOf( [50,'Noèitve'         ,'A.ST_NOCITEV'     ,'ST_NOCITEV'  ,'DA' ,'DA' , 'ST_NOCITEV'     , 'A.ST_NOCITEV'                 ]);
        Tabelca[36]:= VarArrayOf( [50,'Davek %'         ,'A.DAVEK_PROC'     ,'DAVEK_PROC'  ,'NE' ,'DA' , 'DAVEK_PROC'     , 'A.DAVEK_PROC'                 ]);
        Tabelca[37]:= VarArrayOf( [50,'Cena'            ,'case SUM(A.KOLICINA) when 0 then 0 else SUM(A.STORITVE)/SUM(A.KOLICINA) end','CENA','NE' ,'DA' , 'CENA', 'CENA'  ]);
        Tabelca[38]:= VarArrayOf( [50,'Povp.n.cena'     ,'case SUM(A.ST_NOCITEV) when 0 then 0 else SUM(A.OSNOVA)/SUM(A.ST_NOCITEV) end','NCENA','NE' ,'DA' , 'NCENA', 'CENA'  ]);
        Tabelca[39]:= VarArrayOf( [50,'Popust %'        ,'case SUM(A.STORITVE) when 0 then 0 else ROUND(SUM(A.POPUST)*100/SUM(A.STORITVE),2) end','POP_P','NE' ,'DA' , 'POP_P', 'CENA' ]);
      End
      Else Begin
        St_polj := 40;
        Visina     := Height;
        Tabelca    := VarArrayCreate([1, 40], varVariant);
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
        Tabelca[11]:= VarArrayOf([100,'TIP GOSTA'       ,'A.TIP_GOST'       ,'TIP_GOST'    ,'NE' ,'NE' , 'TIP_GOST'       , 'A.TIP_GOST'                   ]);
        Tabelca[12]:= VarArrayOf([100,'TIP PROGRAMA'    ,'A.TIP_PROGRAM'    ,'TIP_PROGRAM' ,'NE' ,'NE' , 'TIP_PROGRAM'    , 'A.TIP_PROGRAM'                ]);
        Tabelca[13]:= VarArrayOf([100,'PRODAJNI KANAL'  ,'A.PROD_KANAL'     ,'PROD_KANAL'  ,'NE' ,'NE' , 'PROD_KANAL'     , 'A.PROD_KANAL'                 ]);
        Tabelca[14]:= VarArrayOf([130,'SKUPINA'         ,'A.SKUPINA'        ,'SKUPINA'     ,'NE' ,'NE' , 'SKUPINA'        , 'A.SKUPINA'                    ]);
        Tabelca[15]:= VarArrayOf([130,'PLAÈNIK'         ,'A.PLACNIK'        ,'PLACNIK'     ,'NE' ,'NE' , 'PLACNIK'        , 'A.PLACNIK'                    ]);
        Tabelca[16]:= VarArrayOf([130,'DAV. ZAVEZANCI'  ,'A.ZAVEZANEC'      ,'ZAVEZANEC'   ,'NE' ,'NE' , 'ZAVEZANEC'      , 'A.ZAVEZANEC'                  ]);
        Tabelca[17]:= VarArrayOf([130,'TIP PLAÈILA'     ,'A.TIP_PLACILA'    ,'TIP_PLACILA' ,'NE' ,'NE' , 'TIP_PLACILA'    , 'A.TIP_PLACILA'                ]);
        Tabelca[18]:= VarArrayOf( [45,'DRŽAVA OZNAKA'   ,'A.DRZ'            ,'DRZ'         ,'NE' ,'NE' , 'DRZ'            , 'A.DRZ'                        ]);
        Tabelca[19]:= VarArrayOf([150,'DRŽAVA NAZIV'    ,'A.DRZAVA'         ,'DRZAVA'      ,'NE' ,'NE' , 'DRZAVA'         , 'A.DRZAVA'                     ]);
        Tabelca[20]:= VarArrayOf([120,'REGIJA'          ,'A.REGIJA'         ,'REGIJA'      ,'NE' ,'NE' , 'REGIJA'         , 'A.REGIJA'                     ]);
        Tabelca[21]:= VarArrayOf([200,'OSEBJE'          ,'A.OSEBJE'         ,'OSEBJE'      ,'NE' ,'NE' , 'OSEBJE'         , 'A.OSEBJE'                     ]);
        Tabelca[22]:= VarArrayOf([80, 'OS.PODROÈJE'     ,'A.OSEBJE_PODROCJE','OSEBJE_PODROCJE','NE','NE','OSEBJE_PODROCJE', 'A.OSEBJE_PODROCJE'            ]);
        Tabelca[23]:= VarArrayOf([120,'DOMAÈI-TUJI'     ,'A.GOSTI'          ,'GOSTI'       ,'NE' ,'NE' , 'GOSTI'          , 'A.GOSTI'                      ]);
        Tabelca[24]:= VarArrayOf([120,'KRITERIJ NAZIV'  ,'A.KRITERIJ'       ,'KRITERIJ'    ,'NE' ,'NE' , 'KRITERIJ_ID'    , 'A.KRITERIJ,A.KRITERIJ_ID'     ]);
        Tabelca[25]:= VarArrayOf([120,'POGODBA'         ,'A.POGODBA_ID'     ,'POGODBA'     ,'NE' ,'NE' , 'POGODBA_ID'     , 'A.POGODBA_ID'                 ]);
        Tabelca[26]:= VarArrayOf([120,'CENIK'           ,'A.CENIK'          ,'CENIK'       ,'NE' ,'NE' , 'CENIK'          , 'A.CENIK'                      ]);
        Tabelca[27]:= VarArrayOf([120,'VRSTA STORITVE'  ,'A.VRSTA_STOR'     ,'VRSTA_STOR'  ,'NE' ,'NE' , 'VRSTA_STORITVE' , 'A.VRSTA_STOR,A.VRSTA_STORITVE']);
        Tabelca[28]:= VarArrayOf([150,'STORITEV NAZIV'  ,'A.STORITEV'       ,'STORITEV'    ,'NE' ,'NE' , 'STORITEV'       , 'A.STORITEV'                   ]);
        Tabelca[29]:= VarArrayOf( [70,'Davek'           ,'A.DAVEK'          ,'DAVEK'       ,'DA' ,'DA' , 'DAVEK'          , 'A.DAVEK'                      ]);
        Tabelca[30]:= VarArrayOf( [70,'Osnova'          ,'A.OSNOVA'         ,'OSNOVA'      ,'DA' ,'DA' , 'OSNOVA'         , 'A.OSNOVA'                     ]);
        Tabelca[31]:= VarArrayOf( [70,'Promet'          ,'A.PROMET'         ,'PROMET'      ,'DA' ,'DA' , 'PROMET'         , 'A.PROMET'                     ]);
        Tabelca[32]:= VarArrayOf( [70,'Popust'          ,'A.POPUST'         ,'POPUST'      ,'DA' ,'DA' , 'POPUST'         , 'A.POPUST'                     ]);
        Tabelca[33]:= VarArrayOf( [70,'Neto pop.'       ,'A.POPUST_N'       ,'POPUST_N'    ,'DA' ,'DA' , 'POPUST_N'       , 'A.POPUST_N'                   ]);
        Tabelca[34]:= VarArrayOf( [70,'Storitve'        ,'A.STORITVE'       ,'STORITVE'    ,'DA' ,'DA' , 'STORITVE'       , 'A.STORITVE'                   ]);
        Tabelca[35]:= VarArrayOf( [50,'Kolièina'        ,'A.KOLICINA'       ,'KOLICINA'    ,'DA' ,'DA' , 'KOLICINA'       , 'A.KOLICINA'                   ]);
        Tabelca[36]:= VarArrayOf( [50,'Noèitve'         ,'A.ST_NOCITEV'     ,'ST_NOCITEV'  ,'DA' ,'DA' , 'ST_NOCITEV'     , 'A.ST_NOCITEV'                 ]);
        Tabelca[37]:= VarArrayOf( [50,'Davek %'         ,'A.DAVEK_PROC'     ,'DAVEK_PROC'  ,'NE' ,'DA' , 'DAVEK_PROC'     , 'A.DAVEK_PROC'                 ]);
        Tabelca[38]:= VarArrayOf( [50,'Cena'            ,'case SUM(A.KOLICINA) when 0 then 0 else SUM(A.STORITVE)/SUM(A.KOLICINA) end','CENA','NE' ,'DA' , 'CENA', 'CENA'  ]);
        Tabelca[39]:= VarArrayOf( [50,'Povp.n.cena'     ,'case SUM(A.ST_NOCITEV) when 0 then 0 else SUM(A.OSNOVA)/SUM(A.ST_NOCITEV) end','NCENA','NE' ,'DA' , 'NCENA', 'CENA'  ]);
        Tabelca[40]:= VarArrayOf( [50,'Popust %'        ,'case SUM(A.STORITVE) when 0 then 0 else ROUND(SUM(A.POPUST)*100/SUM(A.STORITVE),2) end','POP_P','NE' ,'DA' , 'POP_P', 'CENA' ]);
      End;
  End;

  Showmodal;
end;

procedure TfrmSestavljenIzpis.FormShow(Sender: TObject);
Var Pogoj, Stavek  : String;
    I : Integer;
begin
 CBPolja.Items.Clear;
 CBPolja.Items.Clear;
 If Id_Stor = 1 Then
 begin
   CBPlac.Visible := False;
   if SestavljeniKat_prm then
   Begin
     CBKat.Left := 115;
     CBKat.Visible := True;
     CBKat.TabOrder := 1;
     CBStrm.Visible := False;
     CBStrm.Checked := False;
//     CBStrm.Enabled := False;
   End
   Else Begin
   If VecKategorij_prm Then
   Begin
     CBKat.Visible := True;
     CBKat.Left := 318;
     CBStrm.Checked := True;
     CBStrm.Visible := True;
     CBStrm.Enabled := True;
   End
   Else Begin
     CBKat.Visible := False;
     CBStrm.Checked := True;
     CBStrm.Visible := True;
     CBStrm.Enabled := True;
   End;
   End;
 End
 Else begin
   CBPlac.Visible := True;
   if SestavljeniKat_prm then
   Begin
     CBKat.Left := 115;
     CBKat.Visible := True;
     CBKat.TabOrder := 1;
     CBStrm.Visible := False;
     CBStrm.Checked := False;
//     CBStrm.Enabled := False;
   End
   Else Begin
   If VecKategorij_prm Then
   Begin
     CBKat.Visible := True;
   End
   Else Begin
     CBKat.Visible := False;
     CBStrm.Checked := True;
     CBStrm.Visible := True;
     CBStrm.Enabled := True;
   End;
   End;
 End;
 For I := 1 To St_Polj Do
  Begin
   CBPolja.Items.Add(Tabelca[I][1]);
  End;

 If MEOdStrm.Enabled Then
  Begin
   {if KontrolaOce_prm then
     dmSQL.Query( ' SELECT MIN(STR_MESTO_ID) As MINA, MAX(STR_MESTO_ID) As MAXA FROM STR_MESTO '+
                  ' WHERE TIP_STR_MESTO = 14 and OCE_STR_MESTO_ID='+IntToStr(OceObrat),'DBRECEPC')
   else
     dmSQL.Query( ' SELECT MIN(STR_MESTO_ID) As MINA, MAX(STR_MESTO_ID) As MAXA FROM STR_MESTO '+
                  ' WHERE TIP_STR_MESTO = 14','DBRECEPC');}
   Stavek := ' SELECT MIN(STR_MESTO_ID) As MINA, MAX(STR_MESTO_ID) As MAXA FROM STR_MESTO '+
             ' WHERE TIP_STR_MESTO = 14';
   if KontrolaOce_prm then
     Stavek := Stavek + ' and OCE_STR_MESTO_ID = '+ IntToStr(RecpGlob.OceObrat);
   if KontrolaFirma_prm then
     Stavek := Stavek + ' and FIRMA = '+ IntToStr(RecpGlob.FirmaObrat);

   dmSQL.Query(Stavek,'DBRECEPC');


   MeOdStrm.Text := IntToStr(dmSQL.SQL.FieldByName('MINA').AsInteger);
   MeDoStrm.Text := IntToStr(dmSQL.SQL.FieldByName('MAXA').AsInteger);
   MeOdStrmExit(Sender);
   MeDoStrmExit(Sender);
  End;

 If MEOdPar.Enabled Then
  Begin
   dmSQL.Query( ' SELECT MIN(PARTNER_ID) As MINA, MAX(PARTNER_ID) As MAXA FROM PARTNER ','DBRECEPC');
   MeOdPar.Text := IntToStr(dmSQL.SQL.FieldByName('MINA').AsInteger);
   MeDoPar.Text := IntToStr(dmSQL.SQL.FieldByName('MAXA').AsInteger);
   MeOdParExit(Sender);
   MeDoParExit(Sender);
  End;

 If MEOdPlac.Enabled Then
  Begin
   dmSQL.Query( ' SELECT MIN(PARTNER_ID) As MINA, MAX(PARTNER_ID) As MAXA FROM PARTNER ','DBRECEPC');
   MeOdPlac.Text := IntToStr(dmSQL.SQL.FieldByName('MINA').AsInteger);
   MeDoPlac.Text := IntToStr(dmSQL.SQL.FieldByName('MAXA').AsInteger);
   MeOdPlacExit(Sender);
   MeDoPlacExit(Sender);
  End;

 If MEOdKat.Enabled Then
  Begin
   dmSQL.Query( ' SELECT MIN(KATEGORIJA_ID) As MINA, MAX(KATEGORIJA_ID) As MAXA FROM KATEGORIJA ','DBRECEPC');
   MeOdKat.Text := IntToStr(dmSQL.SQL.FieldByName('MINA').AsInteger);
   MeDoKat.Text := IntToStr(dmSQL.SQL.FieldByName('MAXA').AsInteger);
   MeOdKatExit(Sender);
   MeDoKatExit(Sender);
  End;

 If MEOdDne.Enabled Then
  Begin
   MEOdDne.Date := Date-30;
   MEDoDne.Date := Date;
  End;

  Nastavi_Izborne_Panele;

end;

procedure TFrmSestavljenIzpis.MEOdStrmChange(Sender: TObject);
begin
  STOdStrm.Caption := ''

end;

procedure TFrmSestavljenIzpis.MEDoStrmChange(Sender: TObject);
begin
  STDoStrm.Caption := ''

end;

procedure TFrmSestavljenIzpis.MEOdStrmExit(Sender: TObject);
begin
  dmSQL.Query('select naziv from str_mesto where TIP_STR_MESTO = 14 and str_mesto_id='+ Trim(MeOdStrm.Text),'dbRecepc');
  if not dmSQL.Prazno then
    STOdStrm.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
 If STOdStrm.Caption = '' Then
  Begin
   If Not Visible Then Exit;
   STOdStrm.Caption := 'Napaèno izbrano STRM';
   MeOdStrm.SetFocus;
   MeOdStrm.SelectAll;
  End;

end;

procedure TFrmSestavljenIzpis.MEDoStrmExit(Sender: TObject);
begin
  dmSQL.Query('select naziv from str_mesto where TIP_STR_MESTO = 14 and str_mesto_id='+ Trim(MeDoStrm.Text),'dbRecepc');
  if not dmSQL.Prazno then
    STDoStrm.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
 If STDoStrm.Caption = '' Then
  Begin
   If Not Visible Then Exit;
   STDoStrm.Caption := 'Napaèno izbrano STRM';
   MeDoStrm.SetFocus;
   MeDoStrm.SelectAll;
  End;

end;

procedure TfrmSestavljenIzpis.FormCreate(Sender: TObject);
var
  Stavek : string;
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
     Tabelca[10]:= VarArrayOf( [45 ,'KOLIÈINA'     ,'A.KOLICINA'                                       ,'KOLICINA'   ,'DA' ,'DA' ]);
     Tabelca[11]:= VarArrayOf( [45 ,'NOÈITVE'      ,'A.ST_NOCITEV'                                     ,'ST_NOCITEV' ,'DA' ,'DA' ]);
  End;}

// SQL
//   Tabelca[1] := VarArrayOf([50 ,'DATUM'        ,'A.DATUM'                                          ,'DATUM'      ,'NE' ,'NE' ]);
//   Tabelca[2] := VarArrayOf([150 ,'KUPEC'       ,'CAST(CAST(A.PARTNER_ID AS INTEGER)AS CHAR(13))+CAST(CAST(CASE ISNULL(A.PARTNER_ID,0) WHEN 0 THEN A.DAVCNASTEVILKA ELSE B.DAVCNASTEVILKA  END AS INTEGER) AS CHAR(15)) + CASE ISNULL(A.PARTNER_ID,0)WHEN 0 THEN A.PARTNER_NAZIV ELSE B.NAZIV END'        ,'KUPEC'     ,'NE' ,'NE' ]);
//   Tabelca[3] := VarArrayOf([80 ,'TARIFA'       ,'CAST(CAST(A.TARIFA_ID AS INTEGER) AS CHAR(5))+D.NAZIV'             ,'TARIFA'     ,'NE' ,'NE' ]);
//   Tabelca[4] := VarArrayOf([90 ,'PLAÈILO'      ,'CAST(CAST(A.PLACILO_ID AS INTEGER) AS CHAR(5))+E.NAZIV'            ,'PLACILO'    ,'NE' ,'NE' ]);
//   Tabelca[5] := VarArrayOf([60 ,'TIP'          ,'CASE A.TIP_DAVZAC WHEN 1 THEN ''GOT-NZ'' WHEN 2 THEN ''GOT-DZ'' WHEN 3 THEN ''NEGOT-DZ'' ELSE ''GOT-NZ'' END '        ,'TIP'      ,'NE' ,'NE' ]);
//   Tabelca[6] := VarArrayOf([100 ,'STR. MESTO'  ,'CAST(CAST(A.STR_MESTO_ID AS INTEGER) AS CHAR(13))+C.NAZIV'          ,'STRM'       ,'NE' ,'NE' ]);
//   Tabelca[7]:= VarArrayOf( [70,'OSNOVA'        ,'A.ZNESEK_Z_DDV-A.ZNESEK_DAVKA'                    ,'OSNOVA'     ,'DA' ,'DA' ]);
//   Tabelca[8]:= VarArrayOf( [70,'ZNESEK'        ,'A.ZNESEK_Z_DDV'                                   ,'ZNESEK'     ,'DA' ,'DA' ]);
//   Tabelca[9]:= VarArrayOf( [70,'DDV'           ,'A.ZNESEK_DAVKA'                                   ,'DDV'        ,'DA' ,'DA' ]);
//   Tabelca[10] := VarArrayOf([70 ,'NAROÈILNICA' ,'A.ST_NAROCILNICE'                                 ,'NARO'       ,'NE' ,'NE' ]);

  if MsSQL then
  Begin
    sqlOsnova.SQL.Text := sqlOsnova_MS.SQL.Text;
    sqlOsnovaP.SQL.Text := sqlOsnovaP_MS.SQL.Text;
    sqlOsnovaKat.SQL.Text := sqlOsnovaKat_MS.SQL.Text;
    sqlOsnovaPKat.SQL.Text := sqlOsnovaPKat_MS.SQL.Text;
  End;

  if DrzavaDomaci_prm<>1 then begin
    if MsSQL then begin
      Stavek := sqlOsnova.SQL.Text;
      sqlOsnova.SQL.Text := Replace(Stavek,'DRZAVA_ID WHEN 1','DRZAVA_ID WHEN '+IntToStr(DrzavaDomaci_prm),false);
      Stavek := sqlOsnovaP.SQL.Text;
      sqlOsnovaP.SQL.Text := Replace(Stavek,'DRZAVA_ID WHEN 1','DRZAVA_ID WHEN '+IntToStr(DrzavaDomaci_prm),false);
      Stavek := sqlOsnovaKat.SQL.Text;
      sqlOsnovaKat.SQL.Text := Replace(Stavek,'DRZAVA_ID WHEN 1','DRZAVA_ID WHEN '+IntToStr(DrzavaDomaci_prm),false);
      Stavek := sqlOsnovaPKat.SQL.Text;
      sqlOsnovaPKat.SQL.Text := Replace(Stavek,'DRZAVA_ID WHEN 1','DRZAVA_ID WHEN '+IntToStr(DrzavaDomaci_prm),false);
    end
    else begin
      Stavek := sqlOsnova.SQL.Text;
      sqlOsnova.SQL.Text := Replace(Stavek,'DRZAVA_ID,1','DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm),false);
      Stavek := sqlOsnovaP.SQL.Text;
      sqlOsnovaP.SQL.Text := Replace(Stavek,'DRZAVA_ID,1','DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm),false);
      Stavek := sqlOsnovaKat.SQL.Text;
      sqlOsnovaKat.SQL.Text := Replace(Stavek,'DRZAVA_ID,1','DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm),false);
      Stavek := sqlOsnovaPKat.SQL.Text;
      sqlOsnovaPKat.SQL.Text := Replace(Stavek,'DRZAVA_ID,1','DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm),false);
      Stavek := sqlOsnovaPP.SQL.Text;
      sqlOsnovaPP.SQL.Text := Replace(Stavek,'DRZAVA_ID,1','DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm),false);
      Stavek := sqlOsnovaPPKat.SQL.Text;
      sqlOsnovaPPKat.SQL.Text := Replace(Stavek,'DRZAVA_ID,1','DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm),false);
    end;
  end;

  if MAX_POG_CENIK <> 999000 then begin
    Stavek := sqlOsnova.SQL.Text;
    sqlOsnova.SQL.Text := Replace(Stavek,'999000',IntToStr(MAX_POG_CENIK),false);
    Stavek := sqlOsnovaP.SQL.Text;
    sqlOsnovaP.SQL.Text := Replace(Stavek,'999000',IntToStr(MAX_POG_CENIK),false);
    Stavek := sqlOsnovaKat.SQL.Text;
    sqlOsnovaKat.SQL.Text := Replace(Stavek,'999000',IntToStr(MAX_POG_CENIK),false);
    Stavek := sqlOsnovaPKat.SQL.Text;
    sqlOsnovaPKat.SQL.Text := Replace(Stavek,'999000',IntToStr(MAX_POG_CENIK),false);
    Stavek := sqlOsnovaPP.SQL.Text;
    sqlOsnovaPP.SQL.Text := Replace(Stavek,'999000',IntToStr(MAX_POG_CENIK),false);
    Stavek := sqlOsnovaPPKat.SQL.Text;
    sqlOsnovaPPKat.SQL.Text := Replace(Stavek,'999000',IntToStr(MAX_POG_CENIK),false);
  end;
end;

procedure TfrmSestavljenIzpis.SpeedButton1Click(Sender: TObject);
Var I,J : Integer;
    Je_Ze :Boolean;
begin
  inherited;

  For I := 0 To CBPolja.Items.Count-1 Do
   Begin
    If CBPolja.Selected[I] Then
     Begin
      Je_Ze := False;
      For J := 0 To ListSort.Items.Count -1 Do
       If ListSort.Items[J] = CBPolja.Items[I] Then Je_Ze := True;

      If Not Je_Ze Then
        ListSort.Items.Add(CBPolja.Items[I]);
     End;
   End;

end;

procedure TfrmSestavljenIzpis.SpeedButton2Click(Sender: TObject);
Var I : Integer;
begin
  inherited;
  For I := 0 To ListSort.Items.Count-1 Do
   Begin
    If ListSort.Selected[I] Then
      Begin
       ListSort.Items.Delete(I);
       Exit;
      End;
   End;

end;

procedure TfrmSestavljenIzpis.SpeedButton3Click(Sender: TObject);
Var I : Integer;
begin
  inherited;
  For I := 0 To ListSort.Items.Count-1 Do
   Begin
    ListSort.Items.Delete(0);
   End;

end;

Function TfrmSestavljenIzpis.Index_Tabelca(Ime:String):Integer;
Var I : Integer;
 Begin
  Result := 0;
  For I := 1 To St_Polj Do
   If Tabelca[I][1] = Ime Then Result := I;
 End;

Procedure TfrmSestavljenIzpis.Sestavi_Polja;
Var I : Integer;
 Begin
  Polja_Sql := '';
   For I := 0 To CBPolja.Items.Count-1 Do
     If CBPolja.Checked[I] Then
      Begin
       If Polja_SQL<> '' Then Polja_SQL := Polja_SQL+',';
       If (Tabelca[Index_Tabelca(CBPolja.Items[I])][4] ='NE') //Or(CBAnalitika.Checked)
          Then Polja_SQL := Polja_SQL+Tabelca[Index_Tabelca(CBPolja.Items[I])][2]+' AS '+Tabelca[Index_Tabelca(CBPolja.Items[I])][3]
          Else Polja_SQL := Polja_SQL+' SUM('+Tabelca[Index_Tabelca(CBPolja.Items[I])][2]+') AS '+Tabelca[Index_Tabelca(CBPolja.Items[I])][3];
      End;
   For I := 0 To ListSort.Items.Count-1 Do
     If ListSort.Checked[I] Then
      Begin
       If Polja_SQL<> '' Then Polja_SQL := Polja_SQL+',';
       If (Tabelca[Index_Tabelca(ListSort.Items[I])][4] ='NE') //Or(CBAnalitika.Checked)
          Then Polja_SQL := Polja_SQL+Tabelca[Index_Tabelca(ListSort.Items[I])][2]+' AS '+Tabelca[Index_Tabelca(ListSort.Items[I])][3]
          Else Polja_SQL := Polja_SQL+' SUM('+Tabelca[Index_Tabelca(ListSort.Items[I])][2]+') AS '+Tabelca[Index_Tabelca(ListSort.Items[I])][3];
      End;
 End;

Procedure TfrmSestavljenIzpis.Sestavi_Pogoj;
 Begin
  If CBPar.Checked Then
   Begin
    If Pogoj_SQL = '' Then Pogoj_SQL := ' WHERE '
                      Else Pogoj_SQL := Pogoj_SQL+' AND ';
    Pogoj_SQL := Pogoj_SQL +' (A.PARTNER_ID BETWEEN '+Trim(MEOdPar.Text)+' AND '+Trim(MEDoPar.Text)+') ';
   End;

  If CBPlac.Checked Then
   Begin
    If Pogoj_SQL = '' Then Pogoj_SQL := ' WHERE '
                      Else Pogoj_SQL := Pogoj_SQL+' AND ';
    Pogoj_SQL := Pogoj_SQL +' (A.PLACNIK_ID BETWEEN '+Trim(MEOdPlac.Text)+' AND '+Trim(MEDoPlac.Text)+') ';
   End;

  If CBStrm.Checked Then
   Begin
    If Pogoj_SQL = '' Then Pogoj_SQL := ' WHERE '
                      Else Pogoj_SQL := Pogoj_SQL+' AND ';
    Pogoj_SQL := Pogoj_SQL +' (A.OBRAT_ID BETWEEN '+Trim(MEOdStrm.Text)+' AND '+Trim(MEDoStrm.Text)+') ';
   End;

  If CBKat.Checked Then
   Begin
    If Pogoj_SQL = '' Then Pogoj_SQL := ' WHERE '
                      Else Pogoj_SQL := Pogoj_SQL+' AND ';
    Pogoj_SQL := Pogoj_SQL +' (A.KATEGORIJA_ID BETWEEN '+Trim(MEOdKat.Text)+' AND '+Trim(MEDoKat.Text)+') ';
   End;

  If cbPromet.Checked Then
   Begin
    If Pogoj_SQL = '' Then Pogoj_SQL := ' WHERE '
                      Else Pogoj_SQL := Pogoj_SQL+' AND ';
    Pogoj_SQL := Pogoj_SQL + ' (A.PROMET_DA_NE = ''D'') ';
   End;

 End;

Procedure TfrmSestavljenIzpis.Sestavi_Group;
Var I : Integer;
   Je_Sum : Boolean;
 Begin
  Je_Sum := False;
  Group_Sql := '';
   For I := 0 To CBPolja.Items.Count-1 Do
     If (CBPolja.Checked[I]) And (Tabelca[Index_Tabelca(CBPolja.Items[I])][4] ='DA')
        Then Je_Sum := True;

   For I := 0 To CBPolja.Items.Count-1 Do
     If (CBPolja.Checked[I]) And (Tabelca[Index_Tabelca(CBPolja.Items[I])][4] ='DA')
        Then Je_Sum := True;

  If Not(Je_Sum) Then
   Begin
    Exit;
   End;

//  If CBAnalitika.Checked Then Exit;
   For I := 0 To CBPolja.Items.Count-1 Do
     If (CBPolja.Checked[I]) And (Tabelca[Index_Tabelca(CBPolja.Items[I])][4] ='NE') Then
      Begin
       If Group_Sql<> '' Then Group_Sql := Group_Sql+','
                         Else Group_Sql := ' GROUP BY ';
       Group_Sql := Group_Sql+Tabelca[Index_Tabelca(CBPolja.Items[I])][7];
      End;
   For I := 0 To ListSort.Items.Count-1 Do
     If (ListSort.Checked[I]) And (Tabelca[Index_Tabelca(ListSort.Items[I])][4] ='NE') Then
      Begin
       If Group_Sql<> '' Then Group_Sql := Group_Sql+','
                         Else Group_Sql := ' GROUP BY ';
       Group_Sql := Group_Sql+Tabelca[Index_Tabelca(ListSort.Items[I])][7];
      End;


  //
 End;

Procedure TfrmSestavljenIzpis.Sestavi_Order;
Var I : Integer;
 Begin
  ORder_Sql := '';

   For I := 0 To ListSort.Items.Count-1 Do
    Begin
     If ORder_Sql<> '' Then ORder_Sql := ORder_Sql+','
                       Else ORder_Sql := ' ORDER BY ';
     If (Tabelca[Index_Tabelca(ListSort.Items[I])][4] ='NE')
        Then ORder_Sql := ORder_Sql+ Tabelca[Index_Tabelca(ListSort.Items[I])][6]
        Else ORder_Sql := ORder_Sql+ Tabelca[Index_Tabelca(ListSort.Items[I])][6]+' DESC ';
    End;
 End;


procedure TfrmSestavljenIzpis.OKBtnClick(Sender: TObject);
Var I,J : Integer;
begin
{ If Oracle Then
 Telo_SQL:= 'SELECT <POLJA> FROM PREMESTITEV A <POGOJ> <GROUP> <ORDER>'
 Else
 Telo_SQL:= 'SELECT <POLJA> FROM NACPLAC E, '+
            'STR_MESTO C, '+
            'TARIFA D, '+
            'DAVEKOBRA A LEFT OUTER JOIN PARTNER B ON A.PARTNER_ID=B.PARTNER_ID <POGOJ> <GROUP> <ORDER>';}

  For I := 0 To ListSort.Items.Count-1 Do
    If ListSort.Checked[I] Then
      For J := 0 To CBPolja.Items.Count-1 Do
        If CBPolja.Items[J] = ListSort.Items[I] Then CBPolja.Checked[J] := False;
  For I := 0 To ListSort.Items.Count-1 Do
    If Not(ListSort.Checked[I]) Then
      For J := 0 To CBPolja.Items.Count-1 Do
        If CBPolja.Items[J] = ListSort.Items[I] Then CBPolja.Checked[J] := True;

  Pogoj_SQL := '';

    Try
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

    if Id_Stor = 1 Then
     Begin
       if not SestavljeniKat_prm Then
        Telo_SQL:= 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnova.SQL.Text + ') A ' + Pogoj_Sql + Group_Sql + Order_Sql
       Else
        Telo_SQL:= 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaKat.SQL.Text + ') A ' + Pogoj_Sql + Group_Sql + Order_Sql;
     End
     Else
     Begin
       if not SestavljeniKat_prm Then
       Begin
        if Obrac_PoPlacilih_prm Then
         Telo_SQL:= 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaPP.SQL.Text + ') A ' + Pogoj_Sql + Group_Sql + Order_Sql
        Else
         Telo_SQL:= 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaP.SQL.Text + ') A ' + Pogoj_Sql + Group_Sql + Order_Sql;
       End
       Else
       Begin
        if Obrac_PoPlacilih_prm Then
         Telo_SQL:= 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaPPKat.SQL.Text + ') A ' + Pogoj_Sql + Group_Sql + Order_Sql
        Else
         Telo_SQL:= 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaPKat.SQL.Text + ') A ' + Pogoj_Sql + Group_Sql + Order_Sql;
       End;
     End;
    Except
    End;
    Try
     sqlSestavljen.close;
    Except
    End;


    sqlSestavljen.SQL.Clear;
    sqlSestavljen.SQL.Add(Telo_SQL);

//    FrmDelam.Prikaz('Zbiram podatke');
    Try
      sqlSestavljen.ParamByName('DatumOd').AsDateTime := MEOdDne.Date;
      sqlSestavljen.ParamByName('DatumDo').AsDateTime := MEDoDne.Date;

      sqlSestavljen.Prepare;
     sqlSestavljen.Open;
//     MessageDlg(Telo_SQL, mtInformation,  [mbOk], 0);  //prikaz stavka
    Except
     ShowMessage('Napaka pri sestavi povpraševanja');
    End;

{    FrmDelam.Zapri;}
    Try
     Pripravi_Report;
    Except
     ShowMessage('Napaka pri sestavi poroèila');
//     QRSestavljen.Free;
//     QRSestavljen := Nil;
    End;

    QRSestavljen.QRNaslov.Text := EDNaslov.Text;
    QRSestavljen.QRDodText.Caption := '          Od ' + MEOdDne.Text + ' Do ' + MEDoDne.Text;
    If CBPReview.Checked Then QRSestavljen.Preview
                         Else QRSestavljen.Print;
//    If cbLandscape.Checked Then QRSestavljen.Page.Orientation := poLandscape
//                           Else QRSestavljen.Page.Orientation := poPortrait;

    Try
     QRSestavljen.Free;
    Except
    End;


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
  dmSQL.Query('select naziv from partner where partner_id='+ Trim(MeOdPar.Text),'dbRecepc');
  if not dmSQL.Prazno then
    STOdPar.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
 If STOdPar.Caption = '' Then
  Begin
   If Not Visible Then Exit;
   STOdPar.Caption := 'Napaèno izbran Partner';
   MeOdPar.SetFocus;
   MeOdPar.SelectAll;
  End;

end;

procedure TfrmSestavljenIzpis.MEDoParExit(Sender: TObject);
begin
  dmSQL.Query('select naziv from partner where partner_id='+ Trim(MeDoPar.Text),'dbRecepc');
  if not dmSQL.Prazno then
    STDoPar.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
 If STDoPar.Caption = '' Then
  Begin
   If Not Visible Then Exit;
   STDoPar.Caption := 'Napaèno izbran Partner';
   MeDoPar.SetFocus;
   MeDoPar.SelectAll;
  End;

end;
procedure TfrmSestavljenIzpis.MEOdPlacExit(Sender: TObject);
begin
  dmSQL.Query('select naziv from partner where partner_id='+ Trim(MeOdPlac.Text),'dbRecepc');
  if not dmSQL.Prazno then
    STOdPlac.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
 If STOdPlac.Caption = '' Then
  Begin
   If Not Visible Then Exit;
   STOdPlac.Caption := 'Napaèno izbran Partner';
   MeOdPlac.SetFocus;
   MeOdPlac.SelectAll;
  End;

end;

procedure TfrmSestavljenIzpis.MEDoPlacExit(Sender: TObject);
begin
  dmSQL.Query('select naziv from partner where partner_id='+ Trim(MeDoPlac.Text),'dbRecepc');
  if not dmSQL.Prazno then
    STDoPlac.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
 If STDoPlac.Caption = '' Then
  Begin
   If Not Visible Then Exit;
   STDoPlac.Caption := 'Napaèno izbran Partner';
   MeDoPlac.SetFocus;
   MeDoPlac.SelectAll;
  End;

end;


procedure TfrmSestavljenIzpis.MEOdParChange(Sender: TObject);
begin
  STOdPar.Caption := ''
end;

procedure TfrmSestavljenIzpis.MEDoParChange(Sender: TObject);
begin
  STDoPar.Caption := ''
end;

procedure TfrmSestavljenIzpis.MEOdPlacChange(Sender: TObject);
begin
  STOdPlac.Caption := ''
end;

procedure TfrmSestavljenIzpis.MEDoPlacChange(Sender: TObject);
begin
  STDoPlac.Caption := ''
end;

procedure TfrmSestavljenIzpis.FormKeyPress(Sender: TObject; var Key: Char);
begin
 {if ActiveControl = DBMemo1 then Exit;}

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

Function TFrmSestavljenIzpis.ComponentByName(Ime:String):TComponent;
Var I : Integer;
 Begin
  Result := Nil;
  For I := 0 To QRSestavljen.ComponentCount-1 Do
   Begin
    If (QRSestavljen.Components[I] AS TComponent).Name=Ime Then Result := QRSestavljen.Components[I];
   End;
 End;


Procedure TFrmSestavljenIzpis.Pripravi_Report;
 Var Stevec : Integer;
     I      : Integer;
     Pos    : Integer;
     PodStevec : Integer;
     J      : Integer;
     Group  : Boolean;
 Begin
  QRSestavljen := TQRSestavljen.Create(Self);
  QRSestavljen.DataSet := sqlSestavljen;
  QRSestavljen.QRNaslov.Text := 'Sestavljen izpis';
  QRSestavljen.QRDodText.Caption := '';
  Stevec := 1;
  Pos := 0;
   For I := 0 To CBPolja.Items.Count-1 Do
     If (CBPolja.Checked[I])And(Tabelca[Index_Tabelca(CBPolja.Items[I])][5]='NE') Then
      Begin
       With ComponentByName('QRDBText'+IntToStr(Stevec)) As TQRDBText Do
        Begin
         Top     := 0;
         DataSet := sqlSestavljen;
         DataField := Tabelca[Index_Tabelca(CBPolja.Items[I])][3];
         AutoSize := False;
         Width    := Tabelca[Index_Tabelca(CBPolja.Items[I])][0];
         Left := Pos;
         WordWrap := False;
        End;
       With ComponentByName('QRLabel'+IntToStr(Stevec)) As TQRLabel Do
        Begin
         Top     := 0;
         AutoSize := False;
         Width    := Tabelca[Index_Tabelca(CBPolja.Items[I])][0];
         Caption  := Tabelca[Index_Tabelca(CBPolja.Items[I])][1];
         Inc(Stevec);
         Left := Pos;
         Pos := Pos+Tabelca[Index_Tabelca(CBPolja.Items[I])][0];
         WordWrap := False;
        End;
      End;

    If cbLandscape.Checked Then
      Pos := 1045
    Else
      Pos := QRSestavljen.Detail.Width;
      
   For I := 0 To CBPolja.Items.Count-1 Do
     If (CBPolja.Checked[I])And(Tabelca[Index_Tabelca(CBPolja.Items[I])][5]='DA') Then
      Begin
       With ComponentByName('QRDBText'+IntToStr(Stevec)) As TQRDBText Do
        Begin
         Top     := 0;
         DataSet := sqlSestavljen;
         DataField := Tabelca[Index_Tabelca(CBPolja.Items[I])][3];
         AutoSize := False;
         Left := Pos-Tabelca[Index_Tabelca(CBPolja.Items[I])][0];
         Width    := Tabelca[Index_Tabelca(CBPolja.Items[I])][0];
         Alignment := taRightJustify;
         Mask := '###,##0.00';
         WordWrap := False;
        End;
       With ComponentByName('QRLabel'+IntToStr(Stevec)) As TQRLabel Do
        Begin
         Top     := 0;
         AutoSize := False;
         Width    := Tabelca[Index_Tabelca(CBPolja.Items[I])][0];
         Caption  := Tabelca[Index_Tabelca(CBPolja.Items[I])][1];
         Alignment := taRightJustify;
         Inc(Stevec);
         Left := Pos-Tabelca[Index_Tabelca(CBPolja.Items[I])][0];
         Pos  := Pos-Tabelca[Index_Tabelca(CBPolja.Items[I])][0];
         WordWrap := False;
        End;
      End;


   Stevec := 1;
   For I := 0 To ListSort.Items.Count-1 Do
     If (ListSort.Checked[I]) And (Stevec<6)Then
      Begin
       With ComponentByName('G'+IntToStr(Stevec)) As TQRGroup Do
        Begin
         Expression := 'sqlSestavljen.'+Tabelca[Index_Tabelca(ListSort.Items[I])][3];
         Height := 25;
        End;

       With ComponentByName('F'+IntToStr(Stevec)) As TQRBand Do
        Begin
         Height := 25;
        End;

       With ComponentByName('QRLbText'+IntToStr(Stevec)) As TQRLabel Do
        Begin
         Top := 0;
         Left := ((Stevec-1)*3);
         If Tabelca[Index_Tabelca(ListSort.Items[I])][1] = 'Davek %' Then
            Caption := 'Skupaj davek  %'
         Else
             Caption := 'Skupaj ';
        End;

       With ComponentByName('QRExprText'+IntToStr(Stevec)) As TQRDBText Do
        Begin
         If Tabelca[Index_Tabelca(ListSort.Items[I])][1] = 'Davek %' Then
            Left := 75 + ((Stevec-1)*3)
         Else
            Left := 35 + ((Stevec-1)*3);
         Top := 0;
         DataSet := sqlSestavljen;
         DataField := Tabelca[Index_Tabelca(ListSort.Items[I])][3];
         AutoSize := False;
         Width    := 150;
         WordWrap := False;
        End;

        PodStevec := 1;
    If cbLandscape.Checked Then
      Pos := 1045
    Else
      Pos := QRSestavljen.Detail.Width;

        For J := 0 To CBPolja.Items.Count-1 Do
          If (CBPolja.Checked[J])And(Tabelca[Index_Tabelca(CBPolja.Items[J])][4]='DA') Then
           Begin
            With ComponentByName('QRExpr'+IntToStr(Stevec)+'_'+IntToStr(PodStevec)) As TQRExpr Do
             Begin
              Top     := 0;
              Expression := 'SUM(sqlSestavljen.'+Tabelca[Index_Tabelca(CBPolja.Items[J])][3]+')';
              ResetAfterPrint := True;
              AutoSize := False;
              Left := Pos-Tabelca[Index_Tabelca(CBPolja.Items[J])][0];
              Width    := Tabelca[Index_Tabelca(CBPolja.Items[J])][0];
              Alignment := taRightJustify;
              Mask := '###,##0.00';
              WordWrap := False;
             End;
            With ComponentByName('QRExprS'+'_'+IntToStr(PodStevec)) As TQRExpr Do
             Begin
              Top     := 8;
              Expression := 'SUM(sqlSestavljen.'+Tabelca[Index_Tabelca(CBPolja.Items[J])][3]+')';
              ResetAfterPrint := True;
              AutoSize := False;
              Left := Pos-Tabelca[Index_Tabelca(CBPolja.Items[J])][0];
              Width    := Tabelca[Index_Tabelca(CBPolja.Items[J])][0];
              Alignment := taRightJustify;
              Mask := '###,##0.00';
              WordWrap := False;
              Pos  := Pos-Tabelca[Index_Tabelca(CBPolja.Items[J])][0];
              Inc(PodStevec);
             End;
           End;

       With ComponentByName('Text'+IntToStr(Stevec)) As TQRDBText Do
        Begin
         Top := 10;
         Left := (Stevec-1)*3;
         DataSet := sqlSestavljen;
         DataField := Tabelca[Index_Tabelca(ListSort.Items[I])][3];
         AutoSize := False;
         Width    := 300;
         WordWrap := False;
         Inc(Stevec);
        End;
       End;


   Group := False;
   For I := 0 To ListSort.Items.Count-1 Do
     If (ListSort.Checked[I]) Then Group := True;
   If not Group Then
   Begin
     Podstevec := 1;

    If cbLandscape.Checked Then
      Pos := 1045
    Else
      Pos := QRSestavljen.Detail.Width;

     For J := 0 To CBPolja.Items.Count-1 Do
       If (CBPolja.Checked[J])And(Tabelca[Index_Tabelca(CBPolja.Items[J])][4]='DA') Then
       Begin
         With ComponentByName('QRExprS'+'_'+IntToStr(PodStevec)) As TQRExpr Do
           Begin
             Top     := 8;
             Expression := 'SUM(sqlSestavljen.'+Tabelca[Index_Tabelca(CBPolja.Items[J])][3]+')';
             ResetAfterPrint := True;
             AutoSize := False;
             Left := Pos-Tabelca[Index_Tabelca(CBPolja.Items[J])][0];
             Width    := Tabelca[Index_Tabelca(CBPolja.Items[J])][0];
             Alignment := taRightJustify;
             Mask := '###,##0.00';
             WordWrap := False;
             Pos  := Pos-Tabelca[Index_Tabelca(CBPolja.Items[J])][0];
             Inc(PodStevec);
           End;
       End;
   End;

End;

procedure TfrmSestavljenIzpis.ShraniBtnClick(Sender: TObject);
begin
    If Id_Stor = 1 Then
       SaveSettings.Filter := 'Nastavitve za dinamiène izpise|*.ssr'
    Else
       SaveSettings.Filter := 'Nastavitve za dinamiène izpise|*.psr';

    Shrani_setingse;
end;

procedure TfrmSestavljenIzpis.NaloziBtnClick(Sender: TObject);
begin
    If Id_Stor = 1 Then
       OpenSettings.Filter := 'Nastavitve za dinamiène izpise|*.ssr'
    Else
       OpenSettings.Filter := 'Nastavitve za dinamiène izpise|*.psr';

  Try
    Nalozi_Setingse(True);
    Nastavi_Izborne_Panele;
  Except
    Nalozi_Setingse(False);
    Nastavi_Izborne_Panele;
  End;
end;

Procedure TFrmSestavljenIzpis.Shrani_setingse;
  Var Datoteka : TextFile;
  I            : Integer;
  St           : String;
  Begin
   If Not SaveSettings.Execute Then Exit;

   {$I-}
   System.Assign(Datoteka,SaveSettings.FileName);
   System.Rewrite(Datoteka);
   For I := 0 To ListSort.Items.Count-1 Do
    Begin
      If ListSort.Checked[I]
         Then Writeln(Datoteka,'+'+ListSort.Items[I])
         Else Writeln(Datoteka,'-'+ListSort.Items[I]);
    End;
    Writeln(Datoteka,'*');

   For I := 0 To CBPolja.Items.Count-1 Do
    Begin
      If CBPolja.Checked[I]
         Then Writeln(Datoteka,'+'+CBPolja.Items[I])
         Else Writeln(Datoteka,'-'+CBPolja.Items[I]);
    End;
    Writeln(Datoteka,'*');
    Writeln(Datoteka,'*');

      Try
       St := 'Izbor po datumu=';
       If CBDne.Checked  Then St := St+'1'
                         Else St := st+'0';
       Writeln(Datoteka,St);
      Except
      End;
      IF SestavljeniKat_prm Then Begin
      Try
       St := 'Izbor po STR. mestu=';
       If CBStrm.Checked  Then St := St+'1'
                          Else St := st+'0';
       Writeln(Datoteka,St);
      Except
      End;
      End;
      Try
       St := 'Izbor po skupini=';
       If CBPar.Checked   Then St := St+'1'
                          Else St := st+'0';
       Writeln(Datoteka,St);
      Except
      End;
      Try
       St := 'Izbor po placniku=';
       If CBPlac.Checked  Then St := St+'1'
                          Else St := st+'0';
       Writeln(Datoteka,St);
      Except
      End;
      Try
       St := 'Izbor po kategoriji=';
       If CBKat.Checked   Then St := St+'1'
                          Else St := st+'0';
       Writeln(Datoteka,St);
      Except
      End;

      St := 'Naslov='+EdNaslov.Text;
      Writeln(Datoteka,St);

    Writeln(Datoteka,'*');

    Try
     System.CloseFile(Datoteka);
    Except
    End;

   {$I+}
End;


Procedure TFrmSestavljenIzpis.Nalozi_setingse(O:Boolean);
  Var Datoteka : TextFile;
  I            : Integer;
  St           : String;
  Begin
  If O Then
   If Not OpenSettings.Execute Then Exit;

   System.Assign(Datoteka,OpenSettings.FileName);
   System.Reset(Datoteka);
   ListSort.Items.Clear;

   Readln(Datoteka,St);



   While St[1] <> '*' Do
    Begin
     If EOF(Datoteka) Then
      Begin
       ShowMessage('Napaka v strukturi datoteke!');
       System.Close(Datoteka);
       Exit;
      End;

     ListSort.Items.Add(RightStr(St,Length(St)-1));
     If St[1] = '+' Then ListSort.Checked[ListSort.Items.IndexOf(RightStr(St,Length(St)-1))] := True
                    Else ListSort.Checked[ListSort.Items.IndexOf(RightStr(St,Length(St)-1))] := False;
     Readln(Datoteka,St)
    End;

     Readln(Datoteka,St);

   While St[1] <> '*' Do
    Begin
     If EOF(Datoteka) Then
      Begin
       ShowMessage('Napaka v strukturi datoteke!');
       System.Close(Datoteka);
       Exit;
      End;

     If St[1] = '+' Then CBPolja.Checked[CBPolja.Items.IndexOf(RightStr(St,Length(St)-1))] := True
                    Else CBPolja.Checked[CBPolja.Items.IndexOf(RightStr(St,Length(St)-1))] := False;
     Readln(Datoteka,St)
    End;

    Readln(Datoteka,St);
    Readln(Datoteka,St);
  Try
   While St[1] <> '*' Do
    Begin
     If EOF(Datoteka) Then
      Begin
       System.Close(Datoteka);
       Exit;
      End;
      Try
       If UpperCase(LeftStr(St,15))=UpperCase('Izbor po datumu') Then
        CBDne.Checked := StrToInt(RightStr(St,1))=1;
      Except
      End;
      Try
       If UpperCase(LeftStr(St,19))=UpperCase('Izbor po STR. mestu') Then
        CBStrm.Checked := StrToInt(RightStr(St,1))=1;
      Except
      End;

      Try
       If UpperCase(LeftStr(St,16))=UpperCase('Izbor po skupini') Then
        CBPar.Checked := StrToInt(RightStr(St,1))=1;
      Except
      End;

      Try
       If UpperCase(LeftStr(St,17))=UpperCase('Izbor po placniku') Then
        CBPlac.Checked := StrToInt(RightStr(St,1))=1;
      Except
      End;

      Try
       If UpperCase(LeftStr(St,19))=UpperCase('Izbor po kategoriji') Then
        CBKat.Checked := StrToInt(RightStr(St,1))=1;
      Except
      End;

      Try
       If UpperCase(LeftStr(St,6))=UpperCase('Naslov') Then
        EdNaslov.Text := RightStr(St,Length(St)-7);
      Except
      End;


     Readln(Datoteka,St)
    End;
   Except
   End;

    Try
     System.CloseFile(Datoteka);
    Except
    End;

End;


procedure TfrmSestavljenIzpis.MEOdPlacKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var Partner : Integer;
    Naziv : String;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaPartnerjev(Partner,naziv) then begin
                  MeOdPlac.Text := IntToStr(Partner);
                  STOdPlac.Caption := Naziv;
              end;
            end;
   end;
end;

procedure TfrmSestavljenIzpis.MEDoPlacKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var Partner : Integer;
    Naziv : String;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaPartnerjev(Partner,naziv) then begin
                  MeDoPlac.Text := IntToStr(Partner);
                  STDoPlac.Caption := Naziv;
              end;
            end;
   end;
end;

procedure TfrmSestavljenIzpis.MEOdParKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var Partner : Integer;
    Naziv : String;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaPartnerjev(Partner,naziv) then begin
                  MeOdPar.Text := IntToStr(Partner);
                  STOdPar.Caption := Naziv;
              end;
            end;
   end;
end;

procedure TfrmSestavljenIzpis.MEDoParKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var Partner : Integer;
    Naziv : String;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaPartnerjev(Partner,naziv) then begin
                  MeDoPar.Text := IntToStr(Partner);
                  STDoPar.Caption := Naziv;
              end;
            end;
   end;
end;


procedure TfrmSestavljenIzpis.MEOdStrmKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var Stevilka : Integer;
    Naziv : String;
begin
   inherited;
   case key of
     VK_F2 : begin
               Key:=0;
               if ListaSTR_MEST(Stevilka,naziv) then begin
                  MEOdStrm.Text := IntToStr(Stevilka);
                  StOdStrm.Caption := Naziv;
               end;
             end;
   end;
end;

procedure TfrmSestavljenIzpis.MEDoStrmKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var Stevilka : Integer;
    Naziv : String;
begin
  inherited;
  case key of
  VK_F2 : begin
            Key:=0;
            if ListaSTR_MEST(Stevilka,naziv) then begin
               MEDoStrm.Text := IntToStr(Stevilka);
               StDoStrm.Caption := Naziv;
            end;
          end;
  end;
end;

procedure TfrmSestavljenIzpis.BitBtn1Click(Sender: TObject);
var
  I,J : Integer;
  ImeDat : string;
begin

  For I := 0 To ListSort.Items.Count-1 Do
    If ListSort.Checked[I] Then
      For J := 0 To CBPolja.Items.Count-1 Do
        If CBPolja.Items[J] = ListSort.Items[I] Then CBPolja.Checked[J] := False;
  For I := 0 To ListSort.Items.Count-1 Do
    If Not(ListSort.Checked[I]) Then
      For J := 0 To CBPolja.Items.Count-1 Do
        If CBPolja.Items[J] = ListSort.Items[I] Then CBPolja.Checked[J] := True;

  Pogoj_SQL := '';

    Try
     Sestavi_Polja;
     Sestavi_Pogoj;
     Sestavi_Group;
     Sestavi_Order;

     if Id_Stor = 1 Then
     Begin
       if not SestavljeniKat_prm Then
        Telo_SQL:= 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnova.SQL.Text + ') A ' + Pogoj_Sql + Group_Sql + Order_Sql
       Else
        Telo_SQL:= 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaKat.SQL.Text + ') A ' + Pogoj_Sql + Group_Sql + Order_Sql;
     End
     Else
     Begin
       if not SestavljeniKat_prm Then
       Begin
        if Obrac_PoPlacilih_prm Then
         Telo_SQL:= 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaPP.SQL.Text + ') A ' + Pogoj_Sql + Group_Sql + Order_Sql
        Else
         Telo_SQL:= 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaP.SQL.Text + ') A ' + Pogoj_Sql + Group_Sql + Order_Sql;
       End
       Else
       Begin
        if Obrac_PoPlacilih_prm Then
         Telo_SQL:= 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaPPKat.SQL.Text + ') A ' + Pogoj_Sql + Group_Sql + Order_Sql
        Else
         Telo_SQL:= 'SELECT ' + Polja_SQl + ' FROM (' + sqlOsnovaPKat.SQL.Text + ') A ' + Pogoj_Sql + Group_Sql + Order_Sql;
       End;
     End;
    Except
    End;
    Try
     sqlSestavljen.close;
    Except
    End;

    sqlSestavljen.SQL.Clear;
    sqlSestavljen.SQL.Add(Telo_SQL);

    Try
      sqlSestavljen.ParamByName('DatumOd').AsDateTime := MEOdDne.Date;
      sqlSestavljen.ParamByName('DatumDo').AsDateTime := MEDoDne.Date;

      sqlSestavljen.Prepare;
     sqlSestavljen.Open;
    Except
     ShowMessage('Napaka pri sestavi povpraševanja');
    End;

  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, EDNaslov.Text, ImeDat) then begin
        SaveToAscii(sqlSestavljen,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlSestavljen,PotGosti_prm + EDNaslov.Text + '.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
    ShowMessage('Napaka Excel');
  end;

  Try
     QRSestavljen.Free;
  Except
  End;

end;

procedure TfrmSestavljenIzpis.MEOdKatChange(Sender: TObject);
begin
    STOdKat.Caption := ''

end;

procedure TfrmSestavljenIzpis.MEDoKatChange(Sender: TObject);
begin
    STDoKat.Caption := ''

end;

procedure TfrmSestavljenIzpis.MEOdKatExit(Sender: TObject);
begin
  dmSQL.Query('select naziv from kategorija where kategorija_id='+ Trim(MeOdKat.Text),'dbRecepc');
  if not dmSQL.Prazno then
    STOdKat.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
 If STOdKat.Caption = '' Then
  Begin
   If Not Visible Then Exit;
   STOdKat.Caption := 'Napaèno izbrano STRM';
   MeOdKat.SetFocus;
   MeOdKat.SelectAll;
  End;

end;

procedure TfrmSestavljenIzpis.MEDoKatExit(Sender: TObject);
begin
  dmSQL.Query('select naziv from kategorija where kategorija_id='+ Trim(MeDoKat.Text),'dbRecepc');
  if not dmSQL.Prazno then
    STDoKat.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
 If STDoKat.Caption = '' Then
  Begin
   If Not Visible Then Exit;
   STDoKat.Caption := 'Napaèno izbrano STRM';
   MeDoKat.SetFocus;
   MeDoKat.SelectAll;
  End;

end;

procedure TfrmSestavljenIzpis.MEOdKatKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var Kategorija : Integer;
    Naziv : String;
begin
   inherited;
   case key of
     VK_F2 : begin
               Key:=0;
               if ListaKATEGORIJ(Kategorija,naziv) then begin
                  MEOdKat.Text := IntToStr(Kategorija);
                  StOdKat.Caption := Naziv;
               end;
             end;
   end;

end;

procedure TfrmSestavljenIzpis.MEDoKatKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var Kategorija : Integer;
    Naziv : String;
begin
   inherited;
   case key of
     VK_F2 : begin
               Key:=0;
               if ListaKATEGORIJ(Kategorija,naziv) then begin
                  MEDoKat.Text := IntToStr(Kategorija);
                  StDoKat.Caption := Naziv;
               end;
             end;
   end;

end;


end.
