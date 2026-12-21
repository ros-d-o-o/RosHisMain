unit CaracasUtils;

interface
uses
  SerijskaKomunikacija,AdPort,Classes,Windows;

type
  TObdelajSporociloEvent = procedure(Sender:TObject;const Sporocilo:string) of object;

  TCaracas = class
  private
    FSK : TSK;
    FBCCActive : Boolean;
    { sprejem }
    FSporocilo : string; { prispelo sporocilo }
    FMaxPoskusov : Integer;
    FTOut : Integer;
    FEOTTrig : Word;
    FENQTrig : Word;
    FSTXTrig : Word;
    FETXTrig : Word;
    FRecState   : Integer;
    FOnObdelajSporocilo : TObdelajSporociloEvent;
    FVOddaji : Boolean;

    { oddaja }
    FLock: TRTLCriticalSection; { kriticna sekcija za zascito seznama }
    FUkazi : TStringList; { vrsta neobdelanih ukazov }
    FACKTrig : Word;
    FNCKTrig : Word;
    FSendRetries : Integer;
    FSendState : Integer;

    function Finalizacija:Integer;
    function IzracunajBCC(const Buff:string):Byte;
    { Izracuna BCC za kompletni paket. }
    procedure ComPortTriggerAvail(CP : TObject; Count : Word);
    procedure ComPortTriggerData(CP : TObject; TriggerHandle : Word);
    procedure ObdelajSporocilo;
    procedure LockList;
    procedure UnlockList;
  public
    constructor Create;
    destructor Destroy;override;
    function Inicializacija(ComNum,Hitrost,DataBitov,StopBitov,Pariteta:Integer):Integer;

    function PocakajInObdelajPrispeliZnak(Cakaj:Integer):AnsiChar;
    function ObdelajPrispeliZnak(Znak:AnsiChar):AnsiChar;
    { Reagiranje na prvi prispeli znak }
    { Odgovori:
      EOT,ENQ,ACK,NAK : sprejete (in obdelane) kode
      STX : sprejeto sporocilo
      'E' : napaka pri sprejemu sporocila
      '?' : nepricakovani znak
      }
    function PrecitajSporocilo:Boolean;
    function DekodirajSporocilo(const Spor:string;
                                var Koda,Ekstenzija:Integer;var Data:string):Boolean;
    function KodirajSporocilo(Koda,Ekstenzija:Integer;const Data:string):string;
    function PosljiSporocilo(const Buff:string):Boolean;

    { posamezni ukazi }
{0A}function Bind(Ready:Boolean):Boolean;
{0B}function DateTime(SystemID:Integer;DateTime:TDateTime):Boolean;
{0C}function SwitchRecordType(RecType:Integer;SwitchOn:Boolean):Boolean;
{01}function CheckIn(Ekstenzija,COS,CountryID:Integer;const GuestName:string):Boolean;
    function CheckOut(Ekstenzija,COS,CountryID:Integer;const GuestName:string):Boolean;
{02}function SwitchMsgWaitingLamp(Ekstenzija:Integer;SwitchOn:Boolean):Boolean;
{03}function WakeUp(Ekstenzija:Integer;DateTime:TDateTime;Accept:Boolean):Boolean;
{04}function Digifon(Ekstenzija:Integer;Beep:Boolean;const Spor:string):Boolean;
{05}function SwitchWakeUp(Ekstenzija:Integer;SwitchOn:Boolean):Boolean;
{06}function Divert(Ekstenzija,VirtNumber,ExtType:Integer;Create:Boolean):Boolean;
{07}function SwitchDND(Ekstenzija:Integer;SwitchOn:Boolean):Boolean;
{08}function CallInterrupt(Ekstenzija:Integer;WithSubExt:Boolean):Boolean;
{09}function CheckInOutEx(Ekstenzija,COS,CountryID,Status,SwapID,GuestNo,GroupNo,OldExt:Integer;
                          const GuestName:string):Boolean;
{21}function SetCOS(Ekstenzija,Status:Integer):Boolean;
    property BCCActive : Boolean read FBCCActive write FBCCActive;
    property Sporocilo : string read FSporocilo write FSporocilo; { prispelo sporocilo }
    property OnObdelajSporocilo : TObdelajSporociloEvent read FOnObdelajSporocilo write FOnObdelajSporocilo;
  end;

var
  Caracas : TCaracas;

implementation
uses
  SysUtils,AppGlob,OoMisc,Dialogs,Forms;

