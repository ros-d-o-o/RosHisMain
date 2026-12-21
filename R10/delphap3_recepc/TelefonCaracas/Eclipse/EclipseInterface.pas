// Eclipse PayTV interface (RS232)
// v 1.0.2
// Janko Horvat
// Copyright ROS d.o.o.

// Based on PCTCInterface & MENPayTV

// v 0.0.1 - start of dev 14.9.2006
// v 1.0.1 - first release 23.9.2006
// v1.0.2 - ITEM and BALANCE field lenght can be set trough ini


unit EclipseInterface;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  OoMisc, FDPort, StdCtrls, FDStatLt, ExtCtrls, Buttons;

type
  TfrmEclipse = class(TForm)
    comPort: TApdComPort;
    lcCom: TApdSLController;
    gbCom: TGroupBox;
    slRX: TApdStatusLight;
    slTX: TApdStatusLight;
    RX: TLabel;
    TX: TLabel;
    tmrInBuff: TTimer;
    memoTrace: TMemo;
    tmrOutBuff: TTimer;
    tmrSendTout: TTimer;
    lblRoom: TLabel;
    lblAmount: TLabel;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    Label1: TLabel;
    lblInBuff: TLabel;
    Panel2: TPanel;
    Label2: TLabel;
    lblOutBuff: TLabel;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    slCTS: TApdStatusLight;
    slDCD: TApdStatusLight;
    slDSR: TApdStatusLight;
    CTS: TLabel;
    DCD: TLabel;
    Label5: TLabel;
    procedure comPortTriggerAvail(CP: TObject; Count: Word);
    procedure tmrInBuffTimer(Sender: TObject);
    procedure tmrOutBuffTimer(Sender: TObject);
    procedure tmrSendToutTimer(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure memoTraceDblClick(Sender: TObject);

  private
    { Private declarations }
    function LRC(const data: String): Char;
    function Send(data: String): Boolean;

    function HexToInt(num:String): Integer;

    procedure ReadCom;
    procedure Trace( const data: String; const direction: Boolean);
    procedure StoreToInBuff(const msg:String);
    procedure SendRec(const rec: String);
    procedure WriteLog(const data: String; const level: Integer);
    procedure ProcessRec(const rec:String);
    procedure IncTransactionID;


  public
    { Public declarations }
    Baza: Boolean;
    Name: String;
    LogLevel: Integer;
    Error: String;
    ReSend: Integer;
    Zaracunavaj: Boolean;
    Valuta: Integer;
    StoritevPayTV: Integer;
    LinesToHoldInTrace: Integer;
    ItemLength, BalanceLength:Integer;
    procedure PutIntoOutBuff(const sl: TStringList);
    procedure PutIntoOutBuffTrId(const sl: TStringList; const trId: String);
    procedure StoreToOutBuff(const msg: String);
    procedure CreateLog;
    procedure OpenPort;

  end;

var
  frmEclipse: TfrmEclipse;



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

  getData: Boolean;
  getLRC: Boolean;
  inBuffer: String;
  countNAK: Integer;
  countRetry: Integer;
  transactionID: Integer;



const
  CR = #$0d;
  LF = #$0a;

  STX=#$02;
  ETX=#$03;
  ENQ=#$05;
  EOT=#$04;
  ACK=#$06;
  NAK=#$15;
  WACK=#$10;
  HELLO = '9999HELORA      0001YNNNNNNYNNNN2                                        ';
  VER = '9999VER ';
  ERR0 = '9999ERR 0 ';  // unknown error
  ERR1 = '9999ERR 1 '; // unknown command verb
  ERR3 = '9999ERR 3 ';  // room unoccupied


  _in = false;
  _out = true;

  _debug = 3;
  _data = 2;
  _program = 1;
  _noLog = 0;

procedure TfrmEclipse.IncTransactionID;
begin
  try
    Inc(transactionID);
    if transactionID > 999 then transactionID:= 0;

  except
    on E: Exception do WriteLog('IncTransactionID Error: ' + E.Message, _program);
  end;
end;

procedure TfrmEclipse.OpenPort;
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

procedure TfrmEclipse.WriteLog(const data: String; const level: Integer);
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

procedure TfrmEclipse.CreateLog;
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

function TfrmEclipse.HexToInt(num:String): Integer;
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


function TfrmEclipse.LRC(const data: String): char;
var
  tmpLRC: char;
  i: integer;

begin
  try
     tmpLRC := #0;
     for i := 1 to Length(Data) do
     tmpLRC := Chr(Ord(tmpLRC) xor Ord(Data[i]));
     result := tmpLRC;
  except
    on E: Exception do WriteLog('Error Calculating LRC: ' + E.Message, _program);
  end;
end;

function TfrmEclipse.Send(data: String): Boolean;
begin
  try
    comPort.PutString(STX + data + ETX + LRC(data+ETX) );
    Trace('<STX>' + data + '<ETX>' + LRC(data+ETX), _out);
    WriteLog( 'RA --> ' + '<STX>' + data + '<ETX>' + LRC(data+ETX), _data);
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

procedure TfrmEclipse.ReadCom;
var
  ch: Char;
begin
  try
    readingCom:= True;
    while ComPort.CharReady do
    begin
      ch:= ComPort.GetChar;
      if getData and not getLRC then inBuffer:= inBuffer + ch;
      if getLRC then
      begin
        getLRC:= False;
        Trace(Copy(inBuffer,1,Length(inBuffer)-1)+'  <LRC='+ch+'>', _in);
        WriteLog( 'RA --> ' + Copy(inBuffer,1,Length(inBuffer)-1)+'  <LRC='+ch+'>', _data);
        if LRC(inBuffer) = ch then
        begin
          ComPort.PutChar(ACK);
          Trace('<ACK>', _out);
          WriteLog( 'RA --> <ACK>', _data);
          StoreToInBuff(Copy(inBuffer,1,Length(inBuffer)-1));

        end else
        begin
          //Sleep(waitNAK_prm);
          ComPort.PutChar(NAK);
          Trace('<NAK>', _out);
          WriteLog( 'RA --> <NAK>', _data);
        end;
        inBuffer:='';
      end;
      case ch of
       STX:
        begin
          getData:= True;
          getLRC:= False;
          Trace('<STX>', _in);
          end;
       ETX:
        begin
          getData:= False;
          getLRC:= True;
          Trace('<ETX>', _in);
        end;
       {ENQ:
        begin
          getData:= False;
          getLRC:= False;
          countNAK:= 0;
          tmrENQtOut.Enabled:= False;
          memoTrace.Lines.Add(DateTimeToStr(Now)+' <- <ENQ>');
          if busy then
          begin
            ComPort.PutChar(WACK);
            memoTrace.Lines.Add(DateTimeToStr(Now)+' -> <WACK>');
          end else
          begin
            ComPort.PutChar(ACK);
            memoPromet.Lines.Add(DateTimeToStr(Now)+' -> <ACK>');
          end;
        end;}
       {EOT:
        begin
          getData:= False;
          getLRC:= False;
          countNAK:= 0;
          memoTrace.Lines.Add(DateTimeToStr(Now)+' <- <EOT>');
        end;}
       ACK:
        begin
          getData:= False;
          getLRC:= False;
          countNAK:= 0;
          countRetry:= 0;
          //countENQ:= 0;
          Trace('<ACK>', _in);
          //if readyToSend then sendRecord;
          {tmrENQtOut.Enabled:= False;
          if test then ComPort.PutChar(EOT);
          test:= False;}
          tmrSendTout.Enabled:= False;
          waitAns:= false;

        end;
       NAK:
        begin
          Trace('<NAK>', _in);
          //Sleep(waitNAK_prm);
          getData:= False;
          getLRC:= False;
          Inc(countNAK);
          countRetry:= 0;
          if countNAK > ReSend then // PayTV odgovotil z preveè NAK
          begin
            countNAK:=0;
            WriteLog('Nisem moral poslati paketa.(NAKs) ', _program);
            //if readyToSend then sendRecord;
          end else Send(lastRecOut);

        end;
       {WACK:
         begin

           memoTrace.Lines.Add(DateTimeToStr(Now)+' <- <WACK>');
           getData:= False;
           getLRC:= False;
           countENQ:= 0;
           tmrENQtOut.Enabled:= False;
           if sendRec then tmrSendENQ.Enabled:= Enabled;
           if test then
           begin
             test:= False;
             MessageDlg('PayTV sistem je odgovoril z <WACK>. Mogoèe nebo deloval.',
              mtError, [mbOK], 0);
           end;


         end; }
      end;

    end;
    readingCom:= False;
  except
    on E: Exception do
    begin
      WriteLog('ReadCom Error: ' + E.Message, _program);
      readingCom:= False;
    end;

  end;
end;


procedure TfrmEclipse.Trace( const data: String; const direction: Boolean);
begin
  try
    if direction then memoTrace.Lines.Add('--> ' + FormatDateTime('dd.mm.yyyy  hh:nn:ss', Now) + ' : ' + data)
     else memoTrace.Lines.Add('<-- ' + FormatDateTime('dd.mm.yyyy  hh:nn:ss', Now) + ' : ' + data);

    if memoTrace.Lines.Count > LinesToHoldInTrace then memoTrace.Lines.Delete(0);
  except
     on E: Exception do WriteLog('Trace Error: ' + E.Message, _program);
  end;
end;

procedure TfrmEclipse.comPortTriggerAvail(CP: TObject; Count: Word);
begin
  if not readingCom then ReadCom;
end;

procedure TfrmEclipse.StoreToInBuff(const msg:String);
begin
  try
    inBuff.Add(msg);
    lblInBuff.Caption:= IntToStr(inBuff.Count);
  except
    on E: Exception do WriteLog('StoreToInbuff Error: ' + E.Message, _program);
  end;
end;

procedure TfrmEclipse.tmrInBuffTimer(Sender: TObject);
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

procedure TfrmEclipse.tmrOutBuffTimer(Sender: TObject);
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

procedure TfrmEclipse.SendRec(const rec: String);
begin
  try
    Send(rec);
    waitAns:= true;
    tmrSendTout.Enabled:= true;
  except
     on E: Exception do WriteLog('SendRec Error: ' + E.Message, _program);
  end;
end;

procedure TfrmEclipse.tmrSendToutTimer(Sender: TObject);
begin
  try
    tmrSendTout.Enabled:= false;
    tmrSendTout.Interval:= 1000;

    if countRetry > ReSend then
    begin
      countRetry:= 0;
    end else
    begin
      outBuff.Insert(0,lastRecOut);
      Inc(countRetry);
    end;
    lblOutBuff.Caption:= IntToStr(outBuff.Count);
    waitAns:= false;
  except
    on E: Exception do WriteLog('tmrSendTout Error: ' + E.Message, _program);
  end;
end;

procedure TfrmEclipse.PutIntoOutBuff(const sl: TStringList);
var
  i: Integer;
begin
  try
    if not (sl = nil)  then
     for i:=0 to (sl.Count-1) do
     begin
       outBuff.Append('P' + LeftPadChr(IntToStr(transactionID),3 , '0') + sl[i]);
       IncTransactionID;
     end;
    lblOutBuff.Caption:= IntToStr(outBuff.Count);
  except
     on E: Exception do WriteLog('PutIntoOutBuff Error: ' + E.Message, _program);
  end;
end;

procedure TfrmEclipse.PutIntoOutBuffTrId(const sl: TStringList; const trId: String);
var
  i: Integer;
begin
  try
    if not (sl = nil)  then
     for i:=0 to (sl.Count-1) do outBuff.Append(trId + sl[i]);
    lblOutBuff.Caption:= IntToStr(outBuff.Count);
  except
     on E: Exception do WriteLog('PutIntoOutBuff Error: ' + E.Message, _program);
  end;
end;

procedure TfrmEclipse.StoreToOutBuff(const msg: String);
var
  i: Integer;
begin
  try
    outBuff.Append(msg);
    lblOutBuff.Caption:= IntToStr(outBuff.Count);
  except
     on E: Exception do WriteLog('StoreToOutBuff Error: ' + E.Message, _program);
  end;
end;

procedure TfrmEclipse.BitBtn1Click(Sender: TObject);
begin
  try
    inBuff.Clear;
    lblInBuff.Caption:= IntToStr(inBuff.Count);
  except
  end;
end;

procedure TfrmEclipse.BitBtn2Click(Sender: TObject);
begin
  try
    outBuff.Clear;
    lblOutBuff.Caption:= IntToStr(outBuff.Count);
  except
  end;
end;

procedure TfrmEclipse.FormDestroy(Sender: TObject);
begin
  try
    inBuff.SaveToFile('inBuff.txt');
    outBuff.SaveToFile('outBuff.txt');
  except
    on E: Exception do WriteLog('Destroy Error: ' + E.Message, _program);
  end;
end;

procedure TfrmEclipse.FormCreate(Sender: TObject);
begin
  Error:='';
end;

procedure tfrmEclipse.ProcessRec(const rec: String);
var
  trId, msgType: String;
  roomNumber: Integer;
  amount: Double;
  sl: TStringList;
  count, i: Integer;
  tipStoritve: Integer;
  kodaArtikla: Integer;
begin

  try
    trId:= Copy(rec,1,4);
    msgType:= Copy(rec,9,4);
    Trace('MSGType=' + msgType,_in);
    Trace('trId=' + trId,_in);

    if msgType = 'STRT' then // Begin of communication
    begin
      StoreToOutBuff(trId + VER);
      StoreToOutBuff(trId + HELLO);
    end else
    if msgType = 'TEST' then // Begin of communication
    begin
      StoreToOutBuff(trId + VER);
    end else

    if msgType = 'STAT' then // Room data request
    begin
      roomNumber:= StrToInt(Trim(Copy(rec,13,6)));
      sl:= dmPyTVToRec.GetGuestsForPayTV(roomNumber);
      if (sl.Count>0) then PutIntoOutBuffTrId(sl, trId)
      else StoreToOutBuff(trId + ERR3);

    end else
    if msgType = 'POST' then //post charge to guest account
    begin
      Trace('POST',_in);
      roomNumber:= StrToInt(Trim(Copy(rec,13,6)));
      tipStoritve:= StrToInt(Trim(Copy(rec,19,2)));
      kodaArtikla:= StrToInt(delAllExNum(Trim(Copy(rec,21,3))));
      amount:= StrToFloat(Copy(rec,33,8))/100;
      lblRoom.Caption:= 'Soba: ' + IntToStr(roomNumber);
      lblAmount.Caption:= 'Znesek: ' + FloatToStrF(amount,ffFixed,5,2);

      WriteLog('Soba:' + IntToStr(roomNumber) + 'Tip:' + IntToStr(tipStoritve) + 'Koda artikla:' + IntToStr(kodaArtikla) + ' Znesek: ' + FloatToStrF(amount,ffFixed,5,2), _program);

      case tipStoritve of
        1,2,4: begin
                 if Zaracunavaj then

                 if dmPyTVToRec.VpisiPyTVToRec(roomNumber,amount, Valuta, StoritevPayTV, Now()) then StoreToOutBuff(trId + VER)
                 else begin
                   StoreToOutBuff(trId + ERR0);
                   WriteLog('Napaka pri vpisu podatkov v bazo. Soba:' + IntToStr(roomNumber) + ' Znesek: ' + FloatToStrF(amount,ffFixed,5,2) + ' Podatki v naslednji vrsti: ', _program);
                   WriteLog(rec, _program);
                 end

                 else  StoreToOutBuff(trId + VER);
               end;
        6,8: begin
               if Zaracunavaj then

                 if dmPyTVToRec.VpisiMiniBarToRec(0, roomNumber, kodaArtikla, 1) then StoreToOutBuff(trId + VER)
                 else begin
                   StoreToOutBuff(trId + ERR0);
                   WriteLog('Napaka pri vpisu podatkov v bazo. Soba:' + IntToStr(roomNumber) + ' Znesek: ' + FloatToStrF(amount,ffFixed,5,2) + ' Podatki v naslednji vrsti: ', _program);
                   WriteLog(rec, _program);
                 end

                 else  StoreToOutBuff(trId + VER);
             end;
      end;
    end else
    if msgType = 'MSGR' then //Message reqest
    begin
      roomNumber:= StrToInt(Trim(Copy(rec,13,6)));
      StoreToOutBuff(trId + '9999' + 'MTX2' + 'ROS Test Message');
    end else
    if msgType = 'DISP' then   //request for bill diplay
    begin
      roomNumber:= StrToInt(Trim(Copy(rec,13,6)));
      sl:= dmPyTVToRec.RoomBillSL(roomNumber);
      count := sl.Count - 1;
      if (count > -1) then
      begin
        StoreToOutBuff(trId + '0000' + 'ITEM' + FormatDateTime('MMDD',Now()) + 'SALDO       ' + '  ' + Copy(LeftPadChr(sl[0],itemLength,' '),1,itemLength));
        StoreToOutBuff(trId + '9999' + 'ITEM' + FormatDateTime('MMDD',Now()) + 'PLACANO     ' + 'CR' + Copy(LeftPadChr(sl[1],itemLength,' '),1,itemLength));
        StoreToOutBuff(trId + '9999' + 'BAL ' + Copy(LeftPadChr(sl[2],balanceLength,' '),1,balanceLength));
      end else StoreToOutBuff(trId + ERR3);

    end else begin
      //StoreToOutBuff(trId + ERR1);
      WriteLog(' Neznana komanda: ' + msgType, _program);
    end;
  except
    on E: Exception do WriteLog('ProcessMesage: ' + E.Message, _program);
  end;
end;

procedure TfrmEclipse.memoTraceDblClick(Sender: TObject);
begin
  memoTrace.Lines.Clear;
end;

end.
