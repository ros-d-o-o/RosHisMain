unit FormPrenosREZ;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, ExtCtrls, Grids, DBGrids, Buttons, Wwdbigrd,
  Wwdbgrid, Data.DB;

type
  TfrmPrenosREZ = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Panel2: TPanel;
    Label2: TLabel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    grdPrenos: TDBGrid;
    btnAll: TBitBtn;
    btnDeli: TBitBtn;
    btnNovi_g: TBitBtn;
    btnNovi_s: TBitBtn;
    btnClose: TBitBtn;
    procedure btnCloseClick(Sender: TObject);
    procedure btnNovi_gClick(Sender: TObject);
    procedure btnNovi_sClick(Sender: TObject);
    procedure grdPrenosDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
    function PotrdiPrenosREZ(ID:byte) : boolean;
    function PotrdiPrenos_Izbira : Integer;
    procedure PripraviPrikaz_DS;
  end;

var
  frmPrenosREZ: TfrmPrenosREZ;

implementation

uses Globals,DataPremestitve, UnitListeREC, UnitPrevod, Global_params;

{$R *.DFM}

function TfrmPrenosREZ.PotrdiPrenosREZ(ID:byte) : boolean;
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

  frmPrenosREZ.Position := poScreenCenter;

//  if Recepcija_prm='BLED_GHT' then
//    ActiveControl:=btnOk
//  else
    ActiveControl:=grdPrenos;

  Result := ShowModal = mrOK
end;

function TfrmPrenosREZ.PotrdiPrenos_Izbira : Integer;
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
  btnDeli.Visible := true;
  btnAll.Enabled := true;
  btnDeli.Enabled := true;

  if frmPrenosREZ.Visible then
    Close;

  frmPrenosREZ.Position := poScreenCenter;
  ActiveControl:=btnAll;

  Izhod := ShowModal;
  case Izhod of
    mrAll   : Result := 1;
    mrRetry : Result := 2;
    else      Result := 0;
  end;
end;

procedure TfrmPrenosREZ.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmPrenosREZ.PripraviPrikaz_DS;
begin
  with dmPremestitve do begin
    dsPrenosNPL.DataSet := sqlPrenosDS;
    sqlPrenosDS.Close;
    sqlPrenosDS.paramByName('Gost').AsInteger := PrijavaPrenos;
    sqlPrenosDS.paramByName('Obrat').AsInteger := TekociObrat;
    sqlPrenosDS.Open;
  end;
end;


procedure TfrmPrenosREZ.btnNovi_gClick(Sender: TObject);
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

procedure TfrmPrenosREZ.btnNovi_sClick(Sender: TObject);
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

procedure TfrmPrenosREZ.grdPrenosDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  with grdPrenos, grdPrenos.datasource.dataset do begin
    if SelectedRows.Count > 0 then
      Label2.Caption := 'Prenos OZNAÈENIH storitev novi prijavi?'
    else
      Label2.Caption := 'Prenos VSEH storitev novi prijavi?';
  end;
end;

end.
