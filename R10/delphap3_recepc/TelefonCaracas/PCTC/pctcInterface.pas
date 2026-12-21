unit pctcInterface;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  OoMisc, FDPort, StdCtrls, FDStatLt, ExtCtrls, Buttons;

type
  TfrmPCTC = class(TForm)
    comPort: TApdComPort;
    lcCom: TApdSLController;
    gbCom: TGroupBox;
    slRX: TApdStatusLight;
    slTX: TApdStatusLight;
    RX: TLabel;
    TX: TLabel;
    tmrInBuff: TTimer;
    memoTrace: TMemo;
    Label1: TLabel;
    Label2: TLabel;
    lblInBuff: TLabel;
    lblOutBuff: TLabel;
    tmrOutBuff: TTimer;
    tmrSendTout: TTimer;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    lblDatum: TLabel;
    lblUra: TLabel;
    lblTelefon: TLabel;
    lblTrajanje: TLabel;
    lblImpulzi: TLabel;
    lblCena: TLabel;
    lblKlicani: TLabel;
    procedure Button1Click(Sender: TObject);
    procedure comPortTriggerAvail(CP: TObject; Count: Word);
    procedure tmrInBuffTimer(Sender: TObject);
    procedure tmrOutBuffTimer(Sender: TObject);
    procedure tmrSendToutTimer(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCreate(Sender: TObject);

  private
    { Private declarations }
    function CheckSum(const data: String): String;
    function Dolzina(const data: String): String;
    function Send(data: String): Boolean;
    procedure CheckRec(const data: String);
    function HexToInt(num:String): Integer;
    function ProcessRec(const msg:String): Boolean;

    procedure ReadCom;
    procedure Trace( const data: String; const direction: Boolean);
    procedure StoreToInBuff(const msg:String);
    procedure SendRec(const rec: String);
    procedure WriteLog(const data: String; const level: Integer);


  public
    { Public declarations }
    Baza: Boolean;
    Name: String;
    LogLevel: Integer;
    Error: String;
    procedure PutIntoOutBuff(const sl: TStringList);
    procedure CreateLog;
    procedure OpenPort;

  end;

var
  frmPCTC: TfrmPCTC;



implementation

uses DataPyTVToRec, AppGlob;

{$R *.DFM}

var
  readingCom: Boolean;
  getRec: Boolean;
  inData: String;
  inBuff: TStringList;
  outBuff: TStringList;
  lastRecOut: String;
  waitAns: Boolean;
  logFile: TextFile;



const
  CR = #$0d;
  LF = #$0a;

  _in = false;
  _out = true;

  _debug = 3;
  _data = 2;
  _program = 1;
  _noLog = 0;

procedure TfrmPCTC.OpenPort;
begin
  try
    WriteLog('OpenPort COM:' + IntToStr(comPort.ComNumber), _debug);
    inBuff:= TStringList.Create;
    outBuff:= TStringList.Create;

    if FileExists('inBuff.txt') then inBuff.LoadFromFile('inBuff.txt');
    if FileExists('outBuff.txt') then outBuff.LoadFromFile('outBuff.txt');
    
    lcCom.RXDOffTimeout:= 1;
    lcCom.TXDOffTimeout:= 1;

    comPort.Open:= true;
    lcCom.Monitoring:= true;

  memoTrace.Clear;
  except
    on e:Exception do
    begin
      ShowMessage('Napaka. ' + e.Message);
      WriteLog('OpenPort Error ' + e.Message, _program);
      Error:= Error + e.Message;
    end;
  end;
end;

procedure TfrmPCTC.WriteLog(const data: String; const level: Integer);
begin
  try
    if level<=LogLevel then
    begin
       WriteLn(logFile,FormatDateTime('dd.mm.yyyy  hh:nn:ss', Now) + ' - ' + data);
      Flush(logFile);
    end;
  except
  end;
end;

procedure TfrmPCTC.CreateLog;
begin
  try

    AssignFile(logFile, Name + '.txt');
    if FileExists(Name + '.txt') then  Append(logFile)   
    else ReWrite(logFile);
    WriteLog('COM Interface Create', _program);
  except
    on E: Exception do
    begin
      WriteLog('CreateLog error: ' + E.Message, _program);
      Error:= Error + e.Message;
    end;
  end;
end;

function TfrmPCTC.HexToInt(num:String): Integer;
var
  tmp1,tmp2: Integer;
begin
  try
    tmp1:=0;
    tmp2:=0;
    case num[1] of
      '0': tmp1:=0;
      '1': tmp1:=16;
      '2': tmp1:=32;
      '3': tmp1:=48;
      '4': tmp1:=64;
      '5': tmp1:=80;
      '6': tmp1:=96;
      '7': tmp1:=112;
      '8': tmp1:=128;
      '9': tmp1:=144;
      'A', 'a': tmp1:=160;
      'B', 'b': tmp1:=176;
      'C', 'c': tmp1:=192;
      'D', 'd': tmp1:=208;
      'E', 'e': tmp1:=224;
      'F', 'f': tmp1:=240;
    end;
    case num[2] of
      '0': tmp2:=0;
      '1': tmp2:=1;
      '2': tmp2:=2;
      '3': tmp2:=3;
      '4': tmp2:=4;
      '5': tmp2:=5;
      '6': tmp2:=6;
      '7': tmp2:=7;
      '8': tmp2:=8;
      '9': tmp2:=9;
      'A', 'a': tmp2:=10;
      'B', 'b': tmp2:=11;
      'C', 'c': tmp2:=12;
      'D', 'd': tmp2:=13;
      'E', 'e': tmp2:=14;
      'F', 'f': tmp2:=15;
    end;
    HexToInt:=tmp1+tmp2;
  except
    HexToInt:=-1;
  end;
end;


function TfrmPCTC.CheckSum(const data: String): String;
var
  tmp: byte;
  i: integer;

begin
  try
    tmp:=0;
    for i:=1 to Length(data) do
    begin
      tmp:= tmp + Ord(data[i]);
    end;
    result:= IntToHex(tmp, 2);
  except
    on E: Exception do WriteLog('CheckSum Error: ' + E.Message, _program);
  end;
end;

function TfrmPCTC.Send(data: String): Boolean;
begin
  try
    data:= Dolzina(data) + data;
    comPort.PutString('>' + data + CheckSum(data) + CR + LF );
    Trace('>' + data + CheckSum(data), _out);
    WriteLog( 'RA --> ' + '>' + data + CheckSum(data), _data);
    result:= true;
  except
    on E: Exception do
    begin
      WriteLog('Send Error: ' + E.Message, _program);
      result:= false;
      Error:= 'SendError';
    end;
  end;
end;

function TfrmPCTC.Dolzina(const data: String): String;
begin
  try
    result:= IntToHex(Length(data)+2, 2);
  except
    on E: Exception do WriteLog('Dolzina Error: ' + E.Message, _program);
  end;
end;


procedure TfrmPCTC.Button1Click(Sender: TObject);
begin
  Send('V');
end;

procedure TfrmPCTC.ReadCom;
var
  temp: String;
  ch: Char;
begin
  try
    readingCom:= true;
    while ComPort.CharReady do
    begin
      ch:=ComPort.GetChar;

      case ch of
       '>' :begin

              getRec:= true;
              inData:='';
            end;

       CR  :begin
              getRec:= false;
              WriteLog('RX:' + inData, _debug);
              CheckRec(inData);
              inData:='';
            end;
      end;

      if getRec then inData:=inData + ch else temp:=temp + ch;


    end;
    if temp > '' then WriteLog('RX (not formated):' + temp, _debug);
    readingCom:= False;
  except
    on E: Exception do
    begin
      WriteLog('ReadCom Error: ' + E.Message, _program);
      readingCom:= False;
    end;
  end;
end;

procedure TfrmPCTC.Trace( const data: String; const direction: Boolean);
begin
  try
    if direction then memoTrace.Lines.Add('RA --> ' + data)
     else memoTrace.Lines.Add('RA <-- ' + data);

    if memoTrace.Lines.Count > 10 then memoTrace.Lines.Delete(0);
  except
     on E: Exception do WriteLog('Trace Error: ' + E.Message, _program);
  end;
end;

procedure TfrmPCTC.CheckRec(const data: String);
var
  cs, msg: String;
begin
  try
    WriteLog( 'RA <-- ' + data, _data);

    msg:= data;
    Delete(msg,1,1);
    cs:= Copy(msg, Length(msg)-1, 2);
    Delete(msg,  Length(msg)-1, 2);

    if cs = CheckSum(msg) then
    begin
      Delete(msg,1,2);
      if not(msg[1] in ['A','N','V']) then
      begin
        WriteLog('Send ACK', _debug);
        Send('A');
        if baza then ProcessRec(msg) else StoreToInBuff(msg);
      end
      else ProcessRec(msg);

      Trace(data, _in);

    end
    else
    begin
      WriteLog('Send NAK', _debug);
      Send('N');
    end;

  except
     on E: Exception do WriteLog('CheckRec Error: ' + E.Message, _program);
  end;
end;

function TfrmPCTC.ProcessRec(const msg:String): Boolean;
var
  ura, datum, trajanje: TDateTime;
  klicani, cena: String;
  telefon, impulzi: Integer;
begin
  try
    Result:= True;
    case msg[1] of
      'i', 'I': begin     //impulzi
                datum:= strToDateTime(Copy(msg,2,10));
                ura:= strToTime(Copy(msg,12,5));
                trajanje:= strToTime(Copy(msg,17,8));
                telefon:= StrToInt(Trim(Copy(msg,25,6)));
                impulzi:= StrToInt(Trim(Copy(msg,31,5)));
                //cena:= Copy(msg,36,6);
                klicani:= Trim(Copy(msg,36,Length(msg)-35));


                lblDatum.Caption:= 'Datum: ' + DateToStr(datum);
                lblUra.Caption:= 'Ura: ' + TimeToStr(ura);
                lblTrajanje.Caption:= 'Trajanje: ' + TimeToStr(trajanje);
                lblTelefon.Caption:= 'Telefon: ' + IntToStr(telefon);
                lblImpulzi.Caption:= 'Impulzi: ' + IntToStr(impulzi);
                lblKlicani.Caption:= 'Klicani: ' + klicani;

                if not dmPyTVToRec.VpisiPTTImpulze(telefon, impulzi, klicani, datum+ura, datum+ura+trajanje, Now ,trajanje, 0) then
                 WriteLog('Napaka pri vpisu impulzov. : ' + msg, _noLog);


                end;
           'A': begin
                  tmrSendTout.Enabled:= False;
                  waitAns:= false;

                end;
           'E': begin
                  tmrSendTout.Enabled:= False;
                  waitAns:= false;
                  WriteLog('CommandError Received', _program);

                end;


           'N': begin
                  tmrSendTout.Enabled:= False;
                  waitAns:= false;
                  outBuff.Add(lastRecOut);
                end;
           'V': begin
                  Send('A');
                  Send('v' + FormatDateTime('HH:NN:SS', Now));
                end;


    end;
  except
    on E: Exception do
    begin
      WriteLog('ProcessRec Error: ' + E.Message, _program);
      Result:= False;
    end;
  end;
end;

procedure TfrmPCTC.comPortTriggerAvail(CP: TObject; Count: Word);
begin
  if not readingCom then ReadCom;
end;

procedure TfrmPCTC.StoreToInBuff(const msg:String);
begin
  try
    inBuff.Add(msg);
    lblInBuff.Caption:= IntToStr(inBuff.Count);
  except
    on E: Exception do WriteLog('StoreToInbuff Error: ' + E.Message, _program);
  end;
end;

procedure TfrmPCTC.tmrInBuffTimer(Sender: TObject);
begin
  try
    while baza and (inBuff.Count>0) do
    begin
      ProcessRec(inBuff[0]);
      inBuff.Delete(0);
      lblInBuff.Caption:= IntToStr(inBuff.Count);
    end;
  except
    on E: Exception do WriteLog('tmrInBuff Error: ' + E.Message, _program);
  end;
end;

procedure TfrmPCTC.tmrOutBuffTimer(Sender: TObject);
begin
  try
    while (outBuff.Count>0) and not waitAns do
    begin
      lastRecOut:=outBuff[0];
      SendRec(lastRecOut);
      outBuff.Delete(0);
      lblOutBuff.Caption:= IntToStr(outBuff.Count);
    end;
  except
    on E: Exception do WriteLog('tmrOutBuff Error: ' + E.Message, _program);
  end;

end;

procedure TfrmPCTC.SendRec(const rec: String);
begin
  try
    Send(rec);
    waitAns:= true;
    tmrSendTout.Enabled:= true;
  except
     on E: Exception do WriteLog('SendRec Error: ' + E.Message, _program);
  end;
end;

procedure TfrmPCTC.tmrSendToutTimer(Sender: TObject);
begin
  try
    tmrSendTout.Enabled:= false;
    tmrSendTout.Interval:= 1000;

    outBuff.Add(lastRecOut);
    lblOutBuff.Caption:= IntToStr(outBuff.Count);
    waitAns:= false;
  except
    on E: Exception do WriteLog('tmrSendTout Error: ' + E.Message, _program);
  end;
end;

procedure TfrmPCTC.PutIntoOutBuff(const sl: TStringList);
var
  i: Integer;
begin
  try
    if not (sl = nil)  then
     for i:=0 to (sl.Count-1) do outBuff.Append(sl[i]);
    lblOutBuff.Caption:= IntToStr(outBuff.Count);
  except
     on E: Exception do WriteLog('PutIntoOutBuff Error: ' + E.Message, _program);
  end;
end;

procedure TfrmPCTC.BitBtn1Click(Sender: TObject);
begin
  try
    inBuff.Clear;
    lblInBuff.Caption:= IntToStr(inBuff.Count);
  except
  end;
end;

procedure TfrmPCTC.BitBtn2Click(Sender: TObject);
begin
  try
    outBuff.Clear;
    lblOutBuff.Caption:= IntToStr(outBuff.Count);
  except
  end;
end;

procedure TfrmPCTC.FormDestroy(Sender: TObject);
begin
  try
    inBuff.SaveToFile('inBuff.txt');
    outBuff.SaveToFile('outBuff.txt');
  except
    on E: Exception do WriteLog('Destroy Error: ' + E.Message, _program);
  end;
end;

procedure TfrmPCTC.FormCreate(Sender: TObject);
begin
  Error:='';
end;

end.
