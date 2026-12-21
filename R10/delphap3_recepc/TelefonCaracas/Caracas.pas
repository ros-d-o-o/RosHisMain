unit Caracas;

interface
{funkcije za CARACAS}
    function CheckIn(ekstenzija, drzava, ime: String): Boolean;
    function CheckOut(ekstenzija, drzava, ime: String): Boolean;
    function MessageWaiting(ekstenzija: String; lit: Boolean): Boolean;
    function WakeUp(ekstenzija: String; cas: TDateTime; status: Char; daily: Boolean): Boolean;
    function DoNotDisturb(ekstenzija: String; enabled: Boolean): Boolean;

implementation
uses AppGlob,Global_params,frmMain;


function CheckIn(ekstenzija, drzava, ime: String): Boolean;
var
  recToWrite: String;

begin
  try
    if newCkInCkOutRecord_prm = '1' then
    begin
      Result:= False;
      //if not FileExists({path}'ROS_CARA.FTP') then Rewrite(rosToCaracas)
        //else Append(rosToCaracas);
      recToWrite:= '091'+
       PFDChr(ekstenzija,6,' ')+
       '0000000000'+{tt}'00'+{checkin}'1'+
       drzava+
       PFDChr(Copy(ime,1,40),40,' ')+'0';

      Writeln(rosToCaracas,recToWrite);
      //CloseFile(rosToCaracas);
    end else
    begin
      Result:= False;
      //if not FileExists({path}'ROS_CARA.FTP') then Rewrite(rosToCaracas)
        //else Append(rosToCaracas);
      recToWrite:= '011'+
       PFDChr(ekstenzija,6,' ')+
       '0000000000'+{tt}'00'+{checkin}'1'+
       drzava+
       Copy(ime,1,40);

      Writeln(rosToCaracas,recToWrite);
      //CloseFile(rosToCaracas);
    end;
    Result:= True;
  except
    Result:= False;
  end;
end;

function CheckOut(ekstenzija, drzava, ime: String): Boolean;
var
  recToWrite: String;

begin
  try
    if newCkInCkOutRecord_prm = '1' then
    begin
      Result:= False;
      //if not FileExists({path}'ROS_CARA.FTP') then Rewrite(rosToCaracas)
        //else Append(rosToCaracas);
      recToWrite:= '091'+
       PFDChr(ekstenzija,6,' ')+
       '0000000000'+{tt}'00'+{checkout}'2'+
       drzava+
       PFDChr(Copy(ime,1,40),40,' ')+'0';

      Writeln(rosToCaracas,recToWrite);
      //CloseFile(rosToCaracas);
    end else
    begin
      //if not FileExists({path}'ROS_CARA.FTP') then Rewrite(rosToCaracas)
        //else Append(rosToCaracas);
      recToWrite:= '011'+
       PFDChr(ekstenzija,6,' ')+
       '0000000000'+{tt}'00'+{checkout}'2'+
       drzava+
       Copy(ime,1,40);

      Writeln(rosToCaracas,recToWrite);
      //CloseFile(rosToCaracas);
      end;
      Result:= True;
  except
    Result:= False;
  end;
end;

function MessageWaiting(ekstenzija: String; lit: Boolean): Boolean;
var
  recToWrite: String;

begin
  try
    Result:= False;
    //if not FileExists({path}'ROS_CARA.FTP') then Rewrite(rosToCaracas)
      //else Append(rosToCaracas);
    recToWrite:= '021'+
     PFDChr(ekstenzija,6,' ')+
     '0000000000';
    if lit then recToWrite:=recToWrite+'1'
      else recToWrite:=recToWrite+'0';

    Writeln(rosToCaracas,recToWrite);
    //CloseFile(rosToCaracas);
    Result:= True;
  except
    Result:= False;
  end;
end;

function WakeUp(ekstenzija: String; cas: TDateTime; status: Char; daily: Boolean): Boolean;
var
  recToWrite: String;
begin
  try
    Result:= False;
    //if not FileExists({path}'ROS_CARA.FTP') then Rewrite(rosToCaracas)
      //else Append(rosToCaracas);
    recToWrite:= '031'+
     PFDChr(ekstenzija,6,' ')+
     '0000000000'+
     DateTimeToDDMMYY(cas){ddmmyy}+DateTimeToHHMM(cas){hhmm}+status{0-delete; 1-set; 2-delete all};
    if daily then recToWrite:=recToWrite+'1'
      else recToWrite:=recToWrite+'0';

    Writeln(rosToCaracas,recToWrite);
    //CloseFile(rosToCaracas);
    Result:= True;
  except
    Result:= False;
  end;
end;

function DoNotDisturb(ekstenzija: String; enabled: Boolean): Boolean;
var
  recToWrite: String;
begin
  try
    Result:= False;
    //if not FileExists({path}'ROS_CARA.FTP') then Rewrite(rosToCaracas)
      //else Append(rosToCaracas);
    recToWrite:= '071'+
     PFDChr(ekstenzija,6,' ')+
     '0000000000';
    if enabled then recToWrite:=recToWrite+'11'
      else recToWrite:=recToWrite+'01';

    Writeln(rosToCaracas,recToWrite);
    //CloseFile(rosToCaracas);
    Result:= True;
  except
    Result:= False;
  end;
end;




end.
