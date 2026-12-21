unit UnitPrevod;

interface
uses Forms, Classes;

procedure PostaviProfilID(const ProfilID:integer);
function ShraniFormo(Forma:TComponent):integer;
function PrevediFormo(Forma:TComponent):integer;
function ShraniVse:integer;
function PrevediVse:integer;

implementation
uses DataPrevod;


procedure PostaviProfilID(const ProfilID:integer);
begin
  dmPrevod.PostaviProfilID(ProfilID);    //ta zadeva obenem odpre tabelo s prevodi
end;

function ShraniFormo(Forma:TComponent):integer;
var i : integer;
begin
  if not dmPrevod.tblPrevod.Active then exit;  //èe je odprta je bil postavljen profilId
  dmPrevod.InsertAComponent(Forma);   //prvo dodaj samo formo
  for i := 0 to Forma.ComponentCount - 1 do dmPrevod.InsertAComponent(Forma.Components[i]); //potem pa še vse komponente na formi
end;

function PrevediFormo(Forma:TComponent):integer;
var i : integer;
begin
  if not dmPrevod.tblPrevod.Active then exit;
  //spodnja vrstica doda v tabelo prevodov nove komponente
  //za normalno delo naj bo v komentarju!!!
//  ShraniFormo(Forma);
  //
  dmPrevod.UpdateAComponent(Forma);
  for i := 0 to Forma.ComponentCount - 1 do dmPrevod.UpdateAComponent(Forma.Components[i]);
end;

function ShraniVse:integer;
var i : integer;
begin
  if not dmPrevod.tblPrevod.Active then exit;
  for i := 0 to Application.ComponentCount - 1 do
  begin
    if Application.Components[i] is TForm then ShraniFormo(Application.Components[i] as TForm);
//    else
//    if Application.Components[i] is TDataModule then ShraniFormo(Application.Components[i] as TDataModule);
  end;
end;

function PrevediVse:integer;
var i : integer;
begin
  if not dmPrevod.tblPrevod.Active then exit;
  for i := 0 to Application.ComponentCount - 1 do
  begin
    if Application.Components[i] is TForm then PrevediFormo(Application.Components[i] as TForm);
//    else
//    if Application.Components[i] is TDataModule then PrevediFormo(Application.Components[i] as TDataModule);
  end;
end;

end.
