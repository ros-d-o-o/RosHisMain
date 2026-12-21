unit FormTerminiDragon;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, Buttons, ExtCtrls, wwdbdatetimepicker, Db,
  DBGrids, Service1,uServiceProvider, DBClient, XSBuiltIns, Provider, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmTerminiDragon = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Label1: TLabel;
    edDatumOd: TwwDBDateTimePicker;
    sqlRezerv_tran: TFDQuery;
    grdPodatki: TDBGrid;
    dsRezerv_tran: TDataSource;
    BitBtn2: TBitBtn;
    BitBtn1: TBitBtn;
    tblTime: TClientDataSet;
    dsTime: TDataSource;
    sqlTime: TFDQuery;
    pTime: TDataSetProvider;
    sqlRezerv_tranREZ_TRAN_ID: TFloatField;
    sqlRezerv_tranREZERVACIJA_ID: TFloatField;
    sqlRezerv_tranID_TRAN: TFloatField;
    sqlRezerv_tranID_ORG: TFloatField;
    sqlRezerv_tranDATUM_VPISA: TDateTimeField;
    sqlRezerv_tranID_CLIENT: TFloatField;
    sqlRezerv_tranVRSTA_STORITVE: TFloatField;
    sqlRezerv_tranSTORITEV_ID: TFloatField;
    sqlRezerv_tranNAZIV: TStringField;
    sqlRezerv_tranDATUM_ZAC: TDateTimeField;
    sqlRezerv_tranCENA: TFloatField;
    sqlRezerv_tranKOLICINA: TFloatField;
    sqlStoritev_tran: TFDQuery;
    sqlStoritev_tranVRSTA_STORITVE: TFloatField;
    sqlStoritev_tranSTORITEV_ID: TFloatField;
    sqlStoritev_tranNAZIV: TStringField;
    sqlStoritev_tranVEZNASIFRA_ID: TStringField;
    sqlStoritev_tranKOLICINA: TFloatField;
    sqlStoritev_tranCENA: TFloatField;
    sqlRezerv_tranID_PRICE: TFloatField;
    sqlRezerv_tranSUM_KOL: TFloatField;
    sqlStoritev_tranSUM_KOL: TFloatField;
    sqlTimeURA: TDateTimeField;
    sqlTimeKAPACITETA: TFloatField;
    sqlTimeKOLIKO: TFloatField;
    sqlTimeNOVO: TFloatField;
    tblTimeURA: TDateTimeField;
    tblTimeKAPACITETA: TFloatField;
    tblTimeKOLIKO: TFloatField;
    tblTimeNOVO: TFloatField;
    sqlTimeTIMETBL: TFloatField;
    tblTimeTIMETBL: TFloatField;
    sqlRezerv_tranID_TIMETABLE: TFloatField;
    BitBtn3: TBitBtn;
    procedure FormActivate(Sender: TObject);
    procedure grdPodatkiEnter(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure grdPodatkiDblClick(Sender: TObject);
    procedure grdPodatkiKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Private declarations }
    DatumUra, DatumVpisa : TDateTime;
    KolSpremembe : Integer;
    Nova : boolean;
    Cena_str : string;
    function Obdelaj_Pricelist : dragonData2;
//    function Obdelaj_Pricelist : dragonData4; //Marjan 13.07.2023
    function Obdelaj_FTermin : dragonData2;
    procedure PostaviPregled;
    procedure ZapisiRezervacijo(id_tran : integer);
    procedure SpremeniRezervacijo;
    function Obdelaj_FReservation : dragonData3;
    procedure Set_Reservation;
  public
    { Public declarations }
    function ObdelajDragonDodaj(Datum : TDateTime) : boolean;
    function ObdelajDragonSprememba(Koliko : integer) : boolean;
    function ObdelajDragonCancel : boolean;
  end;

var
  frmTerminiDragon: TfrmTerminiDragon;

implementation

uses Globals,UnitListeREC, Global_params, DataSQL, AppGlob, StrFunc, UnitPrevod,
  DataAIOsnovaSeqRCP, DataRezervacije;

{$R *.DFM}

procedure TfrmTerminiDragon.FormActivate(Sender: TObject);
begin
  ActiveControl := grdPodatki;
end;

