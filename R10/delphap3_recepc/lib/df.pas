unit df;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  CPort, ExtCtrls,inifiles;

type
  Tplacilo = class(TDataModule)
    holdtimer: TTimer;
    acktimer: TTimer;
    alltimer: TTimer;
    ComPort: TComPort;
    cd: TComDataPacket;

    procedure alltimerTimer(Sender: TObject);
    procedure ComPortWriteStr(Sender: TObject);
    procedure ComPortRxChar(Sender: TObject; Count: Integer);
    procedure ComPortError(Sender: TObject; Errors: TComErrors);
    procedure cdPacket(Sender: TObject; const Str: string);
    procedure DataModuleCreate(Sender: TObject);
    procedure nastavicom;
    function getlrc(data: string): Char;
    procedure placiloDestroy(Sender: TObject);
    procedure acktimerTimer(Sender: TObject);
  private
  

    public

    { Public declarations }
    // ini:String;
    storno_placilo:boolean;
    POS_ID:String;
    status: string;
    kartica: string;
    slipid:String;
    koncano: boolean;
    tiskanje: boolean;
    def_valuta:Integer;
  //  s: TString;
    z_pravilno_poslano: boolean;
    z_stkartice: boolean;
    z_cakanje: boolean;
    z_avtorizacija_poteka: boolean;
    z_avtorizacija: boolean;
    z_prekinitev: boolean;
    z_ok: boolean;
    z_nok: boolean;
    z_hold: boolean;
    z_com_odprt:boolean;
    t_zacni_transakcijo: Integer;
    c_ack: Integer;
    c_stx: Integer;
    c_etx: Integer;
    c_fs: Integer;
    c_nack: Integer;
    st_poskusov: Integer;
    ACKTIMEOUT: Integer;
    HOLDTIMEOUT: Integer;
    ALLTIMEOUT: Integer;
    FlastString:String;
    FiniDat:String;
    { Private declarations }
    function parsestring(str: string): string;
    function getimekartice(str: string): string;
    function getsqn(data:String):String;
    function getID(str: string): Integer;
    function getTRID(str: string): string;
    function getavtorizacija(str: PChar): boolean;
    function Replace(var Str:string; const OldS,NewS:string; const CaseSensitive:boolean):string;
    function placilo10(znesek: string; valuta: string; blagajna: string): boolean;
    function placilo01(znesek: string; valuta: string; blagajna: string): boolean;
 
  end;

var
  placilo: Tplacilo;

implementation

{$R *.DFM}

function Tplacilo.Replace(var Str:string; const OldS,NewS:string; const CaseSensitive:boolean):string;
var
  i:integer;
  tmpS:string;
begin
  tmpS:='';
  repeat
    if CaseSensitive then i := Pos(OldS,Str) else i:=Pos(LowerCase(OldS),lowercase(Str));
    if i > 0 then begin
      tmpS := tmpS + Copy(Str, 1, i-1) + NewS;
      Str := Copy(Str, i+Length(OldS), MaxInt);
    end else tmpS := TmpS + Str;
  until i <= 0;
  Str := tmpS;
  Result := tmpS;
end;


procedure Tplacilo.nastavicom;
var ini: string;
var inif: Tinifile;
begin

     if length(Finidat)=0 then
       ini := ExtractFileDir(Application.ExeName) + '\ice5500.ini'
       else
       ini:=ExtractFileDir(Application.ExeName) + '\'+FiniDat;
  try

    Comport.LoadSettings(stIniFile, ini);
    inif := Tinifile.Create(ini);
    c_ack := inif.ReadInteger('MODUL', 'ACK', 6);
    c_nack := inif.ReadInteger('MODUL', 'NACK', 15);
    c_stx := inif.ReadInteger('MODUL', 'STARTPACKET', 2);
    c_etx := inif.ReadInteger('MODUL', 'ENDPACKET', 3);
    c_fs := inif.ReadInteger('MODUL', 'FS', 6);
    def_valuta:=inif.ReadInteger('MODUL','VALUTA',978);
    st_poskusov := inif.ReadInteger('MODUL', 'STPOSKUSOV', 3);
    ACKTIMEOUT := inif.ReadInteger('MODUL', 'ACKTIMEOUT', 10000);
    HOLDTIMEOUT := inif.ReadInteger('MODUL', 'HOLDTIMEOUT', 30000);
    ALLTIMEOUT := inif.ReadInteger('MODUL', 'ALLTIMEOUT', 120000);

    acktimer.Interval:=ACKTIMEOUT;
    holdtimer.Interval:=HOLDTIMEOUT;
    alltimer.Interval:=ALLTIMEOUT;

    tiskanje := inif.ReadBool('MODUL', 'SLIP', true);
    inif.Free;
    cd.StartString := chr(c_stx);
    cd.StopString := chr(c_etx);
  except //privzete nastavitve èe se zgodi napaka pri branju INI datoteke
    Comport.Port := 'COM1';
    Comport.BaudRate := br9600;
    Comport.StopBits := sbOneStopBit;
    Comport.DataBits := dbSeven;
    Comport.Parity.Bits := prEven;
    Comport.FlowControl.FlowControl := fcNone;
    c_ack := 6;
    c_nack := 15;
    c_stx := 2;
    c_etx := 3;
    c_fs := 6;
    ACKTIMEOUT := 3000;
    HOLDTIMEOUT := 30000;
    ALLTIMEOUT := 120000;
    tiskanje := True;
    st_poskusov := 3;
    cd.StartString := chr(2);
    cd.StopString := chr(3);

  end;