function Bool2Chr(Bool:Boolean):Char;
begin
  Result := Chr(Ord(Bool)+48);
end;

constructor TCaracas.Create;
begin
  FSK := TSK.Create(nil);
  FUkazi := TStringList.Create; { vrsta neobdelanih ukazov }
  InitializeCriticalSection(FLock);

  Inicializacija(1,9600,8,1,0);
  FMaxPoskusov := 3;
  FTOut := 100;
  FSK.ComPort.OnTriggerAvail := ComPortTriggerAvail;
  FSK.ComPort.OnTriggerData := ComPortTriggerData;
  FEOTTrig := FSK.ComPort.AddDataTrigger(EOT,False);
  FENQTrig := FSK.ComPort.AddDataTrigger(ENQ,False);
  FSTXTrig := FSK.ComPort.AddDataTrigger(STX,False);
end;

procedure TCaracas.LockList;
begin
  EnterCriticalSection(FLock);
end;

procedure TCaracas.UnlockList;
begin
  LeaveCriticalSection(FLock);
end;

procedure TCaracas.ComPortTriggerAvail(CP : TObject; Count : Word);
var
  I : Integer;
  Znak : AnsiChar;
begin
  for I:=1 to Count do
    begin
      Znak := FSK.ComPort.GetChar;
      if FRecState=1 then { cakamo na odgovor }
        FSporocilo := FSporocilo+Znak;
    end;
end;

procedure TCaracas.ComPortTriggerData(CP : TObject; TriggerHandle : Word);
var
  Znak : AnsiChar;

procedure NaslednjiUkaz;
begin
  FSK.ComPort.RemoveTrigger(FNCKTrig);
  FSK.ComPort.RemoveTrigger(FACKTrig);
  FSK.ComPort.PutChar(EOT);
  LockList;
  try
    FUkazi.Delete(0);
    FVOddaji := False;
  finally
    UnlockList;
  end;
end;

begin
  if TriggerHandle = FEOTTrig then
    { nic }
  else if TriggerHandle = FENQTrig then
    begin
      LockList;
      if not FVOddaji and (FUkazi.Count>0) then
        begin
          FSK.PosljiNiz(FUkazi[0]);
          FACKTrig := FSK.ComPort.AddDataTrigger(ACK,False);
          FNCKTrig := FSK.ComPort.AddDataTrigger(NCK,False);
          FSendRetries := 3;
          FVOddaji := True;
        end
      else
        FSK.ComPort.PutChar(EOT);
      UnlockList;
    end
  else if TriggerHandle = FNCKTrig then
    begin
      Dec(FSendRetries);
      if FSendRetries>0 then
        FSK.PosljiNiz(FUkazi[0]) { poskusimo znova }
      else
        NaslednjiUkaz; { preidemo na naslednji ukaz }
    end
  else if TriggerHandle = FACKTrig then
    begin
      NaslednjiUkaz; { preidemo na naslednji ukaz }
    end
  else if TriggerHandle = FSTXTrig then
    begin
      FSporocilo := '';
      FETXTrig := FSK.ComPort.AddDataTrigger(ETX,False);
      FRecState := 1;
    end
  else if TriggerHandle = FETXTrig then
    begin
      if FBCCActive then
        begin
          { .. precitamo znak s TimeOutom }
          if (FSK.PrecitajZnakTO(FTOut,Znak)<>0) or
             (IzracunajBCC(STX+FSporocilo+ETX)<>Ord(Znak)) then
            begin
              FSporocilo := '';
              FSK.ComPort.PutChar(NCK);
              Exit;
            end
        end;
      FRecState := 0;
      FSK.ComPort.RemoveTrigger(TriggerHandle);
      FSK.ComPort.PutChar(ACK);
      FSporocilo := FSporocilo+ETX;
      ObdelajSporocilo;
    end;
end;

destructor TCaracas.Destroy;
begin
  Finalizacija;
  FSK.Free;
  LockList;    // Make sure nobody else is inside the list.
  try
    FUkazi.Free;
    inherited Destroy;
  finally
    UnlockList;
    DeleteCriticalSection(FLock);
  end;
end;

function TCaracas.Inicializacija(ComNum,Hitrost,DataBitov,StopBitov,Pariteta:Integer):Integer;
begin
  Result := FSK.Inicializacija(ComNum,Hitrost,DataBitov,StopBitov,Pariteta);
end;

function TCaracas.Finalizacija:Integer;
begin
  Result := FSK.Finalizacija;
end;

