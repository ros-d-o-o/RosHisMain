unit FormListaGostov;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, FormSQL, Db, StdCtrls, Buttons, Grids, DBGrids, Mask, ExtCtrls, 
  ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  { element paketa - odbitek }
  TElPrijave = class
    P_ID : Integer;
    ImeG : String;
    D_DO : TDateTime;
    constructor Create(P:Integer; Ime:String; D:TDateTime);
  end;

type
  TfrmListaGostov = class(TfrmSQL)
    btnBrisanje: TSpeedButton;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    btnLista_KK: TSpeedButton;
    procedure btnSpremembaClick(Sender: TObject);
    procedure grdDblClick(Sender: TObject);
    procedure grdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnVsebinaGostaClick(Sender: TObject);
    procedure btnLista_KKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Function ListaGostovIzbira(Obrat : LongInt; var Prijava : LongInt) : Boolean;
    Function ListaGostovPrikaz(var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var drzava:integer;var spol:string):Boolean;
  end;

var
  frmListaGostov: TfrmListaGostov;
  SezPrijave : TList;

implementation

uses
  Global_params, DataGosti, DialogGosti, DataSQL, DataKronologija, Globals, 
  DialogDodatneStoritve, UnitListeREC, UnitPrevod, FormGosti_KK, UnitKonvertSQL, 
  FormZgodovinaGosta, Appglob, FormStylesRcp;

{$R *.DFM}

constructor TElPrijave.Create(P:Integer; Ime:String; D:TDateTime);
begin
  P_ID := P;
  ImeG := Ime;
  D_DO := D;
end;


Function TfrmListaGostov.ListaGostovIzbira(Obrat : LongInt; var Prijava : LongInt) : Boolean;
var Rezultat:Variant;
    Stavek : string;
    I : integer;
begin
  BitBtn2.Visible := false;
  BitBtn3.Visible := false;
  btnBrisanje.Visible := false;
  btnLista_KK.Visible := false;

  BitBtn1.Visible := false;
  btnOk.Visible := true;
  btnCancel.Visible := true;

  frmListaGostov.KeyPreview := true;
  frmListaGostov.PrikaziModalno := true;
  MultiSel := true;