end;

procedure Tplacilo.DataModuleCreate(Sender: TObject);
begin
  storno_placilo:=False;
  alltimer.Enabled:=False;
  z_pravilno_poslano := false;
  z_stkartice := false;
  z_cakanje := false;
  z_avtorizacija_poteka := false;
  z_avtorizacija := false;
  z_prekinitev := false;
  z_ok := false;
  z_nok := false;
  z_hold := false;
  z_com_odprt:=False;
  t_zacni_transakcijo := 0;
  koncano:=False;
  Finidat:='';
end;

function Tplacilo.getlrc(data: string): Char;
var i, j, dolzina: Integer;
var a: byte;
var t: byte;
begin
try
  dolzina := length(data);
t := 0;
  for i := 0 to dolzina do begin
    a := ord(data[i]);
    t := t xor a;
    end;
    result := chr(t);
  except end;
end;

function Tplacilo.getimekartice(str: string): string;
var i, j, zacetek, konec: Integer;
  naselz, naselk: boolean;
begin
  naselz := False;
  naselk := False;
  i := 0;
  j := 0;
  while i < 15 do begin
    if str[j] = chr(c_fs) then
      i := i + 1;
    if (i = 13) and not naselz then begin
      zacetek := j + 1;
      naselz := True;
    end;
    if (i = 14) and not naselk then begin
      konec := j;
      naselk := True;
    end;
    j := j + 1;
  end;
  result := Copy(str,zacetek, konec - zacetek);
end;

function Tplacilo.getsqn(data:String):String;
var kstr: string;
begin
  try
  if storno_placilo then
  kstr := data[15] + data[16] + data[17] + data[18]+ data[19] + data[20]
  else
   kstr := data[15] + data[16] + data[17] + data[18]+ data[19] + data[20];
    result := kstr;
  except end;
end;




function IsStrANumber(const S: string): Boolean;
var
  P: PChar; 
begin
  P:= PChar(S);
  Result:=False;
  while P^ <> #0 do
  begin
    if not (P^ in ['0'..'9']) then Exit;
    Inc(P);
  end;
  Result := True;
end;


function Tplacilo.getID(str: string): Integer;
var kstr: string;
begin
  if length(str)>=13 then begin
  kstr := str[13] + str[14];
 if IsStrANumber(kstr)=true then
    result := StrToInt(kstr)
 else result:=100;
end else
result:=100;
end;

function Tplacilo.getTRID(str: string): string;
var kstr: string;
begin
  kstr := str[15] + str[16] + str[17] + str[18] + str[19] +str[20];
  try
    result := kstr;
  except end;
end;

function Tplacilo.getavtorizacija(str: PChar): boolean;
var i, j, zacetek, konec: Integer;
  naselz, naselk: boolean;
begin
  naselz := False;
  naselk := False;
  i := 0;
  j := 0;
  while i < 15 do begin
    if str[j] = chr(c_fs) then
      i := i + 1;
    if (i = 10) and not naselz then begin
      zacetek := j + 1;
      naselz := True;
    end;
    if (i = 11) and not naselk then begin
      konec := j;
      naselk := True;
    end;
    j := j + 1;
  end;

  if zacetek = konec then
    result := false
  else
    result := True;
end;