function TCaracas.IzracunajBCC(const Buff:string):Byte;
{ Izracuna BCC za kompletni paket. }
var
  BCC : Byte;
  I : Integer;
begin
  BCC := 0;
  for I:=2 to Length(Buff) do
    BCC := BCC xor Ord(Buff[I]);
  Result := BCC;
end;

function TCaracas.ObdelajPrispeliZnak(Znak:AnsiChar):AnsiChar;
{ Reagiranje na prvi prispeli znak }
{ Odgovori:
  EOT,ENQ,ACK,NAK : sprejete (in obdelane) kode
  STX : sprejeto sporocilo
  'E' : napaka pri sprejemu sporocila
  '?' : nepricakovani znak
  'X' : napaka na komunikaciji
  'T' : Timeout
  }
begin
  Result := Znak;
  case Znak of
  EOT : ;  { zacetek inicializacije }
  ENQ : if FSK.PosljiNiz(EOT)<>0 then { inicializacija }
          Result := 'X';
  ACK : ;  { pozitiven odgovor }
  NCK : ;  { negativen odgovor }
  STX : if PrecitajSporocilo then { sporocilo }
          begin
            if FSK.PosljiNiz(ACK)<>0 then
              Result := 'X';
          end
        else
          begin
            if FSK.PosljiNiz(NCK)<>0 then
              Result := 'X'
            else
              Result := 'E'; { napaka pri sprejemu sporocila }
          end;
  else
    Result := '?'; { nepricakovani znak }
  end;
end;

function TCaracas.PocakajInObdelajPrispeliZnak(Cakaj:Integer):AnsiChar;
var
  Znak : AnsiChar;
begin
  if FSK.PrecitajZnakTO(Secs2Ticks(Cakaj),Znak)<>0 then
    Result := 'T'
  else
    Result := ObdelajPrispeliZnak(Znak);
end;

function TCaracas.PrecitajSporocilo:Boolean;
var
  Konec : Boolean;
  Znak  : AnsiChar;
begin
  Konec := False;
  Result := False; { po defoltu napaka }
  FSporocilo := '';
  repeat
    { precitamo znak s TimeOutom }
    if FSK.PrecitajZnakTO(FTOut,Znak)<>0 then
      ShowMessage('TO1'); // Exit;
    if Znak=ETX then
      begin
        if FBCCActive then
          begin
            { .. precitamo znak s TimeOutom }
            if FSK.PrecitajZnakTO(FTOut,Znak)<>0 then
               ShowMessage('TO'); // Exit;
            if IzracunajBCC(STX+FSporocilo+ETX)<>Ord(Znak) then
              ShowMessage('BCC'); // Exit; { napaka }
          end;
        Konec := True;
      end
    else
      FSporocilo := FSporocilo+Znak;
  until Konec;
  Result := True;
end;

function TCaracas.DekodirajSporocilo(const Spor:string;
                                     var Koda,Ekstenzija:Integer;var Data:string):Boolean;
begin
  Result := (Length(Spor)>=19) and (Spor[4]='1');
  if not Result then
    Exit;
  try
    Koda := StrToInt('$'+System.Copy(Spor,2,2));
    Ekstenzija := StrToInt(Trim(System.Copy(Spor,5,6)));
    Data := Trim(System.Copy(Spor,21,999));
  except
    Result := False;
  end;
end;

function TCaracas.KodirajSporocilo(Koda,Ekstenzija:Integer;const Data:string):string;
begin
  Result := IntToHex(Koda,2)+'1'+Pad(IntToStr(Ekstenzija),6)+
            '0000000000'+Data;
  {Result := IntToHex(Koda,2)+'1'+LeftPad(IntToStr(Ekstenzija),6)+
            '0000000000'+Data;}
end;

function TCaracas.PosljiSporocilo(const Buff:string):Boolean;
var
  Spor : string;
begin
  Spor := STX+Buff+ETX;
  if FBCCActive then
    Spor := Spor+Chr(IzracunajBCC(Spor));
  LockList;
  try
    FUkazi.Add(Spor);
  finally
    UnlockList;
  end;
  Result := True;
end;

{ posamezni ukazi }
function TCaracas.Bind(Ready:Boolean):Boolean;
begin
  Result := PosljiSporocilo(KodirajSporocilo($0A,0,Bool2Chr(Ready)));
end;

function TCaracas.DateTime(SystemID:Integer;DateTime:TdateTime):Boolean;
var
  Data : string;
  DOW : Integer;
