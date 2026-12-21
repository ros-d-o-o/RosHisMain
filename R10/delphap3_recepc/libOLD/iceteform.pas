unit iceteform;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls,df, oaAssist;

type
  Tformice = class(TForm)
    Timer1: TTimer;
    ass: TAssistant;
    function placilo(ini:String;znesekv,valutav,blagajnav:String):boolean;
    function storno(ini:String;znesekv,valutav,blagajnav:String):boolean;
    procedure placilo01(ini:String;znesek: string; valuta: string; blagajna: string);
    procedure placilo10(ini:String;znesek: string; valuta: string; blagajna: string);
    procedure izklopipovezavo;
    procedure freeplacilo;
    function getstatus: string;
    function getkonec: boolean;
    function getkartica: string;
    function get_slipid:string ;
    function getok:boolean;
    function getini:String;
    function setini(datoteka:String):boolean;
    procedure CreateParams(var Params: TCreateParams); override;
    procedure Timer1Timer(Sender: TObject);
    function Placaj_Z_Kreditno_Kartico_ICE(INIDAT:String ;Znesek : Double; Valuta, StPos,OsebaId : integer; var TipKart, StSlipa : string) : boolean;
    function ObdelajStorno_ICE(INIDAT:String ;StSlipa : string; Znesek : Double; Valuta, StPos,OsebaId : integer) : boolean;
  private
  plac: Tplacilo;
    { Private declarations }
  public
  k_slipid,k_kartica,k_status:String;
  preklicano:boolean;
    { Public declarations }
  end;

var
  formice: Tformice;

implementation

{$R *.DFM}

procedure tformice.CreateParams(var Params: tCreateParams);
begin
  inherited CreateParams(Params);
  Params.Style := Params.Style and (not WS_CAPTION);
end;

procedure tformice.placilo01(ini:String;znesek: string; valuta: string; blagajna: string);
begin
if not assigned(plac) then begin
  plac := Tplacilo.Create(Application);
  plac.FiniDat:=ini;
  plac.nastavicom;
  plac.z_pravilno_poslano := false;
  plac.z_stkartice := false;
  plac.z_cakanje := false;
  plac.z_avtorizacija_poteka := false;
  plac.z_avtorizacija := false;
  plac.z_prekinitev := false;
  plac.z_ok := false;
  plac.z_nok := false;
  plac.z_hold := false;
  plac.z_com_odprt := False;
  plac.t_zacni_transakcijo := 0;
  plac.koncano := False;
  plac.kartica:='';
  end else
  begin
  plac.FiniDat:=ini;
  plac.nastavicom;
  plac.z_pravilno_poslano := false;
  plac.z_stkartice := false;
  plac.z_cakanje := false;
  plac.z_avtorizacija_poteka := false;
  plac.z_avtorizacija := false;
  plac.z_prekinitev := false;
  plac.z_ok := false;
  plac.z_nok := false;
  plac.z_hold := false;
  plac.z_com_odprt := False;
  plac.t_zacni_transakcijo := 0;
  plac.koncano := False;
  plac.kartica:='';
  end;
//  self.Show;
  plac.placilo01(znesek, valuta, blagajna);
end;

procedure tformice.placilo10(ini:String;znesek: string; valuta: string; blagajna: string);
begin
if not assigned(plac) then begin
  plac := Tplacilo.Create(Application);
  plac.FiniDat:=ini;
  plac.nastavicom;
  plac.z_pravilno_poslano := false;
  plac.z_stkartice := false;
  plac.z_cakanje := false;
  plac.z_avtorizacija_poteka := false;
  plac.z_avtorizacija := false;
  plac.z_prekinitev := false;
  plac.z_ok := false;
  plac.z_nok := false;
  plac.z_hold := false;
  plac.z_com_odprt := False;
  plac.t_zacni_transakcijo := 0;
  plac.koncano := False;
  plac.kartica:='';
  end else
  begin
  plac.FiniDat:=ini;
  plac.nastavicom;
  plac.z_pravilno_poslano := false;
  plac.z_stkartice := false;
  plac.z_cakanje := false;
  plac.z_avtorizacija_poteka := false;
  plac.z_avtorizacija := false;
  plac.z_prekinitev := false;
  plac.z_ok := false;
  plac.z_nok := false;
  plac.z_hold := false;
  plac.z_com_odprt := False;
  plac.t_zacni_transakcijo := 0;
  plac.koncano := False;
  plac.kartica:='';
  end;
 // self.Show;
  plac.placilo10(znesek, valuta, blagajna);
end;


procedure tformice.izklopipovezavo;
begin
  if assigned(plac) then begin
    try
      try
        plac.ComPort.Connected := False;
        plac.ComPort.Close;
        plac.status:='';
      except end;
    finally
      plac.z_com_odprt := False;
      plac.status:='';
    end;
  end;
