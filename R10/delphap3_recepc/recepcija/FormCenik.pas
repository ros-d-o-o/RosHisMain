unit FormCenik;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormCenikOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, DB;

type
  TfrmCenik = class(TfrmCenikOsnova)
    procedure btnIzbiraClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure grdCenikDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnSpreminjanjeClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
  private
    { Private declarations }
    procedure PoazurirajGumbe;
    procedure CenikDataChange(Sender: TObject; Field: TField);
  public
    { Public declarations }
  end;

var
  frmCenik: TfrmCenik;

implementation

uses DataCenik, FormStoritveZaIzbiro, DataStoritve, FinGlob, DialogCenik;

{$R *.DFM}

procedure TfrmCenik.btnIzbiraClick(Sender: TObject);
var
  Vrsta, Sifra : Integer;
begin
  if frmStoritveZaIzbiro.IzbiraStoritve([0..VSE_VRSTE],Vrsta,Sifra) then
    begin
      if dmCenik.StoritevZeObstaja(Vrsta,Sifra) then
        SplosnaNapaka('Izbrana storitev je že podana !')
      else
        dmCenik.DodajStoritev(Vrsta,Sifra);
    end;
end;

procedure TfrmCenik.PoazurirajGumbe;
var
  Prazno : Boolean;
begin
  Prazno := dmCenik.tblCenik.BOF and
            dmCenik.tblCenik.EOF;
  btnSpreminjanje.Enabled := not Prazno;
  btnBrisanje.Enabled := not Prazno;
end;

procedure TfrmCenik.CenikDataChange(Sender: TObject; Field: TField);
begin
  PoazurirajGumbe;
end;

procedure TfrmCenik.FormCreate(Sender: TObject);
begin
  inherited;
  dmCenik.dsCenik.OnDataChange := CenikDataChange;
end;

procedure TfrmCenik.grdCenikDblClick(Sender: TObject);
begin
  btnSpreminjanjeClick(Sender);
end;

procedure TfrmCenik.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key=VK_ESCAPE then
    begin
      btnZapriClick(Sender);
      Key := 0;
    end
  else if Key=VK_INSERT then
    begin
      btnIzbiraClick(Sender);
      Key := 0;
    end
  else if Key=VK_DELETE then
    begin
      btnBrisanjeClick(Sender);
      Key := 0;
    end
  else if Key=VK_RETURN then
    begin
      btnSpreminjanjeClick(Sender);
      Key := 0;
    end;
end;

procedure TfrmCenik.btnSpreminjanjeClick(Sender: TObject);
begin
  if not btnSpreminjanje.Enabled then Exit;
  dlgCenik.Spreminjanje;
end;

procedure TfrmCenik.btnBrisanjeClick(Sender: TObject);
begin
  if not btnBrisanje.Enabled then Exit;
  SplosnoBrisanje(dmCenik.tblCenik,'Brišem tekoèo storitev iz cenika ?');
end;

end.
