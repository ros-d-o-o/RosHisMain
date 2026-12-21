unit DialogDodajStoritev;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, ExtCtrls, Mask, wwdbdatetimepicker, wwdbedit, System.UITypes,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TDlgDodajStoritev = class(TForm)
    STORITEV_ID: TEdit;
    STORITEVTEKST: TEdit;
    Label1: TLabel;
    KOLICINA: TEdit;
    Label2: TLabel;
    CENA: TEdit;
    Label3: TLabel;
    OBRACUN: TComboBox;
    Label4: TLabel;
    pnlButtons: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    StatusBar: TStatusBar;
    Label5: TLabel;
    ZNESEK: TEdit;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    OblikaStor: TComboBox;
    Label9: TLabel;
    Label10: TLabel;
    edDatumDo: TMaskEdit;
    edDatumOd: TMaskEdit;
    Panel1: TPanel;
    Label11: TLabel;
    edtDatStart: TwwDBDateTimePicker;
    edtHDC: TwwDBEdit;
    Label12: TLabel;
    Label13: TLabel;
    edtOpomba: TEdit;
    lblPopust: TLabel;
    edPopust: TEdit;
    Label25: TLabel;
    StrM: TEdit;
    StrM_naziv: TEdit;
    edDatum: TwwDBDateTimePicker;
    Label14: TLabel;
    sqlCene_stor: TFDQuery;
    sqlCene_storPOGODBA_ID: TFloatField;
    sqlCene_storOBRAT_ID: TFloatField;
    sqlCene_storD_OD: TDateTimeField;
    sqlCene_storD_DO: TDateTimeField;
    sqlCene_storVRSTA_STORITVE: TFloatField;
    sqlCene_storSTORITEV_ID: TFloatField;
    sqlCene_storCENIK_AI: TFloatField;
    sqlCene_storCENA: TFloatField;
    Panel2: TPanel;
    procedure btnOkClick(Sender: TObject);
    procedure KOLICINAExit(Sender: TObject);
    procedure KOLICINAChange(Sender: TObject);
    procedure CENAExit(Sender: TObject);
    procedure KOLICINAKeyPress(Sender: TObject; var Key: Char);
    procedure CENAKeyPress(Sender: TObject; var Key: Char);
    procedure OBRACUNKeyPress(Sender: TObject; var Key: Char);
    procedure OblikaStorKeyPress(Sender: TObject; var Key: Char);
    procedure OblikaStorChange(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure edPopustExit(Sender: TObject);
    procedure edPopustKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure StrMKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure StrMExit(Sender: TObject);
    procedure StrMChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumExit(Sender: TObject);
  private
    { Private declarations }
    Stop : boolean;
    FPogodba:Integer;
    FVrstaStoritve:Integer;
    FStoritevId:Integer;
    FCenikAi:Integer;
    OsnCena,FCenaZaVnos,FPopust:Double;
    FKolicina : integer;
    FPopustID:Integer;
    FNazivGost:String;
    JezikId:integer;
    FStrMesto, Tiskaj : Integer;
    FDat1, FDat2 : TDateTime;
    FNacObr : string;
    koliko,NacObrac,Oblika:integer;

    Curr_obroki,save_obroki  : string;
    Curr_SM_Z, Curr_SM_K, Curr_SM_V, Curr_Kol_Z, Curr_Kol_K, Curr_Kol_V : integer;

    function StoritevJeOznacena(Vrsta,Storitev : integer) : boolean;
    function StoritevJeOznacenaWL(Vrsta,Storitev : integer) : boolean;
    function StoritevJeAkcija(C_ai : integer; var AkcijaId : integer) : boolean;
    function PodatkiOK : boolean;
  public
    { Public declarations }
    NoviVpis, JeFiktivna,JeAuto,JeNacObr,NacObrEnabled, Zapisi : boolean;
    Prijavljen,DS_obroki : string;
    property Pogodba: Integer Read FPogodba Write FPogodba;
    property VrstaStoritve: Integer Read FVrstaStoritve Write FVrstaStoritve;
    property StoritevId: Integer Read FStoritevId Write FStoritevId;
    property CenikAi: Integer Read FCenikAi Write FCenikAi;
    property CenaZaVnos: Double Read FCenaZaVnos Write FCenaZaVnos;
    property KolicinaS: Integer Read FKolicina Write FKolicina;
    property NazivGost: String Read FNazivGost Write FNazivGost;
    property StrMesto: Integer Read FStrMesto Write FStrMesto;
    property Dat1: TDateTime Read FDat1 Write FDat1;
    property Dat2: TDateTime Read FDat2 Write FDat2;
    property NacObr : string Read FNacObr Write FNacObr;

    function PodajDodStor(var Obrac,Oblik,SM, Kol : Integer;
                          var Cen : double) : boolean;
    function PobrisiWlan_Stor(PrijavaId,PremestitevId,C_Ai : integer) : boolean;
  end;

var
  DlgDodajStoritev: TDlgDodajStoritev;

implementation

uses DataPremestitve, Globals, UnitListeREC, DataKronologija,
  DataStor_Cenik, DataSQL, BazeROS, AppGlob, Global_params,
  DialogDodatneStoritve, FormQR_Potrdilo, DataKartPrij,
  UnitPrevod, DataWIFI, FormStylesRcp;

{$R *.DFM}


function TDlgDodajStoritev.PobrisiWlan_Stor(PrijavaId,PremestitevId,C_Ai : integer) : boolean;
var
  OK : boolean;
  Tekst : string;
  Akcija_id : integer;
begin
  result := true;
  if IzpisWLAN_Potr_prm AND WLAN_DLL_prm then begin
    dmSQL.Query('select PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.WLAN_ID, STORITEV.NAZIV, STORITEV.CAS_NORM '+
                 ' from PREMESTITEV, STORITEV '+
                 ' where PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                   ' and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID '+
                   ' and PREMESTITEV.PRIJAVA_ID='+IntToStr(PrijavaId)+
                   ' and PREMESTITEV.PREMESTITEV_ID='+IntToStr(PremestitevId),'dbRecepc');

    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger=5) AND
       (dmSQL.SQL.FieldByName('WLAN_ID').AsInteger<>0) then begin
      try
        if QR_Potrdilo = nil then begin
          QR_Potrdilo:=TQR_Potrdilo.create(nil);
          Prevedi_formo(12, QR_Potrdilo);
        end;

        OK := not KoriscenWlan(dmSQL.SQL.FieldByName('WLAN_ID').AsInteger, dmSQL.SQL.FieldByName('CAS_NORM').AsInteger);

        if not OK then begin
          if Prevedi_prm then
            Tekst := 'Kupon "'+dmSQL.SQL.FieldByName('NAZIV').AsString+'" je že korišèen. '+#13+#13+
                     'Potrdi prekinitev operacije!'
          else
            Tekst := 'Kupon "'+dmSQL.SQL.FieldByName('NAZIV').AsString+'" je že korišèen. '+#13+#13+
                     'Potrdi prekinitev operacije!';
          OK := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0) <> mrYes;
          result := OK;
        end;

        if OK then
          BrisiWlan(dmSQL.SQL.FieldByName('WLAN_ID').AsInteger);
      finally
        QR_Potrdilo.Free;
        QR_Potrdilo:=Nil;
      end;
    end;
  end;

  if TiskajAkcija_prm AND StoritevJeAkcija(C_Ai,Akcija_id) then begin
    dmPremestitve.ObdelajAkcija_kuponi(4, PrijavaId, Date,Date, Akcija_id);
  end;
end;


function TDlgDodajStoritev.StoritevJeOznacena(Vrsta,Storitev : integer) : boolean;
begin
  Result := false;

  if Vrsta <> 5 then
    Exit;

  { STORITEV.STS_AKT = 1 ==> green fee }
  dmsql.query('SELECT STS_AKT FROM STORITEV WHERE VRSTA_STORITVE='+inttostr(Vrsta)+
              ' AND STORITEV_ID='+inttostr(Storitev),'dbRecepc');
  if not dmsql.Prazno then
    Result:=dmSQL.sql.fieldbyname('STS_AKT').AsInteger = 1;
end;

function TDlgDodajStoritev.StoritevJeAkcija(C_ai : integer; var AkcijaId : integer) : boolean;
begin
  Result := false;

  { STORITEV.STS_AKT = 1 ==> green fee }
  dmsql.query('SELECT AKCIJA_ID FROM CENIK WHERE CENIK_AI='+inttostr(C_ai),'dbRecepc');
  if not dmsql.Prazno then begin
    Result:=dmSQL.sql.fieldbyname('AKCIJA_ID').AsInteger <> 0;
    AkcijaId:=dmSQL.sql.fieldbyname('AKCIJA_ID').AsInteger;
  end;
end;

