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
    EdStatPOSE: TEdit;
    TimerPOSE: TTimer;
    Memo1: TMemo;

    procedure InicializacijaCaracas;
    procedure InicializacijaPyTVVDA;
    procedure InicializacijaCNS;
    procedure InicializacijaPOSE;

    function BeriPOSE: Boolean;
    function BeriCaracas: Boolean;
    function BeriPyTVVDA: Boolean;
    function ZahteveGostaPyTV: Boolean;

    procedure FormCreate(Sender: TObject);

    procedure TimerIdleTimer(Sender: TObject);
    procedure TimerIntervalBranjaTimer(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure TimerRezervacijeCNSTimer(Sender: TObject);
    procedure TimerZahteveGostaTimer(Sender: TObject);
    procedure TimerPOSETimer(Sender: TObject);

  private

    { Private declarations }

  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  slZaBranjePOSE: TStringList;
  slKdoJePOSE: TStringList;
  slVpisiPOSE: TStringList;
  criticalSection: TCriticalSection;
  nezapRecCaracas, rosToCaracas, CaracasToROS,nezapRecPyTVVDA, addebiti, caracasTest, hcsReq, nezapRecPOSE, kdoJePOSE, vpisiPOSE, vpisOkPOSE: TextFile;
  ekstenzija, impulzi, telefonska, status, koda: Integer;
  datumKlic, datumKonca, uraZacetek, uraKonec, traja: TDateTime;
  klicanaStv: String;
  idle: Boolean;


implementation

uses
  BazeROS, DataPyTVToRec;

{$R *.DFM}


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

  try
    AssignFile(testFile,potDoPOSEZahtevki_prm+'TEST.TXT');
    if not FileExists(potDoPOSEZahtevki_prm+'TEST.TXT') then Rewrite(testFile);
    WriteLn(testFile,'test');
    CloseFile(testFile);
    DeleteFile(potDoPOSEZahtevki_prm+'TEST.TXT');

  except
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

  except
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
        end;
        j:=i+1;
      end;

    end;
    for i:=0 to (slZaBranjePOSE.Count-1) do memo1.Lines.Add(slZaBranjePOSE[i]);
    TimerPOSE.Interval:= poseInterval_prm;
    TimerPOSE.Enabled:= True;
  except
  end;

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

function TForm1.BeriPOSE: Boolean;
var
  sr: TSearchRec;
  FileAttrs, i, j: Integer;
  soba, obrat, prijava, stKase, stStor, stRacuna: Integer;
  znesek: Double;
  tmp: String;
  napaka: Boolean;
begin
  result:= False;
  napaka:= False;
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

    for i:=0 to (slKdoJePOSE.Count-1) do memo1.Lines.Add(slKdoJePOSE[i]);
    for i:=0 to (slVpisiPOSE.Count-1) do memo1.Lines.Add(slVpisiPOSE[i]);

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
           j:=1;
           while (not (tmp[j]='.') and (j<100)) do Inc(j);
           obrat:= StrToInt(Copy(tmp,1,(j-1)));
           Delete(tmp,1,(j));
           soba:=StrToInt(tmp);
           {ReadLn(kdoJePOSE,tmp);
           obrat:= StrToInt(tmp);}
           if not dmPyTVToRec.SeznamGostovSobe(slZaBranjePOSE[i],obrat,soba) then EdStatPOSE.Color:= clRed;
         finally
           CloseFile(kdoJePOSE);
           DeleteFile(potDoPOSEZahtevki_prm+'KDOJE.'+ slZaBranjePOSE[i]);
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
            AssignFile(vpisiPOSE,potDoPOSEZahtevki_prm+'VPISI.'+ slZaBranjePOSE[i]);
            Reset(vpisiPOSE);
            ReadLn(vpisiPOSE,tmp);  //1  stObrat.stSoba
            j:=1;
            while (not (tmp[j]='.') and (j<100)) do Inc(j);
            obrat:= StrToInt(Copy(tmp,1,(j-1)));
            Delete(tmp,1,(j));
            soba:=StrToInt(tmp);
            ReadLn(vpisiPOSE);  //2
            ReadLn(vpisiPOSE,tmp);  //3 GOST_SIFRA
            prijava:= StrToInt(tmp);
            ReadLn(vpisiPOSE);  //4
            ReadLn(vpisiPOSE);  //5
            ReadLn(vpisiPOSE);  //6
            ReadLn(vpisiPOSE,tmp);  //7 Stevilka raèuna
            stRacuna:= StrToInt(tmp);
            ReadLn(vpisiPOSE);  //8
          except
            napaka:= True;
          end;
          while (not EOF(vpisiPOSE)) and (not napaka) do
          begin
            try
              ReadLn(vpisiPOSE,tmp);  // Stroškovno mesto POS-Navision
              stKase:= StrToInt(tmp);
              ReadLn(vpisiPOSE,tmp);  // Stopnja za DDV
              stStor:= StrToInt(tmp);
              ReadLn(vpisiPOSE,tmp);  // Delni znesek z DDV
              znesek:= StrToFloat(tmp)/100;
              if not dmPyTVToRec.VpisiGastroToRec(obrat, prijava, stKase, stStor, stRacuna, znesek)
               then napaka:= True;
            except
              napaka:= True;

            end;
          end;

          {if FileExists(potDoPOSEOdgovori_prm+'VPISOK.'+ slZaBranjePOSE[i]) then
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

          CloseFile(vpisiPOSE);
          DeleteFile(potDoPOSEZahtevki_prm+'VPISI.'+ slZaBranjePOSE[i]);}
        finally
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

          CloseFile(vpisiPOSE);
          DeleteFile(potDoPOSEZahtevki_prm+'VPISI.'+ slZaBranjePOSE[i])
        end;
      end;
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
                 if not dmPyTVToRec.VpisiPTTImpulze(ekstenzija, impulzi, klicanaStv, datumKlic, datumKonca, Now ,traja) then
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

                if not dmPyTVToRec.VpisiMiniBarToRec(ekstenzija,koda,1) then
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

                if not dmPyTVToRec.VpisiMiniBarToRec(ekstenzija,koda,1) then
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


procedure TForm1.FormCreate(Sender: TObject);
begin
  CriticalSection:= TCriticalSection.Create;
  try
    InicializirajGlobalneParametre;
    dmPyTVToRec.InicializirajParametre;
    if citajCaracas_prm='1' then InicializacijaCaracas;
    if citajPyTVVDA_prm='1' then InicializacijaPyTVVDA;
    if citajCNS_prm='1' then InicializacijaCNS;
    if citajPOSE_prm='1' then InicializacijaPOSE;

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

procedure TForm1.TimerPOSETimer(Sender: TObject);
begin
  TimerIdle.Enabled:=False;
  if dmbazeros.Reconnect then   //check ce je baza connectana
  begin
    //PanelIdle.Color:= clRed;
    EdStatPOSE.Color:= clLime;
    TimerPOSE.Enabled:= False;
    if beriPOSE then EdStatPOSE.Color:= clLime else EdStatPOSE.Color:= clRed;
    TimerPOSE.Enabled:= True;
  end;
  TimerIdle.Enabled:= True;
end;

end.
