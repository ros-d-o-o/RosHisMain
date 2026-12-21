unit frmMain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, UnitPyTVToRec, ExtCtrls, AppGlob, Global_params, Db, syncobjs, 
  pctcInterface, EclipseInterface;

type
  TForm1 = class(TForm)
    EdStatCaracas: TEdit;
    EdStatPyTVVDA: TEdit;
    PanelIdle: TPanel;
    TimerIdle: TTimer;
    TimerIntervalBranja: TTimer;
    EdStatBaza: TEdit;
    EdStatCNS: TEdit;
    TimerRezervacijeCNS: TTimer;
    TimerZahteveGosta: TTimer;
    EdStatPOSE: TEdit;
    TimerPOSE: TTimer;
    Memo1: TMemo;
    EdStatPyTVMEN: TEdit;
    TimerMENPyTV: TTimer;
    edStatPyTVeona: TEdit;
    edStatBBSM: TEdit;
    cbEona: TCheckBox;
    cbBBSM: TCheckBox;
    pnlBBSM: TPanel;
    btnCheckIn: TButton;
    btnCheckOut: TButton;
    EdRN: TEdit;
    Label1: TLabel;
    cbVip: TCheckBox;
    edRaw: TEdit;
    btnRaw: TButton;
    Label2: TLabel;
    cbLRC: TCheckBox;
    cbACK: TCheckBox;
    Label3: TLabel;
    cbWaitLRC: TCheckBox;
    edStatPCTC: TEdit;
    EdStatPyTVEclipse: TEdit;
    gbCharge: TGroupBox;
    edChargeSoba: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    edChargeStoritev: TEdit;
    edChargeValuta: TEdit;
    Label6: TLabel;
    edChargeZnesek: TEdit;
    Label7: TLabel;
    btnChargeVpisi: TButton;
    Label8: TLabel;
    btnDBResync: TButton;
    lblPreklopValute: TLabel;
    edStatAHL: TEdit;
    gbAHL: TGroupBox;
    edAhlRoom: TEdit;
    Button1: TButton;
    Button2: TButton;
    Label9: TLabel;
    gbMiniBar: TGroupBox;
    btnMBVpisi: TButton;
    edMBTel: TEdit;
    edMBRoom: TEdit;
    edMBItem: TEdit;
    edMBCount: TEdit;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    edStatInhova: TEdit;

    procedure InicializacijaCaracas;
    procedure InicializacijaPyTVVDA;
    procedure InicializacijaPyTVMEN;
    procedure InicializacijaCNS;
    procedure InicializacijaPOSE;
    procedure InicializacijaPyTVeona;
    procedure InicializacijaBBSM;
    procedure InicializacijaAHL;
    procedure InicializacijaINHOVA;
    procedure InicializacijaPCTC;
    procedure InicializacijaEclipsePyTV;

    function BeriPOSE: Boolean;
    function BeriCaracas: Boolean;
    function BeriPyTVVDA: Boolean;
    function BeriPyTVMEN: Boolean;
    function ZahteveGostaPyTV: Boolean;

    procedure FormCreate(Sender: TObject);

    procedure TimerIdleTimer(Sender: TObject);
    procedure TimerIntervalBranjaTimer(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure TimerRezervacijeCNSTimer(Sender: TObject);
    procedure TimerZahteveGostaTimer(Sender: TObject);
    procedure TimerPOSETimer(Sender: TObject);
    procedure TimerMENPyTVTimer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cbEonaClick(Sender: TObject);
    procedure cbBBSMClick(Sender: TObject);
    procedure btnRawClick(Sender: TObject);
    procedure btnCheckInClick(Sender: TObject);
    procedure btnCheckOutClick(Sender: TObject);
    procedure cbLRCClick(Sender: TObject);
    procedure cbACKClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure cbWaitLRCClick(Sender: TObject);
    procedure edStatPCTCClick(Sender: TObject);
    procedure EdStatPyTVEclipseClick(Sender: TObject);
    procedure btnChargeVpisiClick(Sender: TObject);
    procedure btnDBResyncClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure btnVpsiClick(Sender: TObject);
    procedure btnMBVpisiClick(Sender: TObject);


  private
    procedure AppException(Sender: TObject; E: Exception);
    function LRC (Data : String; d : integer) : Char;
    function VDAGetMappedRoom(const room: integer) : Integer;
    { Private declarations }

  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  slZaBranjePOSE: TStringList;
  slKdoJePOSE: TStringList;
  slVpisiPOSE: TStringList;
  slObratPOSE: TStringList;
  pctc: TfrmPCTC;
  eclipse: TfrmEclipse;
  criticalSection: TCriticalSection;
  nezapRecCaracas, rosToCaracas, CaracasToROS,nezapRecPyTVVDA, addebiti,
   caracasTest, hcsReq, nezapRecPOSE, kdoJePOSE, vpisiPOSE, vpisOkPOSE,
   nezapRecPyTVMEN, fromMENPyTV: TextFile;
  ekstenzija, impulzi, telefonska, status, koda: Integer;
  datumKlic, datumKonca, uraZacetek, uraKonec, traja: TDateTime;
  klicanaStv: String;
  idle: Boolean;
  slVDAOriginalRoom: TStringList;
  slVDAMappedRoom: TStringList;
  ahlConnected: Boolean;
  inhovaConnected: Boolean;
  busy: Boolean;



implementation

uses
  BazeROS, DataPyTVToRec, fidelioServerInterface, fidelioServerInterface1, 
  ahlServer, inhova;

var
  eona: TFidelioServer;
  bbsm: TFidelioServer1;
  ahl: TAHLServer;
  inh: TINHOVAClient;
  casPreklopaValute: TDateTime;
  mrtviCasPreklopaValute: TDateTime;
  poseStariVpisi: String;


{$R *.DFM}

function TForm1.VDAGetMappedRoom(const room: integer) : Integer;
var
  index: integer;
begin
  try
    index:= slVDAOriginalRoom.IndexOf(IntToStr(room));
    if index = -1 then result:= room
    else result:= StrToInt(slVDAMappedRoom[index]);

  except
    result:= room;
  end;
end;

function TForm1.LRC (Data : String; d : integer) : Char; //izraèuna LRC (podatki,štv mest ki jih odreze spredaj in zadaj)
var
  i,n : integer;
  TempLRC : Char;
begin
  TempLRC := #0;
  n := Length(Data) - d;
  for i := 1+d to n do
    TempLRC := Chr(Ord(TempLRC) xor Ord(Data[i]));
    LRC := TempLRC;
end;


procedure TForm1.InicializacijaPOSE;
var
  testFile: TextFile;
  i,j: Integer;
begin  {inicializacija za caracas}
  EdStatPOSE.Color:=clYellow;
  try
    AssignFile(nezapRecPOSE,workPath_prm+'POSE_rec.txt');
    if not FileExists(workPath_prm+'POSE_rec.txt') then Rewrite(nezapRecPOSE);

  except
    ShowMessage('Napaka pri pisanju POSE_rec.txt. Program se bo konèal.');
    Form1.Close;
    Application.Terminate;
  end;

  Append(nezapRecPOSE);
  WriteLn(nezapRecPOSE, '');
  WriteLn(nezapRecPOSE, '');
  WriteLn(nezapRecPOSE, '***********************START**************************');
  WriteLn(nezapRecPOSE,DateTimeToStr(Now)+ ' ' + Form1.Caption);
  WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Inicializacija POSElektronèek');
  WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Ini dump:');
  WriteLn(nezapRecPOSE, '  INTERVAL BRANJA POSE: ' + IntToStr(poseInterval_prm) + 'ms');
  WriteLn(nezapRecPOSE, '  POT DO POSE ZAHTEVKI: ' + potDoPOSEZahtevki_prm);
  WriteLn(nezapRecPOSE, '  POT DO POSE ODGOVORI: ' + potDoPOSEOdgovori_prm);
  WriteLn(nezapRecPOSE, '  POSE OBRAT: ' + poseObrat_prm);
  WriteLn(nezapRecPOSE, '  POSE BLAGAJNE ZA BRATI: ' + zaBranjePOSE_prm);
  if poseLogirajVse_prm then WriteLn(nezapRecPOSE, '  POSE LOGIRAJ VSE: True')
  else  WriteLn(nezapRecPOSE, '  POSE LOGIRAJ VSE: False');
  if poseBrisiNepravilenObrat then WriteLn(nezapRecPOSE, '  POSE BRISI NEPRAVILEN OBRAT: True')
  else  WriteLn(nezapRecPOSE, '  POSE BRISI NEPRAVILEN OBRAT: False');

  CloseFile(nezapRecPOSE);

  try
    AssignFile(testFile,potDoPOSEZahtevki_prm+'TEST.TXT');
    if not FileExists(potDoPOSEZahtevki_prm+'TEST.TXT') then Rewrite(testFile);
    WriteLn(testFile,'test');
    CloseFile(testFile);
    DeleteFile(potDoPOSEZahtevki_prm+'TEST.TXT');

    Append(nezapRecPOSE);
    WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Pot do zahtevki: ' + potDoPOSEZahtevki_prm + '     - OK');
    CloseFile(nezapRecPOSE);

  except

    Append(nezapRecPOSE);
    WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Pot do zahtevki: ' + potDoPOSEZahtevki_prm + '     - Napaka');
    CloseFile(nezapRecPOSE);

    ShowMessage('Napaka.  (POSE Zahtevki zavrnjen dostop) Program se bo konèal.');
    Form1.Close;
    Application.Terminate;
  end;

  try
    AssignFile(testFile,potDoPOSEOdgovori_prm+'TEST.TXT');
    if not FileExists(potDoPOSEOdgovori_prm+'TEST.TXT') then Rewrite(testFile);
    WriteLn(testFile,'test');
    CloseFile(testFile);
    DeleteFile(potDoPOSEOdgovori_prm+'TEST.TXT');

    Append(nezapRecPOSE);
    WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Pot do odgovori.  ' + potDoPOSEOdgovori_prm + '     - OK');
    CloseFile(nezapRecPOSE);

  except

    Append(nezapRecPOSE);
    WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Pot do odgovori. ' + potDoPOSEOdgovori_prm + '     - Napaka');
    CloseFile(nezapRecPOSE);

    ShowMessage('Napaka.  (POSE Odgovori zavrnjen dostop) Program se bo konèal.');
    Form1.Close;
    Application.Terminate;
  end;

  try
    slZaBranjePOSE:= TStringList.Create;
    slZaBranjePOSE.Sorted:= True;
    slZaBranjePOSE.Duplicates:= dupIgnore;
    slKdoJePOSE:= TStringList.Create;
    slKdoJePOSE.Sorted:= True;
    slKdoJePOSE.Duplicates:= dupIgnore;
    slVpisiPOSE:= TStringList.Create;
    slVpisiPOSE.Sorted:= True;
    slVpisiPOSE.Duplicates:= dupIgnore;
    slObratPOSE:= TStringList.Create;
    slObratPOSE.Sorted:= True;
    slObratPOSE.Duplicates:= dupIgnore;

    Append(nezapRecPOSE);
    WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Blagajne za branje:');
    CloseFile(nezapRecPOSE);

    j:=1;
    zaBranjePOSE_prm:=zaBranjePOSE_prm+';';
    for i:=1 to Length(zaBranjePOSE_prm) do
    begin
      if not (zaBranjePOSE_prm[i] in ['1','2','3','4','5','6','7','8','9','0']) then
      begin
        if i>j then
        begin
          slZaBranjePOSE.Add(Copy(zaBranjePOSE_prm,j,i-j));
          slZaBranjePOSE.Add('0'+Copy(zaBranjePOSE_prm,j,i-j));
          slZaBranjePOSE.Add('00'+Copy(zaBranjePOSE_prm,j,i-j));

          Append(nezapRecPOSE);
          WriteLn(nezapRecPOSE, '  ' + Copy(zaBranjePOSE_prm,j,i-j));
          CloseFile(nezapRecPOSE);

        end;
        j:=i+1;
      end;

    end;
    for i:=0 to (slZaBranjePOSE.Count-1) do memo1.Lines.Add(slZaBranjePOSE[i]);

    Append(nezapRecPOSE);
    WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Obrati:');
    CloseFile(nezapRecPOSE);


    j:=1;
    poseObrat_prm:=poseObrat_prm+';';
    for i:=1 to Length(poseObrat_prm) do
    begin
      if not (poseObrat_prm[i] in ['1','2','3','4','5','6','7','8','9','0']) then
      begin
        if i>j then
        begin
          slObratPOSE.Add(Copy(poseObrat_prm,j,i-j));

          Append(nezapRecPOSE);
          WriteLn(nezapRecPOSE, '  ' + Copy(poseObrat_prm,j,i-j));
          CloseFile(nezapRecPOSE);
        end;
        j:=i+1;
      end;

    end;
    //for i:=0 to (slObratPOSE.Count-1) do memo1.Lines.Add(slObratPOSE[i]);
    TimerPOSE.Interval:= poseInterval_prm;
    TimerPOSE.Enabled:= True;
  except

    Append(nezapRecPOSE);
    WriteLn(nezapRecPOSE,DateTimeToStr(Now)+' Napaka pri specifikaciji blagajn ali obratov.');
    CloseFile(nezapRecPOSE);


  end;

  Append(nezapRecPOSE);
  WriteLn(nezapRecPOSE,DateTimeToStr(Now)+' Inicializacija konèana.');
  CloseFile(nezapRecPOSE);


end;

procedure TForm1.InicializacijaCNS;
begin {inicializacija za CNS}
  TimerRezervacijeCNS.Interval:=rezIntervalCNS_prm;
  TimerRezervacijeCNS.Enabled:=True;
  EdStatCNS.Color:=clYellow;
end;

procedure TForm1.InicializacijaPyTVVDA;
var
  ammvda: TextFile;
  i, j: integer;
  tmpStr: String;
begin {inicializacija za VDA PayTV}
  EdStatPyTVVDA.Color:=clYellow;
  try
    AssignFile(ammvda,potPyTVVDA_prm+'AMMVDA.TXT');
    if not FileExists(potPyTVVDA_prm+'AMMVDA.TXT') then Rewrite(ammvda);
  except
    ShowMessage('Napaka pri pisanju AMMVDA.TXT. Program se bo konèal.');
    Form1.Close;
    Application.Terminate;
  end;



  try
    if VDALog_prm>'' then
    begin
      AssignFile(nezapRecPyTVVDA,VDALog_prm);
      if not FileExists(VDALog_prm) then Rewrite(nezapRecPyTVVDA);
    end
    else begin
      AssignFile(nezapRecPyTVVDA,workPath_prm+'PyTVVDA_rec.txt');
      if not FileExists(workPath_prm+'PyTVVDA_rec.txt') then Rewrite(nezapRecPyTVVDA);
    end;
  except
    ShowMessage('Napaka pri pisanju PyTVVDA_rec.txt. Program se bo konèal.');
    Form1.Close;
    Application.Terminate;
  end;

  try
    if VDAmapRoom_prm then
    begin
      slVDAOriginalRoom:= TStringList.Create;
      slVDAOriginalRoom.Sorted:= false;
      slVdaOriginalRoom.Duplicates:= dupAccept;

      slVDAMappedRoom:= TStringList.Create;
      slVDAMappedRoom.Sorted:= false;
      slVdaMappedRoom.Duplicates:= dupAccept;

      slVDAOriginalRoom.LoadFromFile(VDAPayTVRoomMapFile_prm);


      for i:=0 to slVDAOriginalRoom.Count-1 do
      begin
        tmpStr:= slVDAOriginalRoom[i];
        j:= 1;
        while (tmpStr[j] <> ':') do Inc(j);
        slVDAOriginalRoom[i]:= Copy(tmpStr,1,j-1);
        Delete(tmpStr,1,j);
        slVDAMappedRoom.Add(tmpStr);
      end;
      
    end;
  except
    ShowMessage('Napaka v mapiranju prostorov za VDAPyTV. Mapiranje ne bo delovalo!');
    VDAmapRoom_prm:= False;
  end;

  TimerZahteveGosta.Interval:=intervalZahtGost_prm;
  TimerZahteveGosta.Enabled:=True;
  {try
    AssignFile(addebiti,potPyTVVDA_prm+'ADDEBITI.TXT');
  except
    ShowMessage('Napaka (ADDEBITI.TXT). Program se bo konèal.');
    Form1.Close;
    Application.Terminate;
  end;}



end;

procedure TForm1.InicializacijaPyTVMEN;
var
  test: TextFile;
begin {inicializacija za MEN PayTV}
  EdStatPyTVMEN.Color:=clYellow;
  try
    AssignFile(test,potPyTVMEN_prm+'MEN.TXT');
    if not FileExists(potPyTVMEN_prm+'MEN.TXT') then Rewrite(test);
    DeleteFile(potPyTVMEN_prm+'MEN.TXT');
  except
    ShowMessage('Napaka pri dostopu MEN PayTV . Program se bo konèal.');
    Form1.Close;
    Application.Terminate;
  end;

  try
    AssignFile(nezapRecPyTVMEN,workPath_prm+'PyTVMEN_rec.txt');
    if not FileExists(workPath_prm+'PyTVMEN_rec.txt') then Rewrite(nezapRecPyTVMEN);
  except
    ShowMessage('Napaka pri pisanju PyTVMEN_rec.txt. Program se bo konèal.');
    Form1.Close;
    Application.Terminate;
  end;

  TimerMENPyTV.Interval:=intervalPyTVMEN_prm;
  TimerMENPyTV.Enabled:=True;
end;

procedure TForm1.InicializacijaPyTVeona;
begin {inicializacija za eona PayTV}
  eona:= TFidelioServer.Create(self);
  eona.ref := edStatPyTVeona;
  eona.Name:= 'eona';
  eona.linkAliveSendInterval:= eonaLAInterval_prm * 1000;
  eona.logLevel:= eonaLogLevel_prm;
  eona.Port:= eonaServerPort_prm;
  eona.Valuta:= eonaValuta_prm;
  eona.StoritevId:= eonaStoritevId_prm;
  eona.Resync:= eonaResyncDb_prm;
  eona.CreateLog;
  eona.racunaj := True;
  eona.OpenPort;

end;

procedure TForm1.InicializacijaBBSM;
begin {inicializacija za BBSM}
  bbsm:= TFidelioServer1.Create(self);
  bbsm.ref := edStatBBSM;
  bbsm.Name:= 'BBSM';
  bbsm.logLevel:= BBSMLogLevel_prm;
  bbsm.Port:= BBSMServerPort_prm;
  bbsm.Valuta:= BBSMValuta_prm;
  bbsm.StoritevId:= BBSMStoritevId_prm;
  bbsm.Resync:= bbsmResyncDb_prm;
  bbsm.CreateLog;
  bbsm.racunaj := True;
  bbsm.waitLrc := False;
  bbsm.sendAck := True;
  bbsm.lcLrc := True;
  bbsm.OpenPort;

end;

procedure TForm1.InicializacijaAHL;
begin {inicializacija za AHL}

  ahl:= TAHLServer.Create(self);
  ahl.ref := edStatAHL;
  ahl.ServerIP:= AHLServerIP_prm;
  ahl.ServerPort:= AHLServerPort_prm;

  ahl.Name:= 'AHL';
  ahl.logLevel:= AHLLogLevel_prm;
  ahl.CreateLog;
  ahl.racunaj := True;
  ahl.ReSend:= AHLResendRecord_prm;
  ahl.AckTimeOut:= AHLACKTimeOut_prm;

  ahl.Racunaj:= AHLRacunaj_prm;

  ahl.ReconnectInterval:= AHLReconnectInterval_prm;
  ahl.IdleInterval:= AHLIdleInterval_prm;
  //ahl.Connect; 

end;

procedure TForm1.InicializacijaINHOVA;
begin {inicializacija za INHOVA}

  inh:= TinhovaClient.Create(self);
  inh.ref := edStatINHOVA;
  inh.ServerIP:= INHOVAServerIP_prm;
  inh.ServerPort:= INHOVAServerPort_prm;

  inh.Name:= 'INHOVA';
  inh.logLevel:= INHOVALogLevel_prm;
  inh.CreateLog;
  inh.racunaj := True;
  inh.ReSend:= INHOVAResendRecord_prm;
  inh.AckTimeOut:= INHOVAACKTimeOut_prm;

  inh.Racunaj:= INHOVARacunaj_prm;

  inh.ReconnectInterval:= INHOVAReconnectInterval_prm;
  inh.IdleInterval:= INHOVAIdleInterval_prm;
  //ahl.Connect;

end;

procedure TForm1.InicializacijaPCTC;
begin
  try
    edStatPCTC.Color:= clYellow;
    pctc:= TfrmPCTC.Create(self);
    pctc.comPort.ComNumber:= comPortPCTC_prm;
    pctc.comPort.Baud:= baudPCTC_prm;
    pctc.LogLevel:= 3;
    pctc.Name:= 'PCTC_log';
    pctc.CreateLog;
    pctc.OpenPort;
    pctc.Visible:= True;
    if pctc.Error > '' then
    begin
      citajPCTC_prm:= 'X';
      ShowMessage( 'Napaka pri inicializaciji PCTC. PCTC ne deluje. ' + pctc.Error );
      edStatPCTC.Color:= clRed;
      pctc.Free;
    end;
  except
    edStatPCTC.Color:= clRed;
    citajPCTC_prm:= 'X';
  end;
end;

procedure TForm1.InicializacijaEclipsePyTV;
begin
  try
    EdStatPyTVEclipse.Color:= clYellow;
    eclipse:= TfrmEclipse.Create(self);
    eclipse.comPort.ComNumber:= comPortEclipse_prm;
    eclipse.comPort.Baud:= baudEclipse_prm;
    eclipse.ReSend := reSendEclipse_prm;
    eclipse.Valuta:= eclipseValuta_prm;
    eclipse.Zaracunavaj:= eclipseZaracunavaj_prm;
    eclipse.StoritevPayTV:= SifraPyTV_prm;
    eclipse.LogLevel:= eclipseLogLevel_prm;
    eclipse.Name:= 'EclipsePayTV_log';
    eclipse.ItemLength:= itemLength_prm;
    eclipse.BalanceLength:= balanceLength_prm;
    eclipse.CreateLog;
    eclipse.OpenPort;
    eclipse.Visible:= True;
    eclipse.LinesToHoldInTrace:= eclipseTraceLines_prm;
    eclipse.tmrSendTout.Interval:= eclipseReSendInterval_prm;
    eclipse.tmrInBuff.Interval:= eclipseCheckInBuffInterval_prm;
    eclipse.tmrOutBuff.Interval:= eclipseCheckOutBuffInterval_prm;
    if eclipse.Error > '' then
    begin
      citajEclipse_prm:= 'X';
      ShowMessage( 'Napaka pri inicializaciji Eclipse Pay TV sistema. Povezava na sistem ne deluje. ' + eclipse.Error );
      EdStatPyTVEclipse.Color:= clRed;
      eclipse.Free;
    end;
  except
    EdStatPyTVEclipse.Color:= clRed;
    citajEclipse_prm:= 'X';
  end;
end;

procedure TForm1.InicializacijaCaracas;
begin  {inicializacija za caracas}
  EdStatCaracas.Color:=clYellow;
  try
    AssignFile(nezapRecCaracas,workPath_prm+'Caracas_rec.txt');
    if not FileExists(workPath_prm+'Caracas_rec.txt') then Rewrite(nezapRecCaracas);

  except
    ShowMessage('Napaka pri pisanju Caracas_rec.txt. Program se bo konèal.');
    Form1.Close;
    Application.Terminate;
  end;

  try
    AssignFile(caracasToRos,potDoCaracas_prm+'CARA_ROS.FTP');

  except
    ShowMessage('Napaka. (CARA_ROS.FTP) Program se bo konèal.');
    Form1.Close;
    Application.Terminate;
  end;

  try
    AssignFile(rosToCaracas,potDoCaracas_prm+'ROS_CARA.FTP');

  except
    ShowMessage('Napaka. (ROS_CARA.FTP) Program se bo konèal.');
    Form1.Close;
    Application.Terminate;
  end;

  try
    AssignFile(caracasTest,potDoCaracas_prm+'CARACAS.TXT');
    if not FileExists(potDoCaracas_prm+'CARACAS.TXT') then Rewrite(caracasTest);
  except
    ShowMessage('Napaka pri pisanju CARACAS.TXT. Program se bo konèal.');
    Form1.Close;
    Application.Terminate;
  end;
end;
{konec inicializacij}
{**************************************************************************************}

function TForm1.BeriPOSE: Boolean;
var
  sr: TSearchRec;
  FileAttrs, i, j: Integer;
  soba, obrat, prijava, stKase, stRacuna: Integer;
  len: Integer;

  stStor,znesek: Double;
  tmp: String;
  napaka, neBrisi: Boolean;
begin
  result:= False;
  napaka:= False;
  neBrisi:= True;
  try
    FileAttrs := faAnyFile - faDirectory;
    if FindFirst(potDoPOSEZahtevki_prm+'KDOJE.*', FileAttrs, sr) = 0 then
    begin
      slKdoJePOSE.Add(sr.Name);
      while FindNext(sr) = 0 do slKdoJePOSE.Add(sr.Name);
      FindClose(sr);
    end;

    if FindFirst(potDoPOSEZahtevki_prm+'VPISI.*', FileAttrs, sr) = 0 then
    begin
      slVpisiPOSE.Add(sr.Name);
      while FindNext(sr) = 0 do slVpisiPOSE.Add(sr.Name);
      FindClose(sr);
    end;

    //for i:=0 to (slKdoJePOSE.Count-1) do memo1.Lines.Add(slKdoJePOSE[i]);
    //for i:=0 to (slVpisiPOSE.Count-1) do memo1.Lines.Add(slVpisiPOSE[i]);

    {obdela KDOJE.XX}
    if slKdoJePOSE.Count <> 0 then
    begin
      for i:=0 to (slZaBranjePOSE.Count-1)do
       if slKdoJePOSE.IndexOf('KDOJE.'+slZaBranjePOSE[i])<> -1 then
       begin
         try
           AssignFile(kdoJePOSE,potDoPOSEZahtevki_prm+'KDOJE.'+ slZaBranjePOSE[i]);
           Reset(kdoJePOSE);
           ReadLn(kdoJePOSE,tmp); {stObrata.stSobe}
           if poseLogirajVse_prm then
           begin
             Append(nezapRecPOSE);
             WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  KDOJE: ' + tmp);
             CloseFile(nezapRecPOSE);
           end;

           j:=1;
           len:= Length(tmp);
           while (not (tmp[j]='.') and (j<len)) do Inc(j);
           if (j<len) then obrat:= StrToInt(Copy(tmp,1,(j-1))) else obrat:=StrToInt(slObratPOSE[1]);
           if slObratPOSE.IndexOf(IntToStr(obrat))= -1 then
           begin {preveri Obrat}

             if poseLogirajVse_prm then
              if not poseBrisiNepravilenObrat then
              begin
                Append(nezapRecPOSE);
                WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Pusti pri miru. Ni pravi obrat. ' + intToStr(obrat));
                CloseFile(nezapRecPOSE);
              end else
              begin
                Append(nezapRecPOSE);
                WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Pobriši zahtevo. Ni pravi obrat. ' + intToStr(obrat));
                CloseFile(nezapRecPOSE);
                neBrisi:= not poseBrisiNepravilenObrat;
                Result:= True;
                break;
              end;


           end else neBrisi:= False;
           Delete(tmp,1,(j));
           soba:=StrToInt(tmp);

           if poseLogirajVse_prm then
           begin
             Append(nezapRecPOSE);
             WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Obdelaj. Pravi obrat. ' + IntToStr(obrat) + ' Grem po gosta za sobo: ' + IntToStr(soba));
             CloseFile(nezapRecPOSE);
           end;

           if not dmPyTVToRec.SeznamGostovSobe(slZaBranjePOSE[i],obrat,soba) then
           begin
             EdStatPOSE.Color:= clRed;
             Append(nezapRecPOSE);
             WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Napaka pri pisanju datoteke VSOBI.XX ali pri komunikaciji z bazo');
             CloseFile(nezapRecPOSE);
           end;
         finally
           CloseFile(kdoJePOSE);
           if not neBrisi then DeleteFile(potDoPOSEZahtevki_prm+'KDOJE.'+ slZaBranjePOSE[i]);
           neBrisi:= False;
         end;
       end;
       slKdoJePOSE.Clear;
    end;

    {obdela VPISI.XX}
    if slVpisiPOSE.Count <> 0 then
    begin
      for i:=0 to (slZaBranjePOSE.Count-1)do
       if slVpisiPOSE.IndexOf('VPISI.'+slZaBranjePOSE[i])<> -1 then
       begin
        try
          try
           if poseLogirajVse_prm then
            begin
              Append(nezapRecPOSE);
              WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Delam na datoteki VPISI.' + slZaBranjePOSE[i]);
              CloseFile(nezapRecPOSE);
            end;

            if poseStariVpisi =  slZaBranjePOSE[i] then
            begin
              if poseLogirajVse_prm then
              begin
                Append(nezapRecPOSE);
                WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  OPOZORILO. Možen podvojen vpis. Delam še enkrat zaporedni na datoteki z istim imenom. VPISI.' + slZaBranjePOSE[i]);
                CloseFile(nezapRecPOSE);
              end;

            end;

            poseStariVpisi:= slZaBranjePOSE[i];


            AssignFile(vpisiPOSE,potDoPOSEZahtevki_prm+'VPISI.'+ slZaBranjePOSE[i]);
            Reset(vpisiPOSE);
            ReadLn(vpisiPOSE,tmp);  //1  stObrat.stSoba

            if poseLogirajVse_prm then
            begin
              Append(nezapRecPOSE);
              WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  VPISI stObrat.stSoba: ' + tmp);
              CloseFile(nezapRecPOSE);
            end;

            j:=1;
            len:= Length(tmp);
            while (not (tmp[j]='.') and (j<len)) do Inc(j);
            if (j<len) then obrat:= StrToInt(Copy(tmp,1,(j-1))) else obrat:=StrToInt(slObratPOSE[1]);
            if slObratPOSE.IndexOf(IntToStr(obrat))= -1 then
            begin {preveri Obrat}
              if poseLogirajVse_prm then
               if not poseBrisiNepravilenObrat then
               begin
                 Append(nezapRecPOSE);
                 WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Pusti pri miru. Ni pravi obrat. ' + intToStr(obrat));
                 CloseFile(nezapRecPOSE);
               end else
               begin
                 Append(nezapRecPOSE);
                 WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Pobriši vpis. Ni pravi obrat. ' + intToStr(obrat));
                 CloseFile(nezapRecPOSE);
                 neBrisi:= not poseBrisiNepravilenObrat;
                 Result:= True;
                 break;
               end;


            end else neBrisi:= False;
            Delete(tmp,1,(j));
            soba:=StrToInt(tmp);
            ReadLn(vpisiPOSE, tmp);  //2 NATAKAR
            if poseLogirajVse_prm then
            begin
              Append(nezapRecPOSE);
              WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  VPISI natakar: ' + tmp);
              CloseFile(nezapRecPOSE);
            end;
            ReadLn(vpisiPOSE,tmp);  //3 GOST_IME ali GOST_SIFRA
            if poseLogirajVse_prm then
            begin
              Append(nezapRecPOSE);
              WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  VPISI gostIme ali gostSifra: ' + tmp);
              CloseFile(nezapRecPOSE);
            end;
            try
              prijava:= StrToInt(tmp);
            except
            end;
            ReadLn(vpisiPOSE,tmp);  //4 GOST_SIFRA ali GOST_IME
            if poseLogirajVse_prm then
            begin
              Append(nezapRecPOSE);
              WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  VPISI gostIme ali gostSifra: ' + tmp);
              CloseFile(nezapRecPOSE);
            end;
            try
              prijava:= StrToInt(tmp);
            except
            end;
            ReadLn(vpisiPOSE, tmp);  //5 DATUM
            if poseLogirajVse_prm then
            begin
              Append(nezapRecPOSE);
              WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  VPISI datum: ' + tmp);
              CloseFile(nezapRecPOSE);
            end;
            ReadLn(vpisiPOSE, tmp);  //6 URA
            if poseLogirajVse_prm then
            begin
              Append(nezapRecPOSE);
              WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  VPISI ura: ' + tmp);
              CloseFile(nezapRecPOSE);
            end;
            ReadLn(vpisiPOSE,tmp);  //7 Stevilka raèuna
            if poseLogirajVse_prm then
            begin
              Append(nezapRecPOSE);
              WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  VPISI stRacuna: ' + tmp);
              CloseFile(nezapRecPOSE);
            end;
            stRacuna:= StrToInt(tmp);
            ReadLn(vpisiPOSE, tmp);  //8 skupni znesek
            if poseLogirajVse_prm then
            begin
              Append(nezapRecPOSE);
              WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  VPISI skupniZnesek: ' + tmp);
              CloseFile(nezapRecPOSE);
            end;
          except
          napaka:= True;
          end;
          while (not EOF(vpisiPOSE)) and (not napaka) do
          begin
            try
              ReadLn(vpisiPOSE,tmp);  // Stroškovno mesto POS-Navision
              if poseLogirajVse_prm then
              begin
                Append(nezapRecPOSE);
                WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  VPISI strMesto: ' + tmp);
                CloseFile(nezapRecPOSE);
              end;
              stKase:= -1;
              if tmp<>'' then stKase:= StrToInt(tmp);
              ReadLn(vpisiPOSE,tmp);  // Stopnja za DDV
              if poseLogirajVse_prm then
              begin
                Append(nezapRecPOSE);
                WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  VPISI stKase(stopnja DDV/100): ' + tmp);
                CloseFile(nezapRecPOSE);
              end;
              stStor:= -1;
              if tmp<>'' then stStor:= StrToFloat(tmp)/100;
              ReadLn(vpisiPOSE,tmp);  // Delni znesek z DDV
              if poseLogirajVse_prm then
              begin
                Append(nezapRecPOSE);
                WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  VPISI znesek( Delni znesek z DDV/100): ' + tmp);
                CloseFile(nezapRecPOSE);
              end;
              znesek:= -1;
              if tmp<>'' then znesek:= StrToFloat(tmp)/100;
              if (stKase > -1) and (stStor > -1) and (znesek > -1) then
              begin

               if poseLogirajVse_prm then
               begin
                 Append(nezapRecPOSE);
                 WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Vpisi na gosta. Prijava: ' + IntToStr(prijava) + ' Obrat: ' + IntToStr(obrat) + ' stKase: ' + IntToStr(stKase) + ' stRacuna: ' + IntToStr(stRacuna) + ' stStor: ' + FloatToStr(stStor) + ' znesek: ' + FloatToStr(znesek));
                 CloseFile(nezapRecPOSE);
               end;
               if  not dmPyTVToRec.VpisiGastroToRec(obrat, prijava, stKase, stRacuna, stStor, znesek) then napaka:= True;
              end;

            except
              napaka:= True;

            end;
          end;


        finally
          if not neBrisi then
          begin
            if poseLogirajVse_prm then
            begin
              Append(nezapRecPOSE);
              WriteLn(nezapRecPOSE,DateTimeToStr(Now)+' Pobriši VPISI');
              CloseFile(nezapRecPOSE);
            end;
            if FileExists(potDoPOSEOdgovori_prm+'VPISOK.'+ slZaBranjePOSE[i]) then
             DeleteFile(potDoPOSEOdgovori_prm+'VPISOK.'+ slZaBranjePOSE[i]);
            AssignFile(vpisOkPOSE,potDoPOSEOdgovori_prm+'VPISOK.'+ slZaBranjePOSE[i]);
            ReWrite(vpisOkPOSE);

            if not napaka then WriteLn(vpisOkPOSE,'OK') else
            begin
              WriteLn(vpisOkPOSE,'NO');
              try
                Append(nezapRecPOSE);
                WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Napaka pri vpisu!');
                Reset(vpisiPOSE);
                WriteLn(nezapRecPOSE,'V datoteki: '+potDoPOSEOdgovori_prm+'VPISI.'+ slZaBranjePOSE[i]);
                while not EOF(vpisiPOSE) do
                begin
                  ReadLn(vpisiPOSE,tmp);
                  WriteLn(nezapRecPOSE,'  :'+tmp);
                end;
                WriteLn(nezapRecPOSE,'End.');
                CloseFile(nezapRecPOSE);
              except
              end;
            end;
          CloseFile(vpisOkPOSE);
          end else
          begin
            if poseLogirajVse_prm then
            begin
              Append(nezapRecPOSE);
              WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Ne pobriši VPISI');
              CloseFile(nezapRecPOSE);
            end;
          end;



          CloseFile(vpisiPOSE);
          if not neBrisi then DeleteFile(potDoPOSEZahtevki_prm+'VPISI.'+ slZaBranjePOSE[i]);
          neBrisi:= False;
        end;
      end; //end for
      slVpisiPOSE.Clear;
    end;
    result:= True;
  except
    slKdoJePOSE.Clear;
    slVpisiPOSE.Clear;
    //ShowMessage('Napaka.');
  end;
  //for i:=0 to (slKdoJePOSE.Count-1) do memo1.Lines.Add(slKdoJePOSE[i]);
  //for i:=0 to (slVpisiPOSE.Count-1) do memo1.Lines.Add(slVpisiPOSE[i]);
end;


function TForm1.BeriCaracas: Boolean;
var
  tmpRec:String;
begin
  try

    EdStatCaracas.Color:=clLime;
    if FileExists(potDoCaracas_prm+'CARA_ROS.TMP') then { ce je prej prislo do napake in ni zbrisalo .TMP}
        begin
          try
            CloseFile(caracasToROS);
          except
          end;
          try
            CloseFile(nezapRecCaracas);
          except
          end;
          try
            AssignFile(caracasToROS,potDoCaracas_prm+'CARA_ROS.TMP');
            Reset(caracasToROS);
            Append(nezapRecCaracas);

            while not EOF(caracasToROS) do
            begin
              Readln(caracasToROS,tmpRec);
              Writeln(nezapRecCaracas,'??'+tmpRec);
            end;
            CloseFile(nezapRecCaracas);
            CloseFile(caracasToROS);
            DeleteFile(potDoCaracas_prm+'CARA_ROS.TMP');
          except
          end;
        end;
    begin

      try  {berem telefon}
        CriticalSection.Enter;
        if FileExists(potDoCaracas_prm+'CARA_ROS.FTP') then
        begin
          AssignFile(caracasToROS,potDoCaracas_prm+'CARA_ROS.FTP');
          Rename(caracasToROS,potDoCaracas_prm+'CARA_ROS.TMP');
          CriticalSection.Leave;
          Reset(caracasToROS);
          while not EOF(caracasToROS) do
          begin
            Readln(caracasToROS,tmpRec);
            if Copy(tmpRec,1,3)='111' then
            begin {telephone charge}
              try
                ekstenzija:= StrToInt(Trim(Copy(tmpRec,4,6)));
                impulzi:= StrToInt(Trim(Copy(tmpRec,56,5)));
                klicanaStv:= Trim(Copy(tmpRec,61,16));
                datumKlic := DekodirajDatum(Copy(tmpRec,24,6));
                datumKonca := datumKlic;
                uraZacetek := DekodirajUro(Copy(tmpRec,30,6));
                uraKonec := DekodirajUro(Copy(tmpRec,36,6));

                traja := uraKonec-uraZacetek;
                if traja<0 then { cez polnoc }
                begin
                  traja := -traja;
                  datumKonca := datumKonca+1;
                end;
                datumKlic:=datumKlic+uraZacetek;
                datumKonca:=datumKonca+uraKonec;
                if pisiImpulze_prm='1' then
                 if not dmPyTVToRec.VpisiPTTImpulze(ekstenzija, impulzi, klicanaStv, datumKlic, datumKonca, Now ,traja, 0) then
                 begin
                   Append(nezapRecCaracas);
                   Writeln(nezapRecCaracas,tmpRec);
                   CloseFile(nezapRecCaracas);
                 end;
              except
                Append(nezapRecCaracas);
                Writeln(nezapRecCaracas,tmpRec);
                CloseFile(nezapRecCaracas);
              end;
            end
            else if Copy(tmpRec,1,3)='131' then
            begin {room status}
              try
                ekstenzija:= StrToInt(Trim(Copy(tmpRec,4,6)));
                status:= StrToInt(Trim(Copy(tmpRec,20,2)));

                if not dmPyTVToRec.SprostiSobo(ekstenzija,status) then
                begin
                  Append(nezapRecCaracas);
                  Writeln(nezapRecCaracas,tmpRec);
                  CloseFile(nezapRecCaracas);
                end;
              except
                Append(nezapRecCaracas);
                Writeln(nezapRecCaracas,tmpRec);
                CloseFile(nezapRecCaracas);
              end;
            end
            else if Copy(tmpRec,1,3)='141' then
            begin {wakeup request entered via phone}
              try

                begin
                  Append(nezapRecCaracas);
                  Writeln(nezapRecCaracas,tmpRec);
                  CloseFile(nezapRecCaracas);
                end;
              except
                Append(nezapRecCaracas);
                Writeln(nezapRecCaracas,tmpRec);
                CloseFile(nezapRecCaracas);
              end;
            end
            else if Copy(tmpRec,1,3)='151' then
            begin {book minibar}
              try
                ekstenzija:= StrToInt(Trim(Copy(tmpRec,4,6)));
                koda:= StrToInt(Trim(Copy(tmpRec,20,6)));
                status:= StrToInt(Trim(Copy(tmpRec,26,1)));

                if not dmPyTVToRec.VpisiMiniBarToRec(ekstenzija,0,koda,1) then
                begin
                  Append(nezapRecCaracas);
                  Writeln(nezapRecCaracas,tmpRec);
                  CloseFile(nezapRecCaracas);
                end;
              except
                Append(nezapRecCaracas);
                Writeln(nezapRecCaracas,tmpRec);
                CloseFile(nezapRecCaracas);
              end;
            end
            else if Copy(tmpRec,1,3)='181' then
            begin {book minibar with personnel number}
              try
                ekstenzija:= StrToInt(Trim(Copy(tmpRec,4,6)));
                koda:= StrToInt(Trim(Copy(tmpRec,20,6)));
                status:= StrToInt(Trim(Copy(tmpRec,26,1)));

                if not dmPyTVToRec.VpisiMiniBarToRec(ekstenzija,0,koda,1) then
                begin
                  Append(nezapRecCaracas);
                  Writeln(nezapRecCaracas,tmpRec);
                  CloseFile(nezapRecCaracas);
                end;
              except
                Append(nezapRecCaracas);
                Writeln(nezapRecCaracas,tmpRec);
                CloseFile(nezapRecCaracas);
              end;
            end
            else if Copy(tmpRec,1,3)='191' then
            begin {room status with personnel number}
              try
                ekstenzija:= StrToInt(Trim(Copy(tmpRec,4,6)));
                status:= StrToInt(Trim(Copy(tmpRec,20,2)));

                if not dmPyTVToRec.SprostiSobo(ekstenzija,status) then
                begin
                  Append(nezapRecCaracas);
                  Writeln(nezapRecCaracas,tmpRec);
                  CloseFile(nezapRecCaracas);
                end;
              except
                Append(nezapRecCaracas);
                Writeln(nezapRecCaracas,tmpRec);
                CloseFile(nezapRecCaracas);
              end;
            end
            else if Copy(tmpRec,1,3)='201' then
            begin {presence/abcense with personnel number}
              try

                begin
                  Append(nezapRecCaracas);
                  Writeln(nezapRecCaracas,tmpRec);
                  CloseFile(nezapRecCaracas);
                end;
              except
                Append(nezapRecCaracas);
                Writeln(nezapRecCaracas,tmpRec);
                CloseFile(nezapRecCaracas);
              end;
            end
            else if Copy(tmpRec,1,3)='221' then
            begin {do not disturb entered via phone}
              try

                begin
                  Append(nezapRecCaracas);
                  Writeln(nezapRecCaracas,tmpRec);
                  CloseFile(nezapRecCaracas);
                end;
              except
                Append(nezapRecCaracas);
                Writeln(nezapRecCaracas,tmpRec);
                CloseFile(nezapRecCaracas);
              end;
            end
            else if Copy(tmpRec,1,3)='261' then
            begin {server status information}
              try

                begin
                  Append(nezapRecCaracas);
                  Writeln(nezapRecCaracas,tmpRec);
                  CloseFile(nezapRecCaracas);
                end;
              except
                Append(nezapRecCaracas);
                Writeln(nezapRecCaracas,tmpRec);
                CloseFile(nezapRecCaracas);
              end;
            end
            else if Copy(tmpRec,1,3)='311' then
            begin {service charge}
              try

                begin
                  Append(nezapRecCaracas);
                  Writeln(nezapRecCaracas,tmpRec);
                  CloseFile(nezapRecCaracas);
                end;
              except
                Append(nezapRecCaracas);
                Writeln(nezapRecCaracas,tmpRec);
                CloseFile(nezapRecCaracas);
              end;
            end
            else begin
              Append(nezapRecCaracas);
              Writeln(nezapRecCaracas,'???'+tmpRec);
              CloseFile(nezapRecCaracas);
            end;
          end;

          CloseFile(caracasToROS);
          DeleteFile(potDoCaracas_prm+'CARA_ROS.TMP');

        end;
      except on E: Exception do
        begin
          Writeln(nezapRecCaracas,'EC 1: '+E.Message);
          CloseFile(nezapRecCaracas);
          EdStatCaracas.Color:=clRed;
          CriticalSection.Leave;
        end;
      end;

    end;


  except on E: Exception do
    begin
      Writeln(nezapRecCaracas,'EC 2: '+E.Message);
      CloseFile(nezapRecCaracas);
      CriticalSection.Leave;
      EdStatCaracas.Color:=clRed;
      try
        CloseFile(caracasToROS);
        Writeln(nezapRecCaracas,'EC 3: '+E.Message);
        CloseFile(nezapRecCaracas);
      except
      end;
      try
        Writeln(nezapRecCaracas,'EC 4: '+E.Message);
        CloseFile(nezapRecCaracas);
      except
      end;
    end;
  end;
end;

//VDA
function TForm1.BeriPyTVVDA: Boolean;
var
  tmpRec, date, time:String;
  roomNumber: Integer;
  price: Double;
  datumStoritve: TDateTime;
begin
  try

    EdStatPyTVVDA.Color:=clLime;
    begin

      try  {bere paytv}

        if FileExists(potPyTVVDA_prm+'ADDEBITI.TMP') then   { ce je prej prislo do napake in ni zbrisalo .TMP}
        begin
          try
            CloseFile(addebiti);
          except
          end;
          try
            CloseFile(nezapRecPyTVVDA);
          except
          end;
          try
            AssignFile(addebiti,potPyTVVDA_prm+'ADDEBITI.TMP');
            Reset(addebiti);
            Append(nezapRecPyTVVDA);

            while not EOF(addebiti) do
            begin
              Readln(addebiti,tmpRec);
              Writeln(nezapRecPyTVVDA,'??'+tmpRec);
            end;
            CloseFile(nezapRecPyTVVDA);
            CloseFile(addebiti);
            DeleteFile(potPyTVVDA_prm+'ADDEBITI.TMP');
          except
          end;
        end;

        AssignFile(addebiti,potPyTVVDA_prm+'ADDEBITI.TXT');
        if FileExists(potPyTVVDA_prm+'ADDEBITI.TXT') then
        begin
          CriticalSection.Enter;
          Rename(addebiti,potPyTVVDA_prm+'ADDEBITI.TMP');
          Reset(addebiti);
          CriticalSection.Leave;
          while not EOF(addebiti) do
          begin
            Readln(addebiti,tmpRec);
            if Trim(copy(tmpRec,1,10))='$PAYTV' then
            begin {charge}
              try
                roomNumber:= StrToInt(Trim(Copy(tmpRec,11,5)));
                date:= Copy(tmpRec,16,6);
                time:= Copy(tmpRec,22,4);
                datumStoritve:= DekodirajDatum(date) + DekodirajUro(time+'00');

                if VDAmapRoom_prm then roomNumber:= VDAGetMappedRoom(roomNumber);
                price:= StrToFloat(Trim(Copy(tmpRec,26,8)));
                if VDADiv_prm > 0 then price:=price/VDADiv_prm;
                if pisiVBazo_prm = '1' then
                 if not dmPyTVToRec.VpisiPyTVToRec(roomNumber,price, ValutaPayTV_prm, SifraPyTV_prm, datumStoritve) then
                begin
                  Append(nezapRecPyTVVDA);
                  Writeln(nezapRecPyTVVDA,tmpRec + 'napaka v izvajanju SQL-a');
                  CloseFile(nezapRecPyTVVDA);
                end;
              except
                on E: Exception do
                begin
                  Append(nezapRecPyTVVDA);
                  Writeln(nezapRecPyTVVDA,tmpRec);
                  Writeln(nezapRecPyTVVDA, E.Message);
                  CloseFile(nezapRecPyTVVDA);
                end;
              end
            end else
            if Trim(copy(tmpRec,1,10))='$INTERNET' then
            begin {charge internet}
              try
                roomNumber:= StrToInt(Trim(Copy(tmpRec,11,5)));
                date:= Copy(tmpRec,16,6);
                time:= Copy(tmpRec,22,4);
                datumStoritve:= DekodirajDatum(date) + DekodirajUro(time+'00');
                if VDAmapRoom_prm then roomNumber:= VDAGetMappedRoom(roomNumber);
                price:= StrToFloat(Trim(Copy(tmpRec,26,8)));
                if VDADiv_prm > 0 then price:=price/VDADiv_prm;
                if pisiVBazo_prm = '1' then
                 if not dmPyTVToRec.VpisiPyTVToRec(roomNumber,price, ValutaPayTV_prm, SifraInternet_prm, datumStoritve) then
                begin
                  Append(nezapRecPyTVVDA);
                  Writeln(nezapRecPyTVVDA,tmpRec + 'napaka v izvajanju SQL-a');
                  CloseFile(nezapRecPyTVVDA);
                end;
              except
                on E: Exception do
                begin
                  Append(nezapRecPyTVVDA);
                  Writeln(nezapRecPyTVVDA,tmpRec);
                  Writeln(nezapRecPyTVVDA, E.Message);
                  CloseFile(nezapRecPyTVVDA);
                end;
              end
            end else
            if Trim(copy(tmpRec,1,10))='$PAYBAR' then
            begin {charge paybar}
              try
                roomNumber:= StrToInt(Trim(Copy(tmpRec,11,5)));
                date:= Copy(tmpRec,16,6);
                time:= Copy(tmpRec,22,4);
                datumStoritve:= DekodirajDatum(date) + DekodirajUro(time+'00');
                if VDAmapRoom_prm then roomNumber:= VDAGetMappedRoom(roomNumber);
                price:= StrToInt(Trim(Copy(tmpRec,26,8)));
                if VDADiv_prm > 0 then price:=price/VDADiv_prm;
                if pisiVBazo_prm = '1' then
                 if not dmPyTVToRec.VpisiPyTVToRec(roomNumber,price, ValutaPayTV_prm, SifraPyBar_prm, datumStoritve) then
                begin
                  Append(nezapRecPyTVVDA);
                  Writeln(nezapRecPyTVVDA,tmpRec + 'napaka v izvajanju SQL-a');
                  CloseFile(nezapRecPyTVVDA);
                end;
              except
                on E: Exception do
                begin
                  Append(nezapRecPyTVVDA);
                  Writeln(nezapRecPyTVVDA,tmpRec);
                  Writeln(nezapRecPyTVVDA, E.Message);
                  CloseFile(nezapRecPyTVVDA);
                end;
              end;
            end
            else begin
              Append(nezapRecPyTVVDA);
              Writeln(nezapRecPyTVVDA,'???'+tmpRec);
              CloseFile(nezapRecPyTVVDA);
            end;
          end;
          CloseFile(addebiti);
          DeleteFile(potPyTVVDA_prm+'ADDEBITI.TMP');
        end;
      except
        EdStatPyTVVDA.Color:=clRed;
        CriticalSection.Leave;
        try
          CloseFile(addebiti);
        except
        end;

        try
          CloseFile(nezapRecPyTVVDA);
        except
        end;
      end;

    end;

  except
    CriticalSection.Leave;
    EdStatPyTVVDA.Color:=clRed;
    try
      CloseFile(addebiti);
    except
    end;
    try
      CloseFile(nezapRecPyTVVDA);
    except
    end;
  end;

end;

//MenPayTV
function TForm1.BeriPyTVMEN: Boolean;
var
  tmpRec:String;
  roomNumber: Integer;
  price: Double;
begin
  try

    //EdStatPyTVMEN.Color:=clLime;
    result:= True;
    begin

      try  {bere paytv}

        if FileExists(potPyTVMEN_prm+'fromMENPyTV.TMP') then   { ce je prej prislo do napake in ni zbrisalo .TMP}
        begin
          try
            CloseFile(fromMENPyTV);
          except
          end;
          try
            CloseFile(nezapRecPyTVMEN);
          except
          end;
          try
            AssignFile(fromMENPyTV,potPyTVMEN_prm+'fromMENPyTV.TMP');
            Reset(fromMENPyTV);
            Append(nezapRecPyTVMEN);
            WriteLn(nezapRecPyTVMEN, DateTimeToStr(Now)+ ' V prejšnjem koraku je prišlo do napake. Nekateri paketi verjetno niso uspešno obdelani.');

            while not EOF(fromMENPyTV) do
            begin
              Readln(fromMENPyTV,tmpRec);
              Writeln(nezapRecPyTVMEN,tmpRec);
            end;
            CloseFile(nezapRecPyTVMEN);
            CloseFile(fromMENPyTV);
            DeleteFile(potPyTVMEN_prm+'fromMENPyTV.TMP');
          except
          end;
        end;

        AssignFile(fromMENPyTV,potPyTVMEN_prm+'fromMENPyTV.TXT');
        if FileExists(potPyTVMEN_prm+'fromMENPyTV.TXT') then
        begin
          CriticalSection.Enter;
          Rename(fromMENPyTV,potPyTVMEN_prm+'fromMENPyTV.TMP');
          Reset(fromMENPyTV);
          CriticalSection.Leave;
          while not EOF(fromMENPyTV) do
          begin
            Readln(fromMENPyTV,tmpRec);
            if (Trim(copy(tmpRec,1,2))='30') then
            begin {charge}
              try
                if pisiVBazo_prm = '1' then
                begin
                  roomNumber:= StrToInt(Trim(Copy(tmpRec,3,5)));
                  price:= StrToInt(DelAllExNum(Trim(Copy(tmpRec,29,9))))/100;
                  if not dmPyTVToRec.VpisiPyTVToRec(roomNumber,price, valutaPayTV_prm, SifraPyTV_prm, Now()) then
                  begin
                    Append(nezapRecPyTVMEN);
                    Writeln(nezapRecPyTVMEN,tmpRec+' Napaka pri pisanju v bazo.');
                    CloseFile(nezapRecPyTVMEN);
                    result:= False;
                  end;
                end else
                begin
                  Append(nezapRecPyTVMEN);
                  Writeln(nezapRecPyTVMEN,tmpRec+' Pisanje v Bazo izklopljeno');
                  CloseFile(nezapRecPyTVMEN);
                  result:= False;
                end;

              except
                Append(nezapRecPyTVMEN);
                Writeln(nezapRecPyTVMEN,tmpRec+' Napaka pri odbelavi paketa.');
                CloseFile(nezapRecPyTVMEN);
                result:= False;
              end;
            end {charge}
            //5320.12.2006210922:0402800.0003
            else if (Trim(copy(tmpRec,1,2))='53') then
            if Trim(copy(tmpRec,1,2))='53' then
            begin {charge}
              try
                if pisiVBazo_prm = '1' then
                begin
                  roomNumber:= StrToInt(Trim(Copy(tmpRec,13,4)));
                  price:= StrToInt(DelAllExNum(Trim(Copy(tmpRec,23,7))))/100;
                  if not dmPyTVToRec.VpisiPyTVToRec(roomNumber,price, valutaPayTV_prm, SifraPyTV_prm, Now()) then
                  begin
                    Append(nezapRecPyTVMEN);
                    Writeln(nezapRecPyTVMEN,tmpRec+' Napaka pri pisanju v bazo.');
                    CloseFile(nezapRecPyTVMEN);
                    result:= False;
                  end;
                end else
                begin
                  Append(nezapRecPyTVMEN);
                  Writeln(nezapRecPyTVMEN,tmpRec+' Pisanje v Bazo izklopljeno');
                  CloseFile(nezapRecPyTVMEN);
                  result:= False;
                end;

              except
                Append(nezapRecPyTVMEN);
                Writeln(nezapRecPyTVMEN,tmpRec+' Napaka pri odbelavi paketa.');
                CloseFile(nezapRecPyTVMEN);
                result:= False;
              end;
            end {charge}
            else if Trim(copy(tmpRec,1,2))='50' then
            begin {zahteva za roombill}
              try
                roomNumber:= StrToInt(Trim(Copy(tmpRec,3,5)));

                if not dmPyTVToRec.RoomBill(roomNumber) then
                begin
                  Append(nezapRecPyTVMEN);
                  Writeln(nezapRecPyTVMEN,tmpRec+'Zahteva ni uspela (baza)');
                  CloseFile(nezapRecPyTVMEN);
                  result:= False;
                end;
              except
                Append(nezapRecPyTVMEN);
                Writeln(nezapRecPyTVMEN,tmpRec+' Napaka pri odbelavi paketa.');
                CloseFile(nezapRecPyTVMEN);
                result:= False;
              end;
            end {zahteva za roombill}

            else if Trim(copy(tmpRec,1,2))='60' then
            begin {zahteva po vseh zasedenih sobah}
              try


                if not dmPyTVToRec.RefreshPyTV then 
                begin
                  Append(nezapRecPyTVMEN);
                  Writeln(nezapRecPyTVMEN,DateToStr(Now)+':'+tmpRec+' Zahteva ni uspela (baza).');
                  CloseFile(nezapRecPyTVMEN);
                  result:= False;
                end;
              except
                Append(nezapRecPyTVMEN);
                Writeln(nezapRecPyTVMEN,tmpRec+' Napaka pri odbelavi paketa.');
                CloseFile(nezapRecPyTVMEN);
                result:= False;
              end;
            end {zahteva po vseh zasedenih sobah}
            else if Trim(copy(tmpRec,1,2))='45' then
            begin {personal message send}
              try
                if Trim(copy(tmpRec,8,1))='1' then
                begin
                  roomNumber:= StrToInt(Trim(Copy(tmpRec,3,5)));
                  if not dmPyTVToRec.MsgRead(roomNumber) then
                  begin
                    Append(nezapRecPyTVMEN);
                    Writeln(nezapRecPyTVMEN,tmpRec+ ' Zahteva ni uspela.');
                    CloseFile(nezapRecPyTVMEN);
                    result:= False;
                  end;
                end else
                begin
                  Append(nezapRecPyTVMEN);
                  Writeln(nezapRecPyTVMEN,tmpRec+' PayTV ni dostavil sporoèila.');
                  CloseFile(nezapRecPyTVMEN);
                  result:= False;
                end;
              except
                Append(nezapRecPyTVMEN);
                Writeln(nezapRecPyTVMEN,tmpRec+' Napaka pri odbelavi paketa.');
                CloseFile(nezapRecPyTVMEN);
                result:= False;
              end;
            end {personal message send}
            else if Trim(copy(tmpRec,1,2))='46' then
            begin {MsgConfirmation}
              try
                roomNumber:= StrToInt(Trim(Copy(tmpRec,3,5)));
                if not dmPyTVToRec.MsgRead(roomNumber) then
                begin
                  Append(nezapRecPyTVMEN);
                  Writeln(nezapRecPyTVMEN,tmpRec+' Potrditev sporoèila ni uspela.');
                  CloseFile(nezapRecPyTVMEN);
                  result:= False;
                end;
              except
                Append(nezapRecPyTVMEN);
                Writeln(nezapRecPyTVMEN,tmpRec+' Napaka pri obdelavi paketa.');
                CloseFile(nezapRecPyTVMEN);
                result:= False;
              end;
            end {MsgConfirmation}
            else begin
              Append(nezapRecPyTVMEN);
              Writeln(nezapRecPyTVMEN,tmpRec+' Neznan paket.');
              CloseFile(nezapRecPyTVMEN);
            end;
          end;
          CloseFile(fromMENPyTV);
          DeleteFile(potPyTVMEN_prm+'fromMENPyTV.TMP');
        end;
      except
        EdStatPyTVMEN.Color:=clRed;
        CriticalSection.Leave;
        try
          CloseFile(fromMENPyTV);
        except
        end;

        try
          CloseFile(nezapRecPyTVMEN);
        except
        end;
      end;

    end;

  except
    CriticalSection.Leave;
    result:= False;
    try
      CloseFile(fromMENPyTV);
    except
    end;
    try
      CloseFile(nezapRecPyTVMEN);
    except
    end;
  end;

end;

//VDA
function TForm1.ZahteveGostaPyTV: Boolean;
var
  tmpRec:String;
  roomNumber :Integer;
begin
  try

    EdStatPyTVVDA.Color:=clLime;
    begin

      try  {bere paytv}

        if FileExists(potPyTVVDA_prm+'HCSREQ.TMP') then   { ce je prj prislo do napake in ni zbrisalo .TMP}
        begin
          try
            CloseFile(hcsReq);
          except
          end;
          try
            AssignFile(hcsReq,potPyTVVDA_prm+'HCSREQ.TMP');
            Reset(hcsReq);
            Append(nezapRecPyTVVDA);

            while not EOF(hcsReq) do
            begin
              Readln(hcsReq,tmpRec);
              Writeln(nezapRecPyTVVDA,'??'+tmpRec);
            end;
            CloseFile(nezapRecPyTVVDA);
            CloseFile(hcsReq);
            DeleteFile(potPyTVVDA_prm+'HCSREQ.TMP');
          except
          end;
        end;

        AssignFile(hcsReq,potPyTVVDA_prm+'HCSREQ.TXT');
        CriticalSection.Enter;
        if FileExists(potPyTVVDA_prm+'HCSREQ.TXT') then
        begin

          Rename(hcsReq,potPyTVVDA_prm+'HCSREQ.TMP');
          Reset(hcsReq);
          CriticalSection.Leave;
          while not EOF(hcsReq) do
          begin
            Readln(hcsReq,tmpRec);
            if Trim(copy(tmpRec,1,10))='$ROOMBILL?' then
            begin {zahteva za roombill}
              try
                roomNumber:= StrToInt(Trim(Copy(tmpRec,11,5)));
                if  posljiRoomBill_prm='1' then
                 if not dmPyTVToRec.RoomBill(roomNumber) then
                 begin
                   Append(nezapRecPyTVVDA);
                   Writeln(nezapRecPyTVVDA,tmpRec);
                   CloseFile(nezapRecPyTVVDA);
                 end;
              except
                Append(nezapRecPyTVVDA);
                Writeln(nezapRecPyTVVDA,tmpRec);
                CloseFile(nezapRecPyTVVDA);
              end;
            end
            else if Trim(copy(tmpRec,1,10))='$MSGREAD' then
            begin { personal message read}
              try
                roomNumber:= StrToInt(Trim(Copy(tmpRec,11,5)));
                if not dmPyTVToRec.MsgRead(roomNumber) then
                begin
                  Append(nezapRecPyTVVDA);
                  Writeln(nezapRecPyTVVDA,tmpRec);
                  CloseFile(nezapRecPyTVVDA);
                end;
              except
                Append(nezapRecPyTVVDA);
                Writeln(nezapRecPyTVVDA,tmpRec);
                CloseFile(nezapRecPyTVVDA);
              end;
            end
            else begin
              Append(nezapRecPyTVVDA);
              Writeln(nezapRecPyTVVDA,'???'+tmpRec);
              CloseFile(nezapRecPyTVVDA);
            end;
          end;
          CloseFile(hcsReq);
          DeleteFile(potPyTVVDA_prm+'HCSREQ.TMP');
        end;
      except
        EdStatPyTVVDA.Color:=clRed;
        CriticalSection.Leave;
        try
          CloseFile(hcsReq);
        except
        end;

        try
          CloseFile(nezapRecPyTVVDA);
        except
        end;
      end;

    end;

  except
    CriticalSection.Leave;
    EdStatPyTVVDA.Color:=clRed;
    try
      CloseFile(hcsReq);
    except
    end;
    try
      CloseFile(nezapRecPyTVVDA);
    except
    end;
  end;

end;
{konec obdelave komunikacije}
{************************************************************************************}

procedure TForm1.FormCreate(Sender: TObject);
begin


  Application.OnException := AppException; // Create exception handler


  CriticalSection:= TCriticalSection.Create;
  try



    InicializirajGlobalneParametre;
    dmPyTVToRec.InicializirajParametre;
    dmPyTVToRec.InitSQL;
    if citajCaracas_prm='1' then InicializacijaCaracas;
    if citajPyTVVDA_prm='1' then InicializacijaPyTVVDA;
    if citajCNS_prm='1' then InicializacijaCNS;
    if citajPOSE_prm='1' then InicializacijaPOSE;
    if citajPyTVMEN_prm='1' then InicializacijaPyTVMEN;
    if citajPyTVEona_prm='1' then InicializacijaPyTVeona;
    if citajBBSM_prm='1' then InicializacijaBBSM;
    if citajPCTC_prm='1' then InicializacijaPCTC;
    if citajEclipse_prm='1' then InicializacijaEclipsePyTV;
    if citajAHL_prm='1' then InicializacijaAHL;


    casPreklopaValute := strToDateTime(casPreklopaValute_prm);
    mrtviCasPreklopaValute := strToTime(mrtviCasPreklopaValute_prm);


    TimerIntervalBranja.Enabled:=True;

    busy:=false;
  except
    on E: Exception do
    begin
      ShowMessage('Napaka pri zagonu.   ' + e.Message +'.   Program se bo koncal.');
      Form1.Close;
      Application.Terminate;
    end;
  end;
end;

procedure TForm1.TimerIdleTimer(Sender: TObject);
begin
  idle:= not idle;
  if idle then PanelIdle.Color:=clLime
  else PanelIdle.Color:=clGreen;
end;

procedure TForm1.TimerIntervalBranjaTimer(Sender: TObject);
var
  slEONA: TStringList;
  slBBSM: TStringList;
  slEclipse: TStringList;
  slAHL: TStringList;
begin
  TimerIdle.Enabled:=False;
  TimerIntervalBranja.Interval:=intervalBranja_prm;

  slEONA:= TStringList.Create;
  slBBSM:= TStringList.Create;
  slEclipse:= TStringList.Create;
  slAHL:= TStringList.Create;

  if citajAHL_prm= '1' then ahlConnected:= ahl.Connected;

  //preklop Valute
  if preklopValute_prm and (casPreklopaValute < Now()) and (Now() < casPreklopaValute + mrtviCasPreklopaValute) then
  begin
    Form1.Color:= clBtnShadow;
    lblPreklopValute.Visible:= true;
    if vodilnaValuta_prm <> novaValuta_prm then
    begin
      vodilnaValuta_prm:= novaValuta_prm;
      ZapisiVodilnoValuto(novaValuta_prm);
    end;
  end;
  if preklopValute_prm and (Now() > casPreklopaValute + mrtviCasPreklopaValute) then
  begin
    Form1.Color:= clBtnFace;
    lblPreklopValute.Visible:= false;
    if vodilnaValuta_prm <> novaValuta_prm then ZapisiVodilnoValuto(novaValuta_prm);
    IzklopiPreklopValute;
  end;

  if dmbazeros.Reconnect then   //check ce je baza connectana
  begin
    if (citajPyTVeona_prm='1') then eona.baza:= true;
    if (citajBBSM_prm='1') then bbsm.baza:= true;
    if (citajAHL_prm='1') then ahl.baza:= true;
    if (citajPCTC_prm='1') then
    begin
      pctc.baza:= true;
      edStatPCTC.Color:=clLime;
    end;
    if citajEclipse_prm = '1' then
    begin
      EdStatPyTVEclipse.Color:= clLime;
      eclipse.Baza:= true;
    end;
    EdStatBaza.Color:=clLime;
    if citajCaracas_prm='1'  then
    begin
      PanelIdle.Color:=clRed;
      //EdStatCaracas.Color:=clLime;
      BeriCaracas;
      //dmPyTVToRec.PrenosTel_ToCentrala;
    end;
    if citajPyTVVDA_prm='1' then
    begin
      PanelIdle.Color:=clRed;
      //EdStatPyTVVDA.Color:=clLime;
      BeriPyTVVDA;
      {dmPyTVToRec.Prenos_CheckIn;}
      //dmPyTVToRec.PrenosTel_ToCentrala;
    end;

    if (((citajCNS_prm='1') or (citajCaracas_prm='1') or
     (citajPyTVVDA_prm='1') or (citajPyTVMEN_prm='1') or
     (citajPyTVeona_prm='1') or (citajBBSM_prm='1') or
     (citajPCTC_prm='1') or (citajEclipse_prm='1')) or
     (citajAHL_prm='1') and not busy) then
    begin
      PanelIdle.Color:=clRed;
      {if ((citajPyTVeona_prm='1') and eona.linkAlive) or ((citajBBSM_prm='1') and bbsm.linkAlive)
       then dmPyTVToRec.PrenosTel_ToCentrala(STX, ETX, FS, slEONA, slBBSM);}
      dmPyTVToRec.PrenosTel_ToCentrala(STX, ETX, FS, slEONA, slBBSM, slEclipse, slAHL);
      if ((citajPyTVeona_prm='1') and eona.linkAlive) then eona.SendSL(slEONA);
      if ((citajBBSM_prm='1') and bbsm.linkAlive) then bbsm.SendSL(slBBSM);
      if (citajEclipse_prm='1') then eclipse.PutIntoOutBuff(slEclipse);
      if (citajAHL_prm='1') then ahl.SendSL(slAHL);

    end;

    TimerIdle.Enabled:=True;

  end
  else begin
    if (citajPyTVeona_prm='1') then eona.baza:= false;
    if (citajBBSM_prm='1') then bbsm.baza:= false;
    if (citajAHL_prm='1') then AHL.baza:= false;
    if citajCaracas_prm='1' then EdStatCaracas.Color:=clYellow;
    if citajPyTVVDA_prm='1' then EdStatPyTVVDA.Color:=clYellow;
    if citajPyTVMEN_prm='1' then EdStatPyTVMEN.Color:=clYellow;
    if citajCNS_prm='1' then EdStatCNS.Color:=clYellow;
    if citajEclipse_prm = '1' then
    begin
      EdStatPyTVEclipse.Color:= clYellow;
      eclipse.Baza:= false;
    end;
    if citajPCTC_prm='1' then
    begin
      edStatPCTC.Color:=clYellow;
      pctc.Baza:= False;
    end;
    EdStatBaza.Color:=clRed;
    if pctc.Error>'' then edStatPCTC.Color:= clRed; 
    TimerIdle.Enabled:=True;
  end;
end;

procedure TForm1.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := MessageDlg('  Exit now?    ',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes;
end;

procedure TForm1.TimerRezervacijeCNSTimer(Sender: TObject);
begin
  TimerIdle.Enabled:=False;
  if dmbazeros.Reconnect then   //check ce je baza connectana
  begin
    PanelIdle.Color:=clRed;
    EdStatCNS.Color:=clLime;
    dmPyTVToRec.PrenosRezSob_ToCNS;
  end;
  TimerIdle.Enabled:=True;
end;

procedure TForm1.TimerZahteveGostaTimer(Sender: TObject);
begin
  if dmbazeros.Reconnect then   //check ce je baza connectana
  begin
    ZahteveGostaPyTV;
  end;

end;

procedure TForm1.TimerPOSETimer(Sender: TObject);
begin
  TimerIdle.Enabled:=False;
  if dmbazeros.Reconnect then   //check ce je baza connectana
  begin
    //PanelIdle.Color:= clRed;
    TimerPOSE.Enabled:= False;
    if beriPOSE then EdStatPOSE.Color:= clLime else EdStatPOSE.Color:= clRed;
    TimerPOSE.Enabled:= True;
  end;
  TimerIdle.Enabled:= True;
end;

procedure TForm1.TimerMENPyTVTimer(Sender: TObject);
begin
  TimerIdle.Enabled:=False;
  if dmbazeros.Reconnect then   //check ce je baza connectana
  begin
    //PanelIdle.Color:= clRed;
    TimerMENPyTV.Enabled:= False;
    if BeriPyTVMEN then EdStatPyTVMEN.Color:= clLime else EdStatPyTVMEN.Color:=  clRed;
    TimerMENPyTV.Enabled:= True;
  end;
  TimerIdle.Enabled:= True;
end;

procedure TForm1.AppException(Sender: TObject; E: Exception);
begin
  //eona.Free;
  //InicializacijaPyTVeona;
  
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin

  if (citajBBSM_prm='1') then bbsm.Free;
  if (citajPyTVeona_prm='1') then eona.Free;
  if (citajPCTC_prm = '1') then pctc.Free;
  if (citajEclipse_prm = '1') then eclipse.Free;
end;

procedure TForm1.cbEonaClick(Sender: TObject);
begin
  eona.racunaj:= cbEona.Checked;
end;

procedure TForm1.cbBBSMClick(Sender: TObject);
begin
  bbsm.racunaj:= cbbbsm.Checked;
end;

procedure TForm1.btnRawClick(Sender: TObject);
begin
   bbsm.SendRaw(STX+edRaw.Text+ETX);
end;

procedure TForm1.btnCheckInClick(Sender: TObject);
begin
  bbsm.SendCheckIn(edRN.Text, '', '', '', '', '', '', '', '', 1, 1, cbVip.Checked);
end;

procedure TForm1.btnCheckOutClick(Sender: TObject);
begin
  bbsm.SendCheckOut(edRN.Text,'', '',1 ,1);
end;

procedure TForm1.cbLRCClick(Sender: TObject);
begin
  bbsm.lcLrc:= cbLRC.Checked;
end;

procedure TForm1.cbACKClick(Sender: TObject);
begin
  bbsm.sendAck:= cbACK.Checked;
end;

procedure TForm1.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key='D' then
  begin
    pnlBBSM.Visible:= not pnlBBSM.Visible;
    cbEona.Enabled:= not cbEona.Enabled;
    cbBBSM.Enabled:= not cbBBSM.Enabled;
    gbCharge.Visible:= not gbCharge.Visible;
    gbAHL.Visible:= not gbAHL.Visible;
    gbMiniBar.Visible:= not gbMiniBar.Visible;
  end;
end;

procedure TForm1.cbWaitLRCClick(Sender: TObject);
begin
  bbsm.waitLrc:= cbWaitLRC.Checked;
end;

procedure TForm1.edStatPCTCClick(Sender: TObject);
begin
  if (citajPCTC_prm='1') then pctc.Visible:= not pctc.Visible;
end;

procedure TForm1.EdStatPyTVEclipseClick(Sender: TObject);
begin
   if (citajEclipse_prm='1') then eclipse.Visible:= not eclipse.Visible;
end;

procedure TForm1.btnChargeVpisiClick(Sender: TObject);
var
  znesek: Double;
begin
  try
    znesek := StrToFloat(edChargeZnesek.Text) /100;
    if dmPyTVToRec.VpisiPyTVToRec(StrToInt(edChargeSoba.Text),znesek, StrToInt(edChargeValuta.Text), StrToInt(edChargeStoritev.Text), Now()) then
    ShowMessage('Vpis uspešen.')
    else ShowMessage('Vpis neuspešen.');
  except on  E: Exception do ShowMessage('EXCEPTION: ' + E.Message);
  end;
end;

procedure TForm1.btnDBResyncClick(Sender: TObject);
begin
  bbsm.SendSimple('DS');
  if bbsm.lcLrc then bbsm.SendSL(dmPyTVToRec.RefreshPyTVFidelio(STX, ETX, FS,'BBSM'))
  else bbsm.SendSL(dmPyTVToRec.RefreshPyTVFidelio(#$00, #$00, FS,'BBSM'));
  bbsm.SendSimple('DE');
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  ahl.SendCheckIn(edAhlRoom.Text, ' ', 'TEST', '1', ' ', edAhlRoom.Text, '1', '0.00', ' ', '0', StrToTime('10:22:55'));
  
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  ahl.SendCheckOut(edAhlRoom.Text);
end;

procedure TForm1.btnVpsiClick(Sender: TObject);
begin

  if dmPyTVToRec.VpisiPTTImpulze(StrToInt(edAhlRoom.Text), 0, '031305685', Now(), Now(), Now(),0.001, 24.5) then ShowMessage('OK') else ShowMessage('Nope');
end;





procedure TForm1.btnMBVpisiClick(Sender: TObject);
begin
   if dmPyTVToRec.VpisiMiniBarToRec(StrToInt(edMBTel.Text),StrToInt(edMBRoom.Text),StrToInt(edMBItem.Text),StrToInt(edMBCount.Text)) then ShowMessage('OK')
    else ShowMessage('Napaka')
end;

end.