function TDlgDodajStoritev.StoritevJeOznacenaWL(Vrsta,Storitev : integer) : boolean;
begin
  Result := false;

  if Vrsta <> 5 then
    Exit;

  { STORITEV.CAS_NORM > 1 ==> WLAN }
  dmsql.query('SELECT CAS_NORM FROM STORITEV WHERE VRSTA_STORITVE='+inttostr(Vrsta)+
              ' AND STORITEV_ID='+inttostr(Storitev),'dbRecepc');
  if not dmsql.Prazno then
    Result:=dmSQL.sql.fieldbyname('CAS_NORM').AsInteger > 1;
end;


procedure TDlgDodajStoritev.btnOkClick(Sender: TObject);
var err:integer;
    ok:boolean;
    locilo,cenatekst,Aktivna,ZapisN_O:string;
    C1,C2 : Double;
    CenaSIT_str,CenaVLT_str : string;
    D1,D2, CD1,CD2, NaDatum : TDateTime;
    Cen_AI, Obl : integer;
    Akcija_id : integer;


  procedure TiskajKartico;
  var
    K : Integer;

    procedure IzpisiPosameznoKarto;
    var
      Gost,Storitev,Datum,Ura,K_ta : string;
      Vrstica : string;

      procedure VpisiKartica_dat;
      var
        Kartica_dat : TextFile;
      begin
        Vrstica := Datum    + ',' +
                   Ura      + ',' +
                   Gost     + ',' +
                   Storitev + ',' + ',' +
                   K_ta;

        AssignFile(Kartica_dat,PotKarte_prm+'NAPKARTA.TXT');

        Rewrite(Kartica_dat);
        Writeln(Kartica_dat, Vrstica);
        CloseFile(Kartica_dat);
      end;

    begin
      Gost := DlgDodatneStoritve.podatki1.Text;
      Storitev := STORITEVTEKST.Text;
      Datum := DateToStr(Now);
      Ura   := TimeToStr(Now);
      K_ta := IntToStr(K) + '/' + IntToStr(Koliko);

      VpisiKartica_dat;

    end;

  begin
    for K:=1 to Koliko do
      if MessageDlg(PrevedenTekst('POTRDI IZPIS KART ZA "')+STORITEVTEKST.Text+
                    '"  ('+IntToStr(K) + '/' + IntToStr(Koliko)+PrevedenTekst(') NA TISKALNIK'),mtConfirmation,[mbYes,mbNo],0)=mrYes then
        IzpisiPosameznoKarto;
  end;

  procedure IzpisMetraKartice;
  var
    StorId : Integer;
    NazivStor : string;
    Access,Iti : Integer;
    Operac : word;
    A_UraDo : TDateTime;
  begin
    try
// Igor 25.11.2013 >> ok
      if (Oblika=1) AND (PisiMetra_prm OR PisiVCV_Metra_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiGantner_prm OR PisiOnity_prm) then begin
// Igor 25.11.2013 <<
//        dmsql.query('SELECT STORITEV_ID, NAZIV ,M_ACCESS, M_ACCESS_VELJA_DO FROM STORITEV '+
//                    ' WHERE coalesce(M_ACCESS_OK,0) = 1 '+
//                      ' and coalesce(M_ACCESS,0) <> 0 '+
//                      ' AND VRSTA_STORITVE='+inttostr(FVrstaStoritve)+
//                      ' AND STORITEV_ID='+inttostr(FStoritevId),'dbRecepc');

        dmSql.Query('select STORITEV.STORITEV_ID, STORITEV.NAZIV, STORITEV.M_HOTEL_OK, STORITEV.M_ACCESS_OK, '+
                           'CENIK.M_ACCESS as M_ACCESS_C, STORITEV.M_ACCESS, STORITEV.M_ACCESS_VELJA_DO '+
                     ' from CENIK, STORITEV '+
                    ' WHERE coalesce(STORITEV.M_ACCESS_OK,0) = 1 '+
                      ' and coalesce(CENIK.M_ACCESS,STORITEV.M_ACCESS,0) <> 0 '+
                      ' and CENIK.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                      ' and CENIK.STORITEV_ID = STORITEV.STORITEV_ID '+
                      ' and CENIK.CENIK_AI = '+IntToStr(FCenikAi), 'dbRecepc');

        if (not dmSQL.Prazno) then begin
          if dmSQL.SQL.FieldByName('M_ACCESS_C').AsInteger <> 0 then
            Access := dmSQL.SQL.FieldByName('M_ACCESS_C').AsInteger
          else
            Access := dmSQL.SQL.FieldByName('M_ACCESS').AsInteger;

          if dmSQL.SQL.FieldByName('M_ACCESS_VELJA_DO').Value = Null then
            A_UraDo := 0
          else
            A_UraDo := dmSQL.SQL.FieldByName('M_ACCESS_VELJA_DO').AsInteger;

          ProgramirajKartoMetra(TekociObrat, TekocaPrijava, Access, A_UraDo);
        end;
      end
// Igor 25.11.2013 >> ok
      else if (not PisiOnity_prm) then begin // dnevna karta
// Igor 25.11.2013 <<
//        dmsql.query('SELECT STORITEV_ID, NAZIV ,M_ACCESS, M_ACCESS_VELJA_DO FROM STORITEV '+
//                    ' WHERE coalesce(M_ACCESS_OK,0) = 1 '+
//                      ' and coalesce(M_ACCESS,0) <> 0 '+
//                      ' AND VRSTA_STORITVE='+inttostr(FVrstaStoritve)+
//                      ' AND STORITEV_ID='+inttostr(FStoritevId),'dbRecepc');
//

        if MetraAccess_IzListe_prm then
          dmSql.Query('select STORITEV.STORITEV_ID, STORITEV.NAZIV, STORITEV.M_HOTEL_OK, STORITEV.M_ACCESS_OK, '+
                             'CENIK.M_ACCESS as M_ACCESS_C, STORITEV.M_ACCESS, STORITEV.M_ACCESS_VELJA_DO '+
                       ' from CENIK, STORITEV '+
                      ' WHERE coalesce(STORITEV.M_ACCESS_OK,0) = 1 '+
//                        ' and coalesce(CENIK.M_ACCESS,STORITEV.M_ACCESS,0) <> 0 '+
                        ' and CENIK.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                        ' and CENIK.STORITEV_ID = STORITEV.STORITEV_ID '+
                        ' and CENIK.CENIK_AI = '+IntToStr(FCenikAi), 'dbRecepc')
        else
          dmSql.Query('select STORITEV.STORITEV_ID, STORITEV.NAZIV, STORITEV.M_HOTEL_OK, STORITEV.M_ACCESS_OK, '+
                             'CENIK.M_ACCESS as M_ACCESS_C, STORITEV.M_ACCESS, STORITEV.M_ACCESS_VELJA_DO '+
                       ' from CENIK, STORITEV '+
                      ' WHERE coalesce(STORITEV.M_ACCESS_OK,0) = 1 '+
                        ' and coalesce(CENIK.M_ACCESS,STORITEV.M_ACCESS,0) <> 0 '+
                        ' and CENIK.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                        ' and CENIK.STORITEV_ID = STORITEV.STORITEV_ID '+
                        ' and CENIK.CENIK_AI = '+IntToStr(FCenikAi), 'dbRecepc');


        if (not dmSQL.Prazno) then begin

          while not dmSQL.SQL.Eof do begin

            StorId := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
            NazivStor := dmSQL.SQL.FieldByName('NAZIV').AsString;
