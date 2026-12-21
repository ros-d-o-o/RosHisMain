unit frmMain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, UnitPyTVToRec, ExtCtrls, AppGlob, Global_params, Db, syncobjs;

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

    procedure InicializacijaCaracas;
    procedure InicializacijaPyTVVDA;
    procedure InicializacijaCNS;


    function BeriCaracas: Boolean;
    function BeriPyTVVDA: Boolean;
    function ZahteveGostaPyTV: Boolean;

    procedure FormCreate(Sender: TObject);

    procedure TimerIdleTimer(Sender: TObject);
    procedure TimerIntervalBranjaTimer(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure TimerRezervacijeCNSTimer(Sender: TObject);
    procedure TimerZahteveGostaTimer(Sender: TObject);
  private

    { Private declarations }

  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  criticalSection: TCriticalSection;
  nezapRecCaracas, rosToCaracas, CaracasToROS,nezapRecPyTVVDA, addebiti, caracasTest, hcsReq: TextFile;
  ekstenzija, impulzi, telefonska, status: Integer;
  datumKlic, datumKonca, uraZacetek, uraKonec, traja: TDateTime;
  klicanaStv: String;
  idle: Boolean;
  

implementation

uses
  BazeROS, DataPyTVToRec;

{$R *.DFM}


procedure TForm1.InicializacijaCNS;
begin {inicializacija za CNS}
  TimerRezervacijeCNS.Interval:=rezIntervalCNS_prm;
  TimerRezervacijeCNS.Enabled:=True;
  EdStatCNS.Color:=clYellow;
end;

procedure TForm1.InicializacijaPyTVVDA;
var
  ammvda: TextFile;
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
    AssignFile(nezapRecPyTVVDA,workPath_prm+'PyTVVDA_rec.txt');
    if not FileExists(workPath_prm+'PyTVVDA_rec.txt') then Rewrite(nezapRecPyTVVDA);
  except
    ShowMessage('Napala pri pisanju PyTVVDA_rec.txt. Program se bo konèal.');
    Form1.Close;
    Application.Terminate;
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

                if not dmPyTVToRec.VpisiPTTImpulze(ekstenzija, impulzi, klicanaStv, datumKlic, datumKonca, Date ,traja) then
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

            end
            else if Copy(tmpRec,1,3)='181' then
            begin {book minibar with personnel number}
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
      except
        EdStatCaracas.Color:=clRed;
        CriticalSection.Leave;
      end;

    end;


  except
    CriticalSection.Leave;
    EdStatCaracas.Color:=clRed;
    try
      CloseFile(caracasToROS);

    except
    end;
    try
      CloseFile(nezapRecCaracas);

    except
    end;

  end;
end;


function TForm1.BeriPyTVVDA: Boolean;
var
  tmpRec:String;
  roomNumber, price:Integer;
begin
  try

    EdStatPyTVVDA.Color:=clLime;
    begin

      try  {bere paytv}

        if FileExists(potPyTVVDA_prm+'ADDEBITI.TMP') then   { ce je prj prislo do napake in ni zbrisalo .TMP}
        begin
          try
            CloseFile(addebiti);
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
        CriticalSection.Enter;
        if FileExists(potPyTVVDA_prm+'ADDEBITI.TXT') then
        begin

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
                price:= StrToInt(Trim(Copy(tmpRec,26,8)));
                if not dmPyTVToRec.VpisiPyTVToRec(roomNumber,price) then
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
                if not dmPyTVToRec.{room bill}(roomNumber) then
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
                if not dmPyTVToRec.{msg read}(roomNumber) then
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


procedure TForm1.FormCreate(Sender: TObject);
begin
  CriticalSection:= TCriticalSection.Create;
  try
    InicializirajGlobalneParametre;
    dmPyTVToRec.InicializirajParametre;
    if citajCaracas_prm='1' then InicializacijaCaracas;
    if citajPyTVVDA_prm='1' then InicializacijaPyTVVDA;
    if citajCNS_prm='1' then InicializacijaCNS;

    TimerIntervalBranja.Enabled:=True;
  except
    ShowMessage('Napaka pri zagonu.');
    Form1.Close;
    Application.Terminate;
  end;
end;



procedure TForm1.TimerIdleTimer(Sender: TObject);
begin
  idle:= not idle;
  if idle then PanelIdle.Color:=clLime
  else PanelIdle.Color:=clGreen;
end;

procedure TForm1.TimerIntervalBranjaTimer(Sender: TObject);
begin

  TimerIdle.Enabled:=False;
  TimerIntervalBranja.Interval:=intervalBranja_prm;

  if dmbazeros.Reconnect then   //check ce je baza connectana
  begin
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
    
    if ((citajCNS_prm='1') or (citajCaracas_prm='1') or (citajPyTVVDA_prm='1'))  then
    begin
      PanelIdle.Color:=clRed;
      dmPyTVToRec.PrenosTel_ToCentrala;
    end;

    TimerIdle.Enabled:=True;

  end
  else begin
    if citajCaracas_prm='1' then EdStatCaracas.Color:=clYellow;
    if citajPyTVVDA_prm='1' then EdStatPyTVVDA.Color:=clYellow;
    if citajCNS_prm='1' then EdStatCNS.Color:=clYellow;
    EdStatBaza.Color:=clRed;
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

end.
