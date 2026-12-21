unit DialogStoritve;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogStoritveOsnova, Buttons, Grids, DBGrids, StdCtrls, Mask, ComCtrls,
  DBCtrls, ExtCtrls, DB;

type
  TdlgStoritve = class(TdlgStoritveOsnova)
    procedure FormCreate(Sender: TObject);
    procedure btnNovaClick(Sender: TObject);
    procedure btnIzbiraClick(Sender: TObject);
    procedure btnSpreminjanjeClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure fldSifraExit(Sender: TObject);
    procedure grdSestavaDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnPotrditev1Click(Sender: TObject);
  private
    { Private declarations }
    procedure PripraviZaSestavo(Vidno:Boolean);
    procedure AutomatskaPotrditev;
    procedure PoazurirajGumbe;
    procedure SestavaStoritveDataChange(Sender: TObject; Field: TField);
  published
    procedure PostaviDimenzijeForme;override;
    { poazurira dimenzije forme glede na trenutno vidna polja }
  public
    { Public declarations }
    procedure PripraviFormo(VrstaOperacije:Integer);override;
    { 0 - novi, 1 - spreminjanje, 2 - nova sestavina, 3 - sprememba sestavine }
  end;

var
  dlgStoritve: TdlgStoritve;

implementation

uses DataStoritve, FormIzbiraVrste,
  DataStoritveZaSestavo, FinGlob, FormStoritveIzbira;

{$R *.DFM}

procedure TdlgStoritve.PripraviFormo(VrstaOperacije:Integer);
{ 0 - novi, 1 - spreminjanje, 2 - nova sestavina, 3 - sprememba sestavine }
begin
  inherited PripraviFormo(VrstaOperacije);
  PripraviZaSestavo(dmStoritve.StoritevJeSestavljena(dmStoritve.tblStoritve['VRSTA_STORITVE']));
  PostaviDimenzijeForme;
end;

procedure TdlgStoritve.PripraviZaSestavo(Vidno:Boolean);
begin
  if pnlSestava.Visible<>Vidno then
    begin
      if Vidno then
        ClientHeight := ClientHeight+pnlSestava.Height
      else
        ClientHeight := ClientHeight-pnlSestava.Height;
      pnlSestava.Visible := Vidno;
    end;
  if pnlSestava.Visible then
    with dmStoritve do
      begin
        dmSestavaStoritve.NastaviRange(tblStoritve['VRSTA_STORITVE'],
                                       tblStoritve['STORITEV_ID']);
        PoazurirajGumbe;
      end;
end;

procedure TdlgStoritve.PoazurirajGumbe;
var
  Prazno : Boolean;
begin
  Prazno := dmSestavaStoritve.tblSestavaStoritve.BOF and
            dmSestavaStoritve.tblSestavaStoritve.EOF;
  btnSpreminjanje.Enabled := not Prazno;
  btnBrisanje.Enabled := not Prazno;
end;

procedure TdlgStoritve.btnNovaClick(Sender: TObject);
var
  Vrsta : Integer;
begin
  AutomatskaPotrditev;
  if frmIzbiraVrste.IzbiraVrsteStoritve(False,Vrsta) then
    begin
      dmStoritveZaSestavo.TekocaVrstaStoritve := Vrsta;
      dlgSestavaStoritve.DodajanjeSestavine;
    end;
end;

procedure TdlgStoritve.btnSpreminjanjeClick(Sender: TObject);
begin
  if not btnSpreminjanje.Enabled then Exit;
  AutomatskaPotrditev;
  with dmSestavaStoritve do
    begin
      dmStoritveZaSestavo.TekocaVrstaStoritve := tblSestavaStoritve['VRSTA_STORITVE'];
      dmStoritveZaSestavo.tblStoritve.Locate('VRSTA_STORITVE;STORITEV_ID',
        VarArrayOf([dmStoritveZaSestavo.TekocaVrstaStoritve,tblSestavaStoritve['STORITEV_ID']]),[]);
    end;
  dlgSestavaStoritve.SpreminjanjeSestavine;
end;

procedure TdlgStoritve.AutomatskaPotrditev;
begin
  if dmStoritve.tblStoritve.State<>dsBrowse then
    dmStoritve.tblStoritve.Post;
end;

procedure TdlgStoritve.btnBrisanjeClick(Sender: TObject);
begin
  if not btnBrisanje.Enabled then Exit;
  AutomatskaPotrditev;
  SplosnoBrisanje(dmSestavaStoritve.tblSestavaStoritve,'Brisem tekoco sestavino ?');
end;

procedure TdlgStoritve.SestavaStoritveDataChange(Sender: TObject; Field: TField);
begin
  PoazurirajGumbe;
end;

procedure TdlgStoritve.fldSifraExit(Sender: TObject);
begin
  inherited;
  if pnlSestava.Visible then
    with dmStoritve do
      begin
        dmSestavaStoritve.NastaviRange(tblStoritve['VRSTA_STORITVE'],
                                       tblStoritve['STORITEV_ID']);
        PoazurirajGumbe;
      end;
end;

procedure TdlgStoritve.btnIzbiraClick(Sender: TObject);
var
  Vrsta,Sifra:Integer;
begin
  if frmStoritveIzbira.IzbiraStoritve([0..VSE_VRSTE]-[3],Vrsta,Sifra) then
    begin
      if dmSestavaStoritve.StoritevZeObstaja(Vrsta,Sifra) then
        SplosnaNapaka('Izbrana storitev je ze podana !')
      else
        dmSestavaStoritve.PoazurirajSestavoStoritve(0,Vrsta,Sifra,1,1);
    end;
end;

procedure TdlgStoritve.PostaviDimenzijeForme;
{ poazurira dimenzije forme glede na trenutno vidna polja }
var
  H : Integer;
begin
  H := pnlObrok.Height+pnlCene.Height+StatusBar.Height+pnlGumbi.Height;
  if pnlZaDod.Visible then
    H := H+pnlZaDod.Height;
  if pnlSestava.Visible then
    H := H+pnlSestava.Height;
  ClientHeight := H;
  { centriramo formo }
  Centriraj(Self);
end;

procedure TdlgStoritve.FormCreate(Sender: TObject);
begin
  pnlSestava.Visible := False;
  inherited;
  dmSestavaStoritve.dsSestavaStoritve.OnDataChange := SestavaStoritveDataChange;
end;

procedure TdlgStoritve.grdSestavaDblClick(Sender: TObject);
begin
  btnSpreminjanjeClick(Sender);
end;

procedure TdlgStoritve.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
(*  if Key=VK_ESCAPE then
    begin
      btnZapriClick(Sender);
      Key := 0;
    end
  else*)
  if pnlSestava.Visible and (ActiveControl=grdSestava) then
    begin
      if Key=VK_INSERT then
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
end;

procedure TdlgStoritve.btnPotrditev1Click(Sender: TObject);
begin
  inherited;
  Close;
  ModalResult := mrOK;
end;

end.
