unit SALTOConnector;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics,
  Controls, Forms, Dialogs, ScktComp, ExtCtrls;

function BlockInput(fBlockInput: Boolean): DWORD; stdcall; external 'user32.DLL';

type TSALTOCommand = (CN,CC,CA,CO,LT,CP,EX,CNM,CCM,CNB,CCB,CNMB,CCMB,CNMBX,CCMBX,P1,P2,P3,L1,L2,L3,WF,WN,WR,Neznano,ES,NC,NF,OV,EP,EF,TD,ED,EA,OS,EO,EV,ER,ROS);

type TipKartice = (Gost,Osebje);

type VrstaKartice = (LM,LR,LC,LD,VK_NEZNANO);

type TSALTOMsg_PrebranaKartica = class
  public
    //Oboje
    EncoderNumber : string;

    //Kartica Gostov
    FirstRoom : string; //Main room - ne sme biti prazno
    SecondRoom : string;
    ThirdRoom : string;
    FourthRoom : string;
    Validity : string; //CI -> card is still valid for main room. CO -> Card not valid since its checked out.
    CopyNumber : char; //0 - original, 1 - first copy, 2 - second copy, I - undefined copy (3+), A - one shot key
    GrantedAuthorisations : string;
    Card_Start : TDateTime;
    Card_End : TDateTime;
    OperatorData : string;

    //Kartica Osebja
    VrstaKartice : VrstaKartice;
    TipKartice : TipKartice;
end;

type TSALTOMsg_Odgovor = class
  public
    Command : TSaltoCommand;
    EncoderNumber : string;
    IsError : boolean;
    ErrorMsg : string;

    SerijskaStevilkaKartice : string; //samo pri CN
    PrebranaKartica : TSALTOMsg_PrebranaKartica; //samo pri LT
    TelefonskaStevila : string; //samo pri CNM / CCM
    Line1Data : string; //samo pri L1
    Line2Data : string; //samo pri L2
    Line3Data : string; //samo pri L3
  constructor Create(_Command : TSALTOCommand; _EncoderNumber : string); overload;
  constructor Create(RosError : string); overload;
end;

type TSALTOMsg = class
  private
  public
    var
    Command : TSALTOCommand;
    Msg : string;

    StevecACK : integer;
    ENQ_ANSWER : char;
    Odgovor : TSALTOMsg_Odgovor;
    Koncano : boolean;
    PovratniPodatki : string;
    constructor Create(Data : string); virtual;
end;



type TSALTOMsg_CN = class(TSALTOMsg) //ENCODE NEW GUEST CARD
  {
    EncoderNumber -- številka encoderja
    RetentionMode -- R [vrne takoj],E,T [vrneta ko umaknejo kartico iz èitalnika]
    FirstRoom -- prva soba ki jo lahko odklepa
    SecondRoom -- druga soba ki jo lahko odklepa
    ThirdRoom -- tretja soba ki jo lahko odklepa
    FourthRoom -- èetrta soba ki jo lahko odklepa
    AuthorisationsGranted -- Vmesna Tabela - 62 moznosti - list of chars - èe ni nastavljeno vzame default iz SALTO DB
    AuthorisationsDenied -- Vmesna Tabela - 62 moznosti - list of chars - èe ni nastavljeno vzame default iz SALTO DB
    Card_Start -- brez tega podatka je veljavna takoj
    Card_End -- brez tega podatka je veljavna 1 dan ali default nastavitev v locking planu v SALTO DB
    OperatorData -- ID Uporabnika [ali PMS po defaultu]
    Track1Data -- ostali podatki ... ascii brez | znaka
    Track2Data -- ostali podatki ... ascii brez | znaka
    Track3Data -- ostali podatki ... ascii brez | znaka
    ReturnCardSerialNumber -- 0 [ne vrne serijske številke], 1 [ena se vrne], 2 [vse se vrnejo loèene z vejicami v primeru veèih CNx]

    NumCopies -- število kopij, ki se programirajo
  }
  public
    EncoderNumber : string;
    RetentionMode : char;
    FirstRoom : string;
    SecondRoom : string;
    ThirdRoom : string;
    FourthRoom : string;
    AuthorisationsGranted : string;
    AuthorisationsDenied : string;
    Card_Start : TDateTime;
    Card_End : TDateTime;
    OperatorData : string;
    Track1Data : string;
    Track2Data : string;
    Track3Data : string;
    ReturnCardSerialNumber : integer;

    NumCopies : integer;


    //èe dodajamo nove ne pozabit dodati v create

    constructor Create(_EncoderNumber : string; _RetentionMode : char; _FirstRoom : string; _NumCopies : integer = 0); reintroduce;
end;

type TSALTOMsg_CC = class(TSALTOMsg) //COPY GUEST CARD
  public
    //poglej v TSALTOMsg_CN kaj posamezne stvari pomenijo
    EncoderNumber : string;
    RetentionMode : char;
    FirstRoom : string;
    SecondRoom : string;
    ThirdRoom : string;
    FourthRoom : string;
    AuthorisationsGranted : string;
    AuthorisationsDenied : string;
    Card_Start : TDateTime;
    Card_End : TDateTime;
    OperatorData : string;
    Track1Data : string;
    Track2Data : string;
    Track3Data : string;
    ReturnCardSerialNumber : integer;

    NumCopies : integer;

    //èe dodajamo nove ne pozabit dodati v create

    constructor Create(_EncoderNumber : string; _RetentionMode : char; _FirstRoom : string; _NumCopies : integer = 0); reintroduce;
end;

type TSALTOMsg_CA = class(TSALTOMsg) //SINGLE OPENING CARD
  //poglej v TSALTOMsg_CN kaj posamezne stvari pomenijo
  private
    //PRIVATE KER SO IGNORED / ALI PA PREDNASTAVLJENI TAKO DA JIH NE SMEMO DOVOLITI NASTAVLJATI
    SecondRoom : string;
    ThirdRoom : string;
    FourthRoom : string;
    AuthorisationsGranted : string;
    AuthorisationsDenied : string;
    Card_Start : TDateTime;
    Card_End : TDateTime;
    Track1Data : string;
    Track2Data : string;
    Track3Data : string;
  public
    EncoderNumber : string;
    RetentionMode : char;
    FirstRoom : string;
    OperatorData : string;
    ReturnCardSerialNumber : integer;

    NumCopies : integer;

    //èe dodajamo nove ne pozabit dodati v create

    constructor Create(_EncoderNumber : string; _RetentionMode : char; _FirstRoom : string; _NumCopies : integer = 0); reintroduce;
end;

type TSALTOMsg_EX = class(TSALTOMsg) //ABORT TASK / CANCEL
  public
    EncoderNumber : string;
    constructor Create(_EncoderNumber : string); reintroduce;
end;

type TSALTOMsg_CO = class(TSALTOMsg) //CHECKOUT
  private
    EncoderNumber : string;
  public
    RoomToCheckOut : string;
    constructor Create(_RoomToCheckOut : string); reintroduce;
end;

type TSALTOMsg_CP = class(TSALTOMsg) //CANCEL LOST KEY
  private
    EncoderNumber : string;
  public
    Room_LostKey : string;
    constructor Create(_Room_LostKey : string); reintroduce;
