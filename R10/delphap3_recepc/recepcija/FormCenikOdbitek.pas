unit FormCenikOdbitek;

interface

uses
  Windows, Messages, Variants, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, ExtCtrls, ComCtrls, Buttons, StdCtrls;

type
  TfrmCenikOdbitek = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    grdCenik: TDBGrid;
    Panel2: TPanel;
    btnNovi: TSpeedButton;
    btnBrisanje: TSpeedButton;
    btnSpreminjanje: TSpeedButton;
    Label2: TLabel;
    lblObrat: TLabel;
    Label3: TLabel;
    lblDatum: TLabel;
    procedure btnNoviClick(Sender: TObject);
    procedure btnSpreminjanjeClick(Sender: TObject);
    procedure grdCenikDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnBrisanjeClick(Sender: TObject);
  private
    { Private declarations }
    procedure PripraviGlavo;
  public
    { Public declarations }
    procedure Prikaz;
  end;

var
  frmCenikOdbitek: TfrmCenikOdbitek;

implementation

uses DataCenikOdbitek, FormStoritveZaIzbiro, AppGlob, Global_params,
  FormCeneOdbitek, RecpGlob, UnitPrevod;

{$R *.DFM}

procedure TfrmCenikOdbitek.Prikaz;
begin
  with dmCenikOdbitek do begin
    sqlCenikOdbitek.Close;
    sqlCenikOdbitek.paramByName('Obrat').AsInteger:=dmCenikOdbitek.TekociObrat;
    sqlCenikOdbitek.paramByName('Datum').AsDateTime:=dmCenikOdbitek.TekociDatum;
    sqlCenikOdbitek.Open;
  end;

  PripraviGlavo;
  ActiveControl := grdCenik;

  ShowModal;

end;

procedure TfrmCenikOdbitek.PripraviGlavo;
begin
  lblObrat.Caption := NazivObrata(dmCenikOdbitek.TekociObrat);

  lblDatum.Caption := FormatDateTime('dd.mm.yyyy',dmCenikOdbitek.TekociDatum);
  lblDatum.Caption := lblDatum.Caption + '     --->';
end;

procedure TfrmCenikOdbitek.btnNoviClick(Sender: TObject);
var
  Vrsta, Sifra : Integer;
begin
  if frmStoritveZaIzbiro.IzbiraStoritve([5],5,Vrsta,Sifra) then
    if dmCenikOdbitek.StoritevZeObstaja(Vrsta,Sifra) then
      SplosnaNapaka('Izbrana storitev je že podana !')
    else begin
      frmCeneOdbitek.Prikaz(Vrsta,Sifra);
      dmCenikOdbitek.sqlCenikOdbitek.Close;
      dmCenikOdbitek.sqlCenikOdbitek.Open;
      dmCenikOdbitek.sqlCenikOdbitek.Locate('VRSTA_STORITVE;STORITEV_ID',VarArrayOf([Vrsta,Sifra]),[]);
    end;
end;

procedure TfrmCenikOdbitek.btnSpreminjanjeClick(Sender: TObject);
var
  V,S : integer;
begin
  if not btnSpreminjanje.Enabled then Exit;

  if dmCenikOdbitek.sqlCenikOdbitek.EOF AND dmCenikOdbitek.sqlCenikOdbitek.BOF then
    btnNoviClick(Sender)

  else begin
    V := dmCenikOdbitek.sqlCenikOdbitekVRSTA_STORITVE.AsInteger;
    S := dmCenikOdbitek.sqlCenikOdbitekSTORITEV_ID.AsInteger;

    frmCeneOdbitek.Prikaz(dmCenikOdbitek.sqlCenikOdbitekVRSTA_STORITVE.AsInteger,
                          dmCenikOdbitek.sqlCenikOdbitekSTORITEV_ID.AsInteger);


    dmCenikOdbitek.sqlCenikOdbitek.Close;
    dmCenikOdbitek.sqlCenikOdbitek.Open;
    dmCenikOdbitek.sqlCenikOdbitek.Locate('VRSTA_STORITVE;STORITEV_ID',VarArrayOf([V,S]),[]);
  end;
end;

procedure TfrmCenikOdbitek.grdCenikDblClick(Sender: TObject);
begin
  btnSpreminjanjeClick(Sender);
end;

procedure TfrmCenikOdbitek.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_ESCAPE then
    begin
      Close;
      Key := 0;
    end
  else if Key=VK_INSERT then
    begin
      btnNoviClick(Sender);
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

procedure TfrmCenikOdbitek.btnBrisanjeClick(Sender: TObject);
var
  Tekst : string;
begin
  if not btnBrisanje.Enabled then Exit;

  if Prevedi_prm then
    Tekst := 'Brišem uslugo iz cijenovnika?'
  else
    Tekst := 'Brišem tekoèo storitev iz cenika ?';

  if Application.MessageBox(PChar(PrevedenTekst(Tekst)),
                            PChar(PrevedenTekst('Brisanje cenika')),
                            MB_YESNO+MB_ICONQUESTION)= IDYES then begin

    dmCenikOdbitek.PobrisiStoritevCenika(dmCenikOdbitek.TekociObrat,dmCenikOdbitek.TekociDatum,
                                         dmCenikOdbitek.sqlCenikOdbitekVRSTA_STORITVE.AsInteger,
                                         dmCenikOdbitek.sqlCenikOdbitekSTORITEV_ID.AsInteger);

    dmCenikOdbitek.sqlCenikOdbitek.Close;
    dmCenikOdbitek.sqlCenikOdbitek.Open;
  end;
end;

end.
