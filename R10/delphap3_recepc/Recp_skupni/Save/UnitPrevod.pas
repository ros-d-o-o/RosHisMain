unit UnitPrevod;

interface
uses Forms, Classes, dialogs, StrFunc;

procedure PostaviProfilID(const ProfilID:integer);
(*
Tole se klièe enkrat, da se odpre dataset za prevode.
Èe se poda ProfilID = 0 se dataset zapre. To se mi zdi kar uporabno.
ProfilID mora seveda biti unique za projekt/exe!
*)

function PrevediFormo(Forma:TComponent):integer;
(*
Prevedlo bo podano formo in vse njene otroke :-)
Tole se bo najpogosteje uporabljalo tik pred show metodo runtime kreiranih form.
Èe najde nove komponente, jih zapisuje v bazo.
*)

function PrevediVse:integer;
(*
Prevedlo bo vse kar visi pod Application in je bilo kreirano.
*)

procedure ShowMessage(const Msg: string);
(*
Ta klièe dialogs.ShowMessage s prevodom
*)

procedure IzklopiShowMessage;
(*
Izklopi prevajanje ShomMessage-ov. Klicati pred PostaviProfilID!
*)
procedure VklopiShowMessage;
(*
Vklopi prevajanje ShomMessage-ov. Klicati pred PostaviProfilID!
*)

function PrevedenTekst(const Msg: string):string;
(*
Preveja samo, èe je vklopljeno prevajanje message-ov
*)

implementation
uses DataPrevod;


procedure PostaviProfilID(const ProfilID:integer);
begin
  dmPrevod.PostaviProfilID(ProfilID);    //ta zadeva obenem odpre tabelo s prevodi
end;

procedure IzklopiShowMessage;
begin
//  if not dmPrevod.tblPrevod.Active then dmPrevod.ShowMessage := false;
  dmPrevod.ShowMessage := false;
end;

procedure VklopiShowMessage;
begin
//  if not dmPrevod.tblPrevod.Active then dmPrevod.ShowMessage := false;
  dmPrevod.ShowMessage := true;
end;

function PrevediFormo(Forma:TComponent):integer;
var i : integer;
begin
  if not dmPrevod.tblPrevod.Active then exit;
  dmPrevod.UpdateAComponent(Forma);
  for i := 0 to Forma.ComponentCount - 1 do dmPrevod.UpdateAComponent(Forma.Components[i]);
end;

function PrevediVse:integer;
var i : integer;
begin
  if not dmPrevod.tblPrevod.Active then exit;
  for i := 0 to Application.ComponentCount - 1 do
  begin
    if (Application.Components[i] is TForm)  then
    PrevediFormo(Application.Components[i] as TForm);
    if (Application.Components[i] is TDataModule) then
     PrevediFormo(Application.Components[i] as TDataModule);
//    else
//    if Application.Components[i] is TDataModule then PrevediFormo(Application.Components[i] as TDataModule);
  end;
end;

procedure ShowMessage(const Msg: string);
begin
  if not dmPrevod.ShowMessage        //prevajamo message-e?
  then dialogs.ShowMessage(Msg)      //ne prevajamo message-ov, prikaži original
  else if not dmPrevod.tblMsg.Active    //je tabela s prevodi odprta?
       then dialogs.ShowMessage(Msg)    //tabela ni odprta, prikaži original
       else dialogs.ShowMessage(dmPrevod.PrevedenMsg(Msg));  //prikaži prevedem message
end;

function PrevedenTekst(const Msg: string):string;
begin
  if dmPrevod.ShowMessage then begin       //prevajamo message-e?
    dmPrevod.PostaviProfilID(14);
    result := dmPrevod.PrevedenMsg(Msg) //dmPrevod.PrevedenMsg(Trim(Msg))
  end
  else
    result := Msg;      //ne prevajamo message-ov, vrni original
end;

end.