function TfrmTerminiDragon.ObdelajDragonDodaj(Datum : TDateTime) : boolean;
begin
  Result := false;
  DatumUra := Datum;
  KolSpremembe := 0;
  Nova := true;

  if (DatumUra = EncodeDate(1899,12,30)) OR
     (Int(DatumUra) = 0) then
    edDatumOd.Date := date
  else
    edDatumOd.Date := DatumUra;


  sqlStoritev_tran.Close;
  sqlStoritev_tran.paramByName('Rez').AsInteger:=dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
  sqlStoritev_tran.Open;

  if (not (frmTerminiDragon.sqlStoritev_tran.Eof AND frmTerminiDragon.sqlStoritev_tran.Bof)) AND
     (sqlStoritev_tranKOLICINA.AsInteger>0) then begin

    PostaviPregled;
    {if not ((DatumUra = EncodeDate(1899,12,30)) OR
           (Int(DatumUra) = 0)) then
      sqlZdravniki.Locate('DATUM_URA',DatumUra,[]);
  }

    if ShowModal = mrOK then begin
      ZapisiRezervacijo(0);
    //  DatumUra := sqlZdravnikiDATUM_URA.AsDateTime;
      Result := true;
    end;
  end;
end;

function TfrmTerminiDragon.ObdelajDragonSprememba(Koliko : integer) : boolean;
begin
  Result := false;

  sqlStoritev_tran.Close;
  sqlStoritev_tran.paramByName('Rez').AsInteger:=dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
  sqlStoritev_tran.Open;

  DatumUra := sqlRezerv_tranDATUM_ZAC.AsDateTime;
  KolSpremembe := Koliko;
  Nova := false;

  edDatumOd.Date := Int(DatumUra);

//  if (not (frmTerminiDragon.sqlStoritev_tran.Eof AND frmTerminiDragon.sqlStoritev_tran.Bof)) AND
//     (sqlStoritev_tranKOLICINA.AsInteger>0) then begin
//  if Koliko<>0 then begin

    PostaviPregled;
    tblTime.Locate('URA',DatumUra,[]);

    if ShowModal = mrOK then begin
      SpremeniRezervacijo;
      Result := true;
    end;
//  end;
end;

function TfrmTerminiDragon.ObdelajDragonCancel : boolean;
var
  OK : boolean;
  Podatki : DragonData;
  Rezervacija : reservation;
  Rezultat : byte;
  FOdgovor : DragonCancelReservationResult;
begin
  Result := false;

// Igor zaèasno odmaknjeno 20.01.2020
//  try
//    OK := false;
//    repeat
//      Podatki := DragonData.Create;
//      Rezervacija := reservation.Create;
//      Rezervacija.id_tran := sqlRezerv_tranID_TRAN.AsInteger;
//      Rezervacija.id_org := Dragon_org_prm;
//      Podatki.reservation := Rezervacija;
//
//      Fodgovor:=GetService1Soap.DragonCancelReservation(Podatki);
//      rezultat := Fodgovor.reservation.result;
//      if rezultat = 0 then begin
//        OK := true;
//
//        dmSQL.Exec('delete REZERV_TRAN where REZERVACIJA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger), 'dbRecepc');
//
//(*
//        dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
//                         'DRAGON BRISANJE  - REZ:'+
//                         IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
//                         ' - '  +dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString);
//
//
//
//        ID_tran := Fodgovor.reservation.id_tran;
//        if (ID_tran<>0) {AND (sqlRezerv_tranID_TRAN.AsInteger = 0)} then begin
//          dmSQL.Exec('update REZERV_TRAN set STATUS=''S'''+
//                     ' where REZERVACIJA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger), 'dbRecepc');
//        end;  *)
//
//      end
//      else
//        OK := false;
//
//      if not OK then
//        OK := MessageDlg(PrevedenTekst('Pri povezavi je prišlo do napake! ')+IntToStr(Fodgovor.reservation.result)+#13#13+
//                         PrevedenTekst('Ali ponovim postopek?'),mtWarning,[mbYes,mbNo],0)=mrNo;
//    until OK;
//
//    Result := OK;
//  finally
//    Fodgovor.Free;
//  end;
end;

procedure TfrmTerminiDragon.grdPodatkiEnter(Sender: TObject);
begin
  {PostaviPregled;}
end;


//function TfrmTerminiDragon.Obdelaj_Pricelist : dragonData4; //Marjan 13.07.2023
function TfrmTerminiDragon.Obdelaj_Pricelist : dragonData2;
var
  podatki : dragonData4;
  pl : pricelist2;
begin
//  podatki := dragonData4.create;
//
//  pl := pricelist2.Create;
//  pl.id_org := Dragon_org_prm;
//  pl.id_svc := Dragon_svc_prm;
//  pl.date_svc := FormatDateTime('yyyymmddhhnnss',DatumUra);
//
//  podatki.pricelist := pl;
//  Result := podatki;
end;

procedure TfrmTerminiDragon.BitBtn3Click(Sender: TObject);
var
 Fodgovor : DragonGetPricelistResult;
// Podatki : dragonData4; // Marjan 13.07.2023
 Podatki : dragonData2;
Begin
  Podatki := Obdelaj_Pricelist;
  Fodgovor:=uServiceProvider.ClientSvc.Service.DragonGetPricelist(Podatki);
end;

