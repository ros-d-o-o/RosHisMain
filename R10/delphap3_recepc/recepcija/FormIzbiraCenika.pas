unit FormIzbiraCenika;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, Buttons, Mask, ComCtrls, ExtCtrls, DB, wwdblook, Wwquery, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmIzbiraCenika = class(TForm)
    lbCeniki: TListBox;
    Panel1: TPanel;
    StatusBar1: TStatusBar;
    cbObrat: TComboBox;
    Label1: TLabel;
    lblPogodba: TLabel;
    Label3: TLabel;
    edPogodba: TMaskEdit;
    btnNoviPrazni: TBitBtn;
    btnNoviIzStoritev: TBitBtn;
    btnKopiranje: TBitBtn;
    btnBrisanje: TBitBtn;
    btnPrikaz: TBitBtn;
    btnTiskaj_C: TBitBtn;
    btnTiskaj_B: TBitBtn;
    cbVrstaC: TwwDBLookupCombo;
    sqlCeniki: TFDQuery;
    sqlCenikiNAZIV: TStringField;
    sqlCenikiCENIK_ID: TFloatField;
    btnTiskaj_SS: TBitBtn;
    btnRazbij: TBitBtn;
    procedure cbVrstaChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure edPogodbaExit(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnNoviPrazniClick(Sender: TObject);
    procedure btnNoviIzStoritevClick(Sender: TObject);
    procedure btnKopiranjeClick(Sender: TObject);
    procedure btnPrikazClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure lbCenikiClick(Sender: TObject);
    procedure lbCenikiDblClick(Sender: TObject);
    procedure btnTiskaj_CClick(Sender: TObject);
    procedure btnTiskaj_BClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure cbVrstaCChange(Sender: TObject);
    procedure btnTiskaj_SSClick(Sender: TObject);
    procedure btnRazbijClick(Sender: TObject);
  private
    { Private declarations }
    TekociObrat : Integer;
    TekocaPogodba : Integer;
    TekociDatum,TekociDatumDo : TDateTime;
    PrivilegijOK : boolean;

    procedure NapolniSeznamObratov;
    procedure NapolniVrsteCenikov;
    procedure NapolniSeznamCenikov;
    procedure PostaviVidnostPogodbe;
    procedure PostaviTekociDatum;
    procedure PrikazCenika(Novi:Boolean);
    procedure PoazurirajGumbe;
    function  DatumZeObstaja(Datum:TDateTime):Boolean;
    function  DatumSePrekriva(Datum:TDateTime):Boolean;
    function  PrecitajDatum(var Datum:TDateTime):Boolean;
  public
    { Public declarations }
    procedure VnosCenika(Pogodba:Integer;Obrat:Integer;LahkoSpreminjaObrat:Boolean);
    { Pogodba: Stevilka pogodbe na katero se nanasa cenik -
               lahko je tudi IND_CENIK ali SKU_CENIK
      Obrat:   Defolt obrat
      LahkoSpreminjaObrat: False=> obrat je zafiksiran }
  end;

var
  frmIzbiraCenika: TfrmIzbiraCenika;

implementation

uses
  DataCenik, {;{, FormC}

{$R *.DFM}

procedure TfrmIzbiraCenika.cbVrstaCChange(Sender: TObject);
begin
  TekocaPogodba := sqlCenikiCENIK_ID.AsInteger;

  PostaviVidnostPogodbe;
  NapolniSeznamCenikov;
end;

procedure TfrmIzbiraCenika.cbVrstaChange(Sender: TObject);
begin
{  TekocaPogodba := IND_CENIK - cbVrsta.ItemIndex;

 { if cbVrsta.ItemIndex < cbVrsta.Items.Count - 1 then
    TekocaPogodba := IND_CENIK - cbVrsta.ItemIndex
  else
    TekocaPogodba :=  StrToIntDef(Trim(edPogodba.Text),0); }

 { case cbVrsta.ItemIndex of
  0 : TekocaPogodba := IND_CENIK;
  1 : TekocaPogodba := SKU_CENIK;
  2 : TekocaPogodba := SK1_CENIK;
  else
    TekocaPogodba :=  StrToIntDef(Trim(edPogodba.Text),0);
  end;  }
 { PostaviVidnostPogodbe;
  NapolniSeznamCenikov; }
end;

procedure TfrmIzbiraCenika.cbObratChange(Sender: TObject);
begin
  TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  NapolniSeznamCenikov;
end;

procedure TfrmIzbiraCenika.edPogodbaExit(Sender: TObject);
begin
  TekocaPogodba :=  StrToIntDef(Trim(edPogodba.Text),0);
  NapolniSeznamCenikov;
end;

procedure TfrmIzbiraCenika.NapolniSeznamObratov;
begin
  with cbObrat do
    begin
      Items.Assign(SeznamObratov);
      ItemIndex := 0;
      TekociObrat := SifraObrataIzPozicije(0);
    end;
end;

procedure TfrmIzbiraCenika.NapolniVrsteCenikov;
var
  i : Integer;
begin
{  with dmImena do begin
    cbVrsta.Items.Clear;
    for i:=0 to SteviloCenikov-2 do
      cbVrsta.Items.Add(ImeCenika[i]);
  end; }
end;

procedure TfrmIzbiraCenika.FormCreate(Sender: TObject);
begin
  NapolniSeznamObratov;
{  NapolniVrsteCenikov;
  cbVrsta.ItemIndex := 0;
  cbVrstaChange(Sender); }
  PostaviVidnostPogodbe;
end;

procedure TfrmIzbiraCenika.PostaviVidnostPogodbe;
var
  Vidna : Boolean;
begin
  Vidna := false;
  lblPogodba.Visible := Vidna;
  edPogodba.Visible  := Vidna;
end;

procedure TfrmIzbiraCenika.NapolniSeznamCenikov;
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

procedure TfrmIzbiraCenika.PoazurirajGumbe;
var
  Omogoceno : Boolean;
begin
  Omogoceno := (lbCeniki.Items.Count>0) and (lbCeniki.ItemIndex>=0);
  btnPrikaz.Enabled := Omogoceno AND Glob_cenik_Prikaz;
  btnKopiranje.Enabled := Glob_cenik_Kopi;
  btnTiskaj_C.Enabled := Omogoceno AND Glob_cenik_Print;
  btnTiskaj_B.Enabled := Omogoceno AND Glob_cenik_Print;
  btnTiskaj_SS.Enabled := Omogoceno AND Glob_cenik_Print;
  btnNoviPrazni.Enabled := Glob_cenik_Novi;
  btnNoviIzStoritev.Enabled := (UpperCase(AppGlob.UporabniskoIme) = 'ROS');
  btnBrisanje.Enabled := Omogoceno AND PrivilegijOK AND Glob_cenik_Bris;
  btnRazbij.Visible := Glob_RazbijTermine;
  btnRazbij.Enabled := Glob_RazbijTermine;
end;

procedure TfrmIzbiraCenika.PostaviTekociDatum;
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

procedure TfrmIzbiraCenika.btnRazbijClick(Sender: TObject);
begin
  if btnRazbij.Enabled then begin
    if Application.MessageBox(PChar(PrevedenTekst('Program bo rezdelil cenik po terminih za VSE obrate !')),
                              PChar(PrevedenTekst('Priprava cenikov po terminih')),
                              MB_YESNO+MB_ICONQUESTION)= IDYES then
      if Application.MessageBox(PChar(PrevedenTekst('Potrdi operacijo   ')),
                                PChar(PrevedenTekst('Priprava cenikov po terminih')),
                                MB_YESNO+MB_ICONQUESTION)= IDYES then begin
        frmDelam.Prikaz(PrevedenTekst('Priprava cenikov po terminih'));

        dmCenik.RazdeliPoTerminih(TekocaPogodba);

        frmDelam.Zapri;
        NapolniSeznamCenikov;
      end;
  end;
end;

procedure TfrmIzbiraCenika.btnBrisanjeClick(Sender: TObject);
begin
  if btnBrisanje.Enabled then begin
    if Application.MessageBox(PChar(PrevedenTekst('Pobrišem izbrani cenik ?')),
                              PChar(PrevedenTekst('Brisanje cenika')),
                              MB_YESNO+MB_ICONQUESTION)= IDYES then
      if Application.MessageBox(PChar(PrevedenTekst('Program bo pobrisal izbrani cenik! Potrdi.   ')),
                                PChar(PrevedenTekst('Brisanje cenika')),
                                MB_YESNO+MB_ICONQUESTION)= IDYES then
        begin
          PostaviTekociDatum;
          if Prevedi_prm then
            frmDelam.Prikaz(PrevedenTekst('Brisanje cijenovnika'))
          else
            frmDelam.Prikaz(PrevedenTekst('Brisanje cenika'));
          dmCenik.PobrisiCenik(TekocaPogodba,TekociObrat,TekociDatum);
          frmDelam.Zapri;
          NapolniSeznamCenikov;
        end;
  end;
end;

procedure TfrmIzbiraCenika.btnNoviPrazniClick(Sender: TObject);
begin
  if PrecitajDatum(TekociDatum) then
    PrikazCenika(True);
end;

function TfrmIzbiraCenika.PrecitajDatum(var Datum:TDateTime):Boolean;
var
  Dat : TDateTime;
begin
  Result := False;
  if frmCitanjeDatuma.PrecitajDatum(Dat) then
    if DatumZeObstaja(Dat) then
      SplosnaNapaka('Takšen cenik že obstaja !')
    else if DatumSePrekriva(Dat) then begin
      if MessageDlg(PrevedenTekst('Cenik se prekriva z obstojeèim ! NADALJUJEM ? '), mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
        Datum := Dat;
        Result := True;
      end;
    end
    else
      begin
        Datum := Dat;
        Result := True;
      end;
end;

procedure TfrmIzbiraCenika.btnNoviIzStoritevClick(Sender: TObject);
var
  Tekst : string;
begin
  if Prevedi_prm then
    Tekst := 'Program èe prenjeti šifrant usluga u novi cijenovnik. POTVRDI.  '
  else
    Tekst := 'Program bo prenesel šifrant storitev v izbrani cenik. Potrdi.   ';

  if PrecitajDatum(TekociDatum) then
    if Application.MessageBox(PChar(PrevedenTekst(Tekst)),
                              PChar(PrevedenTekst('Kopiranje storitev')),
                              MB_YESNO+MB_ICONQUESTION)= IDYES then begin
      if Prevedi_prm then
        frmDelam.Prikaz(PrevedenTekst('Kopiranje cijenovnika'))
      else
        frmDelam.Prikaz(PrevedenTekst('Kopiranje cenika'));
      dmCenik.KopirajStoritve(TekocaPogodba,TekociObrat,TekociDatum,0);
      frmDelam.Zapri;
      PrikazCenika(True);
    end;
end;

procedure TfrmIzbiraCenika.btnKopiranjeClick(Sender: TObject);
var
  IzbranaPogodba,IzbraniObrat : Integer;
  IzbraniDatum,IzbraniDatumDo,NoviDatum : TDateTime;
  Tekst : string;
begin
(*
  PostaviTekociDatum;
  if PrecitajDatum(NoviDatum) then
    begin
      dmCenik.KopirajCenik(TekocaPogodba,TekociObrat,TekociDatum,
                           TekocaPogodba,TekociObrat,NoviDatum);
      TekociDatum := NoviDatum;
      PrikazCenika(True);
    end;
*)
  IzbranaPogodba := TekocaPogodba;
  IzbraniObrat   := TekociObrat;
  if Prevedi_prm then
    Tekst := 'Program èe prenjeti odabrani cijenovnik u novi cijenovnik. POTVRDI.  '
  else
    Tekst := 'Program bo prenesel izbrani cenik v novi cenik. Potrdi.  ';

  if frmIzbiraCenikaZaKopiranje.IzbiraCenika(IzbranaPogodba,IzbraniObrat,IzbraniDatum,IzbraniDatumDo,True,True) then
    if PrecitajDatum(NoviDatum) then
      if Application.MessageBox(PChar(PrevedenTekst(Tekst)),
                                PChar(PrevedenTekst('Kopiranje cenika')),
                                MB_YESNO+MB_ICONQUESTION)= IDYES then begin

        if Prevedi_prm then
          frmDelam.Prikaz(PrevedenTekst('Kopiranje cijenovnika'))
        else
          frmDelam.Prikaz(PrevedenTekst('Kopiranje cenika'));
        dmCenik.KopirajCenik(IzbranaPogodba,IzbraniObrat,IzbraniDatum,
                             TekocaPogodba,TekociObrat,NoviDatum,IzbraniDatumDo);
        TekociDatum := NoviDatum;
        TekociDatumDo := IzbraniDatumDo;
        frmDelam.Zapri;
        PrikazCenika(True);
      end;
end;

procedure TfrmIzbiraCenika.btnPrikazClick(Sender: TObject);
begin
  if not BtnPrikaz.Enabled then Exit;
  PostaviTekociDatum;
  PrikazCenika(False);
end;

procedure TfrmIzbiraCenika.PrikazCenika(Novi:Boolean);
begin
  dmCenik.NastaviRange(TekocaPogodba,tekociObrat,TekociDatum,TekociDatumDo,VSE_VRSTE);
  if Recepc_Zdrav_prm='Z' then
    frmCenikOsnova.Prikaz([7],7)
  else if Recepc_Zdrav_prm='Z2' then
    frmCenikOsnova.Prikaz([6,7],VSE_VRSTE)
  else if Recepc_Zdrav_prm='W2' then
    frmCenikOsnova.Prikaz([11,12],VSE_VRSTE)
  else if Recepc_Zdrav_prm='ZW' then
    frmCenikOsnova.Prikaz([6,7,11,12],VSE_VRSTE)
  else
    frmCenikOsnova.Prikaz([0..VSE_VRSTE],VSE_VRSTE);

 { NapolniSeznamCenikov; }
end;

procedure TfrmIzbiraCenika.FormShow(Sender: TObject);
begin
 { NapolniSeznamCenikov; }
  if AppGlob.Privilegiji <> '' then begin
    if copy(AppGlob.Privilegiji,1,2) = 'XX' then
      PrivilegijOK := true
    else
      PrivilegijOK := false;
  end
  else
    PrivilegijOK := false;
end;

procedure TfrmIzbiraCenika.lbCenikiClick(Sender: TObject);
begin
  PoazurirajGumbe;
end;

procedure TfrmIzbiraCenika.lbCenikiDblClick(Sender: TObject);
begin
  PoazurirajGumbe;
  btnPrikazClick(Sender);
end;

function TfrmIzbiraCenika.DatumZeObstaja(Datum:TDateTime):Boolean;
var
  i : Integer;
begin
  Result := False;
  for i:=0 to lbCeniki.Items.Count-1 do
    if TElementSeznamaCenikov(lbCeniki.Items.Objects[i]).Datum=Datum then
      begin
        Result := True;
        Break;
      end;
end;


function TfrmIzbiraCenika.DatumSePrekriva(Datum:TDateTime):Boolean;
var
  i : Integer;
begin
  Result := False;
  for i:=0 to lbCeniki.Items.Count-1 do
    if (TekocaPogodba < 999998) AND
       (TElementSeznamaCenikov(lbCeniki.Items.Objects[i]).Datum<=Datum) AND
       (TElementSeznamaCenikov(lbCeniki.Items.Objects[i]).DatumDo>=Datum) then
      begin
        Result := True;
        Break;
      end;
end;


procedure TfrmIzbiraCenika.VnosCenika(Pogodba:Integer;Obrat:Integer;LahkoSpreminjaObrat:Boolean);
{ Pogodba: Stevilka pogodbe na katero se nanasa cenik -
           lahko je tudi IND_CENIK ali SKU_CENIK
  Obrat:   Defolt obrat
  LahkoSpreminjaObrat: False=> obrat je zafiksiran }
begin
  sqlCeniki.Close;
  if Pogodba = IND_CENIK then
    sqlCeniki.SQL.Text := 'select NAZIV,CENIK_ID from VRSTA_CENIKA '+
                          ' where VRSTA=0 '+
                          '   and REC_ZDR='+IntToStr(Rec_Zdr_prm)+
                          FilterCenika_prm+
                          ' order by NAZIV '
  else
    sqlCeniki.SQL.Text := 'select NAZIV,CENIK_ID from VRSTA_CENIKA '+
                          ' where VRSTA=1 '+
                          '   and REC_ZDR='+IntToStr(Rec_Zdr_prm)+
                          FilterCenika_prm+
                          ' order by NAZIV ';
  sqlCeniki.Open;
  sqlCeniki.Locate('CENIK_ID',Pogodba,[]);
  cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;


{  cbVrsta.ItemIndex := IND_CENIK - Pogodba;
  if Pogodba = IND_CENIK then
    cbVrsta.Enabled := False
  else
    cbVrsta.Enabled := True; }

  TekocaPogodba := Pogodba;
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

  try
    ActiveControl := btnPrikaz;
  except
  end;

  Show;
end;

procedure TfrmIzbiraCenika.btnTiskaj_CClick(Sender: TObject);
var
  Tekst : string;
begin
  if Prevedi_prm then
    Tekst := 'Izpis cijenovnika na štampaè?'
  else
    Tekst := 'Izpis cenika na tiskalnik?';

  if Application.MessageBox(PChar(PrevedenTekst(Tekst)) ,
                            PChar(PrevedenTekst('Izpis cenika')),
                              MB_YESNO+MB_ICONQUESTION)= IDYES then begin
    PostaviTekociDatum;
    frmQRIzpisCenik.IzpisCenika(TekocaPogodba,TekociObrat,TekociDatum,0);
  end;
end;

procedure TfrmIzbiraCenika.btnTiskaj_BClick(Sender: TObject);
var
  Tekst : string;
begin
  if Prevedi_prm then
    Tekst := 'Izpis cijenovnika na štampaè?'
  else
    Tekst := 'Izpis cenika na tiskalnik?';

  if Application.MessageBox(PChar(PrevedenTekst(Tekst)) ,
                            PChar(PrevedenTekst('Izpis cenika')),
                              MB_YESNO+MB_ICONQUESTION)= IDYES then begin
    PostaviTekociDatum;
    frmQRIzpisCenik.IzpisCenika(TekocaPogodba,TekociObrat,TekociDatum,1);
  end;
end;

procedure TfrmIzbiraCenika.FormActivate(Sender: TObject);
begin
  NapolniSeznamCenikov;
end;

procedure TfrmIzbiraCenika.btnTiskaj_SSClick(Sender: TObject);
var
  Tekst : string;
begin
  if Prevedi_prm then
    Tekst := 'Izpis cijenovnika na štampaè?'
  else
    Tekst := 'Izpis cenika na tiskalnik?';

  if Application.MessageBox(PChar(PrevedenTekst(Tekst)) ,
                            PChar(PrevedenTekst('Izpis cenika')),
                              MB_YESNO+MB_ICONQUESTION)= IDYES then begin
    PostaviTekociDatum;
    frmQRIzpisCenik.IzpisCenika(TekocaPogodba,TekociObrat,TekociDatum,2);
  end;
end;

end.