begin
  DOW := DayOfWeek(DateTime);
  DOW := DOW+1;
  if DOW=8 then
    DOW:=1;
  Data := IntToZeroStr(SystemID,2)+'1'+FormatDateTime('yymmddhhnnss',DateTime)+
          IntToZeroStr(DOW,1);
  Result := PosljiSporocilo(KodirajSporocilo($0B,0,Data));
end;

function TCaracas.SwitchRecordType(RecType:Integer;SwitchOn:Boolean):Boolean;
begin
  Result := PosljiSporocilo(KodirajSporocilo($0C,0,IntToHex(RecType,2)+Bool2Chr(SwitchOn)));
end;

function TCaracas.CheckIn(Ekstenzija,COS,CountryID:Integer;const GuestName:string):Boolean;
begin
  Result := PosljiSporocilo(KodirajSporocilo($01,Ekstenzija,
                IntToZeroStr(COS,2)+'1'+IntToZeroStr(CountryID,2)+
                System.Copy(GuestName,1,40)));
end;

function TCaracas.CheckOut(Ekstenzija,COS,CountryID:Integer;const GuestName:string):Boolean;
begin
  Result := PosljiSporocilo(KodirajSporocilo($01,Ekstenzija,
                IntToZeroStr(COS,2)+'2'+IntToZeroStr(CountryID,2)+
                System.Copy(GuestName,1,40)));
end;

function TCaracas.SwitchMsgWaitingLamp(Ekstenzija:Integer;SwitchOn:Boolean):Boolean;
begin
  Result := PosljiSporocilo(KodirajSporocilo($02,Ekstenzija,Bool2Chr(SwitchOn)));
end;

function TCaracas.WakeUp(Ekstenzija:Integer;DateTime:TDateTime;Accept:Boolean):Boolean;
begin
  Result := PosljiSporocilo(KodirajSporocilo($03,Ekstenzija,
                 FormatDateTime('ddmmyyhhnn',DateTime)+Bool2Chr(Accept)));
end;

function TCaracas.Digifon(Ekstenzija:Integer;Beep:Boolean;const Spor:string):Boolean;
begin
  Result := PosljiSporocilo(KodirajSporocilo($04,Ekstenzija,Bool2Chr(Beep)+
                System.Copy(Spor,1,40)));
end;

function TCaracas.SwitchWakeUp(Ekstenzija:Integer;SwitchOn:Boolean):Boolean;
begin
  Result := PosljiSporocilo(KodirajSporocilo($05,Ekstenzija,Bool2Chr(SwitchOn)));
end;

function TCaracas.Divert(Ekstenzija,VirtNumber,ExtType:Integer;Create:Boolean):Boolean;
begin
  Result := PosljiSporocilo(KodirajSporocilo($06,Ekstenzija,
                            LeftPad(IntToStr(VirtNumber),6)+
                            Chr(48+ExtType)+Bool2Chr(Create)));
end;

function TCaracas.SwitchDND(Ekstenzija:Integer;SwitchOn:Boolean):Boolean;
begin
  Result := PosljiSporocilo(KodirajSporocilo($07,Ekstenzija,Bool2Chr(SwitchOn)));
end;

function TCaracas.CallInterrupt(Ekstenzija:Integer;WithSubExt:Boolean):Boolean;
begin
  Result := PosljiSporocilo(KodirajSporocilo($08,Ekstenzija,Bool2Chr(WithSubExt)));
end;

function TCaracas.CheckInOutEx(Ekstenzija,COS,CountryID,Status,SwapID,GuestNo,GroupNo,OldExt:Integer;
                               const GuestName:string):Boolean;
begin
  Result := PosljiSporocilo(KodirajSporocilo($09,Ekstenzija,
                IntToZeroStr(COS,2)+Chr(48+Status)+IntToZeroStr(CountryID,2)+
                LeftPad(System.Copy(GuestName,1,40),40)+
                Chr(48+SwapID)+LeftPad(IntToStr(GuestNo),10)+LeftPad(IntToStr(GroupNo),10)+
                LeftPad(IntToStr(OldExt),6)));
end;

function TCaracas.SetCOS(Ekstenzija,Status:Integer):Boolean;
begin
  Result := PosljiSporocilo(KodirajSporocilo($21,Ekstenzija,Chr(48+Status)));
end;


procedure TCaracas.ObdelajSporocilo;
begin
  if Assigned(OnObdelajSporocilo) then
    OnObdelajSporocilo(Self,FSporocilo);
end;

end.