//            Access := dmSQL.SQL.FieldByName('M_ACCESS').AsInteger;
            if dmSQL.SQL.FieldByName('M_ACCESS_C').AsInteger <> 0 then
              Access := dmSQL.SQL.FieldByName('M_ACCESS_C').AsInteger
            else
              Access := dmSQL.SQL.FieldByName('M_ACCESS').AsInteger;

            if dmSQL.SQL.FieldByName('M_ACCESS_VELJA_DO').Value = Null then
              A_UraDo := 0
            else
              A_UraDo := dmSQL.SQL.FieldByName('M_ACCESS_VELJA_DO').AsInteger;


            if Koliko=1 then
              ProgramirajDnevnoKartoMetra(TekociObrat, TekocaPrijava, Access,
                                          Date,Date,
                                          false,true, A_UraDo)
            else  begin
              for Iti:=1 to Koliko do
                if MessageDlg(PrevedenTekst('Potrditev programiranja kartice "')+NazivStor+
                               '"  ( '+IntToStr(Iti) + '/' + IntToStr(Koliko)+' ) ',mtConfirmation,[mbYes,mbNo],0)=mrYes then
                  ProgramirajDnevnoKartoMetra(TekociObrat, TekocaPrijava, Access,
                                              Date,Date,
                                              false,true, A_UraDo);
            end;
            dmSQL.SQL.Next;
          end;
        end;
      end;
    except
    end;
  end;

  procedure RazbijBivanjiNaTermine;
  var
    Stavek : string;
    Pozicija : integer;
  begin
    Pozicija := SteviloPremestitev(TekocaPrijava);
    Stavek :=
      'insert into PREMESTITEV '+
      '       (PRIJAVA_ID, '+
      '       PREMESTITEV_ID, '+
      '       OBRAT_ID, '+
      '       VRSTA_PROSTORA, '+
      '       TIP_PROSTOR_ID, '+
      '       PROSTOR_ID, '+
      '       STATUS, '+
      '       DAT_ZAC, '+
      '       DAT_KON, '+
      '       VRSTA_STORITVE, '+
      '       STORITEV_ID, '+
      '       CENIK_AI, '+
      '       CENA_SIT, '+
      '       CENA_VLT, '+
      '       JEZIKOVNA_SKUPINA, '+
      '       VALUTA_ID, '+
      '       POPUST_ID, '+
      '       POPUST_ODS, '+
      '       AG_POPUST_ID, '+
      '       AG_POPUST_ODS, '+
      '       DAT_PLACILO, '+
      '       PRIJAVLJEN, '+
      '       KOLICINA, '+
      '       IZPIS_DANE, '+
      '       NAC_OBR_STORITEV, '+
      '       RACUN_ID_PLACILO, '+
      '       RACUN_ZAP_PLACILO, '+
      '       POGODBA_ID, '+
      '       OSEBA_ID, '+
      '       OBLIKA_STORITVE, '+
      '       RECEPTOR_ID) '+
      '( '+
      'SELECT PRIJAVA_ID, '+
      '       rownum + '+IntToStr(Pozicija)+' PREMESTITEV_ID, '+
      '       OBRAT_ID, '+
      '       VRSTA_PROSTORA, '+
      '       TIP_PROSTOR_ID, '+
      '       PROSTOR_ID, '+
      '       STATUS, '+
      '       DAT_ZAC, '+
      '       DAT_KON, '+
      '       VRSTA_STORITVE, '+
      '       STORITEV_ID, '+
      '       CENIK_AI, '+
      '       CENA_SIT, '+
      '       CENA_VLT, '+
      '       JEZIKOVNA_SKUPINA, '+
      '       VALUTA_ID, '+
      '       POPUST_ID, '+
      '       POPUST_ODS, '+
      '       AG_POPUST_ID, '+
      '       AG_POPUST_ODS, '+
      '       DAT_PLACILO, '+
      '       PRIJAVLJEN, '+
      '       KOLICINA, '+
      '       IZPIS_DANE, '+
      '       NAC_OBR_STORITEV, '+
      '       RACUN_ID_PLACILO, '+
      '       RACUN_ZAP_PLACILO, '+
      '       POGODBA_ID, '+
      '       OSEBA_ID, '+
      '       OBLIKA_STORITVE, '+
      '       RECEPTOR_ID '+
      '  FROM (  '+
      'SELECT distinct  '+
      '       PR.PRIJAVA_ID, '+
      '       PR.OBRAT_ID, '+
      '       PR.VRSTA_PROSTORA, '+
      '       PR.TIP_PROSTOR_ID, '+
      '       PR.PROSTOR_ID, '+
      '       case sign(DATUM.DATUM - trunc(sysdate)) '+
      '       when -1 then ''N'' '+
      '       when 1 then ''B'' '+
      '       else ''A'' end STATUS, '+
      '       case when DATUM.DATUM < '+FormatSQLDate(D1)+' then trunc(PR.DAT_ZAC) '+
      '            when DATUM.DATUM < '+FormatSQLDate(D2)+' then '+FormatSQLDate(D1)+' '+
      '            else '+FormatSQLDate(D2)+' end DAT_ZAC, '+
      '       case when DATUM.DATUM < '+FormatSQLDate(D1)+' then '+FormatSQLDate(D1)+' '+
      '            when DATUM.DATUM < '+FormatSQLDate(D2)+' then '+FormatSQLDate(D2)+' '+
      '            else PR.DAT_KON end DAT_KON, '+
      '       PR.VRSTA_STORITVE, '+
      '       PR.STORITEV_ID, '+
      '       PR.CENIK_AI, '+
      '       PR.CENA_SIT, '+
      '       PR.CENA_VLT, '+
      '       PR.JEZIKOVNA_SKUPINA, '+
      '       PR.VALUTA_ID, '+
      '       PR.POPUST_ID, '+
      '       PR.POPUST_ODS, '+
      '       PR.AG_POPUST_ID, '+
      '       PR.AG_POPUST_ODS, '+
      '       PR.DAT_PLACILO, '+
      '       PR.PRIJAVLJEN, '+
      '       PR.KOLICINA, '+
      '       PR.IZPIS_DANE, '+
      '       PR.NAC_OBR_STORITEV, '+
      '       PR.RACUN_ID_PLACILO, '+
      '       PR.RACUN_ZAP_PLACILO, '+
      '       PR.POGODBA_ID, '+
      '       PR.OSEBA_ID, '+
      '       PR.OBLIKA_STORITVE, '+
      '       PR.RECEPTOR_ID '+
      '  FROM PREMESTITEV PR, DATUM '+
      ' WHERE DATUM.DATUM between trunc(PR.DAT_ZAC) and trunc(PR.DAT_KON)-1 '+
      '   AND PR.VRSTA_STORITVE = 3 '+
      '   AND PR.PREMESTITEV_ID = '+IntToStr(TekocaPremestitev) +
      '   AND PR.PRIJAVA_ID = '+IntToStr(TekocaPrijava) +
      ' order by DAT_ZAC '+
      ')) ';

    dmsql.exec(Stavek,'dbrecepc');


    Stavek :=
      'delete from PREMESTITEV '+
      'where PRIJAVA_ID = '+IntToStr(TekocaPrijava) +
      '  AND PREMESTITEV_ID = '+IntToStr(TekocaPremestitev);

    dmsql.exec(Stavek,'dbrecepc');


    Stavek :=
      'SELECT PREMESTITEV_ID FROM PREMESTITEV '+
      'WHERE trunc(DAT_ZAC) = '+FormatSQLDate(D1) +
      '  AND DAT_KON = '+FormatSQLDate(D2) +
      '  AND VRSTA_STORITVE = 3 '+
      '  AND PRIJAVA_ID = '+IntToStr(TekocaPrijava);

    dmSQL.Query(Stavek, 'dbRecepc');
    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('PREMESTITEV_ID').AsInteger<>0) then
      TekocaPremestitev := dmSQL.SQL.FieldByName('PREMESTITEV_ID').AsInteger
    else
      TekocaPremestitev := 0;


  end;

  function RazlicneCene : boolean;
  begin
    Result := false;

    sqlCene_stor.Close;
    sqlCene_stor.paramByName('PogId').AsInteger:=FPogodba;
    sqlCene_stor.paramByName('ObrId').AsInteger:=Tekociobrat;
    sqlCene_stor.ParamByName('VS').AsInteger := FVrstaStoritve;
    sqlCene_stor.ParamByName('Sid').AsInteger := FStoritevId;
    sqlCene_stor.ParamByName('ValId').AsInteger := TekocaValuta;
    sqlCene_stor.paramByName('D_od').AsDateTime:=D1;
    sqlCene_stor.paramByName('D_do').AsDateTime:=D2;
    sqlCene_stor.Open;

    Result := sqlCene_stor.RowsAffected > 1;
  end;


begin
  Tiskaj := 0;   // èudno!!

  if (FStrMesto = 0) then Exit;
  Stop := false;


  if NoviVpis then begin

    ok:=True;
    err:=1;

    NacObrac:=obracun.ItemIndex;
    if Prijavljen='N' then
      NacObrac := 1;

    Oblika := OblikaStor.ItemIndex;

    if Oblika=1 then begin
      D1 := Int(StrToDate(edDatumOd.Text));
      if Int(D1)<date then
        D1:=StrToDateTime(DateToStr(Int(D1))+'23:59:59');
//      else
//        D1:=now;
      D2 := Int(StrToDate(edDatumDo.Text));

      if (Int(D1)<Int(D2)) AND (D2<=DlgDodatneStoritve.DatBiva_do) then
        err:=0
      else
        err:=1;

      koliko := 0;
    end
    else begin
      val(kolicina.text,koliko,err);
      D1 := Int(edDatum.Date);
      D2 := D1;
    end;

    FKolicina := koliko;

    if not PodatkiOK then begin
      Stop := true;
      Exit;
    end;



    if err=0 then begin
      if cena.Enabled=True then begin
        cenatekst:=cena.text;
        val(cena.text,FCenaZaVnos,err);
        if err=0 then ok:=True
                 else begin
                   locilo:=copy(cenatekst,err,1);
                   delete(cenatekst,err,1);
                   if locilo='.' then insert(',',cenatekst,err)
                                 else insert('.',cenatekst,err);
                   ok:=False;
                 end;
        if not ok then begin
          val(cenatekst,FCenaZaVnos,err);
          if err=0 then ok:=True;
        end;
      end;

      if ok then begin
        if not Zapisi then Exit;

        if TekocaPrijava = 0 then begin
          MessageDlg(PrevedenTekst(' Napaka !  '),mtError,[mbOk],0);
          Exit;
        end;

