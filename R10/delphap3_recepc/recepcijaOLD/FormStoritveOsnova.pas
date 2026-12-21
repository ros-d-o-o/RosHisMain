unit FormStoritveOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, ExtCtrls, ComCtrls, StdCtrls, Buttons, DataStoritve,DB,
  DBGrids, DataStoritveOsnova, DBCtrls,Variants;

type
  TfrmStoritveOsnova = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    grdStoritve: TDBGrid;
    fldSearch: TEdit;
    Panel3: TPanel;
    cbVrstaStoritve: TComboBox;
    cbJS: TDBLookupComboBox;
    Label1: TLabel;
    JS: TLabel;
    btnNovi: TSpeedButton;
    btnSprememba: TSpeedButton;
    btnBrisanje: TSpeedButton;
    btnTujNaziv: TSpeedButton;
    lblSort: TLabel;
    btnPrint: TSpeedButton;
    CheckBox1: TCheckBox;
    procedure btnCancelClick(Sender: TObject);
    procedure fldSearchChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure cbVrstaStoritveChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnNoviClick(Sender: TObject);
    procedure btnSpremembaClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbJSClick(Sender: TObject);
    procedure btnTujNazivClick(Sender: TObject);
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
    function IzbiraStoritve(const DovoljeneVrste:TMnozicaVrstStoritev;
                            DefoltVrsta:Integer;
                            var Vrsta,Sifra:Integer):Boolean;

    property DovoljeneVrsteStoritev : TMnozicaVrstStoritev
       read FDovoljeneVrsteStoritev write SetDovoljeneVrsteStoritev;
  end;

var
  frmStoritveOsnova  : TfrmStoritveOsnova;

implementation

uses DialogStoritveOsnova, FinGlob, DataImena, DataStoritveZaIzbiro,
  FormStoritveZaIzbiro, DialogStoritve, DataJezikovneSkupine, DataNazivi,
  FormTujNaziv, FormIzpisStoritev, DataStor_kriterij, UnitPrevod;

{$R *.DFM}

procedure TfrmStoritveOsnova.PostaviVidnostKolone(const Ime:string;Vidna:Boolean);
begin
  FdmStoritve.tblStoritve.FieldByName(Ime).Visible := Vidna;
end;

procedure TfrmStoritveOsnova.PripraviPrikaz{(Kateri:Integer)};

begin
  with FdmStoritve do
    begin
      { TekocaVrstaStoritve := Kateri; }
      Caption := 'Storitve';
      PostaviVidnostKolone('Naziv vrste',TekocaVrstaStoritve = VSE_VRSTE);
    end;
  PostaviVidnostKolone('Tuj naziv',cbJS.KeyValue>1);
  PostaviVidnostKolone('Tuj naziv - rezervacija',cbJS.KeyValue>1);
  PostaviVidnostKolone('NazivTarife',cbJS.KeyValue<=1);
  PostaviVidnostKolone('NazivKriterija',false);
  grdStoritve.Datasource.Enabled := True;
  if FdmStoritve.TekociSort=0 then
    lblSort.Caption := PrevedenTekst('Naziv')
  else
    lblSort.Caption := PrevedenTekst('Šifra');
  fldSearch.Text := '';
  PreveriInPostaviVrstoStoritve;
end;

procedure TfrmStoritveOsnova.PreveriInPostaviVrstoStoritve;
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

procedure TfrmStoritveOsnova.btnCancelClick(Sender: TObject);
begin
  Close;
  grdStoritve.Datasource.Enabled := False;
end;

procedure TfrmStoritveOsnova.fldSearchChange(Sender: TObject);
begin
  if not FdmStoritve.Search((Sender as TEdit).Text) then
    (Sender as TEdit).Text := '';
end;

procedure TfrmStoritveOsnova.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfrmStoritveOsnova.PripraviComboVrste;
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

procedure TfrmStoritveOsnova.NapolniSeznamStoritev;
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
        Dodaj(PrevedenTekst('Vse vrste'),VSE_VRSTE);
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

procedure TfrmStoritveOsnova.SetDovoljeneVrsteStoritev(const SDS:TMnozicaVrstStoritev);
begin
  if FDovoljeneVrsteStoritev <> SDS then
    begin
      FDovoljeneVrsteStoritev := SDS;
      NapolniSeznamStoritev;
    end;
end;

procedure TfrmStoritveOsnova.cbVrstaStoritveChange(Sender: TObject);
begin
  FdmStoritve.TekocaVrstaStoritve := FIndeksiVrst[cbVrstaStoritve.ItemIndex];
  if FdmStoritve.TekocaVrstaStoritve=VSE_VRSTE then
    FdmStoritve.TekociSort := 0;
  PripraviPrikaz;
  PoazurirajGumbe;
end;

procedure TfrmStoritveOsnova.FormCreate(Sender: TObject);
begin
  if Self is TfrmStoritveZaIzbiro then
    begin
      FdmStoritve := dmStoritveZaIzbiro;
      btnNovi.Visible := False;
      btnSprememba.Visible := False;
      btnBrisanje.Visible := False;
      btnTujNaziv.Visible := False;
      btnPrint.Visible := False;
      CheckBox1.Visible := False;
    end
  else
    FdmStoritve := dmStoritve;
  cbJS.KeyValue := 0;
  grdStoritve.Datasource := FDmStoritve.dsStoritve;
  grdStoritve.Datasource.Enabled := False;
  FdmStoritve.dsStoritve.OnDataChange := StoritveDataChange;
end;