function Tplacilo.parsestring(str: string): string;
var ID: Integer;
begin
  ID := getid(str);
  POS_ID:=IntToStr(ID);

  if (POS('VNESI ST. KARTICE', str) > 0) and not z_stkartice then begin
    if storno_placilo then
      result := 'VNESI ŠT. RAÈUNA!'
   else
    result := 'VNESI KARTICO!';
    z_stkartice := True;
    z_hold := true;
  end;
  if (POS('PROSIM POCAKAJ', str) > 0) and not z_cakanje then begin
    result := 'PROSIM POÈAKAJ...';
    z_cakanje := True;
  end;
  if (POS('AVTORIZACIJA POTEKA', str) > 0) and not z_avtorizacija_poteka then begin
    result := 'AVTORIZACIJA POTEKA...';
    z_avtorizacija_poteka := True;
  end;
  if (POS('PREKINITEV PLACILA', str) > 0) and not z_prekinitev then begin
    result := 'PREKINITEV PLAÈILA.';
    z_prekinitev := True;
    z_hold := False;
    holdtimer.Enabled := False;
    alltimer.Enabled:=False;
    koncano := true;
  end;
  if (ID = 0) then begin
    result := 'NAPAKA V SPOROÈILU.';
    z_nok := True;
    z_hold := False;
    holdtimer.Enabled := False;
    koncano := True;
  end;
  if (ID = 1) then begin
    result := 'TRANSAKCIJA KONÈANA BREZ AVTORIZACIJE.';
    kartica := getimekartice(str);
   // if storno_placilo then
       slipid:=getsqn(str);
    z_ok := True;
    z_hold := False;
    holdtimer.Enabled := False;
    koncano := True;
  end;
  if (ID = 2) then begin
    result := 'TRANSAKCIJA KONÈANA Z AVTORIZACIJO.';
    kartica := getimekartice(str);
  //  if storno_placilo then
       slipid:=getsqn(str);
    z_ok := True;
    z_hold := False;
    holdtimer.Enabled := False;
    koncano := True;
  end;
  if (ID = 3) then begin
    result := 'POTREBNA JE GLASOVNA KODA.';
    kartica := getimekartice(str);
    koncano := True;
  end;
  if (ID = 4) then begin
    result := 'TRANSAKCIJA ZAVRNJENA.';
    kartica := getimekartice(str);
    slipid:=getTRID(str);
    z_nok := True;
    z_hold := False;
    holdtimer.Enabled := False;
    koncano := True;
  end;
  if (ID = 5) then begin
    result := 'POTREBEN JE ROÈNI VNOS ŠT.KARTICE NA POS-TERMINALU.';
  end;
  if (ID = 6) then begin
    result := 'AVTORIZACIJA ZAVRNJENA.';
    kartica := getimekartice(str);
    z_nok := True;
    z_hold := False;
    holdtimer.Enabled := False;
    koncano := True;
  end;

  if (POS('NAREDI PRENOS', str) > 0) and not z_nok then begin
    result := 'IZVAJAM STORNO!';
    z_nok := True;
  end;
  if (POS('NAPAKA V KOMUNIKACIJE', str) > 0) and not z_nok then begin
    result := 'NAPAKA V KOMUNIKACIJI!';
    z_nok := True;
    z_hold := False;
    holdtimer.Enabled := False;
    koncano := True;
  end;

  if (POS('WRONG ECR MESSAGE', str) > 0) and not z_nok then begin
    result := 'NAPACNO SPOROCILO POS TERMINALU!!!';
    z_nok := True;
    z_hold := False;
    holdtimer.Enabled := False;
    koncano := True;
  end;
end;

procedure Tplacilo.cdPacket(Sender: TObject; const Str: string);
var t: string;
begin
  t := parsestring(PChar(str));
  Comport.WriteStr(chr(c_ack));
  status := t;
end;

procedure Tplacilo.ComPortError(Sender: TObject; Errors: TComErrors);
begin
  if not z_hold then
    if t_zacni_transakcijo <= 3 then begin
      t_zacni_transakcijo := t_zacni_transakcijo + 1;
     comport.WriteStr(FlastString);
     comport.WriteStr(FlastString);
    end;
end;

procedure Tplacilo.ComPortRxChar(Sender: TObject; Count: Integer);
var str: string;
begin
  Comport.ReadStr(str, count);
  if str = chr(c_ack) then begin
    acktimer.Enabled := False;
    z_hold := True;
    holdtimer.Enabled := True;
    cd.ComPort := comport;
  end
  else if str = chr(c_nack) then begin
    if t_zacni_transakcijo <= st_poskusov then begin
    acktimer.Enabled := False;
      Comport.WriteStr(FlastString);
      t_zacni_transakcijo := t_zacni_transakcijo + 1;
      acktimer.Enabled := True;
    end else begin
      koncano := True;
      status := 'PREKINJENO (ŠTEVILO POSKUSOV)!!!';
      alltimer.Enabled := False;
      holdtimer.Enabled := False;
      acktimer.Enabled := False;
    end;
  end;
