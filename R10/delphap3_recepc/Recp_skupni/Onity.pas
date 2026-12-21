unit Onity;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   AdPort, AdWnPort, Menus, StdCtrls, Mask, ExtCtrls, ScktComp, Global_params,
  OoMisc;

type
  TOnity_connect = class(TForm)
    //ApdWinsockPort1: TApdWinsockPort;
    EdPort: TEdit;
    Label2: TLabel;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    Exit1: TMenuItem;
    Memo2: TMemo;
    Label1: TLabel;
    Label3: TLabel;
    EdAddress: TEdit;
    Button2: TButton;
    EdRecord: TEdit;
    Label4: TLabel;
    EdStatus: TEdit;
    Bevel1: TBevel;
    Label5: TLabel;
    Label7: TLabel;
    ErrorTimer: TTimer;
    ClosePortTimer: TTimer;
    ApdWinsockPort1: TApdWinsockPort;
    procedure Exit1Click(Sender: TObject);
    procedure ApdWinsockPort1WsDisconnect(Sender: TObject);

    procedure FormActivate(Sender: TObject);
    procedure Memo2DblClick(Sender: TObject);
    procedure ApdWinsockPort1WsError(Sender: TObject; ErrCode: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);

    procedure ApdWinsockPort1WsConnect(Sender: TObject);
    procedure Button2Click(Sender: TObject);


    procedure FormCreate(Sender: TObject);


    procedure ErrorTimerTimer(Sender: TObject);
    procedure ApdWinsockPort1Trigger(CP: TObject; Msg, TriggerHandle,
      Data: Word);
    procedure ClosePortTimerTimer(Sender: TObject);
    procedure TestPortOpen(Sender: TObject);




  private
    Buffer:TStringList;
    InData : String;
    STXTrue, GetLRC, InACK, SendACK, SendNAK ,Resp1, InNAK,
    LinkActive : Boolean;
    InTCount1, NAKCount, RespCount1, ENQCount, NextOut, NextIn : Integer;
    Testiram:boolean;
    Povezan:boolean;
    NapakaNapovezavi:Boolean;


    Procedure DataNOk;

    procedure Send(Data : String);
    procedure BadLink;
    procedure ClosePort;
    Procedure DataOK;
    procedure parsajrezultat(s:String);


  public
    { Public declarations }
    StKartice_Onity,StPrijave_Onity:String;
    ONITY_KONEC, ONITY_OK:boolean;
    procedure Poslji_Onity(Onity_Param : String);
    procedure Close_Onity;
  end;

var
  Onity_connect: TOnity_connect;
  recToSend{, port, address}: String;
  connected, readingPort: Boolean;
  countErrors: Integer;

Const
                 {link control bytes}
  STX = #02;
  ETX = #03;
  ACK = #06;
  NAK = #15;
  ENQ = #05;   //#05

  FSeperator = '|';
  so = 'SO12345';
  ws = 'WSTestPOS';
  id = 'IDROS';
implementation

{$R *.DFM}


function LRC (Data : String; d : integer) : AnsiChar; //izraèuna LRC (podatki,štv mest ki jih odreze spredaj in zadaj)
var
  i,n : integer;
  TempLRC : AnsiChar;
begin
  TempLRC := #0;

  n := Length(Data) - d;
  for i := 1+d to n do
    TempLRC := AnsiChar(Ord(TempLRC) xor Ord(Data[i]));
    LRC := TempLRC;
end;

procedure TOnity_connect.BadLink; //tu se procesira èe PFDe link
begin
  Memo2.Lines.Add('Can not send. Link dropped.');
  ApdWinsockPort1.FlushOutBuffer;

end;

procedure TOnity_connect.Send (Data : String); //kešira in (re)pošilja recorde
begin

  if Data <> '' then recToSend:= (STX+Data+ETX+LRC(Data+ETX,0));
  try
    ApdWinsockPort1.Open := True;

  except
  end;

end;

procedure  TOnity_connect.parsajrezultat(s:String);
var i:Integer;
    poz1,poz2,poz3,poz4:Integer;
    tekst : String;
    stevec : integer;
