unit DataSobeRezervacije;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, Wwquery, Wwdatsrc, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmSobeRezervacije = class(TDataModule)
    dsSobeRezervacije: TwwDataSource;
    sqlSobeRezervacije: TFDQuery;
    sqlSobeRezervacijeNazivprostora: TStringField;
    sqlSobeRezervacijePROSTOR_ID: TFloatField;
    sqlSobeRezervacijeKOLIKO_OSEB: TFloatField;
    sqlSobeRezervacijeVRSTA_PROSTORA: TFloatField;
    sqlSobeRezervacijeREZERVACIJA_ID: TFloatField;
    sqlSobeRezervacijeDOLOCILO_ID: TFloatField;
    sqlSobeRezervacijeTIP_PROSTOR_ID: TFloatField;
    sqlSobeRezervacijeKORISTI_OSEB: TFloatField;
    sqlSobeRezervacijeDATUM_UPDATE: TDateTimeField;
    sqlSobeRezervacijeGOST_ID: TFloatField;
    sqlSobeRezervacijeNAZIV_OSEBA: TStringField;
    sqlSobeRez: TFDQuery;
    sqlSobeRezVRSTA_PROSTORA: TFloatField;
    sqlSobeRezTIP_PROSTOR_ID: TFloatField;
    sqlSobeRezPROSTOR_ID: TFloatField;
    sqlSobeRezKOLIKO_OSEB: TFloatField;
    sqlSobeRezFIKSIRANA: TFloatField;
    sqlSobeRezervacijeFIKSIRANA: TFloatField;
    procedure sqlSobeRezervacijeBeforeDelete(DataSet: TDataSet);
    procedure sqlSobeRezervacijeBeforeEdit(DataSet: TDataSet);
    procedure sqlSobeRezervacijeBeforePost(DataSet: TDataSet);
    procedure sqlSobeRezervacijeNewRecord(DataSet: TDataSet);
    procedure sqlSobeRezervacijeCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    FPrejsnjeStevOsebSobe : Integer;
  public
    { Public declarations }
    procedure PobrisiSobeDolocila(Rez,Dol:Integer);

    function SobaJeZeIzbrana(Rez,Dol,Soba:Integer):Boolean;

    function  OperacijaNadFizicnimiSobami(
                 Op:Integer;Rez,Dol,Obrat:Integer;
                 Zac,Kon:TDateTime;M_Z:Integer):Boolean;
    { Op: -1 poizvedba, 0 - sproscanje, 1 - zasedanje,
          2 - Potrjeno->Nepotrjeno, 3 - Nepotrjeno->Potrjeno }

    { !!! Vse naslednje procedure se nanasajo na tekoce dolocilo in
         tekoco sobo !!! }
    function  SobaJeProstaSQL(Zac,Kon:TDateTime;Koliko,M_Z:Integer):Boolean;
    procedure ZasediSoboSQL(Zac,Kon:TDateTime;Koliko,M_Z:Integer);
    procedure OdZasediSoboSQL(Zac,Kon:TDateTime;Koliko,M_Z:Integer);

    function  FizicneSobeProste(Zac,Kon:TDateTime):Boolean;
    procedure ZasediFizicneSobe(Zac,Kon:TDateTime;M_Z:Integer);
    procedure SpremembaStatusaFizicnihSob(NaPotrjeno:Boolean;Zac,Kon:TDateTime;M_Z:Integer);
    procedure OdZasediFizicneSobe(Zac,Kon:TDateTime;M_Z:Integer);

(*    procedure PodatkiOSobah(var StSob,StOseb:Integer);*)
  end;

var
  dmSobeRezervacije: TdmSobeRezervacije;

implementation

uses
  DataDolocila, FinGlob, DataRezervacije, RecpGlob, DataSQL, Global_params, 
  UnitListeREC, DataProstori, DataTipiProstorov, DataKronologija, AppGlob;

{$R *.DFM}

