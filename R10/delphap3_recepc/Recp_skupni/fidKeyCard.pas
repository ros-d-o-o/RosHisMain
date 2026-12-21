unit fidKeyCard;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ScktComp, StdCtrls, ExtCtrls;

type
  dataPacket = packed record
      CMD:              Array[0..5] of AnsiChar;
      imeGosta:         Array[0..49] of AnsiChar;
      vip:              AnsiChar; // Y, N
      soba:             Array[0..5] of AnsiChar;
      stGosta:          Array[0..7] of AnsiChar;
      stKartic:         AnsiChar;
      duplikat:         AnsiChar; // Y, N
      kodirnik:         AnsiChar; // stevilka kodirnika
      delovnaPostaja:   Array[0..6] of AnsiChar; // ime delovne postaje
      datumPrihoda:     TDate;
      datumOdhoda:      TDate;
      opcijaKartice:    Array[0..20] of AnsiChar;
  end;

  answerPacket = packed record
      CMD:              Array[0..5] of AnsiChar;
      status:           Array[0..5] of AnsiChar;
      kodirnik:         AnsiChar; // stevilka kodirnika
      delovnaPostaja:   Array[0..6] of AnsiChar; // ime delovne postaje
      text:             Array[0..49] of AnsiChar;
  end;

  TfrmFidKC = class(TForm)
    tcpClient: TClientSocket;
    tmrDisconnect: TTimer;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    lblCmd: TLabel;
    lblStatus: TLabel;
    lblKodirnik: TLabel;
    lblWS: TLabel;
    lblText: TLabel;
    Label6: TLabel;
    lblSocketStatus: TLabel;
    tmrForm: TTimer;
    procedure tcpClientConnect(Sender: TObject; Socket: TCustomWinSocket);
    procedure tmrDisconnectTimer(Sender: TObject);
    procedure tcpClientDisconnect(Sender: TObject;
      Socket: TCustomWinSocket);
    procedure tcpClientRead(Sender: TObject; Socket: TCustomWinSocket);
    procedure tcpClientError(Sender: TObject; Socket: TCustomWinSocket;
      ErrorEvent: TErrorEvent; var ErrorCode: Integer);
    procedure tcpClientConnecting(Sender: TObject;
      Socket: TCustomWinSocket);
    procedure tmrFormTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }

  public
    { Public declarations }

    TCPPort: Integer;
    TCPAddress: String;


    imeGosta:         AnsiString;
    vip:              AnsiChar; // Y, N
    soba:             AnsiString;
    stGosta:          AnsiString;
    stKartic:         AnsiChar;
    duplikat:         AnsiChar; // Y, N
    kodirnik:         AnsiChar; // stevilka kodirnika
    delovnaPostaja:   AnsiString; // ime delovne postaje
    datumPrihoda:     TDate;
    datumOdhoda:      TDate;
    opcijaKartice:    AnsiString;

    ConnectionTimeout: Integer; // time to wait for connection in 0,1s
    AnswerTimeout: Integer; // time to wait for answer in 0,1s
    ConnectionTime: Cardinal; //time to stay connected in ms
    ShowForm: Boolean; //
    FormTime: Cardinal; //time to show the form



    function Connect:Boolean;
    function CheckIn:Boolean;
    function CheckOut:Boolean;
    function WaitAnswer:Boolean;
    function RefreshForm:Boolean;


  end;

var
  frmFidKC: TfrmFidKC;
  msgData: dataPacket;
  ansData: answerPacket;
  noAnswer: Boolean;
  connectionFailed: Boolean;


const
  _MAKE_NEW_KEY = 'KN';
  _MAKE_KEY_DUPLICATE = 'KD';
  _CANCEL_KEY = 'KC';

implementation

{$R *.DFM}

function  TfrmFidKC.RefreshForm:Boolean;
begin
  try
    frmFidKC.Visible:= ShowForm;
    tmrForm.Interval:= FormTime;
    lblCmd.Caption:= ansData.CMD;
    lblStatus.Caption:= ansData.status;
    lblKodirnik.Caption:= ansData.kodirnik;
    lblWS.Caption:= ansData.delovnaPostaja;
    lblText.Caption:= ansData.text;
  except
  end;
end;

function  TfrmFidKC.WaitAnswer:Boolean;
var
  count: Integer;
begin
  try
    Result:= false;
    count:=0;
    while tcpClient.Socket.Connected and (count<AnswerTimeout) and noAnswer do   // wait for the socket to establish
    begin
      Inc(count);
      Application.ProcessMessages;
      Sleep(100);
      if (not tcpClient.Socket.Connected) and noAnswer then
        begin
          //sleep(100);
          try
            Connect;
            //ShowMessage('Povezava je bila ponovno vzpostavljena.' + inttostr(count) + ' / ' + IntToStr(AnswerTimeout));
          except
            ShowMessage('Povezave ni uspelo vzpostaviti.');
          end
        end;
    end;
    if noAnswer then
    begin
      ansData.CMD:= 'LOCAL';
      ansData.text:= 'No answer';
      ansData.status:='ERR';
      RefreshForm;
    end else
    begin
      tcpClient.Active:= false;
      lblSocketStatus.Caption:= 'Idle';
    end;
  except
  end;