end;

type TSALTOMsg_LT = class(TSALTOMsg) //READ CONTENT OF A CARD
  public
    EncoderNumber : string;
    RetentionMode : char;
    constructor Create(_EncoderNumber : string; _RetentionMode : char); reintroduce;
end;

type TSALTOMsg_CNM = class(TSALTOMsg) //CHECK IN FOR MOBILE APPS
  private
    //NOT SUPPORTED BY SALTO
    Track1Data : string;
    Track2Data : string;
    Track3Data : string;
  public
    TelephoneNumber : string;
    FirstRoom : string;
    SecondRoom : string;
    ThirdRoom : string;
    FourthRoom : string;
    AuthorisationsGranted : string;
    AuthorisationsDenied : string;
    Card_Start : TDateTime;
    Card_End : TDateTime;
    TextMessage : string;
    OperatorData : string;
    constructor Create(_TelephoneNumber : string; _FirstRoom : string; _TextMessage : string); reintroduce;
end;

type TSALTOMsg_CCM = class(TSALTOMsg) //CHECK IN FOR MOBILE APPS
  private
    //NOT SUPPORTED BY SALTO
    Track1Data : string;
    Track2Data : string;
    Track3Data : string;
  public
    TelephoneNumber : string;
    FirstRoom : string;
    SecondRoom : string;
    ThirdRoom : string;
    FourthRoom : string;
    AuthorisationsGranted : string;
    AuthorisationsDenied : string;
    Card_Start : TDateTime;
    Card_End : TDateTime;
    TextMessage : string;
    OperatorData : string;
    constructor Create(_TelephoneNumber : string; _FirstRoom : string; _TextMessage : string); reintroduce;
end;

type TSALTOMsg_P = class(TSALTOMsg)
  public
  Line : string; //P1,P2,P3
  EncoderNumber : string;
  RetentionMode : char;
  TextToWrite : string;
  constructor Create(_LineNumber : integer; _EncoderNumber : string; _RetentionMode : char; _TextToWrite : string); reintroduce;
end;

type TSALTOMsg_L = class(TSALTOMsg)
  public
  Line : string; //L1,L2,L3
  EncoderNumber : string;
  RetentionMode : char;
  constructor Create(_LineNumber : integer; _EncoderNumber : string; _RetentionMode : char); reintroduce;
end;

type
  TmodulSALTO = class(TForm)
    SALTOClientSocket: TClientSocket;
    AckTimer: TTimer;
    ConnectTimer: TTimer;
    MessageRecieveTimer: TTimer;
    procedure SALTOClientSocketDisconnect(Sender: TObject;
      Socket: TCustomWinSocket);
    procedure SALTOClientSocketError(Sender: TObject; Socket: TCustomWinSocket;
      ErrorEvent: TErrorEvent; var ErrorCode: Integer);
    procedure SALTOClientSocketRead(Sender: TObject; Socket: TCustomWinSocket);
    procedure AckTimerTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SALTOClientSocketConnect(Sender: TObject;
      Socket: TCustomWinSocket);
    procedure ConnectTimerTimer(Sender: TObject);
    procedure SALTOClientSocketConnecting(Sender: TObject;
      Socket: TCustomWinSocket);
    procedure MessageRecieveTimerTimer(Sender: TObject);
  private
    { Private declarations }
    logFile : TextFile;



    class function StringToSALTOCommand(cmd : string) : TSALTOCommand;
    class function SALTOCommandToString(cmd : TSALTOCommand) : string;
    class function VrstaKarticeToString(vk : VrstaKartice) : string;
    class function StringToVrstaKartice(vk : string) : VrstaKartice;
    class function VrniFormatiranDatum(Datum : TDateTime) : string;
    class function DobiDatumIzFormatiranegaStringa(Datum : string) : TDateTime;

    function SendMessage(msg : TSALTOMsg) : integer;

    function CheckCRC(const data: String): Boolean;
    function CRCCharToString(ch: Char): String;
    function CRCStringToChar(const crc: String): Char;
    function CalculateCRC(const rec: String): String;

    function PrepareSALTOMsg(msg : TSALTOMsg) : integer;
    function EncodeNewGuestCard(msg : TSALTOMsg_CN) : integer; //CN
    function CopyGuestCard(msg : TSALTOMsg_CC) : integer; //CC
    function SingleOpeningCard(msg : TSALTOMsg_CA) : integer; //CA
    function Checkout(msg : TSALTOMsg_CO) : integer; //CO
    function CancelLostKey(msg : TSALTOMsg_CP) : integer; //CP
    function BeriKartico(msg : TSALTOMsg_LT) : integer; //LT
    function CheckInMobile(msg : TSALTOMsg_CNM) : integer; //CNM
    function CopyGuestCardMobile(msg : TSALTOMsg_CCM) : integer; //CCM;
    function ZapisiLinijo(msg : TSALTOMsg_P) : integer; //P1,P2,P3
    function BeriLinijo(msg : TSALTOMsg_L) : integer; //L1,L2,L3
    function AbortTask(msg : TSALTOMsg_EX) : integer; //EX

    function SALTOErrorMessage(Command : TSALTOCommand) : string;

    function ProcesirajData(data : string) : TSALTOMsg_Odgovor;
    function DolociTipKarticePriBranju(data : string) : TipKartice;
    procedure CreateLog();

    procedure SendData(msg : string);
    procedure SendRaw(msg : string);
    procedure WriteLog(const data: String);
    procedure Connect(IP : string; Port : integer);

    var
      data: string;
      ConnectTimeout : boolean;
      Connected : boolean;
      Connecting : boolean;
      MessageQueue : TList;
      MsgRecieveTimeout : boolean;
  public
    { Public declarations }
    function PosljiSaltoCommand(SaltoMsg : TSALTOMsg) : TSALTOMsg;
    procedure CancelMessagesAndClose(msg : string);
    procedure Disconnect();
  end;

var
  modulSALTO: TmodulSALTO;

const
    STX = #02;
    ETX = #03;
    ACK = #06;
    NAK = #21;
    ENQ = #05;
    RET = #13;
    FS = #179;

implementation

{$R *.dfm}

uses DateUtils,StrUtils,Globals, Global_params, StrFunc;

constructor TSALTOMsg.Create(Data: string);
var Grupa : TStringList;
    Zacetnik : string;
begin
  Grupa := TStringList.Create;
  Grupa.Delimiter := #179;
  Grupa.StrictDelimiter := true;
  Grupa.DelimitedText := Data;

//  Command := TmodulSALTO.StringToSALTOCommand(Grupa[0].Replace(STX,''));
  Zacetnik :=  Grupa[0];
  Command := TmodulSALTO.StringToSALTOCommand(Replace(Zacetnik,STX,'',false));
  Grupa[0] := Zacetnik;
  Msg := Data;
  ENQ_ANSWER := #0;
  PovratniPodatki := '';
  StevecACK := 0;
end;

constructor TSALTOMsg_CN.Create(_EncoderNumber : string; _RetentionMode : char; _FirstRoom : string; _NumCopies : integer);
begin
  Command := CN;
  EncoderNumber := _EncoderNumber;
  RetentionMode := _RetentionMode;
  FirstRoom := _FirstRoom;
  OperatorData := 'PMS';
