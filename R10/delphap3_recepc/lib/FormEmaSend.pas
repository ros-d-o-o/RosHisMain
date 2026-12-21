unit FormEmaSend;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ScktComp, ComCtrls, ExtCtrls;

type
  TFrmEmaSend = class(TForm)
    CS: TClientSocket;
    SB: TStatusBar;
    PB: TProgressBar;
    Timer1: TTimer;
    Memo1: TMemo;
    procedure CSConnect(Sender: TObject; Socket: TCustomWinSocket);
    procedure CSRead(Sender: TObject; Socket: TCustomWinSocket);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Timer1Timer(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure CSError(Sender: TObject; Socket: TCustomWinSocket;
      ErrorEvent: TErrorEvent; var ErrorCode: Integer);
  private
    In_Buffer : String;
    Out_Message,
    In_Message : String;
    { Private declarations }
    Function TimeOut(T : TDateTime;Sekund:Integer) : Boolean;
    Function FPoslji : Boolean;
  public
    { Public declarations }
    V_Transakciji : Boolean;
    procedure Delay(msecs:integer);
    Function  Poslji_Zahtevek(OutMsg : STring; Var InMsg : STring):Integer; //0=OK
  end;

var
  FrmEmaSend: TFrmEmaSend;

implementation

uses EmaConst, StrFunc;

{$R *.DFM}

 Function TFrmEmaSend.FPoslji : Boolean;
  Var I : Integer;
  Begin
//   I := 0;
//   CS.Active := False;
//   If Not(CS.Active) Then
//    Begin
//     CS.Active := True;
//     If Not CS.Active Then
 //     Begin
  //     Result := False;
  //     Exit;
 //     End;
//    End;
   In_Message := '';
   In_Buffer  := '';
   
   If Trim(Debug_MOde_File) <> '' Then Memo1.Lines.Add(TimeToStr(Time)+' OUT  '+Out_Message);
//   Out_Message := '00P0000000000001080000000020392'+FS+'18080'+FS+'0'+FS+'+0'+FS+'000'+FS+'4545'+FS+''+FS+''+FS+''+FS+''+FS+'N'+FS+''+FS;
//   If RightStr(LeftStr(Out_Message,18),2)='08'
//    Then Out_Message := '00P0000000000001080000000020392'+FS+'18080'+FS+'0'+FS+'+0'+FS+'000'+FS+'4545'+FS+''+FS+''+FS+''+FS+''+FS+'N'+FS+''+FS;


//   Out_Message := '00P0000000000005080009999020394'+FS+'105000'+FS+'0'+FS+'+0'+FS+'000'+FS+'1155'+FS+''+FS+''+FS+''+FS+''+FS+'N'+FS+''+FS;
   CS.Socket.SendText(Stx+Out_Message+Etx);
   Result := TRue;
   Inc(Sequential_Number);
   If Sequential_Number = 10000 Then Sequential_Number := 1;

  End;

 Function TFrmEmaSend.TimeOut(T : TDateTime;Sekund:Integer) : Boolean;
  Begin
   If Round((Now - T)*24*60*60){sekunda} > Sekund Then Result := True
                                                  Else Result := False;
  End;

 Function  TFrmEmaSend.Poslji_Zahtevek(OutMsg : STring; Var InMsg : STring):Integer; //0=OK
  Var T : TdateTime; //1=General error, 2=TimeOut
  TOut : Integer;
  Begin
   Result := 1;
   V_Transakciji := True;
   Out_Message := OutMsg;
   SB.SimpleText := 'Pošiljam zahtevek';
   Try
    T := Now;
//    CS.Open;
    If Not(FPoslji) Then // èe ne uspemo poslat!
     Begin
      Result := 2;
      Exit;
     End;
(*    While Not(CS.Active) Do
     Begin
      If TimeOut(T,3) Then
       Begin
        Result := 2;
        Exit;
       End;
      Delay(50);
     End;*)
   Except
    Exit;
   End;
   //Do tukaj smo uspešno spravli message ven
    TOut := 30;
    T := Now;
    SB.SimpleText := 'Èakam odziv terminala';
    Repeat
     While In_Message='' Do
      Begin
       If TimeOut(T,TOut) Then
        Begin
          If CS.Socket.Connected Then CS.Close;
          Result := 2;
          CS.Open;
          Exit;
        End;
       Delay(50);
      End;
     If In_Message <> '' Then
      Begin
       EmaSporocilo.Sestavljeno_Sporocilo := In_Message;
       If EmaSporocilo.Tip_Sporocila='20' Then //HOLD
        Begin
         TOut := 120;
         T := Now;
         SB.SimpleText := EmaSporocilo.FieldByName['Display_Message'];
         In_Message := '';
        End;
       If EmaSporocilo.Tip_Sporocila='60' Then //VPIŠI PIN
        Begin
         TOut := 120;
         T := Now;
         SB.SimpleText := 'VPIŠI PIN';
         In_Message := '';
        End;
      End;
     Until In_Message <> '';

//   CS.Close;
   InMsg := In_Message;
   Result := 0;

   V_Transakciji := False;
  End;


 procedure TFrmEmaSend.Delay(msecs:integer);
   var
      FirstTickCount:longint;
   begin
        FirstTickCount:=GetTickCount;
        repeat
              Application.ProcessMessages; {allowing access to other
                                            controls, etc.}
        until ((GetTickCount-FirstTickCount) >= Longint(msecs));
   end;

procedure TFrmEmaSend.CSConnect(Sender: TObject; Socket: TCustomWinSocket);
begin
// FPoslji;
end;

procedure TFrmEmaSend.CSRead(Sender: TObject; Socket: TCustomWinSocket);
Var Buf : String;
    I : Integer;
begin
 Buf := Socket.ReceiveText;
 For I := 1 To Length(Buf) Do
  Begin
   If Buf[I] = Stx Then In_Buffer := ''
   Else
   If Buf[I] = Etx Then
    Begin
     In_Message := In_Buffer;
     If Trim(Debug_MOde_File) <> '' Then Memo1.Lines.Add(TimeToStr(Time)+' IN '+In_Message);
     In_Buffer := '';
    End
   Else In_Buffer := In_Buffer + Buf[I];
  End;

end;

procedure TFrmEmaSend.FormCreate(Sender: TObject);
begin
 Memo1.Lines.Clear;
 CS.Address := IP_Ema_Serverja;
 CS.Port    := Port_Ema_Serverja;
 Try
  If Trim(Debug_MOde_File) <> '' Then Memo1.Lines.LoadFromFile(Debug_MOde_File);
 Except
 End;
 V_Transakciji := False;
 Try
  CS.Open;
 Except
 End;

end;

procedure TFrmEmaSend.FormShow(Sender: TObject);
begin
 Try
  If Trim(Debug_MOde_File) <> '' Then Memo1.Lines.SaveToFile(Debug_MOde_File);
 Except
 End;
 PB.Position := 0;
 Timer1.Enabled := True;
end;

procedure TFrmEmaSend.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 Timer1.Enabled := False;

end;

procedure TFrmEmaSend.Timer1Timer(Sender: TObject);
begin
 If PB.Position = 100 Then PB.Position := 0
                      Else PB.Position := PB.Position+1;
end;

procedure TFrmEmaSend.FormDestroy(Sender: TObject);
begin
 Try
  CS.Close;
 Except
 End;
 Try
  If Trim(Debug_MOde_File) <> '' Then
  begin
    if(Memo1 <> nil) then
    Memo1.Lines.SaveToFile(Debug_MOde_File);
  end;
 Except
 End;

end;

procedure TFrmEmaSend.CSError(Sender: TObject; Socket: TCustomWinSocket;
  ErrorEvent: TErrorEvent; var ErrorCode: Integer);
begin
  SB.SimpleText := 'Napaka Socketa št:'+IntToSTr(ErrorCode);
  ErrorCode := 0;

end;

end.