//  frmListaGostov.grd.Options := frmListaGostov.grd.Options + [dgMultiSelect] - [dgRowSelect];

  if SAVA_Tocka_prm then
    Stavek := 'SELECT /*+ cursor_sharing_exact */ '+
                     'GOST.NAZIV Naziv, SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) PZ, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, '+
                     'DRZAVA.OZNAKA as Drzave, SUBSTR(TO_CHAR(PREMESTITEV.PROSTOR_ID),1,6) Soba, SUBSTR(PARTNER.NAZIV,1,30) Skupina, TRUNC(PRIJAVA.DAT_PRI) Prihod, PRIJAVA.DAT_ODH Odhod, '+
                     'GOST.SPOL, GOST.DAT_ROJSTVA as Rojen, GOST.OPOMBA, PRIJAVA.PRIJAVA_ID,GOST.GOST_ID '+
                'FROM PREMESTITEV, PRIJAVA, DRZAVA, STATUS_GOSTA, CRMRAZRED, GOST, PARTNER '+
               'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID AND '+
                    ' GOST.NIVO_CLANSTVA=CRMRAZRED.CRM_RAZRED_ID(+) AND '+
                    ' GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID AND '+
                    ' PRIJAVA.GOST_ID=GOST.GOST_ID(+) AND '+
                    ' PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+) AND '+
                    ' PREMESTITEV.STATUS=''A'' AND '+
                    ' PREMESTITEV.VRSTA_STORITVE=3 AND '+
                    ' PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND '+
                    ' PRIJAVA.PRIJAVLJEN=''D'' AND '+
                    ' PRIJAVA.OBRAT_ID='+IntToStr(Obrat)
  else if KontrolaZZZS_prm then
    Stavek := 'SELECT GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, '+
                     'DRZAVA.OZNAKA as Drzave, SUBSTR(TO_CHAR(PREMESTITEV.PROSTOR_ID),1,6) Soba, SUBSTR(PARTNER.NAZIV,1,30) Skupina, TRUNC(PRIJAVA.DAT_PRI) Prihod, PRIJAVA.DAT_ODH Odhod, '+
                     'GOST.SPOL, GOST.DAT_ROJSTVA as Rojen, case when coalesce(ZZZSSTEV,'' '')<>'' '' then ''DA'' end ZZZS, GOST.OPOMBA, PRIJAVA.PRIJAVA_ID,GOST.GOST_ID '+
                'FROM PREMESTITEV, PRIJAVA, DRZAVA, STATUS_GOSTA,  GOST, PARTNER '+
               'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID AND '+
                    ' GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID AND '+
                    ' PRIJAVA.GOST_ID=GOST.GOST_ID(+) AND '+
                    ' PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+) AND '+
                    ' PREMESTITEV.STATUS=''A'' AND '+
                    ' PREMESTITEV.VRSTA_STORITVE=3 AND '+
                    ' PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND '+
                    ' PRIJAVA.PRIJAVLJEN=''D'' AND '+
                    ' PRIJAVA.OBRAT_ID='+IntToStr(Obrat)
  else
    Stavek := 'SELECT GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, '+
                     'DRZAVA.OZNAKA as Drzave, SUBSTR(TO_CHAR(PREMESTITEV.PROSTOR_ID),1,6) Soba, SUBSTR(PARTNER.NAZIV,1,30) Skupina, TRUNC(PRIJAVA.DAT_PRI) Prihod, PRIJAVA.DAT_ODH Odhod, '+
                     'GOST.SPOL, GOST.DAT_ROJSTVA as Rojen, GOST.OPOMBA, PRIJAVA.PRIJAVA_ID,GOST.GOST_ID '+
                'FROM PREMESTITEV, PRIJAVA, DRZAVA, STATUS_GOSTA,  GOST, PARTNER '+
               'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID AND '+
                    ' GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID AND '+
                    ' PRIJAVA.GOST_ID=GOST.GOST_ID(+) AND '+
                    ' PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+) AND '+
                    ' PREMESTITEV.STATUS=''A'' AND '+
                    ' PREMESTITEV.VRSTA_STORITVE=3 AND '+
                    ' PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND '+
                    ' PRIJAVA.PRIJAVLJEN=''D'' AND '+
                    ' PRIJAVA.OBRAT_ID='+IntToStr(Obrat);

  if Izbira('Gostje','Prijava_id;Naziv','DBRECEPC',
           ['Naziv        ='+Stavek+';ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''$%'' ORDER BY GOST.NAZIV',
            'Tekst        ='+Stavek+';ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''%$%'' ORDER BY GOST.NAZIV',
            'Skupina      ='+Stavek+';ORDER BY PARTNER.NAZIV,GOST.NAZIV;AND PARTNER.NAZIV LIKE ''$%'' ORDER BY PARTNER.NAZIV,GOST.NAZIV'],
            Rezultat) then begin

     Prijava := SQL.FieldByName('PRIJAVA_ID').AsInteger;

     with grd, grd.datasource.dataset do begin
       if SelectedRows.Count > 1 then begin
         SezPrijave := TList.Create;
         for I:= 0 to SelectedRows.Count-1 do begin
           GotoBookmark(TBookmark(SelectedRows.items[i]));

           SezPrijave.Add(Pointer(TElPrijave.Create(SQL.FieldByName('PRIJAVA_ID').AsInteger,
                                                    SQL.FieldByName('NAZIV').AsString,
                                                    SQL.FieldByName('Odhod').AsDateTime)));

         end;
       end;
     end;

     result  :=True;
  end else begin
     result  :=False;
  end;

  SQL.Close;
//  frmListaGostov.grd.Options := frmListaGostov.grd.Options - [dgMultiSelect] + [dgRowSelect];
  MultiSel := false;
end;

Function TfrmListaGostov.ListaGostovPrikaz(var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var drzava:integer;var spol:string):Boolean;
var Rezultat:Variant;
    OK : boolean;