procedure TdmSobeRezervacije.PobrisiSobeDolocila(Rez,Dol:Integer);
{ delamo z glavno tabelo !!! zaradi rezervacij sob !!! }
begin
  dmSQL.Exec('DELETE FROM REZERV_PROSTORI WHERE REZERVACIJA_ID='+IntToStr(Rez)+
             ' AND DOLOCILO_ID='+IntToStr(Dol),sqlSobeRezervacije.ConnectionName);
end;

(*
procedure TdmSobeRezervacije.PodatkiOSobah(var StSob,StOseb:Integer);
begin
  StSob := 0;
  StOseb := 0;

  tblSobeRezervacije.DisableControls;
  tblSobeRezervacije.First;
  while not tblSobeRezervacije.EOF do
    begin
      Inc(StSob);
      StOseb := StOseb+tblSobeRezervacijeKOLIKO_OSEB.AsInteger;
      tblSobeRezervacije.Next;
    end;
  tblSobeRezervacije.EnableControls;
end;
*)

function TdmSobeRezervacije.OperacijaNadFizicnimiSobami(
                                Op:Integer;
                                Rez,Dol,Obrat:Integer;
                                Zac,Kon:TDateTime;
                                M_Z:Integer):Boolean;
{ Op: -1 poizvedba, 0 - sproscanje, 1 - zasedanje
       2 - Potrjeno->Nepotrjeno, 3 - Nepotrjeno->Potrjeno }
var
  Vrsta,Tip,Soba,Koliko:Integer;
  Napaka, Prosto_L,KolikoR,KolikoP : LongInt;
//{$IFDEF DEBUG}
//  OpStr : string;
//{$ENDIF}
begin
  with dmDolocila do
    begin
      sqlSobeRez.Close;
      sqlSobeRez.paramByName('Rez').AsInteger:=Rez;
      sqlSobeRez.paramByName('Dol').AsInteger:=Dol;
      sqlSobeRez.Open;

      Result := True;
      while Result and not sqlSobeRez.EOF do
        begin
          Vrsta  := sqlSobeRezVRSTA_PROSTORA.AsInteger;
          Tip    := sqlSobeRezTIP_PROSTOR_ID.AsInteger;
          Soba   := sqlSobeRezPROSTOR_ID.AsInteger;
          Koliko := sqlSobeRezKOLIKO_OSEB.AsInteger;
          if Op<0 then { poizvedovanje }
            Result := Invert_Prosto(
                          Obrat,Vrsta,Tip,Soba,
                          Zac,Kon,
                          1, { operacija zasedanja }
                          Koliko, { koliko oseb }
                          M_Z,
                          Napaka, Prosto_L)
          else if Op<2 then { zasedanje ali sproscanje }
            begin
              dmGlaveRezervacij.DolociKoliko(Koliko,KolikoR,KolikoP);
              Invert_Zasedi(Obrat,Vrsta,Tip,Soba,
                            Zac,Kon,
                            Op, { operacija zasedanja ali sproscanja }
                            KolikoR,KolikoP, { koliko oseb }
                            M_Z);
            end
          else { sprememba statusa }
            begin
              if Op=2 then { Potrjeno->Nepotrjeno }
                begin
                  KolikoR := Koliko;
                  KolikoP := -Koliko;
                end
              else  { Nepotrjeno->Potrjeno }
                begin
                  KolikoR := -Koliko;
                  KolikoP := Koliko;
                end;
              Invert_Zasedi(Obrat,Vrsta,Tip,Soba,
                            Zac,Kon,
                            1, { zmeraj operacija zasedanja }
                            KolikoR,KolikoP, { koliko oseb }
                            M_Z);
            end;
//{$IFDEF DEBUG}
//      if Op<0 then      OpStr := 'preverjanje'
//      else if Op=0 then OpStr := 'sprošèanje'
//      else if Op=1 then OpStr := 'zasedanje'
//      else if Op=2 then OpStr := 'odpotrditev'
//      else              OpStr := 'potrditev';
//      ShowMessage('Operacija '+OpStr+' sobe ('+IntToStr(Soba)+') '+#13#10+
//                  'v obdobju '+FormatDateTime('dd.mm.yyyy',Zac)+
//                  ' do '+FormatDateTime('dd.mm.yyyy',Kon)+#13#10+
//                  'za oseb '+IntToStr(Koliko)+' = '+IntToStr(Ord(Result)));
//{$ENDIF}
          if Result then
            sqlSobeRez.Next;
        end;
      sqlSobeRez.Close;
    end;
