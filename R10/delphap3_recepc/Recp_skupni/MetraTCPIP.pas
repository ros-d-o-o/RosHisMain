unit MetraTCPIP;

interface
  uses Windows,Variants, Classes, ScktComp;

type
  Tbrisikartico = function(CARD: ShortString; UPORABNIK: ShortString): boolean;
  Tnovakartica = function(POS: ShortString; USER: ShortString; ITEM: ShortString; CARD: ShortString; DATUMOD: ShortString; DATUMDO: ShortString; UPORABNIK: ShortString): boolean;
  Tinit = procedure;
  Tunici = procedure;

procedure MetraNovaKartica(StKart:string; D_od,D_do : TDateTime; ACC,oseba_id : integer);
procedure MetraBrisiKartico;


implementation

uses Messages, SysUtils, Dialogs, Forms, IniFiles,
     Graphics, StdCtrls, Global_params;


procedure MetraNovaKartica(StKart:string; D_od,D_do : TDateTime; ACC,oseba_id : integer);
var nit: Thandle;
  brisikartico: Tbrisikartico;
  novakartica: Tnovakartica;
  init: Tinit;
  unici: Tunici;
  test:String;
  StevKart : string;
begin

  nit := LoadLibrary(PCHAR(extractFilePath(Application.ExeName) + 'ticket_metra.dll'));
  if nit > 0 then begin
    @novakartica := GetprocAddress(nit, 'novakartica');
    @brisikartico := GetProcAddress(nit, 'brisikartico');
    @init := GetProcAddress(nit, 'init');
    @unici := GetProcAddress(nit, 'unici');
  end;

  init;

  if PrefixVCV_Metra_prm <> '' then
    StevKart := PrefixVCV_Metra_prm + StKart
  else
    StevKart := StKart;

  novakartica('1',IntToStr(UserVCV_Metra_prm {oseba_id}),IntToStr(ACC),StevKart,FormatDateTime('dd.mm.yyyy hh:nn',D_od),FormatDateTime('dd.mm.yyyy hh:nn',D_do),'');

  unici;
  //showmessage(test);
end;

procedure MetraBrisiKartico;
var nit: Thandle;
  brisikartico: Tbrisikartico;
  novakartica: Tnovakartica;
  init: Tinit;
  unici: Tunici;
  test:String;
begin

  nit := LoadLibrary(PCHAR(extractFilePath(Application.ExeName) + 'ticket_metra.dll'));
  if nit > 0 then begin
    @novakartica := GetprocAddress(nit, 'novakartica');
    @brisikartico := GetProcAddress(nit, 'brisikartico');
    @init := GetProcAddress(nit, 'init');
    @unici := GetProcAddress(nit, 'unici');
  end;

  init;

  brisikartico('0009000100020003',' testni uporabnik');
  unici;

end;

end.
