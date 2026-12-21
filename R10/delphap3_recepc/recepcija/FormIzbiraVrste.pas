unit FormIzbiraVrste;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TfrmIzbiraVrste = class(TForm)
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    FIzbira : Integer;
    FSestavljene : array[0..5] of TButton;
    procedure PripraviGumbe(VseVrste:Boolean);
    procedure ButtonClick(Sender: TObject);
  public
    { Public declarations }
    function IzbiraVrsteStoritve(VseVrste:Boolean;var Vrsta:Integer):Boolean;
  end;

var
  frmIzbiraVrste: TfrmIzbiraVrste;

implementation

uses DataImena, DataStoritveOsnova;

{$R *.DFM}

procedure TfrmIzbiraVrste.FormCreate(Sender: TObject);
var
  i,j,Visina : Integer;
  Gumb : TButton;
begin
  for i:=0 to 5 do
    FSestavljene[i] := nil;
  Visina := 0;
  j := 0;
  for i:=0 to dmImena.SteviloVrst-1 do
    begin
      Gumb := TButton.Create(Self);
      Gumb.Height := 32;
      Gumb.Width  := ClientWidth;
      Gumb.Left   := 0;
      Gumb.Top    := Visina;
      Gumb.Tag    := i+1;
      Gumb.Caption := '&'+dmImena.ImeVrste[i+1];
      Gumb.OnClick := ButtonClick;
      Gumb.Parent := Self;
      Inc(Visina,Gumb.Height);
      if StoritevJeSestavljena(i+1) then
        begin
          FSestavljene[j] := Gumb;
          Inc(j);
        end;
    end;
  ClientHeight := Visina;
end;

procedure TfrmIzbiraVrste.PripraviGumbe(VseVrste:Boolean);
var
  i : Integer;
begin
  for i:=0 to 5 do
    begin
      if FSestavljene[i]=nil then
        Break
      else
        FSestavljene[i].Enabled := VseVrste;
    end;
end;

function TfrmIzbiraVrste.IzbiraVrsteStoritve(VseVrste:Boolean;var Vrsta:Integer):Boolean;
begin
  FIzbira := -1;
  PripraviGumbe(VseVrste);
  ShowModal;
  Vrsta := FIzbira;
  Result := FIzbira>=0;
end;

procedure TfrmIzbiraVrste.ButtonClick(Sender: TObject);
begin
  FIzbira := (Sender as TButton).Tag;
  Close;
end;

end.
