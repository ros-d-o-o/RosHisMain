unit KDEKartica;
interface
uses
  SerijskaKomunikacija;

type
  TKDEKartica = class
  private
    FSK : TSK;
  public
    constructor Create;
    destructor Destroy;override;

    function Inicializacija(ComNum,Hitrost,DataBitov,StopBitov,Pariteta:Integer):Integer;
    function Finalizacija:Integer;
    function IzvediUkaz(const Ukaz:string;var Odgovor:string;Cakaj:Integer):Integer;

    function UkazInicializacija(var Odgovor:string):Integer;
    function UkazStatus(var Odgovor:string):Integer;
    function UkazEntry(var Odgovor:string):Integer;
    function UkazEjectFront(var Odgovor:string):Integer;
    function UkazEjectBack(var Odgovor:string):Integer;
    function UkazRetrieve(var Odgovor:string):Integer;
    function UkazRead(Trakovi:Char;var Odgovor:string):Integer;
    function UkazWrite(Trak:Char;const Podatki:string;var Odgovor:string):Integer;
    function UkazSetRetryCount(Stevilo:Integer;var Odgovor:string):Integer;

    { Osnovne funckije }
    function Precitaj(Trak:Integer;var Odgovor:string):Integer;
    function Zapisi(Trak:Integer;const Podatek:string):Integer;
    function Izvrzi:Integer;
  end;

var
  KDE:TKDEKartica;

implementation
uses
  OoMisc,Dialogs,Controls;

constructor TKDEKartica.Create;
begin
  FSK := TSK.Create(nil);
end;

destructor TKDEKartica.Destroy;
begin
  Finalizacija;
  FSK.Free;
end;

function TKDEKartica.Inicializacija(ComNum,Hitrost,DataBitov,StopBitov,Pariteta:Integer):Integer;
var
  Odgovor : string;
begin
  Result := FSK.Inicializacija(ComNum,Hitrost,DataBitov,StopBitov,Pariteta);
  if Result=0 then
    begin
      Result := UkazInicializacija(Odgovor);
      if (Result=0) and (Odgovor[1]='N') then
        Result := -1;
    end;
end;

function TKDEKartica.Finalizacija:Integer;
begin
  Result := FSK.Finalizacija;
end;

function TKDEKartica.IzvediUkaz(const Ukaz:string;var Odgovor:string;Cakaj:Integer):Integer;
var
  TimeOut  : Integer;
  ET       : EventTimer;
  Znak     : Char;
  Poskusov,PoskusovENQ : Integer;
  Potrditev : string;

function PrecitajOdgovor(var Odgovor:string):Integer;
var
  ETOdg : EventTimer;
  Znak  : Char;
begin
  Odgovor := '';
  { na prvi znak cakamo Cakaj sekund }
  NewTimer(ETOdg, Secs2Ticks(Cakaj));
  repeat
    Result := FSK.PrecitajZnak(Znak);
  until (Result >= 0) or TimerExpired(ETOdg);
  if Result<>0 then Exit; { napaka na komunikaciji }
  if Znak<>STX then { ni pravi znak }
    begin
      Result := -1; { napaka }
      Exit;
    end;
  { precitamo znake odgovora }
  repeat
    { ostale znake citamo v razmaku 20 ms }
    NewTimer(ETOdg, Timeout);
    repeat
      Result := FSK.PrecitajZnak(Znak);
    until (Result >= 0) or TimerExpired(ET);
    if (Result<>0) or (Znak=ETX) then Exit; { napaka ali konec }
    Odgovor := Odgovor+Znak;
  until False; { neskoncna zanka }
end;

