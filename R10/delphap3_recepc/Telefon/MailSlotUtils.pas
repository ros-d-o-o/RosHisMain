unit MailSlotUtils;

interface
uses
  Windows,Variants;

type
  TMailSlot = class
  private
    FRacunalnik : string;
    FImeMS : string;
    FSlotH : THandle;
    FVelikost : Cardinal;
  public
    constructor Create(const Racunalnik,ImeMS:string;Velikost:Integer);
    function KreirajMS:Boolean;
    function Zapisi(var Sporocilo):Integer;
    function Precitaj(var Sporocilo):Integer;
  end;

implementation

constructor TMailSlot.Create(const Racunalnik,ImeMS:string;Velikost:Integer);
begin
  FRacunalnik := Racunalnik;
  FImeMS := ImeMS;
  FVelikost := Velikost;
end;

function TMailSlot.KreirajMS:Boolean;
var
  Ime : string;
begin
  Ime := '\\.\mailslot\'+FImeMS;
  FSlotH := CreateMailslot(PChar(Ime),FVelikost,0,nil);
  Result := FSlotH <> INVALID_HANDLE_VALUE;
end;

function TMailSlot.Zapisi(var Sporocilo):Integer;
var
  hFile : THandle;
  Writen : Cardinal;
  Ime : string;
begin
  Ime := '\\'+FRacunalnik+'\mailslot\'+FImeMS;
  hFile := CreateFile(PChar(Ime),GENERIC_WRITE,FILE_SHARE_READ, { required to write to a mailslot }
                      nil,OPEN_EXISTING,FILE_ATTRIBUTE_NORMAL,0);
  if hFile = INVALID_HANDLE_VALUE then
    begin
      Result := -1;
      Exit;
    end
  else
    begin
      if not WriteFile(hFile,Sporocilo,FVelikost,Writen,nil) then
        Result := -2
      else
        Result := Writen;
      CloseHandle(hFile);
    end;
end;

function TMailSlot.Precitaj(var Sporocilo):Integer;
var
  VelSpor,Readed:cardinal;
  NumSpor : Integer;
begin
  if not GetMailslotInfo(FSlotH,{ mailslot handle }
                         nil,     { no maximum message size }
                         VelSpor, { size of next message }
                         @NumSpor, { number of messages }
                         nil) then  { no read time-out }
    Result := -1
  else if VelSpor = MAILSLOT_NO_MESSAGE then
    Result := 0
  else if not ReadFile(FSlotH,Sporocilo,FVelikost,Readed,nil) then
    Result := -2
  else
    Result := Readed;
end;

end.