end;

constructor TSALTOMsg_CC.Create(_EncoderNumber : string; _RetentionMode : char; _FirstRoom : string; _NumCopies : integer);
begin
  Command := CC;
  EncoderNumber := _EncoderNumber;
  RetentionMode := _RetentionMode;
  FirstRoom := _FirstRoom;
  OperatorData := 'PMS';
end;

constructor TSALTOMsg_CA.Create(_EncoderNumber : string; _RetentionMode : char; _FirstRoom : string; _NumCopies : integer);
var curDateTime : TDateTime;
begin
  Command := CA;
  EncoderNumber := _EncoderNumber;
  RetentionMode := _RetentionMode;
  FirstRoom := _FirstRoom;

  curDateTime := Now;

  Card_Start := curDateTime;
  Card_End := IncHour(curDateTime,1);
  OperatorData := 'PMS';
end;

constructor TSALTOMsg_CO.Create(_RoomToCheckOut: string);
begin
  Command := CO;
  EncoderNumber := '0';
  RoomToCheckOut := _RoomToCheckOut;
end;

constructor TSALTOMsg_CP.Create(_Room_LostKey: string);
begin
  Command := CP;
  EncoderNumber := '0';
  Room_LostKey := _Room_LostKey;
end;

constructor TSALTOMsg_LT.Create(_EncoderNumber: string; _RetentionMode : char);
begin
  Command := LT;
  EncoderNumber := _EncoderNumber;
  RetentionMode := _RetentionMode;
end;

constructor TSALTOMsg_CNM.Create(_TelephoneNumber: string; _FirstRoom: string; _TextMessage: string);
begin
  Command := CNM;
  TelephoneNumber := _TelephoneNumber;
  FirstRoom := _FirstRoom;
  TextMessage := _TextMessage;
end;

constructor TSALTOMsg_CCM.Create(_TelephoneNumber: string; _FirstRoom: string; _TextMessage: string);
begin
  Command := CCM;
  TelephoneNumber := _TelephoneNumber;
  FirstRoom := _FirstRoom;
  TextMessage := _TextMessage;
end;

constructor TSALTOMsg_P.Create(_LineNumber: Integer; _EncoderNumber: string; _RetentionMode: Char; _TextToWrite: string);
begin
  Command := modulSALTO.StringToSALTOCommand('P' + IntToStr(_LineNumber));
  EncoderNumber := _EncoderNumber;
  RetentionMode := _RetentionMode;
  TextToWrite := _TextToWrite;
end;

constructor TSALTOMsg_L.Create(_LineNumber: Integer; _EncoderNumber: string; _RetentionMode: Char);
begin
  Command := modulSALTO.StringToSALTOCommand('L' + IntToStr(_LineNumber));
  EncoderNumber := _EncoderNumber;
  RetentionMode := _RetentionMode;
end;

constructor TSALTOMsg_EX.Create(_EncoderNumber : string);
begin
  Command := EX;
  EncoderNumber := _EncoderNumber;
end;

function TmodulSALTO.SALTOErrorMessage(Command : TSALTOCommand) : string;
begin
  case Command of
    ES: Result := 'Nepravilni podatki poslani iz strani PMS (neznana komanda, nesmiselni parametri ali nedovoljene èrke.';
    NC: Result := 'Ni komunikacije. Programator se ne odziva. (Ali je izklopljen ali pa ni pravilno povezan na raèunalnik.';
    NF: Result := 'Ni datotek. Baza podatkov na vmesniku je poškodovana ali pa ne obstaja.';
    OV: Result := 'Overflow. Programator je zaseden in še ne more sprejeti naslednjega taska.';
    EP: Result := 'Napaka pri branju kartice. Kartica ni bila najdena ali pa je bila napaèno vstavljena v programator.';
    EF: Result := 'Napaka v formatu. Kartica je bila programirana v drugem sistemu ali pa je poškodovana.';
    TD: Result := 'Neznana soba. Ni mogoèe programirati kartice za sobo ki ne obstaja.';
    ED: Result := 'Timeout Error. Programator je predolgo na kartico. Operacija preklicana.';
    EA: Result := 'Ni mogoèe narediti kopije kartice, v sobi ni prijavljenih gostov / master kartice.';
    OS: Result := 'Napaka. Soba je izven uporabe.';
    EO: Result := 'Napaka. Željena kartica je programirana na drugem programatorju.';
    EV: Result := 'Napaka. Kartica je veljavna za osebje in se ne more programirati z željeno operacijo.';
    ER: Result := 'Generalna napaka.';
  end;
end;

constructor TSALTOMsg_Odgovor.Create(_Command: TSALTOCommand; _EncoderNumber: string);
begin
  Command := _Command;
  EncoderNumber := _EncoderNumber;

  case Command of
    CN,CC,CA,CO,LT,CP,CCM,CNM,EX,CNB,CCB,CNMB,CCMB,CNMBX,CCMBX,P1,P2,P3,L1,L2,L3,WF,WN,WR:
    begin
      isError := false;
    end;
    Neznano:
    begin
      isError := true;
      ErrorMsg := 'Neznani odgovor SALTO strežnika.';
    end;
    ES,NC,NF,OV,EP,EF,TD,ED,EA,OS,EO,EV,ER:
    begin
      isError := true;
      ErrorMsg := modulSALTO.SALTOErrorMessage(Command);
    end;
  end;
end;

constructor TSALTOMsg_Odgovor.Create(RosError : string);
begin
  Command := ROS;
  EncoderNumber := '-1';
  isError := true;
  ErrorMsg := RosError;
  SerijskaStevilkaKartice := '';
end;

