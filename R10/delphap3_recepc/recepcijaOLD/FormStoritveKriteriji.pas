unit FormStoritveKriteriji;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, ExtCtrls, ComCtrls, StdCtrls, Buttons, DataStoritve,DB,
  DBGrids, DataStoritveOsnova, DBCtrls;

type
  TfrmStoritveKriteriji = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    grdStoritve: TDBGrid;
    fldSearch: TEdit;
    Panel3: TPanel;
    cbVrstaStoritve: TComboBox;
    cbSkupKrit: TDBLookupComboBox;
    Label1: TLabel;
    JS: TLabel;
    btnSprememba: TSpeedButton;
    lblSort: TLabel;
    btnPrint: TSpeedButton;
    CheckBox1: TCheckBox;
    procedure btnCancelClick(Sender: TObject);
    procedure fldSearchChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure cbVrstaStoritveChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnSpremembaClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbSkupKritClick(Sender: TObject);
    procedure lblSortDblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure lblSortClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
  private
    { Private declarations }
    FDovoljeneVrsteStoritev : TMnozicaVrstStoritev;
    FIndeksiVrst : array[0..VSE_VRSTE] of Integer;

    procedure NapolniSeznamStoritev;
    procedure PripraviComboVrste;
    procedure SetDovoljeneVrsteStoritev(const SDS:TMnozicaVrstStoritev);
    procedure PostaviVidnostKolone(const Ime:string;Vidna:Boolean);
    procedure StoritveDataChange(Sender: TObject; Field: TField);
    procedure PoazurirajGumbe;
    procedure PreveriInPostaviVrstoStoritve;
  protected
    FdmStoritve : TdmStoritve;
    procedure PripraviPrikaz{(Kateri:Integer)};
  public
    { Public declarations }
    procedure Prikaz(const VrsteStoritev:TMnozicaVrstStoritev);

    property DovoljeneVrsteStoritev : TMnozicaVrstStoritev
       read FDovoljeneVrsteStoritev write SetDovoljeneVrsteStoritev;
  end;

var
  frmStoritveKriteriji  : TfrmStoritveKriteriji;

implementation

uses DialogStoritveOsnova, FinGlob, DataImena, DialogStoritve,
     FormIzpisStoritev, DataStor_kriterij, DialogStoritveKriterij,
  UnitPrevod;

{$R *.DFM}

procedure TfrmStoritveKriteriji.PostaviVidnostKolone(const Ime:string;Vidna:Boolean);
begin
  FdmStoritve.tblStoritve.FieldByName(Ime).Visible := Vidna;
end;

procedure TfrmStoritveKriteriji.PripraviPrikaz{(Kateri:Integer)};

begin
  with FdmStoritve do
    begin
      { TekocaVrstaStoritve := Kateri; }
      Caption := PrevedenTekst('Storitve');
      PostaviVidnostKolone('Naziv vrste',TekocaVrstaStoritve = VSE_VRSTE);
    end;
  PostaviVidnostKolone('Tuj naziv',false);
  PostaviVidnostKolone('Tuj naziv - rezervacija',false);
  PostaviVidnostKolone('NazivTarife',cbSkupKrit.KeyValue<=0);
//Igor 05.03.2013 >>
  PostaviVidnostKolone('KRITERIJ_ID_1',false);
  PostaviVidnostKolone('KRITERIJ_ID_2',false);
  PostaviVidnostKolone('KRITERIJ_ID_3',false);
  PostaviVidnostKolone('KRITERIJ_ID_4',false);
  case cbSkupKrit.KeyValue of
    1 : PostaviVidnostKolone('KRITERIJ_ID_1',cbSkupKrit.KeyValue>0);
    2 : PostaviVidnostKolone('KRITERIJ_ID_2',cbSkupKrit.KeyValue>0);
    3 : PostaviVidnostKolone('KRITERIJ_ID_3',cbSkupKrit.KeyValue>0);
    4 : PostaviVidnostKolone('KRITERIJ_ID_4',cbSkupKrit.KeyValue>0);
  end;
//Igor 05.03.2013 <<
  PostaviVidnostKolone('NazivKriterija',cbSkupKrit.KeyValue>0);
  grdStoritve.Datasource.Enabled := True;
  if FdmStoritve.TekociSort=0 then
    lblSort.Caption := PrevedenTekst('Naziv')
  else
    lblSort.Caption := PrevedenTekst('Šifra');
  fldSearch.Text := '';
  PreveriInPostaviVrstoStoritve;
