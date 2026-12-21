//VDA Micromaster Room Management Interface
//Copyright ROS d.o.o.
//version 1.01
//6.4.2006
//Janko Horvat

//history
// v1.0 5.4.2006 - First relese
// v1.01 6.4.2006 - GUI fix

unit mrm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons;

type
  TfrmMRM = class(TForm)
    lblInfo: TLabel;
    btnClose: TBitBtn;
    btnRetry: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnRetryClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
     function CheckReserve: Boolean;
     function WriteKeyFile(const keyField:String): Boolean;
     function WaitAnswer: Char;
     function RemoveReservation: Boolean;

     function PFDChr(const Niz:string;Len:Integer;Ch:Char):string;
     procedure WriteLog(const data: String; const level: Integer);

  public
    //parametri
    VDAPath: String; //pot do izmenjevalnega diraktorija za VDA
    TimeOut: Integer; // Time Out za èakanje na vrsto v ms
    GUI: Boolean; // prikaže GUI
    LogFileName: String; // pot + filename za log
    LogLevel: Byte; // 0 - ni loga / 1 - program (default) / 2 - data / 3 - debug

    //data
    Terminal: Integer; // Števikla PMS terminala (1..9)
    Soba: String; // številka sobe (max lenght = 5)
    StvKartic: Integer; // ševilo kartic (max 3);
    ImeGosta: String; // ime gosta (max length = 30) samo za VDA log
    DatumPrihoda: TDateTime; // datum prihoda
    DatumOdhoda: TDateTime; // datumOdhoda
    Duplikat: Boolean; // ali je kertica duplikat
    PublicAreas: String; //public areas enabling string (30 char, 0 or 1 or blank)
    BUC: String; // Badge unique code

    //rezultat
    LastResult: String; // rezultat za zadnji zapis


    //funkcije
    function Write: String;  //Doda gosta / naredi kartico / vrne stanje (text)
    function WriteData(const s, i: String; const p, o: TDateTime; const d: Boolean): Boolean; //Doda gosta / naredi kartico / vrne stanje (bool) / se klièe z osnovnimi parametri

    function Clear: String; // pobriše gosta / vrne stanje (text)
    function ClearData(const s, i: String; const p, o: TDateTime; const d: Boolean): Boolean; // pobriše gosta / vrne stanje (bool) / se klièe z osnovnimi parametri

  end;

var
  frmMRM: TfrmMRM;

implementation



var
  reserve, key, answer, LogFile: TextFile;
  lastCommand: Char;

const

  // odgovori
  _WaitQueue = 'Èakam na vrsto.';
  _ErrorQueue = 'Nisem prišel na vrsto.';
  _WriteKeyFile = 'Pišem podatke za kartico.';
  _ErrorWriteKeyFile = 'Napaka pri pisanju podatkov za kartico.';
  _WaitAnswer = 'Èakam odgovor.';
  _NoAnswer = 'Ni odgovora.';
  _NegativeAnswer = 'Negativen odgovor.';
  _WriteOK = 'Kartice zapisane uspešno.';

  // log level
  _noLog = 0;
  _program = 1;
  _data = 2;
  _debug = 3;

{$R *.DFM}

// z referenco do AppGlob ni potrebno
function TfrmMRM.PFDChr(const Niz:string;Len:Integer;Ch:Char):string;
var
  Delta : Integer;
begin
  Delta := Len-Length(Niz);
  if Delta<=0 then
    Result := Niz
  else
    Result := Niz+StringOfChar(Ch,Delta);
end;
//

procedure TfrmMRM.WriteLog(const data: String; const level: Integer);
begin
  try
    if level<=LogLevel then
    begin
      AssignFile(logFile, LogFileName);
      if FileExists(LogFileName) then Append(logFile) else Rewrite(logFile);
      WriteLn(logFile,FormatDateTime('dd.mm.yyyy  hh:nn:ss', Now) + ' - ' + data);
      //Flush(logFile);
      CloseFile(logFile);
    end;
  except
  end;
end;