procedure TmodulSALTO.SALTOClientSocketConnect(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  Connected :=  true;
  ConnectTimeout := false;
  WriteLog('Uspešno vzpostavljena povezava na SALTO Server.');
  Connecting := false;
  ConnectTimer.Enabled := false;
  MessageRecieveTimer.Enabled := false;
end;

procedure TmodulSALTO.SALTOClientSocketConnecting(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  Connecting := true;
end;

procedure TmodulSALTO.SALTOClientSocketDisconnect(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  Connected := false;
  Connecting := false;
  ConnectTimeout := false;
  MsgRecieveTimeout := false;
  ConnectTimer.Enabled := false;
  MessageRecieveTimer.Enabled := false;
end;

procedure TmodulSALTO.Disconnect();
begin
  SALTOClientSocket.Active := false;
//  BlockInput(false);
  WriteLog('Disconnected iz SALTO Servera.');
end;

procedure TmodulSALTO.CancelMessagesAndClose(msg : string);
begin
  TSALTOMsg(MessageQueue[0]).Odgovor := TSALTOMsg_Odgovor.Create(msg);
  TSALTOMsg(MessageQueue[0]).Odgovor.IsError := true;
  TSALTOMsg(MessageQueue[0]).Koncano := true;
end;

procedure TmodulSALTO.SALTOClientSocketError(Sender: TObject;
  Socket: TCustomWinSocket; ErrorEvent: TErrorEvent; var ErrorCode: Integer);
begin
  WriteLog('SocketException : ' + IntToStr(ErrorCode) + ' - ' + SysErrorMessage(ErrorCode));

  SALTOClientSocket.Active := false;

  Connected := false;
  Connecting := false;
  MsgRecieveTimeout := false;
  ConnectTimeout := false;

  ConnectTimer.Enabled := false;
  MessageRecieveTimer.Enabled := false;

  if(MessageQueue.Count > 0) then
  begin
    TSALTOMsg(MessageQueue[0]).ENQ_ANSWER := NAK;
    TSALTOMsg(MessageQueue[0]).Odgovor := TSALTOMsg_Odgovor.Create('Napaka pri povezavi med komunikacijo err. code: ' + IntToStr(ErrorCode) + ' - ' + SysErrorMessage(ErrorCode));
    TSALTOMsg(MessageQueue[0]).Koncano := true;
  end;
end;

procedure TmodulSALTO.SALTOClientSocketRead(Sender: TObject;
  Socket: TCustomWinSocket);
var
  i, len: integer;
  ch: char;
  buff: String;
  OdgovorMsg : TSALTOMsg_Odgovor;
  ETXPosition : integer;
  curMessage : TSALTOMsg;
begin
    buff:= SALTOClientSocket.Socket.ReceiveText;
    WriteLog('PMS <-- SALTO : ' + buff);
    len := Length(buff);

    ETXPosition := ansipos(ETX, buff);
    if((ETXPosition > 0) and (len>EtxPosition)) then
    begin
      Delete(buff, EtxPosition+1, len-ETXPosition);
    end;

    for i:=1 to len do
    begin
      ch:= buff[i];
      case ch of
        STX:
        begin
          if data>'' then WriteLog('Before <STX>: ' + data);
          data:='';
        end;

        ETX:
        begin
          if(MessageQueue.Count > 1)
          then curMessage := MessageQueue[MessageQueue.Count-1]
          else curMessage := MessageQueue[0];

          if(MessageQueue.Count > 0) then
          begin
            curMessage.PovratniPodatki := data;
            OdgovorMsg := ProcesirajData(data);
            curMessage.Odgovor := OdgovorMsg;
            curMessage.Koncano := true;
          end;
          data:= '';
        end;

        ACK:
        begin
          if(MessageQueue.Count > 1)
          then curMessage := MessageQueue[MessageQueue.Count-1]
          else curMessage := MessageQueue[0];

          curMessage.StevecACK := curMessage.StevecACK + 1;
          AckTimer.Enabled:= false;

          if(MessageQueue.Count > 0) then
          begin
            if(curMessage.ENQ_ANSWER = #0)
            then
            begin
              curMessage.ENQ_ANSWER := ACK;
              SendData(curMessage.Msg);
            end;
          end
          else
          begin
            WriteLog('PMS recieved ACK but MessageQueue Empty.');
          end;
         end;

        NAK:
        begin
          AckTimer.Enabled:= false;

          if(MessageQueue.Count > 1)
          then curMessage := MessageQueue[MessageQueue.Count-1]
          else curMessage := MessageQueue[0];

          if(MessageQueue.Count > 0) then
          begin
            curMessage.ENQ_ANSWER := NAK;
            curMessage.Odgovor := TSALTOMsg_Odgovor.Create('SALTO Server trenutno prezaseden ali napaèni LRC.');
            WriteLog(TSALTOMsg_Odgovor(curMessage.Odgovor).ErrorMsg);
            curMessage.Koncano := true;
          end
          else
          begin
            WriteLog('PMS recieved ACK but MessageQueue Empty.');
          end;
        end;
        else
        begin
          data:= data + ch;
        end;
      end;
    end;
end;

class function TmodulSALTO.VrstaKarticeToString(vk : VrstaKartice) : string;
begin
  case vk of
    LM: Result := 'LM';
    LR: Result := 'LR';
    LC: Result := 'LC';
    LD: Result := 'LD';
    else Result := 'Neznano';
  end;
end;

class function TmodulSALTO.StringToVrstaKartice(vk : string) : VrstaKartice;
begin
  if(vk = 'LM') then Result := LM
  else if(vk = 'LR') then Result := LR
  else if(vk = 'LC') then Result := LC
  else if(vk = 'LD') then Result := LD
  else Result := VK_NEZNANO;
end;

class function TmodulSALTO.DobiDatumIzFormatiranegaStringa(Datum : string) : TDateTime;
var StrLen : integer;
var Leto,Mesec,Dan,Ura,Minuta,Sekunda,Milisekunda : Word;
var Grupa : TStringList;
begin
  StrLen := Length(Datum);

  if(StrLen = 8) then //brez minut
  begin
    Leto := StrToInt(copy(Datum,7,2));
    Mesec := StrToInt(copy(Datum,5,2));
    Dan := StrToInt(copy(Datum,3,2));
    Ura := StrToInt(copy(Datum,1,2));
    Minuta := 0;
    Sekunda := 0;
    Milisekunda := 0;
  end
  else if (StrLen = 10) then //z minutami
  begin
    Leto := StrToInt(copy(Datum,9,2));
    Mesec := StrToInt(copy(Datum,7,2));
    Dan := StrToInt(copy(Datum,5,2));
    Ura := StrToInt(copy(Datum,1,2));
    Minuta := StrToInt(copy(Datum,3,2));
    Sekunda := 0;
    Milisekunda := 0;
  end
  else
  begin
    Leto := 1899;
    Mesec := 12;
    Dan := 31;
    Ura := 0;
    Minuta := 0;
    Sekunda := 0;
    Milisekunda := 0;
  end;

  if((StrLen = 8) or (StrLen = 10)) then Leto := 2000 + Leto;

  Result := EncodeDateTime(Leto,Mesec,Dan,Ura,Minuta,Sekunda,Milisekunda);
end;

function TmodulSALTO.ProcesirajData(data : string) : TSALTOMsg_Odgovor;
var
curMsg : TSALTOMsg;
ODG : TSALTOMsg_Odgovor;
Grupa : TStringList;
curTipKartice : TipKartice;
tempKarticaInfo : TSALTOMsg_PrebranaKartica;
begin
  curMsg := TSALTOMsg.Create(data);
  ODG := nil;

  Grupa := TStringList.Create;
  Grupa.Delimiter := #179;
  //Grupa.Delimiter := '|'; //for IAN TCP DEBUG
  Grupa.DelimitedText := Data;

  if(Grupa.Count = 0) then
  begin
    WriteLog('Prazen procesiraj data : ' + data);
    TSALTOMsg(MessageQueue[0]).Koncano := true;
    TSALTOMsg(MessageQueue[0]).Odgovor := TSALTOMsg_Odgovor.Create('Prazen odgovor brez podatkov. Kartica se ni uspešno programirala. Poskusite ponovno.');
    Abort;
  end;

  if(Grupa.Count = 1)
  then curMsg.Command := StringToSaltoCommand(Grupa[0])
  else curMsg.Command := StringToSaltoCommand(Grupa[1]);

  case curMsg.Command of
    ES,NC,NF,OV,EP,EF,TD,ED,EA,OS,EO,EV,ER:
    begin
      ODG := TSALTOMsg_Odgovor.Create(curMsg.Command,'-1');
    end;
  end;

  if((curMsg.Command = CNM) or (curMsg.Command = CCM))
  then ODG := TSALTOMsg_Odgovor.Create(curMsg.Command,'-1')
  else
  begin
    if(Grupa.Count >= 3)
    then ODG := TSALTOMsg_Odgovor.Create(curMsg.Command,Grupa[2]);
  end;

  if ((curMSG.Command = CN) or (curMSG.Command = CC) or (curMSG.Command = CA)) then
  begin
    if(Grupa.Count >= 4)
    then ODG.SerijskaStevilkaKartice := Grupa[3];
  end
  else if(curMSG.Command = ER) then
  begin
    if(Grupa.Count >= 4)
    then ODG.ErrorMsg := ODG.ErrorMsg + ' ' + Grupa[3];
  end
  else if ((curMSG.Command = CNM) or (curMSG.Command = CCM)) then
  begin
    if(Grupa.Count >= 3)
    then ODG.TelefonskaStevila := Grupa[2];
  end
  else if(curMSG.Command = LT) then
  begin
    curTipKartice := DolociTipKarticePriBranju(data);

    if(curTipKartice = Gost) then
    begin
      tempKarticaInfo := TSALTOMsg_PrebranaKartica.Create;
      tempKarticaInfo.EncoderNumber := Grupa[2];
      tempKarticaInfo.FirstRoom := Grupa[3];
      tempKarticaInfo.SecondRoom := Grupa[4];
      tempKarticaInfo.ThirdRoom := Grupa[5];
      tempKarticaInfo.FourthRoom := Grupa[6];
      tempKarticaInfo.Validity := Grupa[7];
      tempKarticaInfo.CopyNumber := Grupa[8][1];
      tempKarticaInfo.GrantedAuthorisations := Grupa[9];
      tempKarticaInfo.Card_Start := DobiDatumIzFormatiranegaStringa(Grupa[10]);
      tempKarticaInfo.Card_End := DobiDatumIzFormatiranegaStringa(Grupa[11]);
      tempKarticaInfo.OperatorData := Grupa[12];
      tempKarticaInfo.VrstaKartice := VK_Neznano;
    end
    else if (curTipKartice = Osebje) then
    begin
      tempKarticaInfo := TSALTOMsg_PrebranaKartica.Create;
      tempKarticaInfo.EncoderNumber := Grupa[2];
      tempKarticaInfo.VrstaKartice := StringToVrstaKartice(Grupa[3]);
    end;

    ODG.PrebranaKartica := tempKarticaInfo;
  end
  else if(curMSG.Command = L1) then
  begin
    ODG.Line1Data := Grupa[4];
  end
  else if(curMSG.Command = L2) then
  begin
    ODG.Line2Data := Grupa[4];
  end
  else if(curMSG.Command = L3) then
  begin
    ODG.Line3Data := Grupa[4];
  end
  else if(curMSG.Command = EX) then
  begin
    //nastavimo tudi 0 zakljuèek.
    CancelMessagesAndClose('Preklic operacije');
    ODG := TSALTOMsg_Odgovor.Create(curMsg.Command,Grupa[2]);
  end;

  Result := ODG;
end;

procedure TmodulSALTO.Connect(IP : string; Port : integer);
begin
  SALTOClientSocket.Host := IP;
  SALTOClientSocket.Port := Port;

  if(SALTOClientSocket.Active)
  then SALTOClientSocket.Active := false;
  WriteLog('Poskus povezave na SALTO server: ' + IP + ':' + IntToStr(Port));
  SALTOClientSocket.Active := true;

  ConnectTimer.Enabled := true;
  ConnectTimeout := false;
end;

procedure TmodulSALTO.ConnectTimerTimer(Sender: TObject);
var msg : string;
begin
  msg := 'Timeout pri povezavi na SALTO server po ' + FloatToStr(ConnectTimer.Interval / 1000) + ' sekundah.';
  WriteLog(msg);
  ShowMessage(msg);
  ConnectTimeout := true;
  ConnectTimer.Enabled := false;
  Disconnect();
end;

procedure TmodulSALTO.CreateLog();
var PotLogDatoteke : string;
begin
  if SaltoLog_prm then begin
    PotLogDatoteke := ExtractFilePath(Application.ExeName) + 'log_salto.txt';
    try
      AssignFile(logFile, PotLogDatoteke);
      if FileExists(PotLogDatoteke)
      then Append(logFile)
      else ReWrite(logFile);
      CloseFile(logFile);

      //WriteLog('|------------------------------------------------------------------|');
      WriteLog('Startup: SALTO Module');
    except
      on E: Exception do
      begin
        CloseFile(logFile);
        ShowMessage('Log File za SALTO ni dosegljiv zato ne bo zapisan. Err: ' + E.Message);
      end;
    end;
  end;
end;

procedure TmodulSALTO.FormCreate(Sender: TObject);
begin
  AckTimer.Interval := prm_SALTO_ACK_TIMEOUT;
  ConnectTimer.Interval := prm_SALTO_CONNECT_TIMEOUT;
  MessageRecieveTimer.Interval := prm_SALTO_MESSAGE_TIMEOUT;

  MessageQueue := TList.Create;
  CreateLog;

  ConnectTimeout := false;
  Connected := false;
  Connecting := false;
  MsgRecieveTimeout := false;
end;

procedure TmodulSALTO.MessageRecieveTimerTimer(Sender: TObject);
begin
  MessageRecieveTimer.Enabled := false;
  MsgRecieveTimeout := true;
  if(MessageQueue.Count > 0)
  then
  begin
    TSALTOMsg(MessageQueue[0]).Odgovor := TSALTOMsg_Odgovor.Create('Message from SALTO was ACK, but no message recieved within ' + FloatToStr((MessageRecieveTimer.Interval/1000)) + ' seconds.');
    WriteLog(TSALTOMsg_Odgovor(TSALTOMsg(MessageQueue[0]).Odgovor).ErrorMsg);
    TSALTOMsg(MessageQueue[0]).Koncano := true;
  end;
end;

procedure TmodulSALTO.WriteLog(const data: String);
begin
  if SaltoLog_prm then begin
    try
      Append(logFile);
      WriteLn(logFile, FormatDateTime('dd.mm.yyyy  hh:nn:ss', Now) + ' [' + GetEnvironmentVariable('COMPUTERNAME') + ']' + ' - ' + data);
      Flush(logFile);
    finally
      CloseFile(logFile);
    end;
  end;
end;

procedure TmodulSALTO.AckTimerTimer(Sender: TObject);
begin
  //Timeout
  AckTimer.Enabled := false;
  if(MessageQueue.Count > 0)
  then
  begin
    TSALTOMsg(MessageQueue[0]).ENQ_ANSWER := NAK;
    TSALTOMsg(MessageQueue[0]).Odgovor := TSALTOMsg_Odgovor.Create('Timeout - PMS could not reach SALTO server.');
    WriteLog(TSALTOMsg_Odgovor(TSALTOMsg(MessageQueue[0]).Odgovor).ErrorMsg);
    TSALTOMsg(MessageQueue[0]).Koncano := true;
  end;
end;

function TmodulSALTO.CalculateCRC(const rec: String): String;
var
  i,n : integer;
  tempCRC : Char;
begin
  tempCRC := #0;
  n := Length(rec);
  for i := 1 to n do
   tempCRC := Chr(Ord(tempCRC) xor Ord(rec[i]));
  Result:= CRCCharToString(tempCRC);
end;

function TmodulSALTO.CRCCharToString(ch: Char): String;
begin
  CRCCharToString:= IntToHex(Ord(ch),2);
end;

function TmodulSALTO.CRCStringToChar(const crc: String): Char;
var
  a,b: Integer;
begin
  case crc[1] of
    '1': a:=1;
    '2': a:=2;
    '3': a:=3;
    '4': a:=4;
    '5': a:=5;
    '6': a:=6;
    '7': a:=7;
    '8': a:=8;
    '9': a:=9;
    '0': a:=0;
    'A': a:=10;
    'B': a:=11;
    'C': a:=12;
    'D': a:=13;
    'E': a:=14;
    'F': a:=15;
  end;

  case crc[2] of
    '1': b:=1;
    '2': b:=2;
    '3': b:=3;
    '4': b:=4;
    '5': b:=5;
    '6': b:=6;
    '7': b:=7;
    '8': b:=8;
    '9': b:=9;
    '0': b:=0;
    'A': b:=10;
    'B': b:=11;
    'C': b:=12;
    'D': b:=13;
    'E': b:=14;
    'F': b:=15;
  end;
  Result:= Chr((a*16)+b);
end;

function TmodulSALTO.CheckCRC (const data: String): Boolean; //Preveri ali se CRC ujema
var
  i,n : integer;
  tempCRC : Char;
begin
  tempCRC := #0;
  n := Length(data) - 2;
  for i := 1 to n do
   tempCRC := Chr(Ord(tempCRC) xor Ord(Data[i]));
  Result:= tempCRC=CRCStringToChar(Copy(data,n+1,2));
end;

function TmodulSALTO.PrepareSALTOMsg(msg : TSALTOMsg) : integer;
begin
  Result := MessageQueue.Add(msg);
end;

function TmodulSALTO.SendMessage(msg : TSALTOMsg) : integer;
var MessageNum : integer;
begin
  MessageNum := PrepareSALTOMsg(msg);
  SendRaw(ENQ);
  AckTimer.Enabled := true;
  Result := MessageNum;
end;

class function TmodulSALTO.VrniFormatiranDatum(Datum : TDateTime) : string;
var FormatiranString : string;
begin
  if(Datum < EncodeDate(1900, 01, 01)) then
  begin
    Result := '';
    Exit;
  end
  else
  begin
    FormatiranString := formatdatetime('hhnnddmmyy', Datum);
    Result := FormatiranString;
  end;
end;

function TmodulSALTO.EncodeNewGuestCard(msg : TSALTOMsg_CN) : integer; //CN
var
  SestavljenMessage : string;
  MessageNum : integer;
  SteviloKarticSkupno : integer;
begin
  SteviloKarticSkupno := msg.NumCopies;

  if(SteviloKarticSkupno = 0)
  then SestavljenMessage := SALTOCommandToString(msg.Command) + FS
  else SestavljenMessage := SALTOCommandToString(msg.Command) + IntToStr(SteviloKarticSkupno+1) + FS;

  SestavljenMessage := SestavljenMessage +
                       msg.EncoderNumber + FS +
                       msg.RetentionMode + FS +
                       msg.FirstRoom + FS +
                       msg.SecondRoom + FS +
                       msg.ThirdRoom + FS +
                       msg.FourthRoom + FS +
                       msg.AuthorisationsGranted + FS +
                       msg.AuthorisationsDenied + FS +
                       VrniFormatiranDatum(msg.Card_Start) + FS +
                       VrniFormatiranDatum(msg.Card_End) + FS +
                       msg.OperatorData + FS +
                       msg.Track1Data + FS +
                       msg.Track2Data + FS +
                       msg.Track3Data + FS +
                       IntToStr(msg.ReturnCardSerialNumber) + FS;

  msg.Msg := SestavljenMessage;

  MessageNum := PrepareSALTOMsg(msg);
  SendRaw(ENQ);
  AckTimer.Enabled := true;
  Result := MessageNum;
end;

function TmodulSALTO.CopyGuestCard(msg : TSALTOMsg_CC) : integer; //CN
var
  SestavljenMessage : string;
  MessageNum : integer;
  SteviloKarticSkupno : integer;
begin
  SteviloKarticSkupno := msg.NumCopies;

  if(SteviloKarticSkupno = 0)
  then SestavljenMessage := SALTOCommandToString(msg.Command) + FS
  else SestavljenMessage := SALTOCommandToString(msg.Command) + IntToStr(SteviloKarticSkupno+1) + FS;

  SestavljenMessage := SestavljenMessage +
                       msg.EncoderNumber + FS +
                       msg.RetentionMode + FS +
                       msg.FirstRoom + FS +
                       msg.SecondRoom + FS +
                       msg.ThirdRoom + FS +
                       msg.FourthRoom + FS +
                       msg.AuthorisationsGranted + FS +
                       msg.AuthorisationsDenied + FS +
                       VrniFormatiranDatum(msg.Card_Start) + FS +
                       VrniFormatiranDatum(msg.Card_End) + FS +
                       msg.OperatorData + FS +
                       msg.Track1Data + FS +
                       msg.Track2Data + FS +
                       msg.Track3Data + FS +
                       IntToStr(msg.ReturnCardSerialNumber) + FS;

  msg.Msg := SestavljenMessage;

  MessageNum := PrepareSALTOMsg(msg);
  SendRaw(ENQ);
  AckTimer.Enabled := true;
  Result := MessageNum;
end;

function TmodulSALTO.AbortTask(msg : TSALTOMsg_EX) : integer;
var
  SestavljenMessage : string;
  MessageNum : integer;
begin
  SestavljenMessage := SALTOCommandToString(msg.Command) + FS +
                       msg.EncoderNumber + FS;

  msg.Msg := SestavljenMessage;
  MessageNum := PrepareSALTOMsg(msg);
  SendRaw(ENQ);
  AckTimer.Enabled := true;
  Result := MessageNum;
end;

function TmodulSALTO.SingleOpeningCard(msg : TSALTOMsg_CA) : integer;
var
  SestavljenMessage : string;
  MessageNum : integer;
  SteviloKarticSkupno : integer;
begin
  SteviloKarticSkupno := msg.NumCopies;

  if(SteviloKarticSkupno = 0)
  then SestavljenMessage := SALTOCommandToString(msg.Command) + FS
  else SestavljenMessage := SALTOCommandToString(msg.Command) + IntToStr(SteviloKarticSkupno+1) + FS;

  SestavljenMessage := SestavljenMessage +
                       msg.EncoderNumber + FS +
                       msg.RetentionMode + FS +
                       msg.FirstRoom + FS +
                       msg.SecondRoom + FS +
                       msg.ThirdRoom + FS +
                       msg.FourthRoom + FS +
                       msg.AuthorisationsGranted + FS +
                       msg.AuthorisationsDenied + FS +
                       VrniFormatiranDatum(msg.Card_Start) + FS +
                       VrniFormatiranDatum(msg.Card_End) + FS +
                       msg.OperatorData + FS +
                       msg.Track1Data + FS +
                       msg.Track2Data + FS +
                       msg.Track3Data + FS +
                       IntToStr(msg.ReturnCardSerialNumber) + FS;

  msg.Msg := SestavljenMessage;

  MessageNum := PrepareSALTOMsg(msg);
  SendRaw(ENQ);
  AckTimer.Enabled := true;
  Result := MessageNum;
end;

function TmodulSALTO.Checkout(msg: TSALTOMsg_CO) : integer;
var
  SestavljenMessage : string;
  MessageNum : integer;
begin
  SestavljenMessage := SALTOCommandToString(msg.Command) + FS +
                       msg.EncoderNumber + FS +
                       msg.RoomToCheckOut + FS;

  msg.Msg := SestavljenMessage;

  MessageNum := PrepareSALTOMsg(msg);
  SendRaw(ENQ);
  AckTimer.Enabled := true;
  Result := MessageNum;
end;

function TmodulSALTO.CancelLostKey(msg: TSALTOMsg_CP) : integer;
var
  SestavljenMessage : string;
  MessageNum : integer;
begin
  SestavljenMessage := SALTOCommandToString(msg.Command) + FS +
                       msg.EncoderNumber + FS +
                       msg.Room_LostKey + FS;

  msg.Msg := SestavljenMessage;

  MessageNum := PrepareSALTOMsg(msg);
  SendRaw(ENQ);
  AckTimer.Enabled := true;
  Result := MessageNum;
end;

function TmodulSALTO.BeriKartico(msg : TSALTOMsg_LT) : integer; //LT
var
  SestavljenMessage : string;
  MessageNum : integer;
begin
  SestavljenMessage := SALTOCommandToString(msg.Command) + FS +
                       msg.EncoderNumber + FS +
                       msg.RetentionMode + FS;

  msg.Msg := SestavljenMessage;

  MessageNum := PrepareSALTOMsg(msg);
  SendRaw(ENQ);
  AckTimer.Enabled := true;
  Result := MessageNum;
end;

function TmodulSALTO.ZapisiLinijo(msg : TSALTOMsg_P) : integer;
var
  SestavljenMessage : string;
  MessageNum : integer;
begin
  SestavljenMessage :=  SALTOCommandToString(msg.Command) + FS +
                       msg.EncoderNumber + FS +
                       msg.RetentionMode + FS +
                       msg.TextToWrite + FS;
  msg.Msg := SestavljenMessage;

  MessageNum := PrepareSALTOMsg(msg);
  SendRaw(ENQ);
  AckTimer.Enabled := true;
  Result := MessageNum;
end;

function TmodulSALTO.BeriLinijo(msg : TSALTOMsg_L) : integer;
var
  SestavljenMessage : string;
  MessageNum : integer;
begin
  SestavljenMessage :=  SALTOCommandToString(msg.Command) + FS +
                       msg.EncoderNumber + FS +
                       msg.RetentionMode + FS;
  msg.Msg := SestavljenMessage;

  MessageNum := PrepareSALTOMsg(msg);
  SendRaw(ENQ);
  AckTimer.Enabled := true;
  Result := MessageNum;
end;

function TmodulSALTO.CheckInMobile(msg: TSALTOMsg_CNM) : integer;
var
  SestavljenMessage : string;
  MessageNum : integer;
begin
 SestavljenMessage :=  SALTOCommandToString(msg.Command) + FS +
                       msg.TelephoneNumber + FS +
                       msg.FirstRoom + FS +
                       msg.SecondRoom + FS +
                       msg.ThirdRoom + FS +
                       msg.FourthRoom + FS +
                       msg.AuthorisationsGranted + FS +
                       msg.AuthorisationsDenied + FS +
                       VrniFormatiranDatum(msg.Card_Start) + FS +
                       VrniFormatiranDatum(msg.Card_End) + FS +
                       msg.OperatorData + FS +
                       msg.Track1Data + FS +
                       msg.Track2Data + FS +
                       msg.Track3Data + FS +
                       msg.TextMessage + FS;
  msg.Msg := SestavljenMessage;

  MessageNum := PrepareSALTOMsg(msg);
  SendRaw(ENQ);
  AckTimer.Enabled := true;
  Result := MessageNum;
end;

function TmodulSALTO.CopyGuestCardMobile(msg: TSALTOMsg_CCM) : integer;
var
  SestavljenMessage : string;
  MessageNum : integer;
begin
 SestavljenMessage :=  SALTOCommandToString(msg.Command) + FS +
                       msg.TelephoneNumber + FS +
                       msg.FirstRoom + FS +
                       msg.SecondRoom + FS +
                       msg.ThirdRoom + FS +
                       msg.FourthRoom + FS +
                       msg.AuthorisationsGranted + FS +
                       msg.AuthorisationsDenied + FS +
                       VrniFormatiranDatum(msg.Card_Start) + FS +
                       VrniFormatiranDatum(msg.Card_End) + FS +
                       msg.OperatorData + FS +
                       msg.Track1Data + FS +
                       msg.Track2Data + FS +
                       msg.Track3Data + FS +
                       msg.TextMessage + FS;
  msg.Msg := SestavljenMessage;

  MessageNum := PrepareSALTOMsg(msg);
  SendRaw(ENQ);
  AckTimer.Enabled := true;
  Result := MessageNum;
end;

class function TmodulSALTO.StringToSALTOCommand(cmd : string) : TSALTOCommand;
begin
  if(cmd = 'CN') then Result := CN
  else if (cmd = 'CC') then Result := CC
  else if (cmd = 'CA') then Result := CA
  else if (cmd = 'CO') then Result := CO
  else if (cmd = 'LT') then Result := LT
  else if (cmd = 'CP') then Result := CP
  else if (cmd = 'EX') then Result := EX
  else if (cmd = 'CNM') then Result := CNM
  else if (cmd = 'CCM') then Result := CCM
  else if (cmd = 'ES') then Result := ES
  else if (cmd = 'NC') then Result := NC
  else if (cmd = 'NF') then Result := NF
  else if (cmd = 'OV') then Result := OV
  else if (cmd = 'EP') then Result := EP
  else if (cmd = 'EF') then Result := EF
  else if (cmd = 'TD') then Result := TD
  else if (cmd = 'ED') then Result := ED
  else if (cmd = 'EA') then Result := EA
  else if (cmd = 'OS') then Result := OS
  else if (cmd = 'EO') then Result := EO
  else if (cmd = 'EV') then Result := EV
  else if (cmd = 'ER') then Result := ER
  else if (cmd = 'CNB') then Result := CNB
  else if (cmd = 'CCB') then Result := CCB
  else if (cmd = 'CNMB') then Result := CNMB
  else if (cmd = 'CCMB') then Result := CCMB
  else if (cmd = 'CNMBX') then Result := CNMBX
  else if (cmd = 'CCMBX') then Result := CCMBX
  else if (cmd = 'P1') then Result := P1
  else if (cmd = 'P2') then Result := P2
  else if (cmd = 'P3') then Result := P3
  else if (cmd = 'L1') then Result := L1
  else if (cmd = 'L2') then Result := L2
  else if (cmd = 'L3') then Result := L3
  else if (cmd = 'WF') then Result := WF
  else if (cmd = 'WN') then Result := WN
  else if (cmd = 'WR') then Result := WR
  else Result := Neznano;
end;

class function TmodulSALTO.SALTOCommandToString(cmd : TSALTOCommand) : string;
begin
  if(cmd = CN) then Result := 'CN'
  else if (cmd = CC) then Result := 'CC'
  else if (cmd = CA) then Result := 'CA'
  else if (cmd = CO) then Result := 'CO'
  else if (cmd = LT) then Result := 'LT'
  else if (cmd = CP) then Result := 'CP'
  else if (cmd = EX) then Result := 'EX'
  else if (cmd = CNM) then Result := 'CNM'
  else if (cmd = CCM) then Result := 'CCM'
  else if (cmd = ES) then Result := 'ES'
  else if (cmd = NC) then Result := 'NC'
  else if (cmd = NF) then Result := 'NF'
  else if (cmd = OV) then Result := 'OV'
  else if (cmd = EP) then Result := 'EP'
  else if (cmd = EF) then Result := 'EF'
  else if (cmd = TD) then Result := 'TD'
  else if (cmd = ED) then Result := 'ED'
  else if (cmd = EA) then Result := 'EA'
  else if (cmd = OS) then Result := 'OS'
  else if (cmd = EO) then Result := 'EO'
  else if (cmd = EV) then Result := 'EV'
  else if (cmd = ER) then Result := 'ER'
  else if (cmd = CNB) then Result := 'CNB'
  else if (cmd = CCB) then Result := 'CCB'
  else if (cmd = CNMB) then Result := 'CNMB'
  else if (cmd = CCMB) then Result := 'CCMB'
  else if (cmd = CNMBX) then Result := 'CNMBX'
  else if (cmd = CCMBX) then Result := 'CCMBX'
  else if (cmd = P1) then Result := 'P1'
  else if (cmd = P2) then Result := 'P2'
  else if (cmd = P3) then Result := 'P3'
  else if (cmd = L1) then Result := 'L1'
  else if (cmd = L2) then Result := 'L2'
  else if (cmd = L3) then Result := 'L3'
  else if (cmd = WF) then Result := 'WF'
  else if (cmd = WN) then Result := 'WN'
  else if (cmd = WR) then Result := 'WR'
  else Result := 'Neznano';
end;

function TmodulSALTO.DolociTipKarticePriBranju(data : string) : TipKartice;
var Grupa : TStringList;
begin
  Grupa := TStringList.Create;
  Grupa.Delimiter := #179;
  Grupa.StrictDelimiter := true;
  Grupa.DelimitedText := data;

  if(Grupa.Count >= 5)
  then Result := Gost
  else Result := Osebje;
end;

function TmodulSALTO.PosljiSaltoCommand(SaltoMsg : TSALTOMsg) : TSALTOMsg;
var AnswerMSG : TSALTOMsg;
begin

    if((MessageQueue.Count > 0) and (SaltoMsg.Command <> EX)) then
    begin
      WriteLog('Uporabnik je veèkrat poskušal poslati sporoèilo naenkrat. Sporoèilo, ki je bilo željeno ampak zavrnjeno zaradi že obstojeèega : ' + SaltoMsg.Msg);
      Abort;
    end;

    if(MessageQueue.Count > 0) then
    begin
      if((TSALTOMsg(MessageQueue[MessageQueue.Count-1]).Command = EX) and (SaltoMsg.Command = EX)) then
      begin
        WriteLog('Poskus veèkratnega preklica. Ni potrebe.');
        Abort;
      end;
    end;

    if((modulSalto.Connected = false) and (modulSalto.Connecting = false)) then
    begin
      try
//        BlockInput(true);
        modulSalto.Connect(prm_SALTO_IP,prm_SALTO_PORT);
      finally

      end;
    end;

    repeat
      if(modulSalto.ConnectTimer.Enabled = false)
        then modulSalto.ConnectTimer.Enabled := true;
      Sleep(100);
      Application.ProcessMessages;
    until (modulSalto.Connected) or (modulSalto.ConnectTimeout);

    if(modulSalto.Connected) then
    begin
      if(SaltoMsg.Command = CN)
      then modulSALTO.EncodeNewGuestCard(TSALTOMsg_CN(SaltoMsg))
      else if(SaltoMsg.Command = CC)
      then modulSALTO.CopyGuestCard(TSALTOMsg_CC(SaltoMsg))
      else if(SaltoMsg.Command = CA)
      then modulSALTO.SingleOpeningCard(TSALTOMsg_CA(SaltoMsg))
      else if(SaltoMsg.Command = CO)
      then modulSALTO.Checkout(TSALTOMsg_CO(SaltoMsg))
      else if(SaltoMsg.Command = CP)
      then modulSALTO.CancelLostKey(TSALTOMsg_CP(SaltoMsg))
      else if(SaltoMsg.Command = LT)
      then modulSALTO.BeriKartico(TSALTOMsg_LT(SaltoMsg))
      else if(SaltoMsg.Command = CNM)
      then modulSALTO.CheckInMobile(TSALTOMsg_CNM(SaltoMsg))
      else if(SaltoMsg.Command = CCM)
      then modulSALTO.CopyGuestCardMobile(TSALTOMsg_CCM(SaltoMsg))
      else if((SaltoMsg.Command = P1) or (SaltoMsg.Command = P2) or (SaltoMsg.Command = P3))
      then modulSALTO.ZapisiLinijo(TSALTOMsg_P(SaltoMsg))
      else if((SaltoMsg.Command = L1) or (SaltoMsg.Command = L2) or (SaltoMsg.Command = L3))
      then modulSALTO.BeriLinijo(TSALTOMsg_L(SaltoMsg))
      else if(SaltoMsg.Command = EX)
      then modulSALTO.AbortTask(TSALTOMsg_EX(SaltoMsg))
    end;

    AnswerMsg := nil;

    if(modulSALTO.MessageQueue.Count > 0) then
    begin
      AnswerMsg := TSALTOMsg(MessageQueue[MessageQueue.Count-1]);
      MessageRecieveTimer.Enabled := true;

      repeat
        if(MessageRecieveTimer.Enabled = false)
          then MessageRecieveTimer.Enabled := true;
        Sleep(100);
        Application.ProcessMessages;
      until (AnswerMsg.Koncano = true) or (MsgRecieveTimeout = true);

      modulSalto.MessageQueue.Remove(AnswerMsg);
    end;

    try
      modulSALTO.Disconnect;
    finally

    end;
    Result := AnswerMsg;
end;

procedure TmodulSALTO.SendData(msg: string);
begin
  try
    msg := STX + FS + msg + ETX + RET;
    WriteLog('PMS -> SALTO : ' + msg);
    SALTOClientSocket.Socket.SendText(msg);
  finally

  end;
end;

procedure TmodulSALTO.SendRaw(msg : string);
begin
  try
    WriteLog('PMS -> SALTO : ' + msg);
    SALTOClientSocket.Socket.SendText(msg)
  finally

  end;
end;

end.