procedure TfrmStoritveOsnova.Prikaz(const VrsteStoritev:TMnozicaVrstStoritev);
begin
  DovoljeneVrsteStoritev := VrsteStoritev;

  dmStoritve.TekociKrit := 1;
  dmStor_kriterij.sqlListaKrit.Close;
  dmStor_kriterij.sqlListaKrit.paramByName('Skup').AsInteger:=dmStoritve.TekociKrit;
  dmStor_kriterij.sqlListaKrit.Open;

  PripraviPrikaz;
  Show;
end;

procedure TfrmStoritveOsnova.btnNoviClick(Sender: TObject);
begin
  inherited;
  dlgStoritve.Dodajanje;
end;

procedure TfrmStoritveOsnova.btnSpremembaClick(Sender: TObject);
begin
  if not btnSprememba.Enabled then Exit;
  inherited;
  dlgStoritve.Spreminjanje;
end;

procedure TfrmStoritveOsnova.btnBrisanjeClick(Sender: TObject);
begin
  if not btnBrisanje.Enabled then Exit;
(*
  if FdmStoritve.TekocaStoritevJeVCeniku then
    begin
      SplosnaNapaka('Storitev je uporabljena v ceniku in je ni možno brisati !');
      Exit;
    end;
*)
  inherited;
  SplosnoBrisanje(FdmStoritve.tblStoritve,'Brišem tekoèo storitev ?');
end;

procedure TfrmStoritveOsnova.PoazurirajGumbe;
var
  Prazno : Boolean;
begin
  Prazno := FdmStoritve.tblStoritve.BOF and
            FdmStoritve.tblStoritve.EOF;
  btnSprememba.Enabled := not Prazno;
  btnBrisanje.Enabled := not Prazno;
  btnTujNaziv.Enabled := not Prazno and (cbJS.KeyValue>1);
end;

procedure TfrmStoritveOsnova.StoritveDataChange(Sender: TObject; Field: TField);
begin
  PoazurirajGumbe;
end;


procedure TfrmStoritveOsnova.FormKeyDown(Sender: TObject; var Key: Word;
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
  VK_INSERT:
    begin
      btnNoviClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      btnBrisanjeClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
      if cbJS.KeyValue>1 then
        btnTujNazivClick(Sender)
      else
        btnSpremembaClick(Sender);

      Key := 0;
    end;
  end;
end;

function TfrmStoritveOsnova.IzbiraStoritve(const DovoljeneVrste:TMnozicaVrstStoritev;
                                           DefoltVrsta:Integer;
                                           var Vrsta,Sifra:Integer):Boolean;
begin
  Vrsta := -1;
  Sifra := -1;
  dmStoritveZaIzbiro.TekocaVrstaStoritve := DefoltVrsta;
  DovoljeneVrsteStoritev := DovoljeneVrste;
  PripraviPrikaz;
  dmStoritveZaIzbiro.tblStoritve.Refresh;
  Result := ShowModal=mrOk;
  if Result then
    begin
      Vrsta := dmStoritveZaIzbiro.tblStoritve['VRSTA_STORITVE'];
      Sifra := dmStoritveZaIzbiro.tblStoritve['STORITEV_ID'];
    end;
end;

procedure TfrmStoritveOsnova.cbJSClick(Sender: TObject);
begin
  FdmStoritve.TekocaJS := cbJS.KeyValue;
  PostaviVidnostKolone('Tuj naziv',cbJS.KeyValue>1);
  PostaviVidnostKolone('Tuj naziv - rezervacija',cbJS.KeyValue>1);
  PostaviVidnostKolone('NazivTarife',cbJS.KeyValue<=1);
end;

procedure TfrmStoritveOsnova.btnTujNazivClick(Sender: TObject);
begin
  with FdmStoritve do
    if not dmNazivi.tblNazivi.Locate('JEZIKOVNA_SKUPINA;VRSTA_STORITVE;STORITEV_ID',
         VarArrayOf([TekocaJS,tblStoritve['VRSTA_STORITVE'],tblStoritve['STORITEV_ID']]),[]) then
  frmTujNaziv.Dodajanje
else
  frmTujNaziv.Spreminjanje;
end;

procedure TfrmStoritveOsnova.lblSortDblClick(Sender: TObject);
begin
  if FdmStoritve.TekocaVrstaStoritve <> VSE_VRSTE then
    begin
      FdmStoritve.TekociSort := 1-FdmStoritve.TekociSort;
      PripraviPrikaz;
    end;
end;

procedure TfrmStoritveOsnova.FormShow(Sender: TObject);
begin
  CheckBox1.Checked := false;
  dmStoritve.PrikaziNeaktivne := false;

  if cbVrstaStoritve.ItemIndex=0 then
    begin
      FdmStoritve.TekociSort := 0;
      PripraviPrikaz;
    end;
end;

procedure TfrmStoritveOsnova.lblSortClick(Sender: TObject);
begin
  if FdmStoritve.TekocaVrstaStoritve <> VSE_VRSTE then
    begin
      FdmStoritve.TekociSort := 1-FdmStoritve.TekociSort;
      PripraviPrikaz;
    end;
end;

procedure TfrmStoritveOsnova.btnPrintClick(Sender: TObject);
begin
  {if Application.MessageBox('  Izpis storitev na tiskalnik?   ' ,'Izpis storitev',
                              MB_YESNO+MB_ICONQUESTION)= IDYES then begin}
    dmStoritve.tblStoritve.DisableControls;
    if cbJS.KeyValue>1 then
      frmQRIzpisStoritev.IzpisStoritev(2)
    else
      frmQRIzpisStoritev.IzpisStoritev(1);
    dmStoritve.tblStoritve.EnableControls;
  {end;}
end;

procedure TfrmStoritveOsnova.CheckBox1Click(Sender: TObject);
begin
  dmStoritve.PrikaziNeaktivne := CheckBox1.Checked;
  dmStoritve.tblStoritve.Refresh;
end;

end.