procedure TfrmTerminiDragon.edDatumOdExit(Sender: TObject);
begin
  DatumUra := edDatumOd.date;
  PostaviPregled;
end;

procedure TfrmTerminiDragon.grdPodatkiDblClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TfrmTerminiDragon.grdPodatkiKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key=VK_RETURN then
    ModalResult := mrOk;
end;

function TfrmTerminiDragon.Obdelaj_FTermin : dragonData2;
var podatki : dragonData2;
var tt : timetable;
begin

//  podatki := dragonData2.create;
//
//  tt := timetable.Create;
//  tt.id_org := Dragon_org_prm;
//  tt.id_svc := Dragon_svc_prm;
//  tt.id_svcevent := Dragon_svcevent_prm;
//  tt.date_ttbl := FormatDateTime('yyyymmddhhnnss',DatumUra);
//
//  podatki.timetable := tt;
//  Result := podatki;
  {
  Result.timetable.id_org := 90;
  Result.timetable.id_svc := 2;
  Result.timetable.id_svcevent := 1;
  Result.timetable.date_ttbl := FormatDateTime('yyyymmdd',Date);
  }
end;

procedure TfrmTerminiDragon.PostaviPregled;
var
 Fodgovor : DragonGetTimeTableResult;
 Fnapaka : string;
 Iti : integer;
 Opis, Stavek : string;
 OK : boolean;
 Podatki : DragonData2;
 rezultat : Byte;
Begin
//  try
//    tblTime.Close;
//    tblTime.Open;
//    tblTime.Delete;      { !!!!! }
//
//
//    OK := false;
//    repeat
//      Podatki := Obdelaj_FTermin;
//      Fodgovor:=GetService1Soap.DragonGetTimeTable(Podatki);
//      rezultat := Fodgovor.timetable.result;
//      if Length(Fodgovor.timetable.detail_tt) > 0 then begin
//        OK := true;
//
//        for Iti := 0 to Length(Fodgovor.timetable.detail_tt) - 1 do begin
//          tblTime.Append;
//          // tblTimeid_timetbl.AsInteger := id_timetbl   ???
//          tblTimeTIMETBL.AsInteger := Fodgovor.timetable.detail_tt[Iti].id_timetbl;
//          tblTimeURA.AsDateTime := Str2DateTime(IntToStr(Fodgovor.timetable.detail_tt[Iti].hour), 'yyyymmddhhnnssmss');
//          tblTimeKAPACITETA.AsInteger := StrToInt(Fodgovor.timetable.detail_tt[Iti].free_qty.DecimalString);
//          if (not Nova{KolSpremembe<>0}) AND (tblTimeURA.AsDateTime=DatumUra) then
//            tblTimeKOLIKO.AsInteger := KolSpremembe
//          else
//            tblTimeKOLIKO.AsInteger := sqlStoritev_tranKOLICINA.AsInteger;
//          tblTimeNOVO.AsInteger := tblTimeKAPACITETA.AsInteger - tblTimeKOLIKO.AsInteger;
//        end;
//      end
//      else
//        OK := false;
//
//      if not OK then
//        OK := MessageDlg(PrevedenTekst('Pri povezavi je prišlo do napake! ')+IntToStr(Fodgovor.timetable.result)+#13#13+
//                         PrevedenTekst('Ali ponovim postopek?'),mtWarning,[mbYes,mbNo],0)=mrNo;
//    until OK;
//
//  finally
//    Fodgovor.Free;
//  end;

end;


function TfrmTerminiDragon.Obdelaj_FReservation : dragonData3;
var podatki : dragonData3;
//var rr : reservation2;
var rr : reservation4;
//I 19.12.    dd : reservation_detail;
    dd : reservation_detail2;
    tempRezDetail : array_of_reservation_detail;
//I 19.12.    tempRezDetail : array_of_reservation_detail2;
    stevec : integer;
begin
//I 19.12.   zaèasno odmalnjeno
//  sqlRezerv_tran.first;
//
//  podatki := dragonData3.create;
//
//  rr := reservation4.Create;
//  rr.id_tran := sqlRezerv_tranID_TRAN.AsInteger;
//  rr.id_org := Dragon_org_prm;
//  rr.date := FormatDateTime('YYYYMMDDHHMMSS',sqlRezerv_tranDATUM_VPISA.AsDateTime);
//  rr.id_client := Dragon_client_prm;  //ali partner_id???
//  rr.note := dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString;
//  stevec := 0;
//
//  SetLength(tempRezDetail, sqlRezerv_tran.RecordCount);
//  while not sqlRezerv_tran.Eof do begin
//    dd := reservation_detail2.Create;
//
//    dd.id_svc := Dragon_svc_prm;
//    dd.id_svcevent := Dragon_svcevent_prm;
//    //dd.id_timetable := ???
//    //dd.id_price := 100;  ???
//    dd.id_price := sqlRezerv_tranID_PRICE.AsInteger;
//    dd.id_timetable := sqlRezerv_tranID_TIMETABLE.AsInteger;
//    dd.date_svc := FormatDateTime('YYYYMMDDHHMMSS', sqlRezerv_tranDATUM_ZAC.AsDateTime);
//    dd.qty := TXSDecimal.Create;
//    dd.qty.DecimalString := IntToStr(sqlRezerv_tranKOLICINA.AsInteger);
//    tempRezDetail[stevec] := dd;
//    stevec := stevec + 1;
//
//    sqlRezerv_tran.Next;
//  end;
//  rr.reservation_detail := tempRezDetail;
//  podatki.reservation := rr;
//  Result := podatki;
end;