//        if JeAuto then begin     // 06.10.2025
//          Curr_obroki := '';
//          Curr_SM_Z := 0;
//          Curr_SM_K := 0;
//          Curr_SM_V := 0;
//        end;

        if (FVrstaStoritve = Paketi) AND (Oblika = 1) AND (not JeAuto) then begin

          FCenaZaVnos := CenaPaketa_OblikaStor(FPogodba,Tekociobrat,
                                               FVrstaStoritve, FstoritevId,
                                               TekocaValuta,
                                               1, D1, D2,
                                               Cen_AI, Obl);
          if (D2<DlgDodatneStoritve.DatBiva_do) then
            Aktivna := 'N'
          else
            Aktivna := 'A';

          TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
          DmPremestitve.ZapisiVPremestitve(0,0,0,0,JezikID,FPogodba,
                                         FVrstaStoritve,FStoritevId,FCenikAi,
                                         FCenaZaVnos,0,0,
                                         Aktivna,D1,D2,NacObrac,1,FPopustID,FPopust,0,0,TekocaValuta,'','D', 0,FStrMesto,0,0,0, 0,0,0);

          FCenaZaVnos := CenaPaketa_OblikaStor(FPogodba,Tekociobrat,
                                               FVrstaStoritve, FstoritevId,
                                               TekocaValuta,
                                               0, D1, D2,
                                               Cen_AI, Obl);
          TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
          DmPremestitve.ZapisiVPremestitve(-1,0,0,0,JezikID,FPogodba,
                                         FVrstaStoritve,FStoritevId,FCenikAi,
                                         FCenaZaVnos,1,0,
                                        'N',Now,Now,NacObrac,0,FPopustID,FPopust,0,0,TekocaValuta,'','D', 0,FStrMesto,0,0,0, 0,0,0);

        end

        else if Oblika=1 then begin
          if (D2<DlgDodatneStoritve.DatBiva_do) then
            Aktivna := 'N'
          else
            Aktivna := 'A';

          if (OsnCena<>0) and RazlicneCene then begin

            sqlCene_stor.First;
            while not sqlCene_stor.Eof do begin

              FCenaZaVnos := sqlCene_storCENA.AsFloat;
              FCenikAi := sqlCene_storCENIK_AI.AsInteger;

              if sqlCene_storD_OD.AsDateTime < D1 then
                CD1 := D1
              else
                CD1 := sqlCene_storD_OD.AsDateTime;

              if sqlCene_storD_DO.AsDateTime > D2 then
                CD2 := D2
              else
                CD2 := sqlCene_storD_DO.AsDateTime;

              if (CD2<DlgDodatneStoritve.DatBiva_do) then
                Aktivna := 'N'
              else
                Aktivna := 'A';

              TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
              DmPremestitve.ZapisiVPremestitve(0,0,0,0,JezikID,FPogodba,
                                             FVrstaStoritve,FStoritevId,FCenikAi,
                                             FCenaZaVnos,0,0,
                                             Aktivna,CD1,CD2,NacObrac,Oblika,FPopustID,FPopust,0,0,TekocaValuta,Curr_obroki,'D', 0,FStrMesto,0,0,0, Curr_SM_Z, Curr_SM_K, Curr_SM_V, DlgDodajStoritev.edtOpomba.Text);

              sqlCene_stor.Next;
            end;

          end
          else begin
            TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
            DmPremestitve.ZapisiVPremestitve(0,0,0,0,JezikID,FPogodba,
                                           FVrstaStoritve,FStoritevId,FCenikAi,
                                           FCenaZaVnos,0,0,
                                           Aktivna,D1,D2,NacObrac,Oblika,FPopustID,FPopust,0,0,TekocaValuta,Curr_obroki,'D', 0,FStrMesto,0,0,0, Curr_SM_Z, Curr_SM_K, Curr_SM_V, DlgDodajStoritev.edtOpomba.Text);
          end;
          sqlCene_stor.Close;

        end
        else begin

          if (Curr_obroki = '') OR (edDatum.Date < Now) then
            NaDatum := Now
          else
            NaDatum := edDatum.Date + 0.5;

          TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
          DmPremestitve.ZapisiVPremestitve(-1,0,0,0,JezikID,FPogodba,
                                         FVrstaStoritve,FStoritevId,FCenikAi,
                                         FCenaZaVnos,Koliko,0,
                                        'N',NaDatum,NaDatum,NacObrac,Oblika,FPopustID,FPopust,0,0,TekocaValuta,Curr_obroki,'D', 0,FStrMesto,0,0,0, Curr_SM_Z, Curr_SM_K, Curr_SM_V, DlgDodajStoritev.edtOpomba.Text);
        end;


        if JeAuto then
          dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
                            'PROTIVPIS DODATNE STORITVE  -P:'+IntToStr(TekocaPrijava)+
                            ' -'+FnazivGost+' -S:'+STORITEVTEKST.Text+' ( '+Trim(KOLICINA.Text)+' x '+Trim(CENA.Text)+' )' + ' ' + DlgDodajStoritev.edtOpomba.Text)
        else
          dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
                            'VPIS DODATNE STORITVE  -P:'+IntToStr(TekocaPrijava)+
                            ' -'+FnazivGost+' -S:'+STORITEVTEKST.Text+' ( '+Trim(KOLICINA.Text)+' x '+Trim(CENA.Text)+' )' + ' ' + DlgDodajStoritev.edtOpomba.Text);


        if (IzpisWLAN_Potr_prm OR WLAN_HotSpot_prm) AND StoritevJeOznacenaWL(FVrstaStoritve,FStoritevId) AND (Koliko>0) AND
           (MessageDlg(PrevedenTekst('Izpis potrdila za "')+STORITEVTEKST.Text+PrevedenTekst('" na tiskalnik'),mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin

          Tiskaj := 1;

        end
        else if IzpisKartPotr_prm AND StoritevJeOznacena(FVrstaStoritve,FStoritevId) AND
           (MessageDlg(PrevedenTekst('Izpis potrdila za "')+STORITEVTEKST.Text+PrevedenTekst('" na tiskalnik'),mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin

          Tiskaj := 2;

          dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
                            'IZPIS POTRDILA         -P:'+IntToStr(TekocaPrijava)+
                            ' -'+FnazivGost+' -S:'+STORITEVTEKST.Text);
        end;


        if IzpisKart_prm AND StoritevJeOznacena(FVrstaStoritve,FStoritevId) then begin
          TiskajKartico;
        end;

// Igor 25.11.2013 >>
        if (PisiMetra_prm OR PisiVCV_Metra_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiKonica_prm OR PisiGantner_prm OR PisiOnity_prm) AND NoviVpis then
// Igor 25.11.2013 <<
          IzpisMetraKartice;

        if TiskajAkcija_prm AND StoritevJeAkcija(FCenikAi,Akcija_id) then begin
          dmPremestitve.ObdelajAkcija_kuponi(0, TekocaPrijava, D1,D2, Akcija_id);
        end;

        if (Recepcija_prm = 'DELFIN') AND (FVrstaStoritve=5) AND (Oblika=0) then
          PreveriStoritevObrok_zapisi(FKolicina, FVrstaStoritve,FStoritevId, Tekociobrat,TekocaPrijava, NaDatum);



      end else begin
        MessageDlg(PrevedenTekst('Cena ni ustrezna!'),mtError,[mbOk],0);
      end;
    end else begin
      MessageDlg(PrevedenTekst('Kolicina ni ustrezna!'),mtError,[mbOk],0);
    end;

  end
  else begin
    D1 := Int(StrToDate(edDatumOd.Text));
    D2 := Int(StrToDate(edDatumDo.Text));
    FDat1 := D1;
    FDat2 := D2;

    if (D1<D2) AND (D2<=DlgDodatneStoritve.DatBiva_do) then
      err:=0
    else
      err:=1;

    if err=0 then begin

      if FVrstaStoritve = 3 then begin

        if (obracun.ItemIndex = 0) then
          ZapisN_O := '0'
        else
          ZapisN_O := '1';
        FNacObr := ZapisN_O;

        if (D1=DlgDodatneStoritve.DatBiva_od) AND (D2=DlgDodatneStoritve.DatBiva_do) then
          SpremeniNacinObracunaStoritvi(TekocaPrijava,TekocaPremestitev,ZapisN_O)
        else begin

          RazbijBivanjiNaTermine;
          if TekocaPremestitev<>0 then
            SpremeniNacinObracunaStoritvi(TekocaPrijava,TekocaPremestitev,ZapisN_O);
        end;



      end
      else begin

        if (D2<DlgDodatneStoritve.DatBiva_do) then
          Aktivna := 'N'
        else
          Aktivna := 'A';

        if (obracun.ItemIndex = 0) AND (Prijavljen='D') then
          ZapisN_O := '0'
        else
          ZapisN_O := '1';


     (*   if FVrstaStoritve = Paketi then begin

          dmSQL.Query('select POPUST_ODS, AG_POPUST_ODS '+
                       ' from PREMESTITEV '+
                      ' where PREMESTITEV_ID = '+IntToStr(TekocaPremestitev)+
                        ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'dbRecepc');

          if dmSQL.SQL.FieldByName('AG_POPUST_ODS').AsFloat <> 0 then
            FcenaZaVnos := FcenaZaVnos * (100-dmSQL.SQL.FieldByName('AG_POPUST_ODS').AsFloat) / 100;
          if dmSQL.SQL.FieldByName('POPUST_ODS').AsFloat <> 0 then
            FcenaZaVnos := FcenaZaVnos * (100-dmSQL.SQL.FieldByName('POPUST_ODS').AsFloat) / 100;

          if TekocaValuta=VodilnaValuta_prm then begin
            C1:=FcenaZaVnos;
            C2:=0;
          end
          else begin
            C1:=0;
            C2:=FcenaZaVnos;
          end;

          str(C1:15:5,CenaSIT_str);
          str(C2:15:5,CenaVLT_str);

          dmsql.Exec('update PREMESTITEV set CENA_SIT = '+CenaSIT_str+
                                          ', CENA_VLT = '+CenaVLT_str+
                                          ', DAT_KON = '+FormatSQLDate(D2)+
                                          ', NAC_OBR_STORITEV='+ZapisN_O+
                                          ', STATUS='+#39+Aktivna+#39+
                      ' where PREMESTITEV_ID = '+IntToStr(TekocaPremestitev)+
                        ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'dbRecepc');

        end
        else   *)



          SpremeniTrajajocoDodatnoStoritev(TekocaPrijava,TekocaPremestitev,ZapisN_O,Aktivna,D1,D2,
                                           Curr_obroki, FStrMesto,Curr_SM_Z,Curr_SM_K,Curr_SM_V);
      end;

    end
    else begin
      MessageDlg(PrevedenTekst('Kolicina ni ustrezna!'),mtError,[mbOk],0);
    end;
  end;
end;

procedure TDlgDodajStoritev.FormClose(Sender: TObject;
  var Action: TCloseAction);
var
  Wlan_id : integer;
  Datum : TDateTime;
begin
  if Tiskaj > 0 then begin
    btnOk.Enabled := false;

    if WLAN_HotSpot_prm then begin
      dmWIFI.ObdelajInIzpisi_WIFI_HotSpot(TekociObrat, TekocaPrijava, 0,0, FStoritevId,
                                          DlgDodatneStoritve.podatki1.Text,
                                          DlgDodatneStoritve.stsobe.Text,
                                          DlgDodajStoritev.STORITEVTEKST.Text,
                                          FKolicina,
                                          FCenaZaVnos,
                                          Wlan_id);

      if Wlan_id<>0 then begin
        dmSQL.Exec('update PREMESTITEV set WLAN_ID='+IntToStr(Wlan_id)+
                   ' where PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                     ' and PREMESTITEV_ID='+IntToStr(TekocaPremestitev), 'dbRecepc');
      end;

    end
    else begin

      try
        if QR_Potrdilo = nil then begin
          QR_Potrdilo:=TQR_Potrdilo.create(self);
          Prevedi_formo(12, QR_Potrdilo);
        end;

// Igor 30.05.2017 >>
        if Tiskaj = 1 then
          Datum := DlgDodatneStoritve.DatBiva_do
        else
          Datum := DlgDodajStoritev.edtDatStart.DateTime;

        TiskajKarticoPotrdilo(Tiskaj, TekociObrat, TekocaPrijava, 0, FStoritevId,
                                      DlgDodatneStoritve.podatki1.Text,
                                      DlgDodatneStoritve.stsobe.Text,
                                      DlgDodajStoritev.STORITEVTEKST.Text,
                                      DlgDodajStoritev.KOLICINA.Text,
                                      DlgDodajStoritev.CENA.Text,
                                      DlgDodajStoritev.ZNESEK.Text,
                                      DlgDodajStoritev.Label5.Caption,
                                      DlgDodajStoritev.edtHDC.Text,
                                      DlgDodajStoritev.edtOpomba.Text,
                                      Datum, //DlgDodajStoritev.edtDatStart.DateTime,
                                      Wlan_id);
// Igor 30.05.2017 <<

        if Wlan_id<>0 then begin
          dmSQL.Exec('update PREMESTITEV set WLAN_ID='+IntToStr(Wlan_id)+
                     ' where PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                       ' and PREMESTITEV_ID='+IntToStr(TekocaPremestitev), 'dbRecepc');
        end;

      finally
        QR_Potrdilo.Free;
        QR_Potrdilo:=Nil;
      end;
    end;

    btnOk.Enabled := true;
    Tiskaj := 0;
  end;
end;


procedure TDlgDodajStoritev.FormShow(Sender: TObject);
var valutaId,sobaId,bivanjeId,SM : integer;
    V_naziv,oznaka : string;
    Hour, Min, Sec, MSec: Word;
    D1,D2 : TDateTime;
    Cen_AI,Oblika : integer;

  procedure PodajObroke_SM;
  begin
    dmsql.query('select OBROKI, OBLIKA_STORITVE, MAX_POPUST from STORITEV where vrsta_storitve=5 and STORITEV_ID='+IntToStr(FstoritevId),'DBRECEPC');
    if (not dmsql.Prazno) then begin

      if (dmsql.sql.fieldbyname('OBLIKA_STORITVE').AsInteger = 1) AND (not JeAuto) then begin
        OblikaStor.ItemIndex := 1;
      end;

// Delfin "Kosilo odhod"- ko je polje MAX_POPUST=1 --> se datum samodejno postavi na zanji dan
      if (OblikaStor.ItemIndex <> 1) and (dmsql.sql.fieldbyname('MAX_POPUST').AsInteger = 1) then
        edDatum.Date := D2;


      if (dmsql.sql.fieldbyname('OBROKI').AsString <> '') AND (dmsql.sql.fieldbyname('OBROKI').AsString <> '000')then begin
        Curr_Obroki := dmsql.sql.fieldbyname('OBROKI').AsString;

        PostaviStrMestoStoritve(TekociObrat,FVrstaStoritve,FstoritevId, SM);
        if SM<>0 then begin
          if (Copy(Curr_Obroki,1,1)='1') then begin
            Curr_Kol_Z := FKolicina;
            Curr_SM_Z := SM;
          end
          else begin
            Curr_Kol_Z:= 0;
            Curr_SM_Z := 0;
          end;

          if (Copy(Curr_Obroki,2,1)='1') then begin
            Curr_Kol_K := FKolicina;
            Curr_SM_K := SM;
          end
          else begin
            Curr_Kol_K:= 0;
            Curr_SM_K := 0;
          end;

          if (Copy(Curr_Obroki,3,1)='1') then begin
            Curr_Kol_V := FKolicina;
            Curr_SM_V := SM;
          end
          else begin
            Curr_Kol_V:= 0;
            Curr_SM_V := 0;
          end;


  //        ed_Z.Text := IntToStr(Curr_SM_Z);
  //        edNazivZ.Text := NazivSTR_MEST(Curr_SM_Z);
  //        ed_Z.ReadOnly := not (Copy(Curr_Obroki,1,1)='1');
  //        ed_K.Text := IntToStr(Curr_SM_K);
  //        edNazivK.Text := NazivSTR_MEST(Curr_SM_K);
  //        ed_Z.ReadOnly := not (Copy(Curr_Obroki,2,1)='1');
  //        ed_V.Text := IntToStr(Curr_SM_V);
  //        edNazivV.Text := NazivSTR_MEST(Curr_SM_V);
  //        ed_Z.ReadOnly := not (Copy(Curr_Obroki,3,1)='1');
  //
  //        edStZ.Text := IntToStr(Curr_Kol_Z);
  //        edStK.Text := IntToStr(Curr_Kol_K);
  //        edStV.Text := IntToStr(Curr_Kol_V);
  //        cbObroki.Enabled := false;
  //        edStZ.ReadOnly := true;
  //        edStK.ReadOnly := true;
  //        edStV.ReadOnly := true;

        end;
      end
      else begin
        Curr_Obroki := '';
        Curr_SM_Z := 0; Curr_SM_K := 0; Curr_SM_V := 0;
        Curr_Kol_Z:= 0; Curr_Kol_K:= 0; Curr_Kol_V:= 0;
      end;
    end;

  end;

begin
  btnOk.Enabled := true;
  Tiskaj := 0;
  FPopustID := 0;
  FPopust   := 0;
  OsnCena   := FcenaZaVnos;
  edPopust.Text := '0';
  edPopust.Visible := false;
  lblPopust.Visible := false;
  OBRACUN.Enabled := NacObrEnabled;

  if NoviVpis then begin

    if JeAuto then begin
      KOLICINA.Enabled := true; //OblikaStor.ItemIndex <> 1;
      OblikaStor.Enabled := false;
      OblikaStor.ItemIndex:=0;
      kolicina.text:=IntToStr(FKolicina);
      activecontrol:=btnOk;
      cena.text:=formatfloat('###,###,##0.00',FcenaZaVnos);
      znesek.text:=formatfloat('###,###,##0.00',FKolicina*FcenaZaVnos);
    end
    else begin
      OblikaStor.Enabled := true;
      OblikaStor.ItemIndex:=0;
      kolicina.Enabled := true;
      kolicina.text:='1';
      activecontrol:=OblikaStor;
      cena.text:=formatfloat('###,###,##0.00',FcenaZaVnos);
      znesek.text:=formatfloat('###,###,##0.00',FcenaZaVnos);
    end;


    edDatumOd.Visible := false;
    edDatumDo.Visible := false;
    Label9.Visible := false;
    Label10.Visible := false;
//    KOLICINA.Enabled := true;


    V_naziv := NazivValute(TekocaValuta,oznaka);
    Label5.Caption := oznaka;
    Label7.Caption := oznaka;
    PodatkiPrijave(TekocaPrijava,jezikId,valutaId,sobaId,bivanjeId);
    {storitev_id.text:=inttostr(FStoritevId);}
    storitevtekst.text:=nazivStoritve(FVrstaStoritve,FstoritevId);

    if Prijavljen='N' then
      obracun.ItemIndex:=1
    else
      obracun.ItemIndex:=NacObracZaPrijavo(TekocaPrijava);

    D1 := Trunc(DatumZadnjegaObracuna(Tekociobrat));
    DatumObracuna:=D1;
    D2 := DlgDodatneStoritve.DatBiva_do;
    edDatumOd.Text := DateToStr(D1);
    edDatumDo.Text := DateToStr(D2);


    edDatum.MinDate := 0;
    edDatum.MaxDate := 0;
    edDatum.Date := D1;
//    edDatum.MinDate := D1;
    edDatum.MinDate := DlgDodatneStoritve.DatBiva_od;
    edDatum.MaxDate := D2;



    if PopustDS_prm AND (FcenaZaVnos <> 0) then begin
      edPopust.Visible := true;
      lblPopust.Visible := true;
    end;

    {activecontrol:=kolicina;
    kolicina.selectall;}
    if FcenaZaVnos=0 then CENA.Enabled:=True
                     else CENA.Enabled:=False;


    PodajObroke_SM;

    PostaviStrMestoStoritve(TekociObrat,FVrstaStoritve,FStoritevId, SM);
    if SM<>0 then begin
      FStrMesto := SM;

      if (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm OR (Curr_Obroki <> '') then begin
        StrM.Text := IntToStr(FStrMesto);
        StrM_naziv.Text := NazivSTR_MEST(FStrMesto);
        StrM.Enabled := (FStrMesto = 0) OR (Curr_Obroki <> '');
      end;
    end
    else if (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm OR (Curr_Obroki <> '') then begin
      FStrMesto := 0;
      StrM.Text := IntToStr(FStrMesto);
      StrM_naziv.Text := '';
      StrM.Enabled := (FStrMesto = 0) OR (Curr_Obroki <> '');
    end;

    if IzpisKartPotr_prm AND StoritevJeOznacena(FVrstaStoritve,FStoritevId) then begin
      if (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm OR (Curr_Obroki <> '') then
        DlgDodajStoritev.Height := 390
      else
        DlgDodajStoritev.Height := 360;

      Label25.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm OR (Curr_Obroki <> '');
      StrM.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm OR (Curr_Obroki <> '');
      StrM_naziv.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm OR (Curr_Obroki <> '');

      Panel1.Visible := true;
      Panel1.Enabled := true;
      Panel2.Visible := true;
      Panel2.Enabled := true;

      DecodeTime(Time, Hour, Min, Sec, MSec);
      edtDatStart.Date := Date;
      edtDatStart.Time := EncodeTime(Hour, Min, 0,0);

      edtHDC.Text := '0';
    end
    else begin
      if (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm OR (Curr_Obroki <> '') then
        DlgDodajStoritev.Height := 320
      else
        DlgDodajStoritev.Height := 290;

      Label25.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm OR (Curr_Obroki <> '');
      StrM.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm OR (Curr_Obroki <> '');
      StrM_naziv.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm OR (Curr_Obroki <> '');

      Panel1.Visible := false;
      Panel1.Enabled := false;
      Panel2.Visible := false;
      Panel2.Enabled := false;

      if JeAuto OR ObveznaOpombaDS_prm then begin
        Panel2.Visible := true;
        Panel2.Enabled := true;
        DlgDodajStoritev.Height := DlgDodajStoritev.Height + Panel2.Height;

        if JeAuto then
          activecontrol:=edtOpomba;
      end;

    end;


//    if (FVrstaStoritve = 5) and (Curr_Obroki <> '') AND (not JeAuto) then
//      OblikaStor.ItemIndex := 1;


    OblikaStorChange(Self);


    if (FVrstaStoritve = Paketi) AND (not JeAuto) then begin

      FcenaZaVnos := CenaStoritveNaDan_Paket(FPogodba, Tekociobrat,
                                             FVrstaStoritve, FstoritevId,
                                             TekocaValuta,
                                             D1, D2,
                                             Cen_AI, Oblika);

      OblikaStor.Enabled := false;
      OblikaStor.ItemIndex := Oblika;

      edDatumOd.Visible := OblikaStor.ItemIndex = 1;
      edDatumDo.Visible := OblikaStor.ItemIndex = 1;
      Label9.Visible := OblikaStor.ItemIndex = 1;
      Label10.Visible := OblikaStor.ItemIndex = 1;
      KOLICINA.Enabled := OblikaStor.ItemIndex <> 1;

      if OblikaStor.ItemIndex = 1 then begin
        FKolicina := Trunc(D2 - D1);
        kolicina.text := IntToStr(FKolicina);
        activecontrol := edDatumDo;
      end
      else begin
        FKolicina := 1;
        kolicina.text := IntToStr(FKolicina);
        activecontrol := kolicina;
      end;
      cena.text:=formatfloat('###,###,##0.00',FcenaZaVnos);
      znesek.text:=formatfloat('###,###,##0.00',FcenaZaVnos*FKolicina);
    end;

  end
  else begin
    Curr_Obroki := DS_obroki;
    if (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm OR (Curr_Obroki <> '') then
      DlgDodajStoritev.Height := 320
    else
      DlgDodajStoritev.Height := 290;

    if (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm OR (Curr_Obroki <> '') then begin
      StrM.Text := IntToStr(FStrMesto);
      StrM_naziv.Text := NazivSTR_MEST(FStrMesto);
    end;

    Label25.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm OR (Curr_Obroki <> '');
    StrM.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm OR (Curr_Obroki <> '');
    StrM_naziv.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm OR (Curr_Obroki <> '');

    Panel1.Visible := false;
    Panel1.Enabled := false;
    Panel2.Visible := false;
    Panel2.Enabled := false;

    OblikaStor.ItemIndex:=1;
    OblikaStor.Enabled := false;

    edDatumOd.Visible := true;
    edDatumDo.Visible := true;
    Label9.Visible := true;
    Label10.Visible := true;

    DatumObracuna:=Trunc(DatumZadnjegaObracuna(Tekociobrat));

    D1 := Int(StrToDate(edDatumOd.Text));
    D2 := Int(StrToDate(edDatumDo.Text));

    OblikaStorChange(Self);

    FKolicina := Trunc(D2 - D1);
    kolicina.text := IntToStr(FKolicina);
    KOLICINA.Enabled := false;

    activecontrol:=edDatumDo;
    if JeNacObr and OBRACUN.CanFocus then
      OBRACUN.SetFocus;


    V_naziv := NazivValute(TekocaValuta,oznaka);
    Label5.Caption := oznaka;
    Label7.Caption := oznaka;

    storitevtekst.text:=nazivStoritve(FVrstaStoritve,FstoritevId);

    cena.text:=formatfloat('###,###,##0.00',FcenaZaVnos);
    znesek.text:=formatfloat('###,###,##0.00',FcenaZaVnos*FKolicina);
    CENA.Enabled:=False;


    //OblikaStor.Visible := FVrstaStoritve<>3;
    edDatumOd.Enabled := (FVrstaStoritve=3) OR (D1>=Date);

    if Curr_Obroki <> '' then begin
      if FStrMesto<>0 then begin
        if (Copy(Curr_Obroki,1,1)='1') then begin
          Curr_Kol_Z := FKolicina;
          Curr_SM_Z := FStrMesto;
        end
        else begin
          Curr_Kol_Z:= 0;
          Curr_SM_Z := 0;
        end;

        if (Copy(Curr_Obroki,2,1)='1') then begin
          Curr_Kol_K := FKolicina;
          Curr_SM_K := FStrMesto;
        end
        else begin
          Curr_Kol_K:= 0;
          Curr_SM_K := 0;
        end;

        if (Copy(Curr_Obroki,3,1)='1') then begin
          Curr_Kol_V := FKolicina;
          Curr_SM_V := FStrMesto;
        end
        else begin
          Curr_Kol_V:= 0;
          Curr_SM_V := 0;
        end;
      end;
    end;

  end;
end;

function PrivilegijOK : boolean;
begin
  Result := true;

  if Prioriteta_prm OR BlokadaMinus_prm then begin
    Result := false;

// Igor 27.11.2013 >> ok
    Result := (not Glob_BlokadaMinus) OR
              ( (AppGlob.Privilegiji<>'') AND
                (AppGlob.Privilegiji[1] = 'X') AND
                (AppGlob.Privilegiji[2] = 'X') AND
                (AppGlob.Privilegiji[3] = 'L') );

    {if AppGlob.Privilegiji <> '' then
      Result := (AppGlob.Privilegiji[1] = 'X') AND (AppGlob.Privilegiji[2] = 'X') AND (AppGlob.Privilegiji[3] = 'L');}
// Igor 27.11.2013 >>
  end;
end;

procedure TDlgDodajStoritev.KOLICINAExit(Sender: TObject);
var koliko,err:integer;
    Tekst : string;
begin
  val(kolicina.text,koliko,err);
  if err=0 then begin
    if koliko = 0 then begin
      if Prevedi_prm then
        Tekst := 'Odabrana kolièina usluge je " 0 ". Dali nastavim?'
      else
        Tekst := 'Izbrana kolièina storitve je " 0 ". Nadaljujem?';

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)<>mrYes then begin
        ActiveControl := KOLICINA;
        KOLICINA.SelectAll;
      end
      else
        znesek.text:=formatfloat('###,###,##0.00',FcenaZaVnos*koliko);
    end
    else if ((FKolicina>=0) AND (koliko < 0) AND (not PrivilegijOK)) OR
            ((FKolicina<0)  AND (koliko<FKolicina)) then begin
      if Prevedi_prm then
        Tekst := 'Negativna vrednost nije dozvoljena'
      else
        Tekst := 'Negativna vrednost ni dovoljena';

      MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbOK],0);
      ActiveControl := KOLICINA;
      KOLICINA.SelectAll;
    end
    else
      znesek.text:=formatfloat('###,###,##0.00',FcenaZaVnos*koliko);

  end
  else begin
    MessageDlg(PrevedenTekst('Vnešena kolièina ni ustrezna!'),mtError,[mbOk],0);
    ActiveControl:=KOLICINA;
    KOLICINA.SelectAll;
  end;
end;

procedure TDlgDodajStoritev.KOLICINAChange(Sender: TObject);
var koliko,err:integer;
begin
  val(kolicina.text,koliko,err);
  if err=0 then znesek.text:=formatfloat('###,###,##0.00',FcenaZaVnos*koliko);
end;

procedure TDlgDodajStoritev.CENAExit(Sender: TObject);
var koliko,err:integer;
    Tekst,locilo,cenatekst:string;
    ok:boolean;
begin
  val(cena.text,FCenaZaVnos,err);
  if err=0 then ok:=True
           else begin
              cenatekst:=cena.text;
              locilo:=copy(cenatekst,err,1);
              delete(cenatekst,err,1);
              if locilo='.' then insert(',',cenatekst,err)
                            else insert('.',cenatekst,err);
              ok:=False;
            end;

  if not ok then begin
    val(cenatekst,FCenaZaVnos,err);
    if err=0 then ok:=True;
  end;

  if ok then begin
    if FCenaZaVnos = 0 then begin
      if Prevedi_prm then
        Tekst := 'Odabrana cijena usluge je " 0 ". Dali nastavim?'
      else
        Tekst := 'Izbrana cena storitve je " 0 ". Nadaljujem?';

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)<>mrYes then begin
        ActiveControl:=CENA;
        CENA.SelectAll;
      end
      else begin
        val(kolicina.text,koliko,err);
        if err=0 then znesek.text:=formatfloat('###,###,##0.00',FcenaZaVnos*koliko);
      end
    end
    else if (FCenaZaVnos < 0) {and (not PrivilegijOK)} then begin
      if Prevedi_prm then
        Tekst := 'Negativna vrednost nije dozvoljena'
      else
        Tekst := 'Negativna vrednost ni dovoljena';

      MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbOK],0);
      ActiveControl:=CENA;
      CENA.SelectAll;
    end
    else begin
      val(kolicina.text,koliko,err);
      if err=0 then znesek.text:=formatfloat('###,###,##0.00',FcenaZaVnos*koliko);
    end;

  end
  else begin
    MessageDlg(PrevedenTekst('Vnešena cena ni ustrezna!'),mtError,[mbOk],0);
    ActiveControl:=CENA;
    CENA.SelectAll;
  end;
end;

procedure TDlgDodajStoritev.KOLICINAKeyPress(Sender: TObject;
  var Key: Char);
begin
  if key=#13 then begin
    key:=#0;
    if cena.enabled=true then activecontrol:=CENA
                         else activecontrol:=OBRACUN;
  end;
end;

procedure TDlgDodajStoritev.CENAKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then begin
    key:=#0;
    activecontrol:=OBRACUN;
  end;
end;

procedure TDlgDodajStoritev.OBRACUNKeyPress(Sender: TObject;
  var Key: Char);
begin
  if key=#13 then begin
    key:=#0;
    activecontrol:=BtnOK;
  end;
end;

procedure TDlgDodajStoritev.OblikaStorKeyPress(Sender: TObject;
  var Key: Char);
begin
  if key=#13 then begin
    key:=#0;
    if OblikaStor.ItemIndex=0 then activecontrol:=KOLICINA
                              else activecontrol:=edDatumDo;
  end;
end;

procedure TDlgDodajStoritev.OblikaStorChange(Sender: TObject);
begin
  if OblikaStor.ItemIndex=0 then begin
    edDatumOd.Visible := false;
    edDatumDo.Visible := false;
    Label9.Visible := false;
    Label10.Visible := false;
//    if not JeAuto then
    KOLICINA.Enabled := true;

    if (Curr_obroki <> '') AND (not JeAuto) then begin
      Label14.Visible := true;
      edDatum.Visible := true;
    end
    else begin
      Label14.Visible := false;
      edDatum.Visible := false;
    end;

  end
  else begin
    edDatumOd.Visible := true;
    edDatumDo.Visible := true;
    Label9.Visible := true;
    Label10.Visible := true;
    KOLICINA.Enabled := false;

    Label14.Visible := false;
    edDatum.Visible := false;
  end;


//    if Curr_obroki <> '' then begin
//      Label14.Visible := true;
//      edDatum.Visible := true;
//    end
//    else begin
//      Label14.Visible := false;
//      edDatum.Visible := false;
//    end;


end;

procedure TDlgDodajStoritev.edDatumDoExit(Sender: TObject);
var
  D1,D2 : TDateTime;
  Cen_AI,Oblika : integer;
  C : Double;
begin
  if ActiveControl=btnCancel then Exit;
  try
    D1 := Int(StrToDate(edDatumOd.Text));
    D2 := Int(StrToDate(edDatumDo.Text));

    if (D1<D2) AND
       (( (FVrstaStoritve=3) AND  (D2>DlgDodatneStoritve.DatBiva_od) ) OR
        ( (FVrstaStoritve<>3) AND (D2>=Date) )) AND
       (D2<=DlgDodatneStoritve.DatBiva_do) then begin
      FKolicina := Trunc(D2 - D1);
      kolicina.text := IntToStr(FKolicina);

      if FVrstaStoritve = Paketi then begin
        FcenaZaVnos := CenaStoritveNaDan_Paket(FPogodba, Tekociobrat,
                                               FVrstaStoritve, FstoritevId,
                                               TekocaValuta,
                                               D1, D2,
                                               Cen_AI, Oblika);
        cena.text:=formatfloat('###,###,##0.00',FcenaZaVnos);
        znesek.text:=formatfloat('###,###,##0.00',FcenaZaVnos*FKolicina);
      end;


//      C := CenaStoritveNaDan(FPogodba, Tekociobrat,
//                                               FVrstaStoritve, FstoritevId,
//                                               TekocaValuta,
//                                               D1, Cen_AI);
    end
    else begin
      activecontrol:=edDatumDo;
    end;
  except
    activecontrol:=edDatumDo;
  end;
end;

procedure TDlgDodajStoritev.edDatumExit(Sender: TObject);
var
  D : TDateTime;
  C : Double;
  Cen_AI : integer;
begin
  D := edDatum.Date;
  C := CenaStoritveNaDan(FPogodba, Tekociobrat,
                                           FVrstaStoritve, FstoritevId,
                                           TekocaValuta,
                                           D, Cen_AI);
  if C<>0 then begin
    FcenaZaVnos := C;
    cena.text:=formatfloat('###,###,##0.00',FcenaZaVnos);
    znesek.text:=formatfloat('###,###,##0.00',FcenaZaVnos*FKolicina);
  end;
end;

procedure TDlgDodajStoritev.edDatumOdExit(Sender: TObject);
var
  D1,D2 : TDateTime;
  Cen_AI,Oblika : integer;
  C : Double;
begin
  if ActiveControl=btnCancel then Exit;
  try
    D1 := Int(StrToDate(edDatumOd.Text));
    D2 := Int(StrToDate(edDatumDo.Text));

    if (D1<D2) AND (D1>=DatumObracuna) AND
       (( (FVrstaStoritve=3) AND  (D1>=DlgDodatneStoritve.DatBiva_od) AND  (D1<DlgDodatneStoritve.DatBiva_do) ) OR
        ( (FVrstaStoritve<>3) AND (D2>=Date) )) AND
       (D2<=DlgDodatneStoritve.DatBiva_do) then begin
      FKolicina := Trunc(D2 - D1);
      kolicina.text := IntToStr(FKolicina);

      if FVrstaStoritve = Paketi then begin
        FcenaZaVnos := CenaStoritveNaDan_Paket(FPogodba, Tekociobrat,
                                               FVrstaStoritve, FstoritevId,
                                               TekocaValuta,
                                               D1, D2,
                                               Cen_AI, Oblika);
        cena.text:=formatfloat('###,###,##0.00',FcenaZaVnos);
        znesek.text:=formatfloat('###,###,##0.00',FcenaZaVnos*FKolicina);
      end
      else begin

        C := CenaStoritveNaDan(FPogodba, Tekociobrat,
                                                 FVrstaStoritve, FstoritevId,
                                                 TekocaValuta,
                                                 D1, Cen_AI);
        if C<>0 then begin
          FcenaZaVnos := C;
          cena.text:=formatfloat('###,###,##0.00',FcenaZaVnos);
          znesek.text:=formatfloat('###,###,##0.00',FcenaZaVnos*FKolicina);
        end;
      end;
    end
    else begin
      activecontrol:=edDatumOd;
    end;
  except
    activecontrol:=edDatumOd;
  end;
end;

procedure TDlgDodajStoritev.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TDlgDodajStoritev.FormCreate(Sender: TObject);
begin
  if Prevedi_prm then begin
    OBRACUN.Items.Delete(1);
    OBRACUN.Items.Add('ODVOJENI RAÈUN');

    OblikaStor.Clear;
    OblikaStor.Items.Add('Kolièina');
    OblikaStor.Items.Add('Period');
  end;
end;

procedure TDlgDodajStoritev.edPopustExit(Sender: TObject);
var koliko,err:integer;
    Tekst,locilo,cenatekst:string;
    ok:boolean;
begin
  val(edPopust.text,FPopust,err);
  if err=0 then ok:=True
           else begin
              cenatekst:=edPopust.text;
              locilo:=copy(cenatekst,err,1);
              delete(cenatekst,err,1);
              if locilo='.' then insert(',',cenatekst,err)
                            else insert('.',cenatekst,err);
              ok:=False;
            end;

  if not ok then begin
    val(cenatekst,FPopust,err);
    if err=0 then ok:=True;
  end;

  if ok then begin
    val(kolicina.text,koliko,err);
    if err=0 then begin
      FcenaZaVnos := OsnCena * (100 - FPopust) / 100;
      cena.text:=formatfloat('###,###,##0.00',FcenaZaVnos);

      znesek.text:=formatfloat('###,###,##0.00',FcenaZaVnos*koliko);
    end;
  end
  else begin
    ActiveControl:=edPopust;
    edPopust.SelectAll;
  end;
end;

procedure TDlgDodajStoritev.edPopustKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra,VS:integer;
    naziv:string;
    odstotek:double;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              VS := FVrstaStoritve;
              if VS=Zdravstvo then VS:=Zdr_stor;

              if ListaPopustov_VS(TekociObrat,VS,sifra,naziv,odstotek) then begin
                FPopustID:=sifra;
                {Popust.text:=naziv;}
                FPopust:=odstotek;
                edPopust.text:= FormatFloat('##,###,##0.00',odstotek);
                edPopustExit(self);
              end;
            end;
    VK_Delete : begin
                  edPopust.text:='';
                  {Popust.text:='';}
                  FPopust:=0;
                  FPopustID:=0;
                  edPopust.text:='0';
                  edPopustExit(self);
                end;
  end;
end;

procedure TDlgDodajStoritev.StrMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;

              if Curr_Obroki <> '' then begin

                if ListaSTR_MEST_omeji(sifra,Naziv) then begin
                  FStrMesto := sifra;
                  StrM.Text := IntToStr(FStrMesto);
                  StrM_naziv.Text := naziv;

                  if FStrMesto<>0 then begin
                    if (Copy(Curr_Obroki,1,1)='1') then begin
                      Curr_Kol_Z := FKolicina;
                      Curr_SM_Z := FStrMesto;
                    end
                    else begin
                      Curr_Kol_Z:= 0;
                      Curr_SM_Z := 0;
                    end;

                    if (Copy(Curr_Obroki,2,1)='1') then begin
                      Curr_Kol_K := FKolicina;
                      Curr_SM_K := FStrMesto;
                    end
                    else begin
                      Curr_Kol_K:= 0;
                      Curr_SM_K := 0;
                    end;

                    if (Copy(Curr_Obroki,3,1)='1') then begin
                      Curr_Kol_V := FKolicina;
                      Curr_SM_V := FStrMesto;
                    end
                    else begin
                      Curr_Kol_V:= 0;
                      Curr_SM_V := 0;
                    end;
                  end;
                end;
              end

              else if ListaSTR_MEST_all(sifra,naziv) then begin
                FStrMesto := sifra;
                StrM.Text := IntToStr(FStrMesto);
                StrM_naziv.Text := naziv;
              end;
            end;
  end;
end;

procedure TDlgDodajStoritev.StrMExit(Sender: TObject);
var
  Tekst : string;
begin
  inherited;
  StrM_naziv.text:=NazivSTR_MEST(FStrMesto);
  if(StrM_naziv.text='')then begin
    if Prevedi_prm then
      Tekst := 'Troškovno mesto ne postoji!'
    else
      Tekst := 'Stroškovno mesto ne obstaja!';

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=StrM;
    StrM.SelectAll;
  end;

  if Curr_Obroki <> '' then begin
    if FStrMesto<>0 then begin
      if (Copy(Curr_Obroki,1,1)='1') then begin
        Curr_Kol_Z := FKolicina;
        Curr_SM_Z := FStrMesto;
      end
      else begin
        Curr_Kol_Z:= 0;
        Curr_SM_Z := 0;
      end;

      if (Copy(Curr_Obroki,2,1)='1') then begin
        Curr_Kol_K := FKolicina;
        Curr_SM_K := FStrMesto;
      end
      else begin
        Curr_Kol_K:= 0;
        Curr_SM_K := 0;
      end;

      if (Copy(Curr_Obroki,3,1)='1') then begin
        Curr_Kol_V := FKolicina;
        Curr_SM_V := FStrMesto;
      end
      else begin
        Curr_Kol_V:= 0;
        Curr_SM_V := 0;
      end;
    end;
  end;

end;

procedure TDlgDodajStoritev.StrMChange(Sender: TObject);
var sifra,err:integer;
begin
  inherited;
  Val(StrM.Text,sifra,err);
  if err=0 then begin
    FStrMesto := sifra;
    StrM_naziv.text:=NazivSTR_MEST(FStrMesto);
  end
  else
    StrM_naziv.text:='';
end;

function TDlgDodajStoritev.PodatkiOK : boolean;
begin
  Result := true;
  if (FStrMesto=0) then begin
    Result := false;
    if StrM.CanFocus then
      StrM.SetFocus;
  end
  else if (JeAuto OR (FCenaZaVnos*FKolicina<0)) AND ObveznaOpombaDS_prm AND (DlgDodajStoritev.edtOpomba.Text='') then begin
    Result := false;
    if edtOpomba.CanFocus then
      edtOpomba.SetFocus;
  end;

end;

procedure TDlgDodajStoritev.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if (FStrMesto=0) AND (ModalResult=mrOk) then begin
    CanClose := false;
    ActiveControl := StrM;
  end
//  else if (JeAuto OR (FCenaZaVnos*Koliko<0)) AND ObveznaOpombaDS_prm AND (DlgDodajStoritev.edtOpomba.Text='') AND (ModalResult=mrOk) then begin
//    CanClose := false;
//    ActiveControl := edtOpomba;
//  end;
  else
    CanClose := (ModalResult<>mrOk) OR (not Stop);
end;

function TdlgDodajStoritev.PodajDodStor(var Obrac,Oblik,SM, Kol : Integer;
                                        var Cen : double) : boolean;
begin

  Result := showmodal = mrOK;

  if Result then begin
    Obrac := NacObrac;
    Oblik := Oblika;
    SM := StrMesto;

    Kol := koliko;
    Cen := CenaZaVnos;
  end;
end;

end.