end;

procedure Tplacilo.ComPortWriteStr(Sender: TObject);
begin
  if not z_ok then begin
    z_pravilno_poslano := False;
    acktimer.Enabled := True;
    exit;
  end;
  if not z_nok then begin
    z_pravilno_poslano := False;
    acktimer.Enabled := True;
  end;
end;


function Tplacilo.placilo01(znesek: String; valuta: String; blagajna: String): boolean;
var str, kstr: string;
var lrc: char;
var znes: string;
begin
  storno_placilo:=False;
  z_pravilno_poslano := false;
  z_stkartice := false;
  z_cakanje := false;
  z_avtorizacija_poteka := false;
  z_avtorizacija := false;
  z_prekinitev := false;
  z_ok := false;
  z_nok := false;
  z_hold := false;
  znes := znesek;

    if length(trim(znesek))>0 then  begin
           znesek:='0';
           acktimer.Interval:=40000;
      end;


  if pos(',', znes) > 0 then begin
    znes := replace(znes, ',', '',false)
  end else
    znes := znes + '00';
  kstr := '00' + // identifier  vedno 00
    '00' + //terminal_ID vedno 00
    '00' + //source_id vedno 00
    '0001' + //st_sporocila (krmilim jaz)
    '01'; //tip transakcije
  if tiskanje then
    kstr := kstr + '1' //tiskanje (0 -ne tiskam, 1 tiskam)
  else
    kstr := kstr + '0'; //tiskanje (0 -ne tiskam, 1 tiskam)
 if length(blagajna)=1 then
  kstr := kstr + '0' + blagajna + chr(c_fs) //id blagajne
 else if length(blagajna)=2 then
  kstr := kstr + blagajna + chr(c_fs);


   kstr := kstr + znes + chr(c_fs) //znesek 1  12 mest, zadnji dve sta decimalni
    + '' + chr(c_fs) //znesek 2 za storno raèuna
    + '+0' + chr(c_fs); //amexp je vedno +0 (2 decimalki)
    if length(trim(valuta))>0 then
    kstr := kstr + valuta + chr(c_fs) //valuta
    else
     kstr := kstr + IntToStr(def_valuta) + chr(c_fs);//valuta default
   kstr := kstr + '' + chr(c_fs)
    + '' + chr(c_fs)
    + '' + chr(c_fs)
    + '' + chr(c_fs)
    + '' + chr(c_fs)
    + '' + chr(c_fs)
    + '' + chr(c_fs)
    + '' + chr(c_fs)
    + '' + chr(c_fs)
    + chr(c_etx);
  lrc := getlrc(PChar(kstr));

  str := chr(c_stx) + kstr + lrc;
  if not z_com_odprt then begin
  try
    comport.Connected := True;
    z_com_odprt := True;
   except
   on e:exception do begin
   z_com_odprt := False;
   end;
    end;
  end;

  if not z_com_odprt then begin
  koncano := True;
    status := 'PREKINJENO (NEDELUJOÈ COM PORT)!!!';
    alltimer.Enabled := False;
    holdtimer.Enabled := False;
    acktimer.Enabled := False;
    exit;
  end;
  comport.WriteStr(str);
  comport.WriteStr(str);
  FlastString:=str;
  acktimer.Enabled := True;
  alltimer.Enabled := True;
end;