procedure TfrmTerminiDragon.Set_Reservation;
var
 Fodgovor : DragonSetReservationResult;
 Fnapaka : string;
 ID_tran : integer;
 Opis, Stavek : string;
 OK : boolean;
 Podatki : DragonData3;
 rezultat : Byte;
Begin
//  try
//    OK := false;
//    repeat
//      Podatki := Obdelaj_FReservation;
//      Fodgovor:=GetService1Soap.DragonSetReservation(Podatki);
//      rezultat := Fodgovor.reservation.result;
//      if rezultat = 0 then begin
//        OK := true;
//        ID_tran := Fodgovor.reservation.id_tran; {vrnjena številka}
//        if (ID_tran<>0) {AND (sqlRezerv_tranID_TRAN.AsInteger = 0)} then begin
//          dmSQL.Exec('update REZERV_TRAN set ID_TRAN='+IntToStr(ID_tran)+
//                     ' where REZERVACIJA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger), 'dbRecepc');
//        end;
//
//      end
//      else
//        OK := false;
//
//      if not OK then
//        OK := MessageDlg(PrevedenTekst('Pri povezavi je prišlo do napake! ')+IntToStr(Fodgovor.reservation.result)+#13#13+
//                         PrevedenTekst('Ali ponovim postopek?'),mtWarning,[mbYes,mbNo],0)=mrNo;
//    until OK;
//
//  finally
//    Fodgovor.Free;
//  end;

end;


procedure TfrmTerminiDragon.ZapisiRezervacijo(id_tran : integer);
var
  RezTranID : Integer;
begin
  DatumVpisa := Now;

  while not sqlStoritev_tran.eof do begin

    RezTranID := dmAIOsnovaSeqRCP.NovaSifra('REZ_TRAN_ID');

    str(sqlStoritev_tranCENA.AsFloat: 13: 2, Cena_str);

    dmSQL.Exec(
      'INSERT INTO REZERV_TRAN ( REZ_TRAN_ID, REZERVACIJA_ID, ID_TRAN, ID_ORG, DATUM_VPISA, '+
                                'ID_CLIENT, ID_PRICE, VRSTA_STORITVE, STORITEV_ID, '+
                                'ID_TIMETABLE, DATUM_ZAC, CENA, KOLICINA ) ' +
      'VALUES (' + IntToStr(RezTranID) + ',' +
                   IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger) + ',' +
                   IntToStr(id_tran) + ',' +
                   IntToStr(Dragon_org_prm) + ',' +
                   FormatSQLDateTime(DatumVpisa) + ',' +
                   IntToStr(0) + ',' +
                   sqlStoritev_tranVEZNASIFRA_ID.AsString + ',' +
                   IntToStr(sqlStoritev_tranVRSTA_STORITVE.AsInteger) + ',' +
                   IntToStr(sqlStoritev_tranSTORITEV_ID.AsInteger) + ',' +
                   IntToStr(tblTimeTIMETBL.AsInteger) + ',' +
                   FormatSQLDateTime(tblTimeURA.AsDateTime) + ',' +
                   Cena_str + ',' +
                   IntToStr(sqlStoritev_tranKOLICINA.AsInteger) +
      ')', 'DBRECEPC');

    sqlStoritev_tran.Next;
  end;

  frmTerminiDragon.sqlRezerv_tran.Close;
  frmTerminiDragon.sqlRezerv_tran.paramByName('Rez').AsInteger:=dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
  frmTerminiDragon.sqlRezerv_tran.Open;

  Set_Reservation;

end;

procedure TfrmTerminiDragon.SpremeniRezervacijo;
var
 ID_tran : integer;
begin
  ID_tran := sqlRezerv_tranID_TRAN.AsInteger;

  dmSQL.Exec('update REZERV_TRAN set REZERVACIJA_ID=-'+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
             ' where REZERVACIJA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger), 'dbRecepc');

//  if ObdelajDragonCancel then
    ZapisiRezervacijo(ID_tran);
end;


end.