begin
  Odgovor := '';
  TimeOut := 2;  { cca 20 ms }
  Potrditev := 'P'+System.COpy(Ukaz,2,2); { pricakovana potrditev }
  Poskusov := 5; { stevilo poskusov za posiljanje ukaza }
  repeat
    { izpraznimo sprejemni buffer }
    FSK.ComPort.FlushInBuffer;
    { posljemo ukaz }
    Result := FSK.PosljiNiz(STX+Ukaz+ETX);
    if Result<>0 then Exit; { napaka na komunikaciji }
    { pocakamo na potrditev sprejema (20 ms) }
    NewTimer(ET, Timeout);
    repeat
      Result := FSK.PrecitajZnak(Znak);
    until (Result >= 0) or TimerExpired(ET);
    if (Result<>0) or (Znak<>ACK) then { znak ni prisel ali napacen odgovor }
      begin
        Result := -1;
        Dec(Poskusov);
      end
    else { znak smo dobili }
      begin
        PoskusovENQ := 5;
        repeat
          { izpraznimo sprejemni buffer }
          FSK.ComPort.FlushInBuffer;
          { sprozimo izvedbo ukaza }
          FSK.PosljiNiz(ENQ);
          { pocakamo na odgovor }
          Result := PrecitajOdgovor(Odgovor);
          if (Length(Odgovor)<5) or (Result<>0) then { napaka pri citanju odgovora }
            begin
              if Result=0 then Result := -1; { popravimo status napake }
              Dec(PoskusovENQ);
            end;
        until (Result=0) or (PoskusovENQ<0);
        if PoskusovENQ<0 then
          begin
            Result := -1;  { napaka pri delu }
            Exit;
          end;
        { preverimo ali se odgovor zacne pravilno }
        if (Odgovor[1]='P') and (System.Copy(Odgovor,1,3)<>Potrditev) then
          begin
            if Result=0 then Result := -1; { popravimo status napake }
            Dec(Poskusov);
          end;
      end;
  until (Result=0) or (Poskusov<0);
  if Poskusov<0 then
    Result := -1;
end;

function TKDEKartica.UkazInicializacija(var Odgovor:string):Integer;
begin
  Result := IzvediUkaz('C0032400000000',Odgovor,10);
end;

function TKDEKartica.UkazStatus(var Odgovor:string):Integer;
begin
  Result := IzvediUkaz('C10',Odgovor,5);
end;

function TKDEKartica.UkazEntry(var Odgovor:string):Integer;
begin
  Result := IzvediUkaz('C20',Odgovor,10);
end;

function TKDEKartica.UkazSetRetryCount(Stevilo:Integer;var Odgovor:string):Integer;
begin
  Result := IzvediUkaz('C'#$3E+Chr(Ord('0')+Stevilo),Odgovor,10);
end;

function TKDEKartica.UkazEjectFront(var Odgovor:string):Integer;
begin
  Result := IzvediUkaz('C30',Odgovor,10);
end;

function TKDEKartica.UkazEjectBack(var Odgovor:string):Integer;
begin
  Result := IzvediUkaz('C31',Odgovor,10);
end;

function TKDEKartica.UkazRetrieve(var Odgovor:string):Integer;
begin
  Result := IzvediUkaz('C40',Odgovor,10);
end;

function TKDEKartica.UkazRead(Trakovi:Char;var Odgovor:string):Integer;
begin
  Result := IzvediUkaz('C6'+Trakovi,Odgovor,10);
end;

function TKDEKartica.UkazWrite(Trak:Char;const Podatki:string;var Odgovor:string):Integer;
begin
  Result := IzvediUkaz('C7'+Trak+Podatki,Odgovor,10);
end;

function TKDEKartica.Precitaj(Trak:Integer;var Odgovor:string):Integer;
var
  CTrak : Char;
begin
  CTrak := Chr(48+Trak);
  repeat
    Result := UkazRead(CTrak,Odgovor);
    if Result<>0 then Exit;
    if Odgovor[1]='P' then
      begin
        Odgovor := System.Copy(Odgovor,6,999);
        Exit;
      end
    else if Odgovor='N6'+CTrak+'02' then
      begin
        if MessageDlg('Vstavite kartico v èitalec !',mtConfirmation,
                      [mbOk, mbCancel], 0) <> mrOk then
         begin
           Result := -1;
           Exit;
         end;
      end;
  until False;
end;

function TKDEKartica.Zapisi(Trak:Integer;const Podatek:string):Integer;
var
  Odgovor : string;
  CTrak : Char;
begin
  CTrak := Chr(48+Trak);
  repeat
    Result := UkazWrite(CTrak,Podatek,Odgovor);
    if (Result<>0) or (Odgovor[1]='P') then Exit;
    if Odgovor='N7'+CTrak+'02' then
      begin
        if MessageDlg('Vstavite kartico v èitalec !',mtConfirmation,
                      [mbOk, mbCancel], 0) <> mrOk then
         begin
           Result := -1;
           Exit;
         end;
      end;
  until False;
end;

function TKDEKartica.Izvrzi:Integer;
var
  Odgovor : string;
begin
  Result := UkazEjectFront(Odgovor);
  if Result<>0 then
    Exit;
  if Odgovor[1]='N' then
    Result := -1;
end;

end.
