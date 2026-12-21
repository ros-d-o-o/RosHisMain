unit DataPrijava;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataPrijavaOsnova, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmPrijava = class(TdmPrijavaOsnova)
    tblPrijava: TFDTable;
    tblPrijavaOSEBA_ID: TFloatField;
    tblPrijavaNAZIV: TStringField;
    tblPrijavaNAS_ULICA: TStringField;
    tblPrijavaNAS_POSTA: TStringField;
    tblPrijavaNAS_KRAJ: TStringField;
    tblPrijavaFUNKCIJA: TFloatField;
    tblPrijavaSTR_MESTO_ID: TFloatField;
    tblPrijavaKAD_NORMATIV: TStringField;
    tblPrijavaREG_ST_ZDRAVNIK: TFloatField;
    tblPrijavaSIS_KONTO: TStringField;
    tblPrijavaKNJIG_SIFRA: TStringField;
    tblPrijavaUPORABNISKO_IME: TStringField;
    tblPrijavaGESLO: TStringField;
    tblPrijavaPRIORITETA: TFloatField;
    tblPrijavaPRIVILEGIJI: TStringField;
    procedure dmPrijavaOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function PrijaviUporabnika(Ime,Geslo:string):Integer;override;
    function SpremeniGeslo(Uporabnik:Integer;Staro,Novo:string):Integer;override;
    function NazivOsebeIzSifre(Uporabnik:Integer):string;
    function PrivilegijGlob_S_OK : boolean;
  end;

var
  dmPrijava: TdmPrijava;

implementation

{$R *.DFM}

function TdmPrijava.PrijaviUporabnika(Ime,Geslo:string):Integer;
begin
  if not tblPrijava.Locate('UPORABNISKO_IME',UpperCase(Ime),[]) then
    Result := 1
  else if not GesliEnaki(Geslo,tblPrijavaGESLO.AsString,True,False) then
    Result := 2
  else
    begin
      PostaviUporabnika(tblPrijavaOSEBA_ID.AsInteger,
                        tblPrijavaPRIORITETA.AsInteger,
                        tblPrijavaUPORABNISKO_IME.AsString,
                        tblPrijavaPRIVILEGIJI.AsString);
      Result := 0;
    end;
end;

function TdmPrijava.SpremeniGeslo(Uporabnik:Integer;Staro,Novo:string):Integer;
begin
  if not tblPrijava.Locate('OSEBA_ID',Uporabnik,[]) then
    Result := 1
  else if not GesliEnaki(Staro,tblPrijavaGESLO.AsString,True,False) then
    Result := 2
  else
    begin
      {if CaseInsensitive then}
        Novo := UpperCase(Novo);
      tblPrijava.Edit;
      tblPrijavaGESLO.AsString := KodiranoGeslo(Novo);
      tblPrijava.Post;
      Result := 0;
    end;
end;

procedure TdmPrijava.dmPrijavaOsnovaCreate(Sender: TObject);
begin
  inherited;
  tblPrijava.Active := True;
  if tblPrijava.EOF and tblPrijava.BOF then
    begin
      tblPrijava.Insert;
      tblPrijava['Uporabnisko ime'] := 'SUPERVISOR';
      tblPrijava['Geslo'] := KodiranoGeslo('ROS');
      tblPrijava.Post;
    end;
end;

function TdmPrijava.NazivOsebeIzSifre(Uporabnik:Integer):string;
begin
  if tblPrijava.Locate('OSEBA_ID',Uporabnik,[]) then
    Result := tblPrijavaNAZIV.AsString
  else
    Result := '???';
end;

function TdmPrijava.PrivilegijGlob_S_OK : boolean;
begin
  Result := true;

  if (dmPrijava.Privilegiji <> '') then
    Result := (dmPrijava.Privilegiji[1] <> 'S');
end;



end.
