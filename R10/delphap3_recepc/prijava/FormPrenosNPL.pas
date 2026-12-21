unit FormPrenosNPL;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, ExtCtrls, Grids, DBGrids, Buttons, Wwdbigrd,
  Wwdbgrid, Data.DB;

type
  TfrmPrenos = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Panel2: TPanel;
    Label2: TLabel;
    btnOk: TButton;
    btnCancel: TButton;
    grdPrenos: TDBGrid;
    btnAll: TButton;
    btnDeli: TButton;
    btnNovi_g: TButton;
    btnNovi_s: TButton;
    btnClose: TButton;
    procedure btnCloseClick(Sender: TObject);
    procedure btnNovi_gClick(Sender: TObject);
    procedure btnNovi_sClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    function PotrdiPrenos(ID:byte) : boolean;
    function PotrdiPrenos_Izbira : Integer;
    procedure PripraviPrikaz_DS;
  end;

var
  frmPrenos: TfrmPrenos;

implementation

uses Globals,DataPremestitve, UnitListeREC, UnitPrevod;

{$R *.DFM}

function TfrmPrenos.PotrdiPrenos(ID:byte) : boolean;
begin
  if ID=1 then
    Label1.Caption := PrevedenTekst('Gost ima neplaèane dodatne storitve iz prejšnjega obdobja!')
  else if ID=2 then
    Label1.Caption := PrevedenTekst('Na telefonski številki sobe so nerazporejeni telefonski pogovori!')
  else
    Label1.Caption := PrevedenTekst('Seznam dodatnih in zdravstvenih storitev iz rezervacije:');

  Label2.Caption := PrevedenTekst('Prenos storitev novi prijavi?');
  Label2.Visible := true;

  btnAll.Visible := false;
  btnDeli.Visible := false;
  btnAll.Enabled := false;
  btnDeli.Enabled := false;

  btnNovi_g.Visible := false;
  btnNovi_s.Visible := false;
  btnClose.Visible := false;
  btnNovi_g.Enabled := false;
  btnNovi_s.Enabled := false;
  btnClose.Enabled := false;

  btnOk.Visible := true;
  btnOk.Enabled := true;
  btnCancel.Visible := true;
  btnCancel.Enabled := true;

  frmPrenos.Position := poScreenCenter;

  ActiveControl:=btnOk;

  Result := ShowModal = mrOK
end;

function TfrmPrenos.PotrdiPrenos_Izbira : Integer;
var
  Izhod : Integer;
begin
  Label1.Caption := PrevedenTekst('Prenos storitve izbranemu gostu!');
  Label2.Visible := true;

  btnOk.Visible := false;
  btnOk.Enabled := false;
  btnCancel.Visible := true;
  btnCancel.Enabled := true;

  btnNovi_g.Visible := false;
  btnNovi_s.Visible := false;
  btnClose.Visible := false;
  btnNovi_g.Enabled := false;
  btnNovi_s.Enabled := false;
  btnClose.Enabled := false;


  btnAll.Visible := true;
  btnAll.Enabled := true;

  btnDeli.Visible := false;
  btnDeli.Enabled := false;

  if frmPrenos.Visible then
    Close;

  frmPrenos.Position := poScreenCenter;
  ActiveControl:=btnAll;

  Izhod := ShowModal;
  case Izhod of
    mrAll   : Result := 1;
    mrRetry : Result := 2;
    else      Result := 0;
  end;
end;

procedure TfrmPrenos.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmPrenos.PripraviPrikaz_DS;
begin
  with dmPremestitve do begin
    dsPrenosNPL.DataSet := sqlPrenosDS;
    sqlPrenosDS.Close;
    sqlPrenosDS.paramByName('Gost').AsInteger := PrijavaPrenos;
    sqlPrenosDS.paramByName('Obrat').AsInteger := TekociObrat;
    sqlPrenosDS.Open;
  end;
end;


procedure TfrmPrenos.btnNovi_gClick(Sender: TObject);
var st_gosta:double;
    naziv,naslov,kraj,rojen,opomba:string;
begin
  FormStyle := fsNormal;
  if ListaPrijavljenihGostov(TekociObrat,st_gosta,naziv,naslov,kraj,rojen,opomba,dmPremestitve.PrijavaPrenos) then begin
    PripraviPrikaz_DS;
    ActiveControl := grdPrenos;
  end;
  FormStyle := fsStayOnTop;
end;

procedure TfrmPrenos.btnNovi_sClick(Sender: TObject);
var st_gosta:double;
    naziv,naslov,kraj,rojen,opomba:string;
    Soba,Tip:integer;
begin
  FormStyle := fsNormal;
  if ListaZasedenihSob(TekociObrat,9,Soba,Tip) then begin
    if ListaGostovSobe(TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,dmPremestitve.PrijavaPrenos) then begin
      PripraviPrikaz_DS;
      ActiveControl := grdPrenos;
    end;
  end;
  FormStyle := fsStayOnTop;
end;

procedure TfrmPrenos.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_ESCAPE then Self.Close;
end;

end.
