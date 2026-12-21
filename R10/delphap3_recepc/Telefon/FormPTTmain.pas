unit FormPTTmain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TfrmPTTmain = class(TForm)
    lbl1: TLabel;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ObdelajSporocilo(Sender:TObject;const Sporocilo:string);
    procedure ObdelajTelefonskiKlic(Ekstenzija:Integer;Data:string);
    procedure ObdelajStaffCall(Ekstenzija:Integer;const Status:string);
  end;

var
  frmPTTmain: TfrmPTTmain;

implementation

uses DataPTT, AppGlob, CaracasUtils, IniFiles, DataAlcatel, Global_params;

{$R *.DFM}

procedure TfrmPTTmain.FormCreate(Sender: TObject);
var
  TipCentrale : string;
begin
  InicializirajGlobalneParametre;
  with TIniFile.Create(IniFileName) do
    begin
       KontrolaFirma_prm  := ReadString('PARAMETRI','KontrolaFirma','0') = '1';
       FirmaObrat := ReadInteger('PARAMETRI','FirmaObrat',1);

       TipCentrale := ReadString('PARAMETRI','TipCentrale','Caracas');
       if CompareStr(TipCentrale,'Caracas')=0 then
         begin
           Caracas := TCaracas.Create;
           Caracas.OnObdelajSporocilo := ObdelajSporocilo;
         end
       else if CompareStr(TipCentrale,'Alcatel')=0 then
         begin
           dmAlcatel := TdmAlcatel.Create(Application);
           dmAlcatel.InicializacijaIzIni(IniFileName);
           dmAlcatel.Zacni;
         end;
      Free;
    end;
  Width := 1;
  Height := 1;
end;

procedure TfrmPTTmain.ObdelajTelefonskiKlic(Ekstenzija:Integer;Data:string);
var
  Impulzi : Integer;
  KlicStevilka : string;
  DatumKlic,DatumKonca,Traja : TDateTime;
  UraZacetek,UraKonec : TDateTime;


procedure Razdeli(const Osnova:string;var X,Y,Z:Word);
begin
  X := StrToIntDef(System.Copy(Osnova,1,2),0);
  Y := StrToIntDef(System.Copy(Osnova,3,2),0);
  Z := StrToIntDef(System.Copy(Osnova,5,2),0);
end;

function DekodirajDatum(const DatumStr:string):TdateTime;
var
  Y,M,D : Word;
begin
  Razdeli(DatumStr,Y,M,D);
  Result := EncodeDate(2000+Y,M,D);
end;

function DekodirajUro(const UraStr:string):TdateTime;
var
  H,M,S : Word;
begin
  Razdeli(UraStr,H,M,S);
  Result := EncodeTime(H,M,S,0);
end;

begin
  try
    DatumKlic := DekodirajDatum(System.Copy(Data,5,6));
    DatumKonca := DatumKlic;
    UraZacetek := DekodirajUro(System.Copy(Data,11,6));
    UraKonec := DekodirajUro(System.Copy(Data,17,6));
    Impulzi := StrToInt(Trim(System.Copy(Data,37,5)));
    KlicStevilka := Trim(System.Copy(Data,42,16));
    Traja := UraKonec-UraZacetek;
    if Traja<0 then { cez polnoc }
      begin
        Traja := -Traja;
        DatumKonca := DatumKonca+1;
      end;
    dmPTT.VpisiPTTImpulze(Ekstenzija,Impulzi,0,KlicStevilka,
                          DatumKlic+UraZacetek,DatumKonca+UraKonec,Now,Traja);
  except
  end;
end;

procedure TfrmPTTmain.ObdelajStaffCall(Ekstenzija:Integer;const Status:string);
begin
  if StrToIntDef(Status,0)=1 then { clean }
    dmPTT.SprostiSobo(Ekstenzija,0);
end;

procedure TfrmPTTmain.ObdelajSporocilo(Sender:TObject;const Sporocilo:string);
var
  Koda,Ekstenzija:Integer;
  Data:string;
begin
  lbl1.Caption := System.Copy(Sporocilo,2,Length(Sporocilo)-2);
  if Caracas.DekodirajSporocilo(Sporocilo,Koda,Ekstenzija,Data) then
    begin
      if Koda=$11 then
        ObdelajTelefonskiKlic(Ekstenzija,Data)
      else if Koda=$13 then
        ObdelajStaffCall(Ekstenzija,Data);
    end;
  Application.ProcessMessages;
end;


end.