end;

procedure TfrmStoritveKriteriji.PreveriInPostaviVrstoStoritve;
begin
  { popravimo kategorijo }
  with FdmStoritve do
    begin
      if not (TekocaVrstaStoritve in FDovoljeneVrsteStoritev) then
        begin
          if VSE_VRSTE in FDovoljeneVrsteStoritev then
            TekocaVrstaStoritve := VSE_VRSTE
          else
            TekocaVrstaStoritve := FIndeksiVrst[0];
        end;
    end;
  PripraviComboVrste;
end;

procedure TfrmStoritveKriteriji.btnCancelClick(Sender: TObject);
begin
  Close;
  grdStoritve.Datasource.Enabled := False;
end;

procedure TfrmStoritveKriteriji.fldSearchChange(Sender: TObject);
begin
  if not FdmStoritve.Search((Sender as TEdit).Text) then
    (Sender as TEdit).Text := '';
end;

procedure TfrmStoritveKriteriji.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in ['a'..'z','A'..'Z','0'..'9','ž','è','š','Ž','Š','È',' '] then
    begin
      fldSearch.Text := fldSearch.Text+AnsiUpperCase(Key);
      fldSearch.SelStart := Length(fldSearch.Text)+1;
      if not FdmStoritve.Search(fldSearch.Text) then
        fldSearch.Text := '';
      Key := #0;
    end
  else if Key = #8 then { del }
    begin
      if fldSearch.Text<>'' then
        begin
          fldSearch.Text := Copy(fldSearch.Text,1,Length(fldSearch.Text)-1);
          if not FdmStoritve.Search(fldSearch.Text) then
            fldSearch.Text := '';
          Key := #0;
        end;
    end;
end;

procedure TfrmStoritveKriteriji.PripraviComboVrste;
var
  i : Integer;
begin
  for i:=0 to cbVrstaStoritve.Items.Count-1 do
    if FIndeksiVrst[i] = FdmStoritve.TekocaVrstaStoritve then
      begin
        cbVrstaStoritve.ItemIndex := i;
        Exit;
      end;
end;

procedure TfrmStoritveKriteriji.NapolniSeznamStoritev;
var
  i : Integer;

procedure Dodaj(const Opis:string;Vrsta:Integer);
begin
  with cbVrstaStoritve do
    begin
      Items.Add(Opis);
      FIndeksiVrst[Items.Count-1] := Vrsta;
    end;
end;

begin
  with cbVrstaStoritve do
    begin
      Clear;
      if VSE_VRSTE in FDovoljeneVrsteStoritev then
        Dodaj('Vse vrste',VSE_VRSTE);
      for i:=1 to dmImena.SteviloVrst do
        if i in FDovoljeneVrsteStoritev then
          Dodaj(dmImena.ImeVrste[i],i);
      if Items.Count=1 then { samo ena }
        Style := csSimple
      else
        Style := csDropDownList;
    end;

  PreveriInPostaviVrstoStoritve;
end;

procedure TfrmStoritveKriteriji.SetDovoljeneVrsteStoritev(const SDS:TMnozicaVrstStoritev);
begin
  if FDovoljeneVrsteStoritev <> SDS then
    begin
      FDovoljeneVrsteStoritev := SDS;
      NapolniSeznamStoritev;
    end;
end;

procedure TfrmStoritveKriteriji.cbVrstaStoritveChange(Sender: TObject);
begin
  FdmStoritve.TekocaVrstaStoritve := FIndeksiVrst[cbVrstaStoritve.ItemIndex];
  if FdmStoritve.TekocaVrstaStoritve=VSE_VRSTE then
    FdmStoritve.TekociSort := 0;
  PripraviPrikaz;
  PoazurirajGumbe;
end;

procedure TfrmStoritveKriteriji.FormCreate(Sender: TObject);
begin
  FdmStoritve := dmStoritve;
  cbSkupKrit.KeyValue := 0;
  grdStoritve.Datasource := FDmStoritve.dsStoritve;
  grdStoritve.Datasource.Enabled := False;
  FdmStoritve.dsStoritve.OnDataChange := StoritveDataChange;
end;