begin
  BitBtn2.Visible := true;
  BitBtn3.Visible := true;
  btnBrisanje.Visible := Glob_DeleteGost;
  btnBrisanje.Enabled := Glob_DeleteGost;
  btnLista_KK.Visible := Rez_KredKard_prm AND Glob_KK_Gost;

  BitBtn1.Visible := true;
  btnOk.Visible := false;
  btnCancel.Visible := false;

  if OmejitevIskanja_prm <> 0 then begin
    OmejiIzbor := true;
    OmejiIzborNaX := OmejitevIskanja_prm;
  end;

  frmListaGostov.KeyPreview := false;
  frmListaGostov.PrikaziModalno := true;

  if SAVA_Tocka_prm then
    OK := izbira('Gostje','Gost_id;Naziv;Naslov;Kraj;Rojen;Opomba;Drzava;Spol','DBRECEPC',
           ['Naziv        =SELECT /*+ cursor_sharing_exact */ '+
                          'GOST.NAZIV Naziv, SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) PZ, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, '+
                          'NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol,GOST_ID Gost_id, '+
                          'case when GOST.DEAKTIVACIJA<>0 then ''DEAKT'' when GOST.V_UPORABI<>1 then ''STOP'' end as STOP '+
                          'FROM GOST,STATUS_GOSTA,CRMRAZRED where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_CLANSTVA=CRMRAZRED.CRM_RAZRED_ID(+);ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''$%'' ORDER BY GOST.NAZIV',
            'Gost_id      =SELECT /*+ cursor_sharing_exact */ '+
                          'GOST_ID Gost_id, GOST.NAZIV Naziv, SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) PZ, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, '+
                          'NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol, '+
                          'case when GOST.DEAKTIVACIJA<>0 then ''DEAKT'' when GOST.V_UPORABI<>1 then ''STOP'' end as STOP '+
                          'FROM GOST,STATUS_GOSTA,CRMRAZRED where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_CLANSTVA=CRMRAZRED.CRM_RAZRED_ID(+);ORDER BY GOST_ID;AND GOST_ID LIKE ''$%'' ORDER BY GOST_ID',
            'Tekst        =SELECT /*+ cursor_sharing_exact */ '+
                          'GOST.NAZIV Naziv, SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) PZ, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, '+
                          'NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol,GOST_ID Gost_id, '+
                          'case when GOST.DEAKTIVACIJA<>0 then ''DEAKT'' when GOST.V_UPORABI<>1 then ''STOP'' end as STOP '+
                          'FROM GOST,STATUS_GOSTA,CRMRAZRED where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_CLANSTVA=CRMRAZRED.CRM_RAZRED_ID(+);ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''%$%'' ORDER BY GOST.NAZIV',
            'Pripadnost   =SELECT /*+ cursor_sharing_exact */ '+
                          'GOST.NAZIV Naziv, SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) PZ, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, PRIPADNOST Pripadnost, '+
                          'NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, DRZAVA_ID Drzava, SPOL Spol, GOST_ID Gost_id, '+
                          'case when GOST.DEAKTIVACIJA<>0 then ''DEAKT'' when GOST.V_UPORABI<>1 then ''STOP'' end as STOP '+
                          'FROM GOST,STATUS_GOSTA,CRMRAZRED where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_CLANSTVA=CRMRAZRED.CRM_RAZRED_ID(+);ORDER BY PRIPADNOST,GOST.NAZIV;AND PRIPADNOST LIKE ''$%'' ORDER BY PRIPADNOST,GOST.NAZIV'],
            Rezultat)
  else if MsSql then
    OK := izbira('Gostje','Gost_id;Naziv;Naslov;Kraj;Rojen;Opomba;Drzava;Spol','DBRECEPC',
           ['Naziv        =SELECT GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, case when coalesce(ZZZSSTEV,'' '')<>'' '' then ''DA'' end ZZZS, '+
                          'OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol,GOST_ID Gost_id, '+
                          'case when GOST.DEAKTIVACIJA<>0 then ''DEAKT'' when GOST.V_UPORABI<>1 then ''STOP'' end as STOP '+
                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID;ORDER BY GOST.NAZIV;AND PATINDEX (''%$%'',GOST.NAZIV)<>0 ORDER BY GOST.NAZIV',
//                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID;ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''$%'' ORDER BY GOST.NAZIV',
            'Tekst        =SELECT GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, case when coalesce(ZZZSSTEV,'' '')<>'' '' then ''DA'' end ZZZS, '+
                          'OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol,GOST_ID Gost_id, '+
                          'case when GOST.DEAKTIVACIJA<>0 then ''DEAKT'' when GOST.V_UPORABI<>1 then ''STOP'' end as STOP '+
                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID;ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''%$%'' ORDER BY GOST.NAZIV',
            'Pripadnost   =SELECT GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, PRIPADNOST Pripadnost, NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, case when coalesce(ZZZSSTEV,'' '')<>'' '' then ''DA'' end ZZZS, '+
                          'OPOMBA Opomba, DRZAVA_ID Drzava, SPOL Spol, GOST_ID Gost_id, '+
                          'case when GOST.DEAKTIVACIJA<>0 then ''DEAKT'' when GOST.V_UPORABI<>1 then ''STOP'' end as STOP '+
                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID;ORDER BY PRIPADNOST,GOST.NAZIV;AND PRIPADNOST LIKE ''$%'' ORDER BY PRIPADNOST,GOST.NAZIV',
            'Gost_id      =SELECT GOST_ID Gost_id, GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, case when coalesce(ZZZSSTEV,'' '')<>'' '' then ''DA'' end ZZZS, '+
                          'OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol, '+
                          'case when GOST.DEAKTIVACIJA<>0 then ''DEAKT'' when GOST.V_UPORABI<>1 then ''STOP'' end as STOP '+
                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID;ORDER BY GOST_ID;AND cast(GOST_ID as int) LIKE ''$%'' ORDER BY GOST_ID'],
            Rezultat)
  else
    OK := izbira('Gostje','Gost_id;Naziv;Naslov;Kraj;Rojen;Opomba;Drzava;Spol','DBRECEPC',
           ['Naziv        =SELECT GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol,GOST_ID Gost_id, '+
                          'case when STATUS_GOSTA.STATUS=''2'' then STATUS_GOSTA.STATUS else '''' end POZOR, '+
                          'case when GOST.DEAKTIVACIJA<>0 then ''DEAKT'' when GOST.V_UPORABI<>1 then ''STOP'' end as STOP '+
                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID;ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''$%'' ORDER BY GOST.NAZIV',
            'Tekst        =SELECT GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol,GOST_ID Gost_id, '+
                          'case when STATUS_GOSTA.STATUS=''2'' then STATUS_GOSTA.STATUS else '''' end POZOR, '+
                          'case when GOST.DEAKTIVACIJA<>0 then ''DEAKT'' when GOST.V_UPORABI<>1 then ''STOP'' end as STOP '+
                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID;ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''%$%'' ORDER BY GOST.NAZIV',
            'Pripadnost   =SELECT GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, PRIPADNOST Pripadnost, NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, DRZAVA_ID Drzava, SPOL Spol, GOST_ID Gost_id, '+
                          'case when STATUS_GOSTA.STATUS=''2'' then STATUS_GOSTA.STATUS else '''' end POZOR, '+
                          'case when GOST.DEAKTIVACIJA<>0 then ''DEAKT'' when GOST.V_UPORABI<>1 then ''STOP'' end as STOP '+
                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID;ORDER BY PRIPADNOST,GOST.NAZIV;AND PRIPADNOST LIKE ''$%'' ORDER BY PRIPADNOST,GOST.NAZIV',
            'Gost_id      =SELECT GOST_ID Gost_id, GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol, '+
                          'case when STATUS_GOSTA.STATUS=''2'' then STATUS_GOSTA.STATUS else '''' end POZOR, '+
                          'case when GOST.DEAKTIVACIJA<>0 then ''DEAKT'' when GOST.V_UPORABI<>1 then ''STOP'' end as STOP '+
                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID;ORDER BY GOST_ID;AND GOST_ID LIKE ''$%'' ORDER BY GOST_ID'],
            Rezultat);

  if OK then begin
     st_gosta:=Rezultat[0];
     naziv   :=Rezultat[1];
     naslov  :=Rezultat[2];
     kraj    :=Rezultat[3];
     rojen   :=Rezultat[4];
     Opomba  :=Rezultat[5];
     Drzava  :=Rezultat[6];
     spol    :=Rezultat[7];
     result  :=True;
  end else begin
     st_gosta:=0;
     naziv   :='';
     naslov  :='';
     kraj    :='';
     rojen   :='';
     Opomba  :='';
     Drzava  :=0;
     spol    :='';
     result  :=False;
  end;

  SQL.Close;
  OmejiIzbor := false;
end;


procedure TfrmListaGostov.btnLista_KKClick(Sender: TObject);
begin
  inherited;
  if btnLista_KK.Visible AND Glob_KK_Gost AND (SQL.FieldByName('GOST_ID').Value<>null) then begin

    try
      if frmGosti_KK = nil then begin
        frmGosti_KK:=TfrmGosti_KK.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGosti_KK');
        Prevedi_formo(16, frmGosti_KK);
      end;

      frmGosti_KK.ObdelajListoGostov_KK(SQL.FieldByName('GOST_ID').Value);
    finally
      frmGosti_KK.Free;
      frmGosti_KK:=Nil;
    end;

  end;
end;

procedure TfrmListaGostov.btnSpremembaClick(Sender: TObject);
begin
  inherited;

  if BitBtn2.Visible then begin
    dmGosti.aktivengost:= SQL.FieldByName('GOST_ID').Value;
    dmGosti.tblgosti.Close;
    dmGosti.tblgosti.Open;
    dlgGosti.IzPrijave := false;
    if DlgGosti.Spreminjanje then begin
      SQL.Close;
      SQL.Open;
      SQL.Locate('GOST_ID',dmGosti.aktivengost,[]);
    end;
  end;
end;

procedure TfrmListaGostov.btnVsebinaGostaClick(Sender: TObject);
var Obrat_save,Obrat : integer;
begin
  inherited;

  if BitBtn3.Visible then begin

    try
      if frmZgodovinaGosta = nil then begin
        frmZgodovinaGosta:=TfrmZgodovinaGosta.create(self);
        Prevedi_formo(18, frmZgodovinaGosta);
      end;

      frmZgodovinaGosta.ObdelajZgodovinoGosta(SQL.FieldByName('GOST_ID').Value);

    finally
      frmZgodovinaGosta.Free;
      frmZgodovinaGosta:=Nil;
    end;


 {   try
      if DlgDodatneStoritve = nil then begin
        DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
        Prevedi_formo(11, DlgDodatneStoritve);
      end;

      OmejiIzbor := false;
      Obrat_save := TekociObrat;
      if Recepcija_prm='HIT' then
        Obrat := TekociObrat
      else
        Obrat := 0;
      if ListaPrijavGosta(Obrat,SQL.FieldByName('GOST_ID').Value, Tekocaprijava,TekociObrat) then begin
        TekocaValuta:=VodilnaValuta_prm;
        DatumCenika  := DatumAktualnegaCenika(TekociObrat);
        DlgDodatneStoritve.IzpisDodatnih:=False;
        DlgDodatneStoritve.Showmodal;
      end;
      TekociObrat := Obrat_save;

      if OmejitevIskanja_prm <> 0 then begin
        OmejiIzbor := true;
        OmejiIzborNaX := OmejitevIskanja_prm;
      end;

    finally
      DlgDodatneStoritve.Free;
      DlgDodatneStoritve:=Nil;
    end; }
  end;
end;

procedure TfrmListaGostov.grdDblClick(Sender: TObject);
begin
//  inherited;
  btnSpremembaClick(Sender);
end;

procedure TfrmListaGostov.grdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  case Key of
    VK_F2 : begin
              btnSpremembaPrikazaClick(Self);
              Key := 0;
            end;
    VK_Delete : begin
                  Key := 0;
                  btnBrisanjeClick(Sender);
                end;
    VK_RETURN : if BitBtn2.Visible then begin
                  Key := 0;
                  btnSpremembaClick(Sender);
                end;
  end;
end;

procedure TfrmListaGostov.btnBrisanjeClick(Sender: TObject);
var
  OK : boolean;
  G_id : double;

  function GostJeProst : boolean;
  begin
    dmSQL.Query('select GOST_ID, ZZZSSTEV from GOST where GOST_ID = '+FloatToStr(SQL.FieldByName('GOST_ID').Value), 'dbRecepc');

    Result := not (dmSQL.Prazno OR
                   (dmSQL.SQL.FieldByName('GOST_ID').Value<>SQL.FieldByName('GOST_ID').Value) OR
                   (dmSQL.SQL.FieldByName('ZZZSSTEV').AsString <> '')
                   );
  end;

begin
  inherited;

  if not btnBrisanje.Enabled then Exit;

  OK := true;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from RCP0.prijava where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value) +
                  ' union '+
                  'select distinct GOST_ID from RCP0.RACUNI where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value) +
                  ' union '+
                  'select distinct gost_id from RCP0.rezerv_dolocila where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=SQL.FieldByName('GOST_ID').Value));
    except
    end;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from RCP1.prijava where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value) +
                  ' union '+
                  'select distinct GOST_ID from RCP1.RACUNI where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value) +
                  ' union '+
                  'select distinct gost_id from RCP1.rezerv_dolocila where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=SQL.FieldByName('GOST_ID').Value));
    except
    end;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from RCP2.prijava where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value) +
                  ' union '+
                  'select distinct GOST_ID from RCP2.RACUNI where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value) +
                  ' union '+
                  'select distinct gost_id from RCP2.rezerv_dolocila where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=SQL.FieldByName('GOST_ID').Value));
    except
    end;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from RCP3.prijava where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value) +
                  ' union '+
                  'select distinct GOST_ID from RCP3.RACUNI where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value) +
                  ' union '+
                  'select distinct gost_id from RCP3.rezerv_dolocila where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=SQL.FieldByName('GOST_ID').Value));
    except
    end;



  if OK then
    try
      dmSQL.Query('select distinct gost_id from ZDR0.OBRAVNAV where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=SQL.FieldByName('GOST_ID').Value));
    except
    end;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from ZDR1.OBRAVNAV where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=SQL.FieldByName('GOST_ID').Value));
    except
    end;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from ZDR2.OBRAVNAV where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=SQL.FieldByName('GOST_ID').Value));
    except
    end;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from ZDR3.OBRAVNAV where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=SQL.FieldByName('GOST_ID').Value));
    except
    end;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from ZDR0_W1.OBRAVNAV where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=SQL.FieldByName('GOST_ID').Value));
    except
    end;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from ZDR3_W1.OBRAVNAV where gost_id = '+FloatToStr(SQL.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=SQL.FieldByName('GOST_ID').Value));
    except
    end;

  if OK AND GostJeProst then begin
    if Application.MessageBox(PChar(PrevedenTekst('Potrdi brisanje podatkov o gostu iz arhiva!')),
                              PChar(PrevedenTekst('Brisanje')),
                              MB_ICONINFORMATION+MB_YESNO) = IDYES then begin

      dmSQL.Exec('delete GOST where GOST_ID = '+FloatToStr(SQL.FieldByName('GOST_ID').Value), 'dbRecepc');
      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'BRISANJE GOSTA  -G:'+FloatToStr(SQL.FieldByName('GOST_ID').Value)+' -'+SQL.FieldByName('NAZIV').AsString);

      if not SQL.FindNext then SQL.FindPrior;
      G_id := SQL.FieldByName('GOST_ID').Value;

      SQL.Close;
      SQL.Open;
      SQL.Locate('GOST_ID', G_id,[]);
    end;
  end
  else
    MessageDlg('Gost je aktiviran v prometnih datotekah. Brisanje ni dovoljeno!',mtWarning,[mbOk],0);

end;

end.