end;


function  TfrmFidKC.Connect:Boolean;
var
  count: Integer;
begin
  try
    Result:= False;
    frmFidKC.Visible:= ShowForm;
    tmrForm.Interval:= FormTime;
    connectionFailed:= false;
    tcpClient.Port:= TCPPort;
    tcpClient.Address:= TCPAddress;
    tcpClient.Active:= true;
    count:=0;
    while (not tcpClient.Socket.Connected)and (count<ConnectionTimeout) do   // wait for the socket to establish
    begin
      Inc(Count);
      Application.ProcessMessages;
      Sleep(100); 
    end;
    noAnswer:= true;
    if count<ConnectionTimeout then Result:=true else
    begin
      tcpClient.Active:= false;
      connectionFailed:= true;
      lblSocketStatus.Caption:= 'Idle';
    end;

  except
  end;

end;

function  TfrmFidKC.CheckIn:Boolean;
begin
  try
    Result:= false;
    if Connect then
    begin
      msgData.CMD:= _MAKE_NEW_KEY;
      StrPCopy(msgData.imeGosta, imeGosta);
      msgData.vip:= vip;
      StrPCopy(msgData.soba, soba);
      StrPCopy(msgData.stGosta, stGosta);
      msgData.stKartic:= stKartic;
      msgData.duplikat:= duplikat;
      msgData.kodirnik:= kodirnik;
      StrPCopy(msgData.delovnaPostaja, delovnaPostaja);
      msgData.datumPrihoda := datumPrihoda;
      msgData.datumOdhoda := datumOdhoda;
      StrPCopy(msgData.opcijaKartice, opcijaKartice);
      
      tcpClient.Socket.SendBuf(msgData, sizeof(dataPacket));     //send the data
      WaitAnswer;
      Result:= (ansData.Status='OK');
    end else
    begin
      ansData.CMD:= 'LOCAL';
      ansData.text:='Unable to connect';
      ansData.Status:='ERR';
      RefreshForm;

    end;
  except
  end;

end;

function  TfrmFidKC.CheckOut:Boolean;
begin
  try
    Result:= false;
    if Connect then
    begin
      msgData.CMD:= _CANCEL_KEY;
      StrPCopy(msgData.soba, soba);
      StrPCopy(msgData.stGosta, stGosta);
      msgData.kodirnik:= kodirnik;
      StrPCopy(msgData.delovnaPostaja, delovnaPostaja);
      tcpClient.Socket.SendBuf(msgData, sizeof(dataPacket));     //send the data
      WaitAnswer;
      Result:= (ansData.Status='OK');
    end else
    begin
      ansData.CMD:= 'LOCAL';
      ansData.text:='Unable to connect';
      ansData.Status:='ERR';
      RefreshForm;

    end;

  except
  end;

end;

procedure TfrmFidKC.tcpClientConnect(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  lblSocketStatus.Caption:= 'Connected';
  tmrDisconnect.Interval:=ConnectionTime;
  tmrDisconnect.Enabled:= true;
end;

procedure TfrmFidKC.tmrDisconnectTimer(Sender: TObject);
begin
  tcpClient.Active:= false;
end;

procedure TfrmFidKC.tcpClientDisconnect(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  lblSocketStatus.Caption:= 'Idle';
  tmrDisconnect.Enabled:= true;
end;

procedure TfrmFidKC.tcpClientRead(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  Socket.ReceiveBuf(ansData, sizeof(answerPacket)); //Longest message possible
  noAnswer:= false;
  RefreshForm;
end;
procedure TfrmFidKC.tcpClientError(Sender: TObject;
  Socket: TCustomWinSocket; ErrorEvent: TErrorEvent;
  var ErrorCode: Integer);
begin
  if ErrorCode=10061 then
  begin
    tcpClient.Active:=  false;
    sleep(100);
    Application.ProcessMessages;
    tcpClient.Active:= not connectionFailed;
    ErrorCode:=0;

  end;

end;

procedure TfrmFidKC.tcpClientConnecting(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  lblSocketStatus.Caption:= 'Connecting';
end;

procedure TfrmFidKC.tmrFormTimer(Sender: TObject);
begin
  frmFidKC.Visible:= false;
end;

procedure TfrmFidKC.FormCreate(Sender: TObject);
begin
  frmFidKC.Visible:= false;
end;

end.