function TfrmMRM.Write: String;
begin
  try
    WriteLog('Write', _debug);
    if GUI then
    begin
      self.Visible:= True;
      btnRetry.Enabled:= False;
      btnClose.Enabled:= False;
    end;
    lastCommand:= 'G';
    if not CheckReserve then
    begin
      Result:= _ErrorQueue;
      lblInfo.Caption:= _ErrorQueue;
      WriteLog(_ErrorQueue, _program);
      if GUI then
      begin
        btnRetry.Enabled:= True;
        btnClose.Enabled:= True;
      end;
    end else
    if not WriteKeyFile('$KEYGEN') then
    begin
      Result:= _ErrorWriteKeyFile;
      lblInfo.Caption:= _ErrorWriteKeyFile;
      WriteLog(_ErrorWriteKeyFile, _program);
      if GUI then
      begin
        btnRetry.Enabled:= True;
        btnClose.Enabled:= True;
      end;
    end else
    if WaitAnswer = 'E' then
    begin
      Result:= _NoAnswer;
      lblInfo.Caption:= _NoAnswer;
      WriteLog(_NoAnswer, _program);
      if GUI then
      begin
        btnRetry.Enabled:= True;
        btnClose.Enabled:= True;
      end;
    end else
    if WaitAnswer = 'N' then
    begin
      Result:= _NegativeAnswer;
      lblInfo.Caption:= _NegativeAnswer;
      WriteLog(_NegativeAnswer + ' Soba:' + Soba, _program);
      if GUI then
      begin
        //btnRetry.Enabled:= True;
        btnClose.Enabled:= True;
      end;
    end else
    begin
      Result:= _WriteOK;
      lblInfo.Caption:= _WriteOK;
      WriteLog(_WriteOK, _debug);
      if GUI then
      begin
        //btnRetry.Enabled:= True;
        btnClose.Enabled:= True;
      end;
    end;
    RemoveReservation;
  except
    on E:exception do WriteLog('Write ' + e.Message, _program);
  end;
end;

function TfrmMRM.WriteData(const s, i: String; const p, o: TDateTime; const d: Boolean): Boolean;
begin
  Soba:= s;
  ImeGosta:= i;
  DatumPrihoda:= p;
  DatumOdhoda:= o;
  Duplikat:= d;

  LastResult:= Write;
  Result:= (LastResult=_WriteOK);
end;

function TfrmMRM.Clear: String;
begin
  try
    WriteLog('Clear', _debug);
    if GUI then
    begin
      self.Visible:= True;
      btnRetry.Enabled:= False;
      btnClose.Enabled:= False;
    end;
    lastCommand:= 'G';
    if not CheckReserve then
    begin
      Result:= _ErrorQueue;
      lblInfo.Caption:= _ErrorQueue;
      WriteLog(_ErrorQueue, _program);
      if GUI then
      begin
        btnRetry.Enabled:= True;
        btnClose.Enabled:= True;
      end;
    end else
    if not WriteKeyFile('$KEYDEL') then
    begin
      Result:= _ErrorWriteKeyFile;
      lblInfo.Caption:= _ErrorWriteKeyFile;
      WriteLog(_ErrorWriteKeyFile, _program);
      if GUI then
      begin
        btnRetry.Enabled:= True;
        btnClose.Enabled:= True;
      end;
    end else
    if WaitAnswer = 'E' then
    begin
      Result:= _NoAnswer;
      lblInfo.Caption:= _NoAnswer;
      WriteLog(_NoAnswer, _program);
      if GUI then
      begin
        btnRetry.Enabled:= True;
        btnClose.Enabled:= True;
      end;
    end else
    if WaitAnswer = 'N' then
    begin
      Result:= _NegativeAnswer;
      lblInfo.Caption:= _NegativeAnswer;
      WriteLog(_NegativeAnswer + ' Soba:' + Soba, _program);
      if GUI then
      begin
        //btnRetry.Enabled:= True;
        btnClose.Enabled:= True;
      end;
    end else
    begin
      Result:= _WriteOK;
      lblInfo.Caption:= _WriteOK;
      WriteLog(_WriteOK, _debug);
      if GUI then
      begin
        //btnRetry.Enabled:= True;
        btnClose.Enabled:= True;
      end;
    end;
    RemoveReservation;
  except
    on E:exception do WriteLog('Clear ' + e.Message, _program);
  end;
end;

function TfrmMRM.ClearData(const s, i: String; const p, o: TDateTime; const d: Boolean): Boolean;
begin
  try
    WriteLog('ClearData ', _debug);
    Soba:= s;
    ImeGosta:= i;
    DatumPrihoda:= p;
    DatumOdhoda:= o;
    Duplikat:= d;

    LastResult:= Clear;
    Result:= (LastResult=_WriteOK);
  except
    on E:exception do
    begin
      WriteLog('ClearData ' + e.Message, _program);
      Result:= False;
    end;
  end;
end;


function TfrmMRM.CheckReserve: Boolean;
var
  time, t: Integer;
begin
  try
    WriteLog('CheckReserve ', _debug);
    lblInfo.Caption:= _WaitQueue;
    self.Refresh;
    time:=0;
    Result:= False;
    AssignFile(reserve, VDAPath + 'RESERVE.' + IntToStr(Terminal));
    if FileExists(VDAPath + 'RESERVE.' + IntToStr(Terminal)) then   // Daj šanso drugim.
    begin
      DeleteFile(VDAPath + 'RESERVE.' + IntToStr(Terminal));
      Sleep((Random(4)+1)*29);
    end;
    while ((FileExists(VDAPath + 'RESERVE.*')) and (time<TimeOut)) do  // Poèakaj da drugi konèa
    begin
      t:= (Random(9)+3)*11;
      Sleep(t);
      time:= time + t;
    end;
    if not (FileExists(VDAPath + 'RESERVE.*')) then  // rezerviraj
    begin
      Rewrite(reserve);
      CloseFile(reserve);
      Result:= True;
    end else WriteLog('CheckReserve Drugi vmes skoèil.', _program);
  except
    on E:exception do
    begin
      WriteLog('CheckReserve ' + e.Message, _program);
      Result:= False;
    end;
  end;
