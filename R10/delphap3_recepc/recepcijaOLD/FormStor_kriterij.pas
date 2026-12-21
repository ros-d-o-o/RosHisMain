unit FormStor_kriterij;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, ComCtrls, DBCtrls, StdCtrls, Grids, DBGrids, Buttons;

type
  TfrmStor_kriterij = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    JS: TLabel;
    cbSkupKrit: TDBLookupComboBox;
    grdKrit: TDBGrid;
    Label3: TLabel;
    cbObrat: TComboBox;
    Panel1: TPanel;
    btnPrint: TSpeedButton;
    BitBtn1: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure cbSkupKritClick(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
  private
    { Private declarations }
    procedure NapolniSeznamObratov;
  public
    { Public declarations }
    procedure Prikaz;
  end;

var
  frmStor_kriterij: TfrmStor_kriterij;

implementation

uses DataStor_kriterij, DataStoritve, AppGlob, RecpGlob, Global_params,
  UnitPrevod, FormIzpisSifrantov;

{$R *.DFM}


procedure TfrmStor_kriterij.NapolniSeznamObratov;
begin
  with cbObrat do
    begin
      Items.Assign(SeznamObratov);
//      Items.Add(PrevedenTekst('Vsi obrati'));
      Items.Add('Vsi obrati');
      ItemIndex := 0;
//      ItemIndex := SeznamObratov.Count;
      {RecpGlob.TekociObrat := SifraObrataIzPozicije(0);}
    end;
end;


procedure TfrmStor_kriterij.FormCreate(Sender: TObject);
begin
  cbSkupKrit.KeyValue := 0;
  NapolniSeznamObratov;
end;

procedure TfrmStor_kriterij.cbSkupKritClick(Sender: TObject);
begin
  dmStoritve.TekociKrit := cbSkupKrit.KeyValue;

  dmStor_kriterij.sqlKriteriji.Close;
  dmStor_kriterij.sqlKriteriji.paramByName('Skup').AsInteger:=dmStoritve.TekociKrit;
  dmStor_kriterij.sqlKriteriji.paramByName('Obrat').AsInteger:=dmStor_kriterij.Obrat; // RecpGlob.TekociObrat;
  dmStor_kriterij.sqlKriteriji.Open;

end;

procedure TfrmStor_kriterij.Prikaz;
begin
  dmStor_kriterij.sqlSkupKriterij.Close;
  dmStor_kriterij.sqlSkupKriterij.Open;

  if (Recepcija_prm = 'KRKA_ZDR') or (KriterijPoObr_prm) then begin
    cbObrat.ItemIndex := SeznamObratov.Count;
    dmStor_kriterij.Obrat := 0;
  end
  else begin
    dmStor_kriterij.Obrat := RecpGlob.TekociObrat;
    cbObrat.ItemIndex := PozicijaObrata(dmStor_kriterij.Obrat);
  end;

  cbSkupKrit.KeyValue := 1;
  dmStoritve.TekociKrit := cbSkupKrit.KeyValue;
  dmStor_kriterij.sqlKriteriji.Close;
  dmStor_kriterij.sqlKriteriji.paramByName('Obrat').AsInteger:=dmStor_kriterij.Obrat; // RecpGlob.TekociObrat;
  dmStor_kriterij.sqlKriteriji.paramByName('Skup').AsInteger:=dmStoritve.TekociKrit;
  dmStor_kriterij.sqlKriteriji.Open;

  ActiveControl := grdKrit;

  ShowModal;

  dmStor_kriterij.sqlSkupKriterij.Close;
  dmStor_kriterij.sqlKriteriji.Close;
end;

procedure TfrmStor_kriterij.cbObratChange(Sender: TObject);
begin
  if cbObrat.ItemIndex = SeznamObratov.Count then
    dmStor_kriterij.Obrat := 0
  else begin
    dmStor_kriterij.Obrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    RecpGlob.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  end;

  dmStor_kriterij.sqlKriteriji.Close;
  dmStor_kriterij.sqlKriteriji.paramByName('Skup').AsInteger:=dmStoritve.TekociKrit;
  dmStor_kriterij.sqlKriteriji.paramByName('Obrat').AsInteger:=dmStor_kriterij.Obrat; // RecpGlob.TekociObrat;
  dmStor_kriterij.sqlKriteriji.Open;
end;

procedure TfrmStor_kriterij.FormShow(Sender: TObject);
begin
  if KriterijPoObr_prm then begin
    frmStor_kriterij.Width := 842;
    Label3.Visible := true;
    cbObrat.Visible := true;
  end
  else begin
    frmStor_kriterij.Width := 614;
    Label3.Visible := false;
    cbObrat.Visible := false;
  end;
end;

procedure TfrmStor_kriterij.btnPrintClick(Sender: TObject);
var
  Izpis : TFrmIzpisSifrantov;
begin
  Izpis := TFrmIzpisSifrantov.Create(Self);
  try
    Izpis.PripravaIzGrida(grdKrit,'ZDRUŽITVENI KRITERIJI');
    Visible := False;
    Izpis.Preview;
    Visible := True;
  finally
    Izpis.Release;
  end;
end;

end.