function Tplacilo.placilo10(znesek: String; valuta: String; blagajna: String): boolean;
var str, kstr: string;
var lrc: char;
var znes: string;
begin
storno_placilo:=True;
  z_pravilno_poslano := false;
  z_stkartice := false;
  z_cakanje := false;
  z_avtorizacija_poteka := false;
  z_avtorizacija := false;
  z_prekinitev := false;
  z_ok := false;
  z_nok := false;
  z_hold := false;
  znes := znesek;

      if length(trim(znesek))>0 then  begin
           znesek:='0';
           acktimer.Interval:=40000;
      end;

  if pos(',', znes) > 0 then begin
    znes := replace(znes, ',', '',false)
  end else
    znes := znes + '00';

  kstr := '00' + // identifier  vedno 00
    '00' + //terminal_ID vedno 00
    '00' + //source_id vedno 00
    '0001' + //st_sporocila (krmilim jaz)
    '10'; //tip transakcije
  if tiskanje then
    kstr := kstr + '1' //tiskanje (0 -ne tiskam, 1 tiskam)
  else
    kstr := kstr + '0'; //tiskanje (0 -ne tiskam, 1 tiskam)
 // kstr:=kstr+stt.Text; //št. transakcije za storno

  if length(blagajna)=1 then
  kstr := kstr + '0' + blagajna + chr(c_fs) //id blagajne
 else if length(blagajna)=2 then
  kstr := kstr + blagajna + chr(c_fs);


  //kstr := kstr + '0' + blagajna + chr(c_fs); //id blagajne
  kstr := kstr + znes + chr(c_fs); //znesek 1  12 mest, zadnji dve sta decimalni
  kstr := kstr + '' + chr(c_fs) //znesek 2 za storno raèuna
    + '+0' + chr(c_fs); //amexp je vedno +0 (2 decimalki)

    if length(trim(valuta))>0 then
    kstr := kstr + valuta + chr(c_fs) //valuta
    else
     kstr := kstr + IntToStr(def_valuta) + chr(c_fs);//valuta default
     
    kstr := kstr + '' + chr(c_fs)
    + '' + chr(c_fs)
    + '' + chr(c_fs)
    + '' + chr(c_fs)
    + '' + chr(c_fs)
    + '' + chr(c_fs)
    + '' + chr(c_fs)
    + '' + chr(c_fs)
    + '' + chr(c_fs)
    + chr(c_etx);

  lrc := getlrc(PChar(kstr));
  str := chr(c_stx) + kstr + lrc;
    if not z_com_odprt then begin
  try
    comport.Connected := True;
    z_com_odprt := True;
   except
   on e:exception do begin
   z_com_odprt := False;
   end;
    end;
  end;

   if not z_com_odprt then begin
  koncano := True;
    status := 'PREKINJENO (NEDELUJOÈ COM PORT ODPIRANJE NEUSPEŠNO)!!!';
    alltimer.Enabled := False;
    holdtimer.Enabled := False;
    acktimer.Enabled := False;
    exit;
  end;

  comport.WriteStr(str);
  comport.WriteStr(str);
  FlastString:=str;
  acktimer.Enabled := True;
//  acktimer.Enabled := true;
  alltimer.Enabled := True;
end;

procedure Tplacilo.placiloDestroy(Sender: TObject);
begin
try
   alltimer.Enabled := False;
    holdtimer.Enabled := False;
    acktimer.Enabled := False;
except end;
end;

procedure Tplacilo.acktimerTimer(Sender: TObject);
begin
  if (z_hold=false) and  (koncano=false) then begin
    koncano := True;
    status := 'PREKINJENO (ÈASOVNA OMEJITEV, POS NI ODGOVORIL)!!!';
    alltimer.Enabled := False;
    holdtimer.Enabled := False;
    acktimer.Enabled := False;
  end;
end;


procedure placilo01(znesek: string; valuta: string; blagajna: string);
begin
if not assigned(placilo) then
  placilo := Tplacilo.Create(Application) else
  begin
  placilo.nastavicom;
  placilo.z_pravilno_poslano := false;
  placilo.z_stkartice := false;
  placilo.z_cakanje := false;
  placilo.z_avtorizacija_poteka := false;
  placilo.z_avtorizacija := false;
  placilo.z_prekinitev := false;
  placilo.z_ok := false;
  placilo.z_nok := false;
  placilo.z_hold := false;
  placilo.z_com_odprt := False;
  placilo.t_zacni_transakcijo := 0;
  placilo.koncano := False;
  placilo.kartica:='';
  end;
  placilo.placilo01(znesek, valuta, blagajna);
end;

procedure placilo10(znesek: string; valuta: string; blagajna: string);
begin
if not assigned(placilo) then
  placilo := Tplacilo.Create(Application) else
  begin
  placilo.nastavicom;
  placilo.z_pravilno_poslano := false;
  placilo.z_stkartice := false;
  placilo.z_cakanje := false;
  placilo.z_avtorizacija_poteka := false;
  placilo.z_avtorizacija := false;
  placilo.z_prekinitev := false;
  placilo.z_ok := false;
  placilo.z_nok := false;
  placilo.z_hold := false;
  placilo.z_com_odprt := False;
  placilo.t_zacni_transakcijo := 0;
  placilo.koncano := False;
  placilo.kartica:='';
  end;
  placilo.placilo10(znesek, valuta, blagajna);
end;

procedure Tplacilo.alltimerTimer(Sender: TObject);
begin
  if not koncano then begin
    koncano := True;
    status := 'PREKINJENO (ÈASOVNA OMEJITEV)!!!';
    alltimer.Enabled := False;
    holdtimer.Enabled := False;
    acktimer.Enabled := False;
  end;
end;





end.
