unit DialogCenik;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, Mask, DBCtrls, ExtCtrls,
  DataCenik;

type
  TdlgCenik = class(TForm)
    pnlCene: TPanel;
    lblNaziv1: TLabel;
    lblNaziv2: TLabel;
    lblNaziv3: TLabel;
    lblNaziv4: TLabel;
    lblNaziv5: TLabel;
    bvlCene: TBevel;
    fldCena1: TDBEdit;
    fldCena2: TDBEdit;
    fldCena3: TDBEdit;
    fldCena4: TDBEdit;
    fldCena5: TDBEdit;
    pnlGumbi: TPanel;
    btnPotrditev: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn4: TBitBtn;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    DBEdit1: TDBEdit;
    Label1: TLabel;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    FVrstaOperacije : Integer;

    function GetLabelaNaziva(Indeks:Integer):Tlabel;
    function GetCena(Indeks:Integer):TDBEdit;

    function Glava(VrstaOperacije:Integer):string;
    procedure PripravaPodatkov(VrstaOperacije:Integer);
    function IzvediOperacijo(VrstaOperacije:Integer):Boolean;

    procedure PripraviFormo(VrstaOperacije:Integer);
    { 0 - spreminjanje, 1 - vpogled }
    procedure InicializirajFormo;
    { kreira osnovno formo glede na stevilo valut }

    property LabeleNazivov[Indeks:Integer]:TLabel read GetLabelaNaziva;
    property Cene[Indeks:Integer]:TDBEdit read GetCena;
  public
    { Public declarations }
    procedure Spreminjanje;
    procedure Vpogled;
  end;

var
  dlgCenik: TdlgCenik;

implementation

uses DataImena, FinGlob;

{$R *.DFM}

{ pomozne rutine za doseganje posameznih polj naziva in cene }

function TdlgCenik.GetLabelaNaziva(Indeks:Integer):Tlabel;
begin
  case Indeks of
  0 : Result := lblNaziv1;
  1 : Result := lblNaziv2;
  2 : Result := lblNaziv3;
  3 : Result := lblNaziv4;
  4 : Result := lblNaziv5;
  else
    Result := lblNaziv5;
  end;
end;

function TdlgCenik.GetCena(Indeks:Integer):TDBEdit;
begin
  case Indeks of
  0 : Result := fldCena1;
  1 : Result := fldCena2;
  2 : Result := fldCena3;
  3 : Result := fldCena4;
  4 : Result := fldCena5;
  else
    Result := fldCena5;
  end;
end;

procedure TdlgCenik.PripraviFormo(VrstaOperacije:Integer);
{ 0 - spreminjanje, 1 - vpogled }
var
  i,Vrsta : Integer;
begin
  with dmCenik do
    begin
      for i:=0 to dmImena.SteviloValut-1 do
        Cene[i].Enabled := VrstaOperacije = 0; { samo ob spreminjanju }
    end;
end;

{ kreiranje forme }

procedure TdlgCenik.InicializirajFormo;
{ kreira osnovno formo glede na stevilo valut }
var
  Malus,i,VisinaVrstice : Integer;
begin
  with dmImena do
    begin
      { posamezne cene }
      Malus := 0;
      VisinaVrstice := LabeleNazivov[1].Top - LabeleNazivov[0].Top;

      for i:=0 to SteviloValut-1 do
        LabeleNazivov[i].Caption := ImeValute[i];

      for i:=SteviloValut to 4 do
        begin
          LabeleNazivov[i].Visible := False;
          Cene[i].Visible := False;
          Inc(Malus,VisinaVrstice);
        end;

      if Malus>0 then
        begin
          pnlCene.Height := pnlCene.Height - Malus;
          bvlCene.Height := bvlCene.Height - Malus;
          ClientHeight   := ClientHeight - Malus;
        end;
      Centriraj(Self);
    end;
end;

procedure TdlgCenik.FormCreate(Sender: TObject);
begin
  InicializirajFormo;
end;

{ izvajanje operacije }

function TdlgCenik.Glava(VrstaOperacije:Integer):string;
begin
  case VrstaOperacije of
  0 : Result := 'Sprememba cen';
  1 : Result := 'Vpogled';
  end;
end;

procedure TdlgCenik.PripravaPodatkov(VrstaOperacije:Integer);
begin
  FVrstaOperacije := VrstaOperacije;
  if VrstaOperacije=0 then { spreminjanje }
    dmCenik.tblCenik.Edit;
  Caption := Glava(VrstaOperacije);
end;

function TdlgCenik.IzvediOperacijo(VrstaOperacije:Integer):Boolean;
begin
  PripravaPodatkov(VrstaOperacije);
  PripraviFormo(VrstaOperacije);
  ActiveControl := fldCena1;
  try
    Result := ShowModal=mrOk;
    if Result then
      dmCenik.tblCenik.Post
    else
      dmCenik.tblCenik.Cancel;
  except
    dmCenik.tblCenik.Cancel;
  end;
end;

procedure TdlgCenik.Spreminjanje;
begin
  IzvediOperacijo(0);
end;

procedure TdlgCenik.Vpogled;
begin
  IzvediOperacijo(1);
end;

end.