end;

function TdmSobeRezervacije.FizicneSobeProste(Zac,Kon:TDateTime):Boolean;
{ Vse se nanasa na tekoce dolocilo !!! }
begin
  with dmDolocila do
    Result := OperacijaNadFizicnimiSobami(-1,
                    tblDolocilaREZERVACIJA_ID.AsInteger,
                    tblDolocilaDOLOCILO_ID.AsInteger,
                    tblDolocilaOBRAT_ID.AsInteger,
                    Zac,Kon,0);
end;

procedure TdmSobeRezervacije.ZasediFizicneSobe(Zac,Kon:TDateTime;M_Z:Integer);
{ Vse se nanasa na tekoce dolocilo !!! }
begin
  with dmDolocila do
    OperacijaNadFizicnimiSobami(1,
                    tblDolocilaREZERVACIJA_ID.AsInteger,
                    tblDolocilaDOLOCILO_ID.AsInteger,
                    tblDolocilaOBRAT_ID.AsInteger,
                    Zac,Kon,M_Z);
end;

procedure TdmSobeRezervacije.OdZasediFizicneSobe(Zac,Kon:TDateTime;M_Z:Integer);
{ Vse se nanasa na tekoce dolocilo !!! }
begin
  with dmDolocila do
    OperacijaNadFizicnimiSobami(0,
                    tblDolocilaREZERVACIJA_ID.AsInteger,
                    tblDolocilaDOLOCILO_ID.AsInteger,
                    tblDolocilaOBRAT_ID.AsInteger,
                    Zac,Kon,M_Z);
end;

procedure TdmSobeRezervacije.SpremembaStatusaFizicnihSob(NaPotrjeno:Boolean;Zac,Kon:TDateTime;M_Z:Integer);
begin
  with dmDolocila do
    OperacijaNadFizicnimiSobami(2+Ord(NaPotrjeno),
                    tblDolocilaREZERVACIJA_ID.AsInteger,
                    tblDolocilaDOLOCILO_ID.AsInteger,
                    tblDolocilaOBRAT_ID.AsInteger,
                    Zac,Kon,M_Z);
end;

function TdmSobeRezervacije.SobaJeProstaSQL(Zac,Kon:TDateTime;
                                            Koliko,M_Z:Integer):Boolean;
{ Vse se nanasa na tekoce dolocilo !!! }
var
  Napaka, Prosto_L : LongInt;
begin
  with dmDolocila do
    begin
      Result := Invert_Prosto(tblDolocilaOBRAT_ID.AsInteger,
                              sqlSobeRezervacijeVRSTA_PROSTORA.AsInteger,
                              sqlSobeRezervacijeTIP_PROSTOR_ID.AsInteger,
                              sqlSobeRezervacijePROSTOR_ID.AsInteger, { stevilka sobe }
                              Zac,
                              Kon,
                              1, { operacija zasedanja }
                              Koliko, { koliko oseb }
                              M_Z,
                              Napaka, Prosto_L);
//{$IFDEF DEBUG}
//      ShowMessage('Preverjanje proste sobe ('+
//                  IntToStr(sqlSobeRezervacijePROSTOR_ID.AsInteger)+') '+#13#10+
//                  'v obdobju '+FormatDateTime('dd.mm.yyyy',Zac)+
//                  ' do '+FormatDateTime('dd.mm.yyyy',Kon)+#13#10+
//                  'za oseb '+IntToStr(Koliko)+' = '+IntToStr(Ord(Result)));
//{$ENDIF}
    end;
end;

procedure TdmSobeRezervacije.ZasediSoboSQL(Zac,Kon:TDateTime;
                                         Koliko,M_Z:Integer);
var
  KolikoR,KolikoP : LongInt;