end;

function TfrmMRM.WriteKeyFile(const keyField: String): Boolean;
var
  rec: String;
begin
  try
    WriteLog('WriteKeyFile ', _debug);
    Result:= False;
    lblInfo.Caption:= _WriteKeyFile;
    self.Refresh;
    {$I-}
    if (FileExists(VDAPath + 'KEYGEN.RES')) then
    begin
      DeleteFile(VDAPath + 'KEYGEN.RES'); // pobriše odgovor èe je ostal
      WriteLog('Pobrisal KEYGEN.RES', _program);
    end;
    if (FileExists(VDAPath + 'KEYGEN.TXT')) then
    begin
      DeleteFile(VDAPath + 'KEYGEN.TXT'); // pobriše zahtevo èe je ostala
      WriteLog('Pobrisal KEYGEN.TXT', _program);
    end;
    {$I+}
    AssignFile(key, VDAPath + 'KEYGEN.TXT');

    rec:= PFDChr(keyField, 10, ' ')
     + PFDChr(IntToStr(Terminal), 1, ' ')
     + PFDChr(Soba, 5, ' ')
     + PFDChr(IntToStr(StvKartic), 1, ' ')
     + PFDChr(BUC, 10, ' ')
     + PFDChr(PublicAreas, 30, ' ')
     + PFDChr(ImeGosta, 30, ' ')
     + FormatDateTime('YYMMDD', DatumPrihoda)
     + FormatDateTime('YYMMDD', DatumOdhoda);
     if Duplikat then rec:= rec + 'D' else rec:= rec + 'N';

    WriteLog('WriteKeyFile Data:' + rec, _data);
    Rewrite(key);
    WriteLn(key, rec);
    CloseFile(key);
    Result:= True;

  except
    on E:exception do
    begin
      WriteLog('WriteKeyFile ' + e.Message, _program);
      Result:= False;
    end;
  end;
end;

function TfrmMRM.WaitAnswer: Char;
var
  time, t: Integer;
  ans: String;
begin
  try
    WriteLog('WaitAnswer ' , _debug);
    lblInfo.Caption:= _WaitAnswer;
    self.Refresh;
    time:=0;
    Result:= 'E';
    AssignFile(answer, VDAPath + 'KEYGEN.RES');
    while ((not FileExists(VDAPath + 'KEYGEN.RES')) and (time<TimeOut)) do  // èakaj na odgovor
    begin
      t:= (Random(9)+3)*11;
      Sleep(t);
      time:= time + t;
    end;
    if (FileExists(VDAPath + 'KEYGEN.RES')) then  // poglej odgovor
    begin
      Reset(answer);
      ReadLn(answer, ans);
      if ans='0' then Result:= 'O' else Result:= 'N';
    end;
  except
    on E:exception do
    begin
      WriteLog('WaitAnswer ' + e.Message, _program);
      Result:= 'E';
    end;
  end;
end;

function TfrmMRM.RemoveReservation: Boolean;
begin
  try
    WriteLog('RemoveReservation ', _debug);
    Result:= False;
    if FileExists(VDAPath + 'RESERVE.' + IntToStr(Terminal)) then DeleteFile(VDAPath + 'RESERVE.' + IntToStr(Terminal));
    Result:= True;
  except
    on E:exception do
    begin
      WriteLog('RemoveReservation ' + e.Message, _program);
      Result:= False;
    end;
  end;
end;

procedure TfrmMRM.FormCreate(Sender: TObject);
begin
  try
    // set defaults for data
    Terminal:= 0;
    Soba:= '';
    StvKartic:= 1;
    ImeGosta:= '';
    DatumPrihoda:= 0;
    DatumOdhoda:= 0;
    Duplikat:= False;
    PublicAreas:= '';
    BUC:= '?';  // VDA remote application manages the unicode

    // set defaults for parameters
    GUI:= true;
    LogFileName := ExtractFilePath(Application.ExeName) + 'Micromaster_log.txt';
    LogLevel := 1;
    TimeOut := 3000;

    WriteLog('Micromaster interface Create.', _program);
  except
  end;
end;

procedure TfrmMRM.btnCloseClick(Sender: TObject);
begin
  try
    self.Visible:= False;
  except
   on E: Exception do WriteLog('btnCloseClick ' + e.Message, _program);
  end;
end;

procedure TfrmMRM.btnRetryClick(Sender: TObject);
begin
  try
    case lastCommand of
      'G': Write;
      'D': Clear;
    end;
  except
   on E: Exception do WriteLog('btnRetryClick ' + e.Message, _program);
  end;
end;

procedure TfrmMRM.FormDestroy(Sender: TObject);
begin
  WriteLog('Micromaster interface Destroy.', _program);
end;

end.