end;


procedure tformice.freeplacilo;
begin
  if assigned(plac) then
  try
    plac.Free;
    plac:=nil;
    timer1.Enabled:=False;
  except
  end;
end;

function tformice.getstatus(): string;
begin
result:='';
  if assigned(plac) then
    result := plac.status;
end;

function tformice.getkonec(): boolean;
begin
result:=false;
  if assigned(plac) then
    result := plac.koncano;
end;

function tformice.getkartica(): string;
begin
result:='';
  if assigned(plac) then
    result := plac.kartica;
end;

function tformice.get_slipid():string ;
begin
result:='';
  if assigned(plac) then
    result := plac.slipid;
end;

function Tformice.getok():boolean;
begin
result:=false;
  if assigned(plac) then begin
    if plac.z_nok then
    result := false;
    if plac.z_ok then
    result:=True;
    end else
    result:=false;
end;

function TformICE.getini():String;
begin
    result:='';
    if assigned(plac) then begin
       result:=plac.FiniDat;
end;
end;

function TformIce.setini(datoteka:String):boolean;
begin
    result:=false;
    if assigned(plac) then begin
       plac.FiniDat:=datoteka;
       result:=True;
       end;
end;

function Tformice.placilo(ini:String;znesekv,valutav,blagajnav:String):boolean;
begin
preklicano:=False;
ass.MsgDlg.Title:='ICE5500 POS PLAÈILO...';
ass.MessageDlg('VNESI KARTICO!', mtInformation, [], 0);
placilo01(ini,znesekv,valutav,blagajnav);
timer1.Enabled:=True;
//
while not getkonec and not preklicano  do
      application.HandleMessage;


timer1.Enabled:=False;
if ass.DefaultDialog.Visible then
   ass.DefaultDialog.Hide;
result:=getok;
k_status:=getstatus;
k_slipid:=get_slipid;
k_kartica:=getkartica;
freeplacilo;
sleep(1000);
//self.Hide;
end;


function Tformice.storno(ini:String;znesekv,valutav,blagajnav:String):boolean;
begin
preklicano:=False;
ass.MsgDlg.Title:='ICE5500 POS STORNO...';
ass.MessageDlg('VNESI ŠT. RAÈUNA!', mtInformation, [], 0);
placilo10(ini,znesekv,valutav,blagajnav);
timer1.Enabled:=True;
while not getkonec do
      application.HandleMessage;
timer1.Enabled:=False;

if ass.DefaultDialog.Visible then
   ass.DefaultDialog.Hide;

result:=getok;
k_status:=getstatus;
k_slipid:=get_slipid;
k_kartica:=getkartica;
freeplacilo;
sleep(1000);
//self.Hide;

end;


procedure Tformice.Timer1Timer(Sender: TObject);
begin
if length(getstatus)>0 then begin
   if ass.DefaultDialog.Visible then
      ass.DefaultDialog.Msg.Caption:=getstatus
   else begin
        ass.MessageDlg(getstatus, mtInformation, [], 0);
        end;
//label1.Caption:=getstatus;
end;
end;


function tformice.Placaj_Z_Kreditno_Kartico_ICE(INIDAT:String ;Znesek : Double; Valuta, StPos,OsebaId : integer;var TipKart, StSlipa : string) : boolean;
begin
//formice.setini(INIDAT);
  Result := formice.placilo(INIDAT,FormatFloat('#0.00',Znesek),IntToStr(Valuta),IntToStr(StPos));
  if Result then begin
    TipKart := formice.k_kartica;
    StSlipa := formice.k_slipid;
  end
  else begin
    showmessage('NAPAKA ! '+#13+#13+
                '  številka slipa   :  '  + formice.k_slipid +#13+
                '  tip kartice       :  ' + formice.k_kartica+#13+#13+
                '  status napake :  '     + formice.k_status);
//    showmessage('NAPAKA / '+formice.k_slipid+#10#13+formice.k_kartica+#10#13+formice.k_status);
    TipKart := '';
    StSlipa := '';
  end;
end;

 

function tformice.ObdelajStorno_ICE(INIDAT:String ;StSlipa : string; Znesek : Double; Valuta, StPos,OsebaId : integer) : boolean;
begin
//  formice.setini(INIDAT);
  Result := formice.storno(INIDAT,FormatFloat('#0.00',Znesek),IntToStr(Valuta),IntToStr(StPos));
  if not Result then begin
    showmessage('NAPAKA ! '+#13+#13+
                '  številka slipa   :  '  + formice.k_slipid +#13+
                '  tip kartice       :  ' + formice.k_kartica+#13+#13+
                '  status napake :  '     + formice.k_status);
//    showmessage('NAPAKA / '+formice.k_slipid+#10#13+formice.k_kartica+#10#13+formice.k_status);
  end;
end;



end.