begin
  with dmDolocila do
    begin
      if dmGlaveRezervacij.JeNapotnica AND (Zac<Date) then
        Exit;

      dmGlaveRezervacij.DolociKoliko(Koliko,KolikoR,KolikoP);
      Invert_Zasedi(tblDolocilaOBRAT_ID.AsInteger,
                    sqlSobeRezervacijeVRSTA_PROSTORA.AsInteger,
                    sqlSobeRezervacijeTIP_PROSTOR_ID.AsInteger,
                    sqlSobeRezervacijePROSTOR_ID.AsInteger, { stevilka sobe }
                    Zac,
                    Kon,
                    1, { operacija zasedanja }
                    KolikoR,KolikoP,
                    M_Z);
//{$IFDEF DEBUG}
//      ShowMessage('Zasedanje sobe ('+
//                  IntToStr(sqlSobeRezervacijePROSTOR_ID.AsInteger)+') '+#13#10+
//                  'v obdobju '+FormatDateTime('dd.mm.yyyy',Zac)+
//                  ' do '+FormatDateTime('dd.mm.yyyy',Kon)+#13#10+
//                  'za oseb '+IntToStr(Koliko));
//{$ENDIF}
    end;
end;

procedure TdmSobeRezervacije.OdZasediSoboSQL(Zac,Kon:TDateTime;
                                             Koliko,M_Z:Integer);
var
  KolikoR,KolikoP : LongInt;
begin
  with dmDolocila do
    begin
      if dmGlaveRezervacij.JeNapotnica AND (Zac<Date) then
        Exit;

      dmGlaveRezervacij.DolociKoliko(Koliko,KolikoR,KolikoP);
      Invert_Zasedi(tblDolocilaOBRAT_ID.AsInteger,
                    sqlSobeRezervacijeVRSTA_PROSTORA.AsInteger,
                    sqlSobeRezervacijeTIP_PROSTOR_ID.AsInteger,
                    sqlSobeRezervacijePROSTOR_ID.AsInteger, { stevilka sobe }
                    Zac,
                    Kon,
                    0, { operacija od odzasedanja }
                    KolikoR,KolikoP,
                    M_Z);
//{$IFDEF DEBUG}
//      ShowMessage('Sprošèanje sobe ('+
//                  IntToStr(sqlSobeRezervacijePROSTOR_ID.AsInteger)+') '+#13#10+
//                  'v obdobju '+FormatDateTime('dd.mm.yyyy',Zac)+
//                  ' do '+FormatDateTime('dd.mm.yyyy',Kon)+#13#10+
//                  'za oseb '+IntToStr(Koliko));
//{$ENDIF}
    end;
end;

function TdmSobeRezervacije.SobaJeZeIzbrana(Rez,Dol,Soba:Integer):Boolean;
begin
  dmSQL.Query('select PROSTOR_ID from REZERV_PROSTORI ' +
               'where PROSTOR_ID = '+IntToStr(Soba) +
                ' and REZERVACIJA_ID='+IntToStr(Rez)+
                ' and DOLOCILO_ID='+IntToStr(Dol),'dbRecepc');

  Result := (not dmSQL.Prazno) AND
            (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger = Soba);
end;

procedure TdmSobeRezervacije.sqlSobeRezervacijeBeforeDelete(
  DataSet: TDataSet);
begin
  { poazuriramo stevilo rezerviranih sob }
  with dmDolocila do begin
    if dmGlaveRezervacij.NiPonudba  AND (tblDolocilaVRSTA_PROSTORA.AsInteger=0) then
      OdZasediSoboSQL(tblDolocilaDATUM_ZAC.AsDateTime,
                      tblDolocilaDATUM_KON.AsDateTime,
                      sqlSobeRezervacijeKOLIKO_OSEB.AsInteger,
                      DolociM_Z);


    dmKronologija.VpisiKronologijo(tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     'BRISANJE SOBE REZERV.   - REZ:'+
                     IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                     IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' - '  + sqlSobeRezervacijeNAZIV_OSEBA.AsString+
                     ' soba:'+ IntToStr(sqlSobeRezervacijePROSTOR_ID.AsInteger));
  end;
end;

procedure TdmSobeRezervacije.sqlSobeRezervacijeBeforeEdit(
  DataSet: TDataSet);
