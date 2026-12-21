unit Caracas;

interface
{funkcije za CARACAS}
    function CheckIn(ekstenzija, drzava, ime: String): Boolean;
    function CheckOut(ekstenzija, drzava, ime: String): Boolean;
    function MessageWaiting(ekstenzija: String; lit: Boolean): Boolean;
    function WakeUp(ekstenzija, ura, datum: String; status: Char; daily: Boolean): Boolean;
    function DoNotDisturb(ekstenzija: String; enabled: Boolean): Boolean;

implementation
uses AppGlob,Global_params;


function CheckIn(ekstenzija, drzava, ime: String): Boolean;
var
  recToWrite: String;

begin
  try
    Result:= False;
    //if not FileExists({path}'ROS_CARA.FTP') then Rewrite(rosToCaracas)
      //else Append(rosToCaracas);
    recToWrite:= '011'+
     RightPadChr(ekstenzija,6,' ')+
     '0000000000'+{tt}'00'+{checkin}'1'+
     drzava+
     Copy(ime,1,40);

    Writeln(rosToCaracas,recToWrite);
    //CloseFile(rosToCaracas);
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
    Result:= False;
    //if not FileExists({path}'ROS_CARA.FTP') then Rewrite(rosToCaracas)
      //else Append(rosToCaracas);
    recToWrite:= '011'+
     RightPadChr(ekstenzija,6,' ')+
     '0000000000'+{tt}'00'+{checkout}'0'+
     drzava+
     Copy(ime,1,40);

    Writeln(rosToCaracas,recToWrite);
    //CloseFile(rosToCaracas);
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
     RightPadChr(ekstenzija,6,' ')+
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

function WakeUp(ekstenzija, ura, datum: String; status: Char; daily: Boolean): Boolean;
var
  recToWrite: String;
begin
  try
    Result:= False;
    //if not FileExists({path}'ROS_CARA.FTP') then Rewrite(rosToCaracas)
      //else Append(rosToCaracas);
    recToWrite:= '031'+
     RightPadChr(ekstenzija,6,' ')+
     '0000000000'+
     datum{ddmmyy}+ura{hhmm}+status{0-delete; 1-set; 2-delete all};
    if daily then recToWrite:=recToWrite+'1'
      else recToWrite:=recToWrite+'0';

    Writeln(rosToCaracas,recToWrite);
    CloseFile(rosToCaracas);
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
     RightPadChr(ekstenzija,6,' ')+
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
