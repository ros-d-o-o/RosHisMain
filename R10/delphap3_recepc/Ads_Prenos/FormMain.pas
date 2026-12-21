unit FormMain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FDPort, StdCtrls, FDStatLt, ExtCtrls, OoMisc, FDPacket;

type
  TFrmMain = class(TForm)
    ApdComPort: TApdComPort;
    Button1: TButton;
    Edit1: TEdit;
    TimerMain: TTimer;
    MemoLog: TMemo;
    TimerOut: TTimer;
    MemoOut: TMemo;
    TimeOut: TTimer;
    Button2: TButton;
    PnlDebug: TPanel;
    ApdStatusLight1: TApdStatusLight;
    ApdStatusLight2: TApdStatusLight;
    Label1: TLabel;
    Label2: TLabel;
    Controller: TApdSLController;
    Memo1: TMemo;
    procedure ApdComPortTriggerAvail(CP: TObject; Count: Word);
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure TimerMainTimer(Sender: TObject);
    procedure TimerOutTimer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure TimeOutTimer(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    Procedure Poslji_Ack;
    Procedure Poslji_Nak;
    Procedure Poslji_EOT;
    Procedure Poslji_Enq;
    Procedure Poslji_Dle;
    Procedure Poslji_OutBuffer;
  public
    { Public declarations }
    Master,
    Slave : Boolean;
    FBuffer : String;
    OutBuffer : String;
    ACK_Count : Integer;
    Function Odpri_Com : Boolean;
    procedure OdpriTrace;
    procedure ErrorTrace;
    procedure ZapriTrace;
    Procedure Logiraj(Com,Ven:Boolean;St:String);
    Procedure Dodaj_V_Vrsto(Katera:Integer;Niz:String);
    Procedure Vrni_V_Vrsto(Katera:Integer;Niz:String);
    Function  Vzami_Iz_Vrste(Katera:Integer):String;
  end;

var
  FrmMain: TFrmMain;
  errCount: Integer; //Janko 25.10.2005

implementation

{$R *.DFM}
uses
  IniFiles, BazeROS, Comm_Glob, DataHotel, StrFunc;

 Procedure TFrmMain.Vrni_V_Vrsto(Katera:Integer;Niz:String);
 Var I : Integer;
  Begin
   Try
   If Katera = 1 Then
    Begin
     For I := 1 To Length(Niz) Do Vrsta[Kazalec_1,I] := Niz[I];
     For I := Length(Niz)+1 To 256 Do Vrsta[Kazalec_1,I] := #0;
     Inc(Kazalec_1);
    End Else
   If Katera = 2 Then
    Begin
     For I := 1 To Length(Niz) Do Vrsta_2[Kazalec_2,I] := Niz[I];
     For I := Length(Niz)+1 To 256 Do Vrsta[Kazalec_2,I] := #0;
     Inc(Kazalec_2);
    End;

    Except
     Logiraj(False,False,'Vrni - ERR');
    End;
  End;

 Procedure TFrmMain.Dodaj_V_Vrsto(Katera:Integer;Niz:String);
 Var I,J : Integer;
  Begin
  Try
   If Katera = 1 Then
    Begin
     For I := Kazalec_1 DownTo 1 Do
      Vrsta[I] := Vrsta[I-1];

     For I := 1 To Length(Niz) Do Vrsta[0,I] := Niz[I];
     Inc(Kazalec_1);
    End Else
   If Katera = 2 Then
    Begin
     For I := Kazalec_2 DownTo 1 Do
      Vrsta_2[I] := Vrsta_2[I-1];
     For I := 1 To Length(Niz) Do  Vrsta_2[0,I] := Niz[I];
     Inc(Kazalec_2);
    End;
  Except
   Logiraj(False,False,'Dodaj - ERR');
  End;

  End;



 Function  TFrmMain.Vzami_Iz_Vrste(Katera:Integer):String;
 Var I : Integer;
  Niz : String;
  Begin
   Try
   If Katera = 1 Then
    Begin
     Niz := '';
     For I := 1 To 256 Do
     If Vrsta[Kazalec_1-1,I] <> #0
      Then Niz := Niz + Vrsta[Kazalec_1-1,I]
      Else
      Begin
       If I < 256 Then
        If (Vrsta[Kazalec_1-1,I]=#0)And(Vrsta[Kazalec_1-1,I+1]<>#0)
         Then Niz := Niz + Vrsta[Kazalec_1-1,I]
      End;
     Result := Niz;
     For I := 1 To 256 Do Vrsta[Kazalec_1-1,I] := #0;
     Dec(Kazalec_1);
    End Else
   If Katera = 2 Then
    Begin
     Niz := '';
     For I := 1 To 256 Do
     If Vrsta_2[Kazalec_2-1,I] <> #0
      Then Niz := Niz + Vrsta_2[Kazalec_2-1,I]
      Else
      Begin
       If I < 256 Then
        If (Vrsta_2[Kazalec_2-1,I]=#0)And(Vrsta_2[Kazalec_2-1,I+1]<>#0)
         Then Niz := Niz + Vrsta_2[Kazalec_2-1,I]
      End;
     Result := Niz;
     For I := 1 To 256 Do Vrsta_2[Kazalec_2-1,I] := #0;
     Dec(Kazalec_2);
    End;
   Except
    Logiraj(False,False,'Vrni - ERR');
    Result := '';
   End;
  End;

Procedure TFrmMain.Logiraj(Com,Ven:Boolean;St:String);
Var I : Integer;
  DD : String;
 Begin
  If Not Debug Then Exit;
  dd := st;
   Replace(dd,Chr(2),'STX ',False);
   Replace(dd,Chr(3),'ETX ',False);
   Replace(dd,Chr(5),'ACK ',False);
   Replace(DD,Chr(21),'NAK ',False);
   Replace(DD,Chr(22),'SYN ',False);
   Replace(DD,Chr(4),'EOT ',False);
   Replace(DD,Chr(16),'DLE ',False);
   Replace(DD,Chr(30),'RS ',False);
   Replace(DD,Chr(5),'ENQ ',False);
   Replace(DD,Chr(10),'DES ',False);

  If Ven Then
   Begin
    Replace(dd,'STX ','{STX}',False);
    Replace(dd,'ETX ','{ETX}',False);
    Replace(dd,'ACK ','{ACK}',False);
    Replace(DD,'NAK ','{NAK}',False);
    Replace(DD,'SYN ','{SYN}',False);
    Replace(DD,'EOT ','{EOT}',False);
    Replace(DD,'DLE ','{DLE}',False);
    Replace(DD,'RS ','{RS}',False);
    Replace(DD,'ENQ ','{ENQ}',False);
    Replace(DD,'DES ','{DES}',False);
   End Else
   Begin
    Replace(dd,'STX ','[STX]',False);
    Replace(dd,'ETX ','[ETX]',False);
    Replace(dd,'ACK ','[ACK]',False);
    Replace(DD,'NAK ','[NAK]',False);
    Replace(DD,'SYN ','[SYN]',False);
    Replace(DD,'EOT ','[EOT]',False);
    Replace(DD,'DLE ','[DLE]',False);
    Replace(DD,'RS ','[RS]',False);
    Replace(DD,'ENQ ','[ENQ]',False);
    Replace(DD,'DES ','[DES]',False);
   End;

  If Com Then
   Begin
    Memo1.Lines.Text := Memo1.Lines.Text+ ' '+DD; 
    Exit;
   End;

  If Ven Then
   Begin
    If Ali_Je(Enq,St) Or Ali_Je(Stx,St)
      Or Ali_Je(Etx,St) Or Ali_Je(Eot,St) Then
      MemoOut.Text := MemoOut.Text + #10+#13;

    If Length(St)<=4
    Then
     For I := 1 To Length(St) Do
      MemoOut.Text := MemoOut.Text + '-'+IntToSTr(Ord(St[I]))
    Else MemoOut.Text := MemoOut.Text + ''''+St+''''+DateTimeToStr(Now);
   End Else
   Begin
    If Ali_Je(RCV_Start_H,St) Or Ali_Je(RCV_Stop_H,St)
      Or Ali_Je(RCV_Start_B,St) Or Ali_Je(RCV_Stop_B,St) Then
      MemoLog.Text := MemoLog.Text + #10+#13;

    If Length(St)<=4
    Then
     For I := 1 To Length(St) Do
      MemoLog.Text := MemoLog.Text + '-'+IntToSTr(Ord(St[I]))
    Else MemoLog.Text := MemoLog.Text + ''''+St+''''+DateTimeToStr(Now);
   End;
 End;

Procedure TFrmMain.Poslji_OutBuffer;
 Var St : String;
     I  : INteger;
  Begin
   St := OutBuffer+SND_Stop_B;
   St := SND_Start_B+St+Chr(Str_Lrc(St));
   For I := 1 To Length(St) Do
    Begin
     ApdComPort.PutChar(St[I]);
     Logiraj(True,True,St[I]);
    End;
  End;


 Procedure TFrmMain.Poslji_Enq;
  Begin
   ApdComPort.PutString(SND_Start_H);
   Logiraj(True,True,SND_Start_H);
  End;

 Procedure TFrmMain.Poslji_Dle;
  Begin
   ApdComPort.PutString(Dle);
   Logiraj(True,True,Dle);
  End;

 Procedure TFrmMain.Poslji_EOT;
  Begin
   ApdComPort.PutString(SND_Stop_H);
   Logiraj(True,True,SND_Stop_H);
  End;

 Procedure TFrmMain.Poslji_Nak;
  Begin
   ApdComPort.PutChar(Nak);
   Logiraj(True,True,Nak);
  End;

 Procedure TFrmMain.Poslji_Ack;
  Begin
    If ACK_Count Mod 2 = 0 Then
     Begin
      ApdComPort.PutChar(Chr(16));
      ApdComPort.PutChar(Chr(48));
      Logiraj(True,True,Chr(16));
      Logiraj(true,True,Chr(48));

      Inc(ACK_Count);
     End Else
     Begin
      ApdComPort.PutChar(Chr(16));
      ApdComPort.PutChar(Chr(49));
      Logiraj(True,True,Chr(16));
      Logiraj(True,True,Chr(49));
      Inc(ACK_Count);
     End;

  End;

Function TFrmMain.Odpri_Com : Boolean;
Var Parity : String;
Begin
// ApdComPort := TApdComPort.Create(Self);
FBuffer := '';
Master := False;
Slave := False;
Try
 If ApdComPort.Open Then ApdComPort.Open := False;
Except
End;

 With TIniFile.Create(dmBazeRos.IniFileName) Do
  Begin
  Try
   Debug := ReadBool('DEBUG','Debug mode',False);
   WriteBool('DEBUG','Debug mode',Debug);

   Trace_prm := ReadBool('DEBUG','Trace mode',False);
   WriteBool('DEBUG','Trace mode',Trace_prm);
  Except
  End;

  Try
   ApdComPort.ComNumber := ReadInteger('COM','ComPort',ApdComPort.ComNumber);
   WriteInteger('COM','ComPort',ApdComPort.ComNumber);
  Except
  End;

  Try
   ApdComPort.Baud      := ReadInteger('COM','Baud',ApdComPort.Baud);
   WriteInteger('COM','Baud',ApdComPort.Baud);
  Except
  End;

  Try
    Parity := ReadString('COM','Parity','None');
    If Parity='None'  Then
     Begin
      ApdComPort.Parity    := PNone;
      WriteString('COM','Parity','None');
     End;

    If Parity='Odd'   Then
     Begin
      ApdComPort.Parity    := POdd;
      WriteString('COM','Parity','Odd');
     End;

    If Parity='Even'  Then
     Begin
      ApdComPort.Parity    := PEven;
      WriteString('COM','Parity','Even');
     End;

    If Parity='Mark'  Then
     Begin
      ApdComPort.Parity    := PMark;
      WriteString('COM','Parity','Mark');
     End;

    If Parity='Space' Then
     Begin
      ApdComPort.Parity    := PSpace;
      WriteString('COM','Parity','Space');
     End;
    Except
    End;

  Try
   ApdComPort.DataBits  := ReadInteger('COM','DataBits',ApdComPort.DataBits);
   WriteInteger('COM','DataBits',ApdComPort.DataBits);
  Except
  End;

  Try
   ApdComPort.StopBits  := ReadInteger('COM','StopBits',ApdComPort.StopBits);
   WriteInteger('COM','StopBits',ApdComPort.StopBits);
  Except
  End;

  End;

 Try
  ApdComPort.Open := True;
 Except
 End;


End;

procedure TFrmMain.OdpriTrace;
begin
 if Trace_prm then begin
   if ApdComPort.Tracing = tlOn then begin
     ApdComPort.TraceName := 'APRO.TRC';
     ApdComPort.Tracing := tlAppend;
   end;

   ApdComPort.Tracing := tlOn;
 end;
end;

procedure TFrmMain.ErrorTrace;
begin
 if Trace_prm then begin
   if ApdComPort.Tracing = tlOn then begin
     ApdComPort.TraceName := 'APROERROR.TRC';
     ApdComPort.Tracing := tlAppend;
   end;

   ApdComPort.Tracing := tlOn;
 end;
end;

procedure TFrmMain.ZapriTrace;
begin
 if Trace_prm then begin
   if ApdComPort.Tracing = tlOn then begin
     ApdComPort.TraceName := 'APRO.TRC';
     ApdComPort.Tracing := tlAppend;
   end;
 end;
end;

procedure TFrmMain.ApdComPortTriggerAvail(CP: TObject; Count: Word);
 Var I : Integer;
    Ch : Char;

begin
 Try
 For I := 1 To Count Do
  Begin
   TimeOut.Enabled := False;
   Ch := ApdComPort.GetChar;
   FBuffer := FBuffer + Ch;
   Logiraj(True,False,Ch);
   If Not(Slave) And Not(Master) Then
    Begin// èe se niè ne dogaja, èakamo da postanemo slave
     If Ali_Je(RCV_Start_H,FBuffer) Then
      Begin
       ACK_Count := 0; //resetiramo ack
       Slave := True; //Postanemo SLAVE
       FBuffer := ''; //ispraznimo BUFFER
       Poslji_Ack;
       TimeOut.Enabled := True; //ker prièakujemno odgovor
      End;
    End // END èe se niè ne dogaja, èakamo da postanemo slave

   Else If Slave And Not(Master) Then
    Begin //èe smo SLAVE

     If Ali_Je(RCV_Start_H,FBuffer) Then //error handling èe dobimo ENQ v prenosu
//// Igor 04.10.2005 - ignoriramo napako ([16][16][05]) in nadaljujemo kot da smo dobilo ([16][16][04])
//      Begin //èe smo dobili znak za konec prenosa
//       FBuffer := ''; //ispraznimo BUFFER
//       Slave := False;
//      End; //END èe smo dobili znak za konec prenosa
      Begin
//       ACK_Count := 0; //resetiramo ack //7,12.2003
       FBuffer := ''; //ispraznimo BUFFER
       //Logiraj(False,True,'Poslan NAK - ENQ med prenosom!0') ; //5,12,2003
       //Poslji_Nak; //Janko 25.10.2005
        FBuffer := ''; //ispraznimo BUFFER //Janko 25.10.2005
       if errCount < 5 then
       begin
         ApdComPort.PutString(#$10+'1'); // še enkrat pošlje potrditev Janko 25.10.2005
         Logiraj(False,True,'Poslan NAK - ENQ med prenosom! Pošiljam DLE1 (ACK1)');
         Inc(errCount);
       end
       else
       begin
         Poslji_Nak;
         Logiraj(False,True,'Poslan NAK - ENQ med prenosom! Pošiljam NAK');
         errCount := 0;
       end;

//       Init_VRsta; //5,12,2003     //7,12.2003
       //Master := False;//5,12,2003 //Janko 25.10.2005
       //Slave := False;//5,12,2003  //Janko 25.10.2005
       //While Kazalec_1 > 0 Do Vzami_Iz_Vrste(1); //7,12.2003  //Janko 25.10.2005
       //While Kazalec_2 > 0 Do Vzami_Iz_Vrste(2); //7,12.2003  //Janko 25.10.2005
       //Exit;//5,12,2003 //7,12.2003

      End;


     If Ali_Je(RCV_Start_B,FBuffer) Then
      Begin //èe smo dobili znak za zaèetek texta
       FBuffer := ''; //ispraznimo BUFFER
       TimeOut.Enabled := True; //ker prièakujemno odgovor
      End;

     Try
     If Ali_Je(RCV_Stop_B,FBuffer) Then
      Begin //èe smo dobili znak za Konec texta skupaj z LRC znakom kot zadnjim
       If Str_LRC(LeftStr(FBuffer,Length(FBuffer)-1))=Ord(FBuffer[Length(FBuffer)]) Then
        Begin //LRC Štima
         Try
          Dodaj_V_Vrsto(1,LeftStr(FBuffer,Length(FBuffer)-2)); //dodamo èisto zahtevo
         Except
//          Dodaj_V_Vrsto(1,LeftStr(FBuffer,Length(FBuffer)-2)); //dodamo èisto zahtevo
          Logiraj(False,False,'Neuspelo dodajanje v vrsto');
         End;
         Try
          Logiraj(False,False,'Dodajanje v vrsto'+LeftStr(FBuffer,Length(FBuffer)-2));
         Except
          Logiraj(False,False,'Napaka pri logiranju');
         End;
         FBuffer := ''; //ispraznimo BUFFER
         Poslji_Ack;
         errCount := 0; //Janko 25.10.2005
         TimeOut.Enabled := True; //ker prièakujemno odgovor
        End Else
        Begin //LRC ne štima
         FBuffer := ''; //ispraznimo BUFFER
         ACK_Count := 0; //resetiramo ack 5,12,2003
         Logiraj(False,True,'Poslan NAK - Ne štima LRC'); //5,12,2003
         Poslji_Nak;
         Init_VRsta; //5,12,2003
         Master := False; //5,12,2003
         Slave := False; //5,12,2003
         TimeOut.Enabled := True; //ker prièakujemno odgovor
        End;
      End; //END èe smo dobili znak za Konec texta skupaj z LRC znakom kot zadnjim
      Except
       Logiraj(False,False,'Napaka pri dekodiranju TEXTA');
      End;

     If Ali_Je(RCV_Stop_H,FBuffer) Then
      Begin //èe smo dobili znak za konec prenosa
       FBuffer := ''; //ispraznimo BUFFER
       Slave := False;
      End; //END èe smo dobili znak za konec prenosa

    End  //END èe smo SLAVE

   Else If Not(Slave) And Master Then
    Begin //èe smo master
     If Ali_Je(SND_Ack,FBuffer) And (Kazalec_2 > 0)  Then
      Begin // èe smo dobili potrditev in imamo nekaj za poslat
       FBuffer := ''; //ispraznimo BUFFER
       OutBuffer := Vzami_Iz_Vrste(2);
       Poslji_OutBuffer;
       TimeOut.Enabled := True; //ker prièakujemno odgovor
    End; // END èe smo dobili potrditev in imamo nekaj za poslat

     If Ali_Je(SND_Ack,FBuffer) And (Kazalec_2 = 0)  Then
      Begin // èe smo dobili potrditev in Nimamo veè kaj za poslat
       FBuffer := ''; //ispraznimo BUFFER
       Poslji_Eot;
       If Sistem=2 Then
        Begin
         Poslji_Eot;
         Poslji_Ack;
         Poslji_Eot;
        End;
       Master := False;
      End; // END èe smo dobili potrditev in Nimamo veè kaj za poslat

     If Ali_Je(Nak,FBuffer) And (OutBuffer='')  Then
      Begin //naša zahteva po prenosu je naletela na napako
       FBuffer := ''; //ispraznimo BUFFER
       Poslji_Enq; //ponovimo zahtevo za prenos
       TimeOut.Enabled := True; //ker prièakujemno odgovor
      End; //END naša zahteva po prenosu je naletela na napako

     If Ali_Je(Nak,FBuffer) And (OutBuffer<>'')  Then
      Begin //naša zahteva po prenosu je naletela na napako
       FBuffer := ''; //ispraznimo BUFFER
       Poslji_OutBuffer; //ponovno pošljemo
       TimeOut.Enabled := True; //ker prièakujemno odgovor
      End; //END naša zahteva po prenosu je naletela na napako


    End  //END èe smo master

    Else If Master And Slave Then
     Begin //oboje nea moremo bit zato postanemo samo Slave
      Master := False;
     End;

  End;

  Except
   Logiraj(False,False,'Napaka pri sprejemu');
  End;
End;

procedure TFrmMain.Button1Click(Sender: TObject);
begin
 Dodaj_V_Vrsto(1,Edit1.Text)
end;

procedure TFrmMain.FormCreate(Sender: TObject);
begin

 Init_Vrsta;
 Odpri_Com;
 OdpriTrace;

 ACK_Count := 0;

 errCount  := 0; //Janko 25.10.2005
end;

procedure TFrmMain.TimerMainTimer(Sender: TObject);
Var Niz : String;
    Rezultat : String;
    I : Integer;
    MyAnfrag  : TAnfrag;
    MyBuchung : TBuchung;
    MyAnfrag_O  : TAnfrag_O;
    MyBuchung_O : TBuchung_O;
    TimerOutE,TimeOutE : Boolean;
begin
 Case Sistem  Of
  1: If Brez_Connecta Then Caption := 'FDS <-> ROS - NOT connected '+IntToStr(Kazalec_1)+' '+IntToStr(Kazalec_2) Else Caption := 'FDS <-> ROS - Connected';
  2: If Brez_Connecta Then Caption := 'OSCAR <-> ROS - NOT connected '+IntToStr(Kazalec_1)+' '+IntToStr(Kazalec_2) Else Caption := 'OSCAR <-> ROS - Connected';
  End;

Try
 If Kazalec_1 > 0 Then
  Begin
   Case Sistem OF
    1 : Begin
         FillChar(MyAnfrag,SizeOf(MyAnfrag),'0');
         FillChar(MyBuchung,SizeOf(MyBuchung),'0');
        End;
    2 : Begin
         FillChar(MyAnfrag_O,SizeOf(MyAnfrag_O),'0');
         FillChar(MyBuchung_O,SizeOf(MyBuchung_O),'0');
        End;
      End; //case

   TimerMain.Enabled := False;

   TimerOutE := TimerOut.Enabled;
   TimeOutE  := TImeOut.Enabled;
   TimerOut.Enabled := False;
   TImeOut.Enabled := False;

   Niz := Vzami_Iz_Vrste(1);
  If Zahtevek_Info(Niz) Then
   Begin
    For I := 1 To Length(Niz) Do
     Try
      Case Sistem OF
       1: MyAnfrag.ST[I-1] := Niz[I];
       2: MyAnfrag_O.ST[I-1] := Niz[I];
      End;
     Except
     End;

      Case Sistem OF
       1: Rezultat := dmHotel.Ime_Gosta(MyAnfrag.Soba);
       2: Rezultat := dmHotel.Ime_Gosta(MyAnfrag_O.Soba);
      End;

    Logiraj(False,False,'Info '+Rezultat);
    If Rezultat = 'ERROR' Then
     Begin
      Vrni_V_Vrsto(1,Niz);
      dmBazeROS.Reconnect;
      dmHotel.Preberi_INI;
     End Else
     Begin
      Try
       Case Sistem Of
        1: Dodaj_V_Vrsto(2,Sestavi_Izhodno_Sporocilo(MyAnfrag.THeader1,
                                                     MyAnfrag.Kasa,
                                                     MyAnfrag.THeader2,
                                                     MyAnfrag.Status,
                                                     MyAnfrag.Soba,
                                                     MyAnfrag.CR,
                                                     MyAnfrag.ST,
                                                     Rezultat));
        2: Dodaj_V_Vrsto(2,Sestavi_Izhodno_Sporocilo(MyAnfrag_O.THeader1,
                                                     MyAnfrag_O.Kasa,
                                                     MyAnfrag_O.THeader2,
                                                     MyAnfrag_O.Status,
                                                     MyAnfrag_O.Soba,
                                                     MyAnfrag_O.CR,
                                                     MyAnfrag_O.ST,
                                                     Rezultat));
       End;
      Except
      End;
     End;

   End Else

  If Zahtevek_Placilo(Niz) Then
   Begin
    For I := 1 To Length(Niz) Do
     Try
      Case Sistem OF
       1: MyBuchung.ST[I-1] := Niz[I];
       2: MyBuchung_O.ST[I-1] := Niz[I];
      End;
     Except
     End;

  Case Sistem OF
   1: Begin
       If MyBuchung.Znesek0 <> '0000000+' Then
        Rezultat := dmHotel.Poknjizi_Gostu(MyBuchung.Soba,
                                           MyBuchung.Kasa,
                                           MyBuchung.Kelner,
                                           MyBuchung.Znesek0,
                                           MyBuchung.Napitnina,
                                           MyBuchung.Racun,
                                           Tarifa0);
       If MyBuchung.Znesek1 <> '0000000+' Then
        Rezultat := dmHotel.Poknjizi_Gostu(MyBuchung.Soba,
                                           MyBuchung.Kasa,
                                           MyBuchung.Kelner,
                                           MyBuchung.Znesek1,
                                           MyBuchung.Napitnina,
                                           MyBuchung.Racun,
                                           Tarifa1);
       If MyBuchung.Znesek2 <> '0000000+' Then
        Rezultat := dmHotel.Poknjizi_Gostu(MyBuchung.Soba,
                                           MyBuchung.Kasa,
                                           MyBuchung.Kelner,
                                           MyBuchung.Znesek2,
                                           MyBuchung.Napitnina,
                                           MyBuchung.Racun,
                                           Tarifa2);
      End;
   2: Begin
       If MyBuchung_O.DDV1 <> '000000000+' Then
        Rezultat := dmHotel.Poknjizi_Gostu(MyBuchung_O.Soba,
                                           MyBuchung_O.Kasa,
                                           MyBuchung_O.Soba,
                                           MyBuchung_O.DDV1,
                                           MyBuchung_O.DDV5,
                                           MyBuchung_O.Soba,
                                           Tarifa0);
       If MyBuchung_O.DDV2 <> '000000000+' Then
        Rezultat := dmHotel.Poknjizi_Gostu(MyBuchung_O.Soba,
                                           MyBuchung_O.Kasa,
                                           MyBuchung_O.Soba,
                                           MyBuchung_O.DDV2,
                                           MyBuchung_O.DDV5,
                                           MyBuchung_O.Soba,
                                           Tarifa1);
       If MyBuchung_O.DDV3 <> '000000000+' Then
        Rezultat := dmHotel.Poknjizi_Gostu(MyBuchung_O.Soba,
                                           MyBuchung_O.Kasa,
                                           MyBuchung_O.Soba,
                                           MyBuchung_O.DDV3,
                                           MyBuchung_O.DDV5,
                                           MyBuchung_O.Soba,
                                           Tarifa2);
       If MyBuchung_O.DDV4 <> '000000000+' Then
        Rezultat := dmHotel.Poknjizi_Gostu(MyBuchung_O.Soba,
                                           MyBuchung_O.Kasa,
                                           MyBuchung_O.Soba,
                                           MyBuchung_O.DDV4,
                                           MyBuchung_O.DDV5,
                                           MyBuchung_O.Soba,
                                           Tarifa3);
       If MyBuchung_O.DDV5 <> '000000000+' Then
        Rezultat := dmHotel.Poknjizi_Gostu(MyBuchung_O.Soba,
                                           MyBuchung_O.Kasa,
                                           MyBuchung_O.Soba,
                                           MyBuchung_O.DDV5,
                                           MyBuchung_O.DDV5,
                                           MyBuchung_O.Soba,
                                           Tarifa4);
      End;
     End;


    Logiraj(False,False,'Knjiženje '+Rezultat);
    If Rezultat = 'ERROR' Then
     Begin
      Vrni_V_Vrsto(1,Niz);
      dmBazeROS.Reconnect;
      dmHotel.Preberi_INI;
     End Else
     Begin
      Try
       Case Sistem Of
        1: Dodaj_V_Vrsto(2,Sestavi_Izhodno_Sporocilo(MyBuchung.THeader1,
                                                     MyBuchung.Kasa,
                                                     MyBuchung.THeader2,
                                                     MyBuchung.Status,
                                                     MyBuchung.Soba,
                                                     MyBuchung.Znesek0,
                                                     MyBuchung.St,
                                                     Rezultat));
        2: Dodaj_V_Vrsto(2,Sestavi_Izhodno_Sporocilo(MyBuchung_O.THeader1,
                                                     MyBuchung_O.Kasa,
                                                     MyBuchung_O.THeader2,
                                                     MyBuchung_O.Status,
                                                     MyBuchung_O.Soba,
                                                     MyBuchung_O.DDV1,
                                                     MyBuchung_O.St,
                                                     Rezultat));
       End;

      Except
      End;
     End;
   End;//placilo


   TimerMain.Enabled := True;

   TimerOut.Enabled := TimerOutE;
   TImeOut.Enabled := TimeOutE;

  End; // kazalec

  Except
   TimerMain.Enabled := True;
   TimerOut.Enabled := TimerOutE;
   TImeOut.Enabled := TimeOutE;
   Logiraj(False,False,'Napaka - Main Vrsta');
     // marjan, igor 01.09.2005
   try
       Init_Vrsta;
       Logiraj(False,False,'ROS  Init vrsta');
       Odpri_Com;
       ErrorTrace;
       Logiraj(False,False,'ROS  Odpri COM');
       ACK_Count := 0;
       dmBazeROS.Reconnect;
       Logiraj(False,False,'ROS  reconnect');
       Poslji_Enq;
       Logiraj(False,False,'ROS  poslji enq');
       dmHotel.Preberi_INI;
  except
  end;
     // marjan, igor 01.09.2005

  End;
end;

procedure TFrmMain.TimerOutTimer(Sender: TObject);
Var Niz : String;
 I : Integer;
 TimerMainE,TimeOutE : Boolean;
begin
 Try
 If (Kazalec_2 > 0) And (Not(Master) And Not(Slave)) Then
  Begin
   TimerMainE := TImerMain.Enabled;

   TimeOut.Enabled := False;
   TimerOut.Enabled := False;
   TImerMain.Enabled:= False;

   Master := True;
   Poslji_Enq;

   TimeOut.Enabled := True;
   TimerOut.Enabled := True;
   TImerMain.Enabled:= TimerMainE;
  End;
 Except
   Logiraj(False,False,'Napaka - Out vrsta');
   TimeOut.Enabled := True;
   TimerOut.Enabled := True;
   TImerMain.Enabled:= TimerMainE;
     // marjan, igor 01.09.2005
   try
       Init_Vrsta;
       Logiraj(False,False,'ROS  Init vrsta');
       Odpri_Com;
       ErrorTrace;
       Logiraj(False,False,'ROS  Odpri COM');
       ACK_Count := 0;
       dmBazeROS.Reconnect;
       Logiraj(False,False,'ROS  reconnect');
       Poslji_Enq;
       Logiraj(False,False,'ROS  poslji enq');
       dmHotel.Preberi_INI;
  except
  end;
     // marjan, igor 01.09.2005

 End;

end;

procedure TFrmMain.FormShow(Sender: TObject);
begin
 Case Sistem  Of
  1: If Brez_Connecta Then Caption := 'FDS <-> ROS - NOT connected' Else Caption := 'FDS <-> ROS - Connected';
  2: If Brez_Connecta Then Caption := 'OSCAR <-> ROS - NOT connected' Else Caption := 'OSCAR <-> ROS - Connected';
  End; 
 TimerMain.Enabled := True;
 TimerOut.Enabled := True;
 If Debug Then
  Begin
  End Else
  Begin
   Width := 190;
   Height := 80;
   PnlDebug.Visible := True;
   PnlDebug.Align := AlClient;
   Button1.Enabled := False;
   Button2.Enabled := False;
   Edit1.Enabled := False;
   MemoLog.Enabled := False;
   MemoOut.Enabled := False;
   Memo1.Enabled := False;
  End;
 Controller.Monitoring := True;
end;

procedure TFrmMain.TimeOutTimer(Sender: TObject);
Var TimerMainE,TimerOutE : BooleaN;
begin
 Try
  Master := False;
  Slave := False;
  FBuffer := '';
  TimerMainE := TImerMain.Enabled;
  TimerOutE  := TImerOut.Enabled;

  TimeOut.Enabled := False;
  TImerMain.Enabled := False;
  TImerOut.Enabled  := False;

  While Kazalec_1 > 0 Do Vzami_Iz_Vrste(1);
  While Kazalec_2 > 0 Do Vzami_Iz_Vrste(2);

  TImerMain.Enabled := TimerMainE;
  TImerOut.Enabled  := TimerOutE;

 Except
  TImerMain.Enabled := TimerMainE;
  TImerOut.Enabled  := TimerOutE;
  Logiraj(False,False,'Napaka - TimeOut');
     // marjan, igor 01.09.2005
  try
       Init_Vrsta;
       Logiraj(False,False,'ROS  Init vrsta');
       Odpri_Com;
       ErrorTrace;
       Logiraj(False,False,'ROS  Odpri COM');
       ACK_Count := 0;
       dmBazeROS.Reconnect;
       Logiraj(False,False,'ROS  reconnect');
       Poslji_Enq;
       Logiraj(False,False,'ROS  poslji enq');
       dmHotel.Preberi_INI;
 except
 end;
     // marjan, igor 01.09.2005

 End;

end;

procedure TFrmMain.Button2Click(Sender: TObject);
begin
 Dodaj_V_Vrsto(2,Edit1.Text)

end;

procedure TFrmMain.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   If Not Debug Then Exit;
   Try
    MemoLog.Lines.SaveToFile('MemoLog.txt');
    MemoOut.Lines.SaveToFile('MemoOut.txt');
   Except
   End;

   ZapriTrace;
end;

end.
