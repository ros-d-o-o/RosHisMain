unit DataAIOsnova;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmAIOsnova = class(TDataModule)
    tblAI: TFDQuery;
    procedure dmAICreate(Sender: TObject);
  private
    { Private declarations }
    function Pripravi:Boolean;
  public
    { Public declarations }
    function NovaSifra(const Ime:string):Integer;
    procedure VrniSifro(const Ime:string;Vrednost:Integer);
    procedure PreveriSifro(const Ime:string;ZadnjaSifra:Integer);
  end;

var
  dmAIOsnova: TdmAIOsnova;

implementation

uses AppGlob;

{$R *.DFM}

function TdmAIOsnova.Pripravi:Boolean;
var
  i : Integer;
begin
  Result := True;
  try
    if not tblAI.Locate('ZAPOREDNA_STEVILKA',1,[]) then
      begin
        tblAI.Insert;
        tblAI['ZAPOREDNA_STEVILKA'] := 1;
        for i:=0 to tblAI.FieldCount-1 do
          with tblAI.Fields[i] do
            if FieldName<>'ZAPOREDNA_STEVILKA' then
              AsInteger := 0;
        tblAI.Post;
      end;
  except
    Result := False;
  end;
end;

procedure TdmAIOsnova.dmAICreate(Sender: TObject);
begin
  tblAI.Active := True;
  Pripravi;
end;

function TdmAIOsnova.NovaSifra(const Ime:string):Integer;
var
  Polje : TField;
  Ok : Boolean;
begin
  Result := 0;
  tblAI.Refresh;
  Polje := tblAI.FieldByName(Ime);
  if (Polje = nil) {or not Pripravi} then
    SplosnaNapaka('Napaka pri kreiranju šifre ('+Ime+') !')
  else
    begin
      Ok := False;
      while not Ok do
        try
          tblAI.Edit;
          Result := Polje.AsInteger+1;
          Polje.AsInteger := Result;
          tblAI.Post;
          while tblAI.State<>dsBrowse do
            tblAI.Post;
          Ok := True;
        except
          { Ok pustimo na false }
          Ok := False;
        end;
    end;
end;

procedure TdmAIOsnova.VrniSifro(const Ime:string;Vrednost:Integer);
var
  Polje : TField;
begin
  tblAI.Refresh;
  Polje := tblAI.FieldByName(Ime);
  if (Polje = nil) or not Pripravi then
    SplosnaNapaka('Napaka pri vraèanju šifre ('+Ime+') !')
  else
    begin
      tblAI.Edit;
      if Polje.AsInteger = Vrednost then
        begin
          Polje.AsInteger := Vrednost-1;
          tblAI.Post;
        end
      else
        begin
          { lukna }
          tblAI.Cancel;
        end;
    end;
  if tblAI.State<>dsBrowse then
    tblAI.Post;
end;

procedure TdmAIOsnova.PreveriSifro(const Ime:string;ZadnjaSifra:Integer);
var
  Polje : TField;
  Ok : Boolean;
begin
  tblAI.Refresh;
  Polje := tblAI.FieldByName(Ime);
  if (Polje = nil) {or not Pripravi} then
    SplosnaNapaka('Napaka pri kreiranju šifre ('+Ime+') !')
  else
    begin
      Ok := False;
      while not Ok do
        try
          tblAI.Edit;
          if Polje.AsInteger < ZadnjaSifra then
            begin
              Polje.AsInteger := ZadnjaSifra;
              tblAI.Post;
            end
          else
            tblAI.Cancel;
          Ok := True;
        except
          { Ok pustimo na false }
          Ok := False;
        end;
    end;
end;

end.