begin
  FPrejsnjeStevOsebSobe := sqlSobeRezervacijeKOLIKO_OSEB.AsInteger;
end;

procedure TdmSobeRezervacije.sqlSobeRezervacijeBeforePost(
  DataSet: TDataSet);
var
  FSedanjeSteviloOseb, StOseb, M_Z : Integer;
begin
  { poazuriramo stevilo rezerviranih sob }
  if dmGlaveRezervacij.NiPonudba AND (dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger=0) then
    begin
      FSedanjeSteviloOseb := sqlSobeRezervacijeKOLIKO_OSEB.AsInteger;
      if FPrejsnjeStevOsebSobe<>FSedanjeSteviloOseb then
        with dmDolocila do begin
          M_Z := DolociM_Z;
          if FPrejsnjeStevOsebSobe>FSedanjeSteviloOseb then
            begin
              OdZasediSoboSQL(tblDolocilaDATUM_ZAC.AsDateTime,
                              tblDolocilaDATUM_KON.AsDateTime,
                              FPrejsnjeStevOsebSobe-FSedanjeSteviloOseb,
                              M_Z);
              FPrejsnjeStevOsebSobe := FSedanjeSteviloOseb;
            end
          else begin
            if sqlSobeRezervacije.State = dsInsert then begin
              StOseb := dmTipiProstorov.KapacitetaSobe(tblDolocilaVRSTA_PROSTORA.AsInteger,tblDolocilaTIP_PROSTORA.AsInteger);
              if StOseb>FSedanjeSteviloOseb-FPrejsnjeStevOsebSobe then
                StOseb := FSedanjeSteviloOseb-FPrejsnjeStevOsebSobe;
            end
            else
              StOseb := FSedanjeSteviloOseb-FPrejsnjeStevOsebSobe;

            if SobaJeProstaSQL(tblDolocilaDATUM_ZAC.AsDateTime,
                                  tblDolocilaDATUM_KON.AsDateTime,
                                  StOseb{FSedanjeSteviloOseb-FPrejsnjeStevOsebSobe},
                                  M_Z) then begin
              ZasediSoboSQL(tblDolocilaDATUM_ZAC.AsDateTime,
                            tblDolocilaDATUM_KON.AsDateTime,
                            FSedanjeSteviloOseb-FPrejsnjeStevOsebSobe,
                            M_Z);
              FPrejsnjeStevOsebSobe := FSedanjeSteviloOseb;
            end
            else
              Abort;
         { else
            begin
              if Prevedi_prm then
                SplosnaNapaka('Odabranog broja osoba nije moguèe rezervisati !')
              else
                SplosnaNapaka('Podanega števila oseb ni možno rezervirati !');
              Abort;
            end;}
          end;
        end;
    end;

    with dmDolocila do begin
      if sqlSobeRezervacije.State = dsInsert then
        dmKronologija.VpisiKronologijo(tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                         'VPIS SOBE REZERVACIJE   - REZ:'+
                         IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                         IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                         ' - '  + sqlSobeRezervacijeNAZIV_OSEBA.AsString+
                         ' soba:'+ IntToStr(sqlSobeRezervacijePROSTOR_ID.AsInteger))
      else
        dmKronologija.VpisiKronologijo(tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                         'SPREMEMBA SOBE REZERV.  - REZ:'+
                         IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                         IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                         ' - '  + sqlSobeRezervacijeNAZIV_OSEBA.AsString+
                         ' soba:'+ IntToStr(sqlSobeRezervacijePROSTOR_ID.AsInteger));
    end;
end;

procedure TdmSobeRezervacije.sqlSobeRezervacijeNewRecord(
  DataSet: TDataSet);
begin
  FPrejsnjeStevOsebSobe := 0;
end;

procedure TdmSobeRezervacije.sqlSobeRezervacijeCalcFields(
  DataSet: TDataSet);
begin
  sqlSobeRezervacijeNazivprostora.AsString :=  NazivTipaSobe(sqlSobeRezervacijeTIP_PROSTOR_ID.AsInteger);
end;

end.

