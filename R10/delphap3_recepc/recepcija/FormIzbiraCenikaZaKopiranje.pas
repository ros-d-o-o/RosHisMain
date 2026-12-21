unit FormIzbiraCenikaZaKopiranje;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, Buttons, Mask, ExtCtrls, wwdblook, Db, Wwquery, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmIzbiraCenikaZaKopiranje = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    lblPogodba: TLabel;
    Label3: TLabel;
    cbObrat: TComboBox;
    edPogodba: TMaskEdit;
    lbCeniki: TListBox;
    btnKopiranje: TBitBtn;
    BitBtn2: TBitBtn;
    btnIzbiraPogodbe: TSpeedButton;
    btnOK: TBitBtn;
    sqlCeniki: TFDQuery;
    sqlCenikiNAZIV: TStringField;
    sqlCenikiCENIK_ID: TFloatField;
    cbVrstaC: TwwDBLookupCombo;
    procedure btnKopiranjeClick(Sender: TObject);
    procedure cbVrstaChange(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure edPogodbaExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure lbCenikiClick(Sender: TObject);
    procedure lbCenikiDblClick(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure cbVrstaCChange(Sender: TObject);
  private
    { Private declarations }
    TekociObrat : Integer;
    TekocaPogodba : Integer;
    TekociDatum,TekociDatumDo : TDateTime;
    FZaKopiranje : Boolean;

    procedure NapolniSeznamObratov;
    procedure NapolniVrsteCenikov;
    procedure NapolniSeznamCenikov;
    procedure PostaviVidnostPogodbe;
    procedure PostaviTekociDatum;
    procedure PoazurirajGumbe;
  public
    { Public declarations }
    function IzbiraCenika(var Pogodba,Obrat:Integer;var Datum,DatumDo : TDateTime;
                          LahkoSpreminjaObrat,ZaKopiranje:Boolean):Boolean;
    { Pogodba: Stevilka pogodbe na katero se nanasa cenik -
               lahko je tudi IND_CENIK ali SKU_CENIK
      Obrat:   Defolt obrat
      LahkoSpreminjaObrat: False=> obrat je zafiksiran }
  end;

var
  frmIzbiraCenikaZaKopiranje: TfrmIzbiraCenikaZaKopiranje;

implementation

uses
  FormIzbiraCenika, DataCenikOsnova, RecpGlob, DataImena, Global_params;

{$R *.DFM}

procedure TfrmIzbiraCenikaZaKopiranje.cbVrstaCChange(Sender: TObject);
begin
  if sqlCenikiCENIK_ID.AsInteger = MAX_POG_CENIK then
    TekocaPogodba :=  StrToIntDef(Trim(edPogodba.Text),0)
  else
    TekocaPogodba := sqlCenikiCENIK_ID.AsInteger;

  PostaviVidnostPogodbe;
  NapolniSeznamCenikov;
end;

procedure TfrmIzbiraCenikaZaKopiranje.cbVrstaChange(Sender: TObject);
begin
 { if cbVrsta.ItemIndex < cbVrsta.Items.Count - 1 then
    TekocaPogodba := IND_CENIK - cbVrsta.ItemIndex
  else
    TekocaPogodba :=  StrToIntDef(Trim(edPogodba.Text),0);

  PostaviVidnostPogodbe;
  NapolniSeznamCenikov; }
end;

procedure TfrmIzbiraCenikaZaKopiranje.cbObratChange(Sender: TObject);
begin
  TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  NapolniSeznamCenikov;
end;

procedure TfrmIzbiraCenikaZaKopiranje.edPogodbaExit(Sender: TObject);
begin
  TekocaPogodba :=  StrToIntDef(Trim(edPogodba.Text),0);
  NapolniSeznamCenikov;
end;

procedure TfrmIzbiraCenikaZaKopiranje.NapolniSeznamObratov;
begin
  with cbObrat do
    begin
      Items.Assign(frmIzbiraCenika.cbObrat.Items);
      ItemIndex := 0;
      TekociObrat := SifraObrataIzPozicije(0);
    end;
end;

procedure TfrmIzbiraCenikaZaKopiranje.NapolniVrsteCenikov;
var
  i : Integer;
begin
{  with dmImena do begin
    cbVrsta.Items.Clear;
    for i:=0 to SteviloCenikov-1 do
      cbVrsta.Items.Add(ImeCenika[i]);
  end; }
end;

procedure TfrmIzbiraCenikaZaKopiranje.FormCreate(Sender: TObject);
begin
  NapolniSeznamObratov;
  {NapolniVrsteCenikov;
  cbVrsta.ItemIndex := 0;
  cbVrstaChange(Sender);}
  PostaviVidnostPogodbe;
end;

procedure TfrmIzbiraCenikaZaKopiranje.PostaviVidnostPogodbe;
var
  Vidna : Boolean;
begin
  Vidna := sqlCenikiCENIK_ID.AsInteger = MAX_POG_CENIK;
  {Vidna := cbVrsta.ItemIndex = cbVrsta.Items.Count - 1;}
  lblPogodba.Visible := Vidna;
  edPogodba.Visible  := Vidna;
  btnIzbiraPogodbe.Visible := Vidna;
end;

procedure TfrmIzbiraCenikaZaKopiranje.NapolniSeznamCenikov;
var
  Seznam : TSeznamCenikov;
  i : Integer;
begin
  Seznam := TSeznamCenikov.Create(TekocaPogodba,TekociObrat);
  for i:=0 to lbCeniki.Items.Count-1 do
    lbCeniki.Items.Objects[i].Free;
  lbCeniki.Items.Clear;
  for i:=0 to Seznam.Count-1 do
    lbCeniki.Items.AddObject(Seznam[i],Seznam.Objects[i]);
  Seznam.Free;
  { ce je mozno, se postavimo na zadnji cenik }
  if lbCeniki.Items.Count>0 then
    lbCeniki.ItemIndex := lbCeniki.Items.Count-1;
  PoazurirajGumbe;
end;

procedure TfrmIzbiraCenikaZaKopiranje.PoazurirajGumbe;
var
  Omogoceno : Boolean;
begin
  Omogoceno := (lbCeniki.Items.Count>0) and (lbCeniki.ItemIndex>=0);
  btnKopiranje.Enabled := Omogoceno;
  btnOk.Enabled := Omogoceno;
end;

procedure TfrmIzbiraCenikaZaKopiranje.PostaviTekociDatum;
begin
  if lbCeniki.Items.Count>0 then begin
    TekociDatum := TElementSeznamaCenikov(lbCeniki.Items.Objects[lbCeniki.ItemIndex]).Datum;
    TekociDatumDo := TElementSeznamaCenikov(lbCeniki.Items.Objects[lbCeniki.ItemIndex]).DatumDo;
  end
  else begin
    TekociDatum := 0;
    TekociDatumDo := 0;
  end;
end;

procedure TfrmIzbiraCenikaZaKopiranje.btnKopiranjeClick(Sender: TObject);
begin
  if not btnKopiranje.Enabled then Exit;
  ModalResult := mrOk;
end;

procedure TfrmIzbiraCenikaZaKopiranje.btnOKClick(Sender: TObject);
begin
  if not btnOk.Enabled then Exit;
  ModalResult := mrOk;
end;

procedure TfrmIzbiraCenikaZaKopiranje.FormShow(Sender: TObject);
begin
  NapolniSeznamCenikov;
end;

procedure TfrmIzbiraCenikaZaKopiranje.lbCenikiClick(Sender: TObject);
begin
  PoazurirajGumbe;
end;

procedure TfrmIzbiraCenikaZaKopiranje.lbCenikiDblClick(Sender: TObject);
begin
  PoazurirajGumbe;
  if FZaKopiranje then
    btnKopiranjeClick(Sender)
  else
end;

function TfrmIzbiraCenikaZaKopiranje.IzbiraCenika(var Pogodba,Obrat:Integer;
                                                  var Datum,DatumDo : TDateTime;
                                                  LahkoSpreminjaObrat,
                                                  ZaKopiranje:Boolean):Boolean;
{ Pogodba: Stevilka pogodbe na katero se nanasa cenik -
           lahko je tudi IND_CENIK ali SKU_CENIK
  Obrat:   Defolt obrat
  LahkoSpreminjaObrat: False=> obrat je zafiksiran }
begin
  FZaKopiranje := ZaKopiranje;
  btnKopiranje.Visible := ZaKopiranje;
  btnOK.Visible := not ZaKopiranje;
  if ZaKopiranje then
    Caption := 'Izbira cenika za kopiranje'
  else
    Caption := 'Izbira cenika';

  sqlCeniki.Close;
  sqlCeniki.SQL.Text := 'select NAZIV,CENIK_ID from VRSTA_CENIKA '+
                        ' where VRSTA<=2 '+
                        '   and REC_ZDR='+IntToStr(Rec_Zdr_prm)+
                        FilterCenika_prm+
                        ' order by NAZIV ';
  sqlCeniki.Open;

  if Pogodba <= MAX_POG_CENIK then
    sqlCeniki.Locate('CENIK_ID',MAX_POG_CENIK,[])
  else
    sqlCeniki.Locate('CENIK_ID',Pogodba,[]);

  cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;


  {if Pogodba <= MAX_POG_CENIK then
    cbVrsta.ItemIndex := cbVrsta.Items.Count - 1
  else
    cbVrsta.ItemIndex := IND_CENIK - Pogodba;}

  TekocaPogodba := Pogodba;
  edPogodba.Text := IntToStr(TekocaPogodba);
  TekociObrat   := Obrat;
  cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
  if LahkoSpreminjaObrat then
    begin
      cbObrat.Enabled := True;
      {cbObrat.Style := csDropDownList;}
    end
  else
    begin
      cbObrat.Enabled := False;
      {cbObrat.Style := csSimple;}
    end;
  PostaviVidnostPogodbe;
  NapolniSeznamCenikov;
  Result := ShowModal=mrOk;
  if Result then
    begin
      PostaviTekociDatum;
      Pogodba := TekocaPogodba;
      Obrat   := TekociObrat;
      Datum   := TekociDatum;
      DatumDo := TekociDatumDo;
    end;
end;

end.