procedure TfrmStoritveKriteriji.Prikaz(const VrsteStoritev:TMnozicaVrstStoritev);
begin
  CheckBox1.Checked := false;
  dmStoritve.PrikaziNeaktivne := false;

  dmStor_kriterij.sqlSkupKriterij.Close;
  dmStor_kriterij.sqlSkupKriterij.Open;
  DovoljeneVrsteStoritev := VrsteStoritev;

  cbSkupKrit.KeyValue := 1;
  dmStoritve.TekociKrit := cbSkupKrit.KeyValue;
  dmStor_kriterij.sqlListaKrit.Close;
  dmStor_kriterij.sqlListaKrit.paramByName('Skup').AsInteger:=dmStoritve.TekociKrit;
  dmStor_kriterij.sqlListaKrit.Open;

  PripraviPrikaz;

  ShowModal;

  dmStor_kriterij.sqlSkupKriterij.Close;
  dmStor_kriterij.sqlListaKrit.Close;
end;

procedure TfrmStoritveKriteriji.btnSpremembaClick(Sender: TObject);
begin
  if not btnSprememba.Enabled then Exit;
  inherited;
  dlgStoritveKriterij.Spreminjanje;
end;

procedure TfrmStoritveKriteriji.PoazurirajGumbe;
var
  Prazno : Boolean;
begin
  Prazno := FdmStoritve.tblStoritve.BOF and
            FdmStoritve.tblStoritve.EOF;
  btnSprememba.Enabled := not Prazno;
end;

procedure TfrmStoritveKriteriji.StoritveDataChange(Sender: TObject; Field: TField);
begin
  PoazurirajGumbe;
end;


procedure TfrmStoritveKriteriji.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      lblSortClick(Sender);
      Key := 0;
      Exit;
    end;
  if (ActiveControl<>fldSearch) and (ActiveControl<>grdStoritve) then Exit;
  case Key of
  VK_ESCAPE:
    begin
      btnCancelClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
      btnSpremembaClick(Sender);
      Key := 0;
    end;
  end;
end;

procedure TfrmStoritveKriteriji.cbSkupKritClick(Sender: TObject);
begin
  FdmStoritve.TekociKrit := cbSkupKrit.KeyValue;
  PostaviVidnostKolone('NazivTarife',cbSkupKrit.KeyValue<=0);
  PostaviVidnostKolone('NazivKriterija',cbSkupKrit.KeyValue>0);

  dmStor_kriterij.sqlListaKrit.Close;
  dmStor_kriterij.sqlListaKrit.paramByName('Skup').AsInteger:=FdmStoritve.TekociKrit;
  dmStor_kriterij.sqlListaKrit.Open;
end;

procedure TfrmStoritveKriteriji.lblSortDblClick(Sender: TObject);
begin
  if FdmStoritve.TekocaVrstaStoritve <> VSE_VRSTE then
    begin
      FdmStoritve.TekociSort := 1-FdmStoritve.TekociSort;
      PripraviPrikaz;
    end;
end;

procedure TfrmStoritveKriteriji.FormShow(Sender: TObject);
begin
  if cbVrstaStoritve.ItemIndex=0 then
    begin
      FdmStoritve.TekociSort := 0;
      PripraviPrikaz;
    end;
end;

procedure TfrmStoritveKriteriji.lblSortClick(Sender: TObject);
begin
  if FdmStoritve.TekocaVrstaStoritve <> VSE_VRSTE then
    begin
      FdmStoritve.TekociSort := 1-FdmStoritve.TekociSort;
      PripraviPrikaz;
    end;
end;

procedure TfrmStoritveKriteriji.btnPrintClick(Sender: TObject);
begin
  {if Application.MessageBox('  Izpis storitev na tiskalnik?   ' ,'Izpis storitev',
                              MB_YESNO+MB_ICONQUESTION)= IDYES then begin}
    dmStoritve.tblStoritve.DisableControls;
    if cbSkupKrit.KeyValue>0 then
      frmQRIzpisStoritev.IzpisStoritev(3)
    else
      frmQRIzpisStoritev.IzpisStoritev(1);
    dmStoritve.tblStoritve.EnableControls;
  {end;}
end;

procedure TfrmStoritveKriteriji.CheckBox1Click(Sender: TObject);
begin
  dmStoritve.PrikaziNeaktivne := CheckBox1.Checked;
  dmStoritve.tblStoritve.Refresh;
end;

end.