begin

  stevec := 0;
  for i:=0 to length(s) do begin
    if (s[i]='|') and (i<length(s)) then begin
      stevec := stevec + 1;
      case stevec of
        1 : poz1:=i+1;
        2 : poz2:=i+1;
        3 : poz3:=i+1;
        4 : poz4:=i+1;
      end;
    end;
  end;
    StPrijave_Onity := copy(s,poz2,poz3-poz2-1);
    StKartice_Onity := copy(s,poz3,poz4-poz3-1);
   ONITY_KONEC:=true;
//    stkartice := copy(s,poz,length(s)-poz-1);

end;

procedure TOnity_connect.ApdWinsockPort1Trigger(CP: TObject; Msg, TriggerHandle,Data: Word); //ko v InBuffer priletijo podatki po TCP/IP
var
  NotETX : Boolean;
  InLRC : AnsiChar;
  TempInData : string;
begin
try


    if GetLRC then
    begin { pobere LRC }
      InLRC := ApdWinsockPort1.GetChar;
      GetLRC := False;
      TempInData := InData + ETX;
      if InLRC = LRC(TempInData,1) then DataOk else DataNOk;

      InData :='';
      STXTrue := False;
    end;

    while True do  //pobira podatke iz InBufferja
      begin
      case ApdWinsockPort1.PeekChar(1) of
      STX:
      begin
        InData := '';
        STXTrue := True;
        NotETX := True;
        while NotETX  do
        begin
          if ApdWinsockPort1.PeekChar(1) = ETX then NotETX := False;
          InData := InData + ApdWinsockPort1.GetChar;
          if (ApdWinsockPort1.PeekChar(1) = STX) or (ApdWinsockPort1.PeekChar(1) = ENQ) then
          begin {ce je med recordom STX ali ENQ}
            try
              ApdWinsockPort1.PutChar(NAK);
            except
              BadLink;
            end;
            ApdWinsockPort1.FlushInBuffer;

            InData:='';
            STXTrue:=False;
            Exit;
          end;
        end;
        memo2.lines.add(InData);  //aleš
        if POS('|SK|',InData) > 0 then
          parsajrezultat(InData);
        GetLRC := True;
        InLRC := ApdWinsockPort1.GetChar;
        GetLRC := False;


        if ((InLRC = LRC(InData+ETX,1)) or (InLRC = #13)) then DataOk else DataNOk;
        InData :='';
        STXTrue := False;
      end;

      ACK:
      begin
        InNAK:=False;
        Resp1:=False;

        InTCount1:=0;

        RespCount1:=0;
        Memo2.Lines.Add ('<ACK>');
        ApdWinsockPort1.GetChar;
        STXTrue := False;
        InACK:=True;
        NAKCount:=0;
        ENQCount:=0;

      end;

      ENQ:
      begin
        {}Resp1:=True;

        InTCount1:=0;

        RespCount1:=0;
        Memo2.Lines.Add ('<ENQ>');
        ApdWinsockPort1.GetChar;
        STXTrue := False;
        inc(ENQCount);
        if SendACK then
        begin
          try
            ApdWinsockPort1.PutChar(ACK);
          except
            BadLink;
          end;
          Exit;
        end;
        if SendNAK then
        begin
          try
            ApdWinsockPort1.PutChar(NAK);
          except
            BadLink;
          end;
          Exit;
        end;
        //Send('');
      end;

      NAK:
      begin
        Resp1:=False;
        ENQCount:=0;

        InTCount1:=0;

        RespCount1:=0;
        Memo2.Lines.Add ('<NAK>');
        ApdWinsockPort1.GetChar;
        STXTrue:=False;
        InACK:=False;
        inc(NAKCount);
        InNAK:=True;

        if NAKCount >= 4 then
        begin
          Memo2.Lines.Add('Failed to send record ( NAKs )');
          NAKCount:=0;
          InACK:=True;
          InNAK:=False;
          Exit;
        end;
        //sleep(10*NAKCount);   zamik za posiljanje
        Send('');

      end;
      else
        NotETX:=True;
        while NotETX and STXTrue  do
        begin

          if ApdWinsockPort1.PeekChar(1) = ETX then NotETX := False;
          InData := InData + ApdWinsockPort1.GetChar;
        end;
        if STXTrue then
        begin
          GetLRC := True;
          InLRC := ApdWinsockPort1.GetChar;
          GetLRC := False;
          if InLRC = LRC(InData+ETX,1) then DataOk else DataNOk;
          InData :='';
          STXTrue := False;
        end;
        ApdWinsockPort1.GetChar;
      end;
      end;
  except


   exit;

  end;
end;

procedure TOnity_connect.DataOK;
var ErrMsg: Boolean;
begin
 ErrMsg := True;
 if POS('³EA³',InData) > 0 then begin
   ShowMessage('Requested copy corresponds to a room checked-out');
   ErrMsg := false;
 end;
 if POS('³ES³',InData) > 0 then begin
   ShowMessage('Syntax error');
   ErrMsg := false;
 end;
 if POS('³NC³',InData) > 0 then begin
   ShowMessage('No communication');
   ErrMsg := false;
 end;
 if POS('³EP³',InData) > 0 then begin
   ShowMessage('Error in magnetic track');
   ErrMsg := false;
 end;
 if POS('³EF³',InData) > 0 then begin
   ShowMessage('Magnetic format error');
   ErrMsg := false;
 end;
 if POS('³TD³',InData) > 0 then begin
   ShowMessage('Unknown card');
   ErrMsg := false;
 end;
 if POS('³ED³',InData) > 0 then begin
   ShowMessage('Timeout error');
   ErrMsg := false;
 end;
 ApdWinsockPort1.PutChar(ACK);
 ClosePortTimer.Enabled := True;
 ONITY_KONEC:=true;
 ONITY_OK := ErrMsg;
end;


procedure TOnity_connect.DataNOk; //èe podatki niso vredu
begin
  ShowMessage('Napaka pri programiranju kartice!');
  InTCount1:=0;
  ApdWinsockPort1.Putstring(NAK);  //transmit <NAK>
  Memo2.Lines.Add('LRC failed');
  SendNAK:=True;
  SendACK:=False;
  ONITY_KONEC:=true;
  ONITY_OK := false;
end;

procedure TOnity_connect.Exit1Click(Sender: TObject);
begin
   Close;
end;

procedure TOnity_connect.ApdWinsockPort1WsDisconnect(Sender: TObject); //ko se disconnecta
begin
  EdStatus.Text:=('Disconnected');

  LinkActive:=False;
  SendACK:=False;
  InNAK:=False;
  Povezan := False;
end;

procedure TOnity_connect.FormActivate(Sender: TObject);
begin
//  Memo2.Lines.Clear;
end;

procedure TOnity_connect.Memo2DblClick(Sender: TObject);
begin
  Memo2.Lines.Clear;
end;

procedure TOnity_connect.ApdWinsockPort1WsError(Sender: TObject; ErrCode: Integer);
begin

 NapakaNapovezavi:=True;
  if Recepcija_prm <> 'CATEZ' then
  begin
    Memo2.Lines.Add('Winsock error: ' + IntToStr(ErrCode));
    errorTimer.Enabled := True;
  end else
  begin

    Memo2.Lines.Add('Winsock error: ' + IntToStr(ErrCode));
  //  ShowMessage('Onity èitalec - Napaka pri komunikaciji.'+ #10+ 'Winsock error: ' + IntToStr(ErrCode));
    ShowMessage('KARTICA NI SPROGRAMIRANA. Napaka:'+#10+'Onity èitalec - Povezava z èitalcem NE DELUJE. .'+ #10+ 'PREVERI ONITY SISTEM!');

    Closeport;
    // errorTimer.Enabled := True;
  ONITY_KONEC:=true;
  ONITY_OK := false;
  end;

end;

procedure TOnity_connect.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  ApdWinsockPort1.Open := False;
end;

procedure TOnity_connect.ApdWinsockPort1WsConnect(Sender: TObject); //ko se connecta
begin
  RespCount1:=0;
  InTCount1:=0;
  ENQCount:=0;
  SendACK:=False;
  SendNAK:=True;
  NAKCount:=0;
  InData :='';
  STXTrue := False;
  GetLRC := False;
  InACK := True;
  Resp1:=False;
  EdStatus.Text:=('Connected');

  LinkActive:=False;
  connected:= true;


  //ApdWinsockPort1.PutChar(ENQ);

  if not testiram then
  ApdWinsockPort1.PutString(recToSend);

  if testiram then testiram:=False;
  Povezan := true;
  //ApdWinsockPort1.PutChar(ENQ);
end;

procedure TOnity_connect.Button2Click(Sender: TObject);
begin
  //Port := '5001';
  //Address := 'localhost';
  try
    ApdWinsockPort1.WsPort := Onity_port_prm;
    ApdWinsockPort1.WsAddress := Onity_IP_prm;
  except
  end;

  if  EdRecord.Text='' then Exit;
  Send(EdRecord.Text);
end;

procedure TOnity_connect.FormCreate(Sender: TObject);
begin
  Buffer:=TStringList.Create;
  Buffer.Capacity:=100;
  Buffer.Duplicates:=dupAccept;
  Buffer.Sorted:=False;
  NextOut:=0;
  NextIn:=0;
  Visible := OnityDebug_prm;
  ApdWinsockPort1.OnPortOpen:=TestPortOpen;
  Povezan := False;
end;

procedure TOnity_connect.TestPortOpen(Sender: TObject);
begin
  ApdWinsockPort1.PutString('');
  NapakaNapovezavi:=False;
//  ApdWinsockPort1.PortClose; // Marjan 12.09.2022 ni kompatibilno
  ApdWinsockPort1.Open:=False; // Marjan 12.09.2022 sem dodal to vrstico
  Testiram:=False;
  Povezan := True;
end;

procedure TOnity_connect.ClosePort;
begin
  ApdWinsockPort1.DonePort;
  ApdWinsockPort1.Open:=False;
end;

procedure TOnity_connect.ErrorTimerTimer(Sender: TObject);
begin
  ErrorTimer.Enabled := False;
  if Recepcija_prm <> 'CATEZ'
  then begin
    if countErrors<10 then
    begin
      ClosePort;
      Sleep(countErrors*5+Random(5));
      Send('');
      Inc(countErrors);
    end else
    begin
      ShowMessage('Napaka pri komunikaciji.');
      countErrors := 0;
      ClosePort;
    end;
  end else
  begin
    ShowMessage('Napaka pri komunikaciji.');
    countErrors := 0;
    ClosePort;
    ONITY_KONEC:=true;
    ONITY_OK := false;
  end;
end;

procedure TOnity_connect.ClosePortTimerTimer(Sender: TObject);
begin
  ClosePortTimer.Enabled := False;
  ClosePort;
end;

{----Public----}

procedure TOnity_connect.Poslji_Onity(Onity_param : String);
var Port, Address : String;
begin
  Port := Onity_port_prm;
  Address := Onity_IP_prm;
  try
    ApdWinsockPort1.WsPort := Onity_port_prm;
    ApdWinsockPort1.WsAddress := Onity_IP_prm;
  except
  end;

  if OnityDebug_prm then
    Memo2.Lines.Add('Parameter: ' + Onity_param);

    testiram := True;
    NapakaNapovezavi:=FAlse;
  ApdWinsockPort1.open:=TRue;

  while testiram and not povezan do begin
       Application.ProcessMessages;
       sleep(10);
  end;

  testiram:=False;

  if not NapakaNapovezavi then
     Send(Onity_param);
end;

procedure TOnity_connect.Close_Onity;
begin
  ClosePort;
  ErrorTimer.Enabled:= False;
  ClosePortTimer.Enabled:= False;
end;


end.


