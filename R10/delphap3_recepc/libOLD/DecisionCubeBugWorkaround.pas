unit DecisionCubeBugWorkaround;

interface

uses Windows,Variants, Mxarrays, IniFiles, AppGlob;

implementation

function GetAvailableMem: Integer;
const     //Int64
//  MaxInt: LongInt = High(Integer);
  MaxInt = High(Integer);
var
//  MemStats: TMemoryStatus;
//  Available: LongInt;//Int64;*)
  MemoryStatus: TMemoryStatus;
  AvailableMem: LongInt;
begin
  MemoryStatus.dwLength :=SizeOf(MemoryStatus);
  GlobalMemoryStatus(MemoryStatus);
  AvailableMem:= MemoryStatus.dwAvailPhys;
  if AvailableMem >= 0 then
     AvailableMem:= AvailableMem ;

  if AvailableMem < 0 then
     Result := MaxInt
  else
     Result := AvailableMem;

(*
  GlobalMemoryStatus(MemStats);
  if (MemStats.dwAvailPhys > MaxInt) or (Longint(MemStats.dwAvailPhys) = -1) then
    Available := MaxInt
  else
    Available := MemStats.dwAvailPhys;
  if (MemStats.dwAvailPageFile > MaxInt) or (Longint(MemStats.dwAvailPageFile) = -1) then
    Inc(Available, MaxInt div 2)
  else
    Inc(Available, MemStats.dwAvailPageFile div 2);
  if Available > MaxInt then
    Result := MaxInt
  else
    Result := Available;  *)

 // Result := 800000000;
 // Result := 800000;   še vedno OK
end;

procedure KontrolaMxarrays;
var
  IniFile:TIniFile;
begin
  if IniFileName<>'' then
    begin
      IniFile := TIniFile.Create(IniFileName);
      try
        if IniFile.ReadString('PARAMETRI','CHECK MEM DECISION CUBE','0') = '1' then
          Mxarrays.SetMemoryCapacity(GetAvailableMem);

      finally
        IniFile.Free;
      end;
    end;
end;

initialization
  KontrolaMxarrays;

end.
