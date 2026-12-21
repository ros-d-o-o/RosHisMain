unit FormIzbiraCenikOdbitek;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  Wwquery, StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmIzbiraCenikOdbitek = class(TForm)
    Panel1: TPanel;
    Label3: TLabel;
    cbObrat: TComboBox;
    btnPrikaz: TBitBtn;
    btnKopiranje: TBitBtn;
    btnNoviPrazni: TBitBtn;
    btnBrisanje: TBitBtn;
    sqlDatCenika: TFDQuery;
    DBGrid1: TDBGrid;
    dsDatCenika: TDataSource;
    sqlDatCenikaDAT_VELJ_OD: TDateTimeField;
    sqlDatCenikaVELJA: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPrikazClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnNoviPrazniClick(Sender: TObject);
    procedure btnKopiranjeClick(Sender: TObject);
  private
    { Private declarations }
    PrivilegijOK : boolean;
    procedure NapolniSeznamCenikov;
    procedure PoazurirajGumbe;
    function PrecitajDatum(var Datum:TDateTime):Boolean;
    procedure PrekopirajCenik(Obrat_Iz : Integer; Datum_Iz : TDateTime;
                              Obrat_V : Integer; Datum_V : TDateTime);
  public
    { Public declarations }
    procedure VnosCenika(Obrat:Integer;LahkoSpreminjaObrat:Boolean);
  end;

var
  frmIzbiraCenikOdbitek: TfrmIzbiraCenikOdbitek;

implementation

uses
  RecpGlob, DataCenikOdbitek, FormCenikOdbitek, FormDelam, Global_params, 
  FormCitanjeDatuma, AppGlob, DataSQL, FormIzbiraCenikOdbitekKopiranje, 
  UnitPrevod;

{$R *.DFM}

procedure TfrmIzbiraCenikOdbitek.VnosCenika(Obrat:Integer;LahkoSpreminjaObrat:Boolean);
begin
  dmCenikOdbitek.TekociObrat   := Obrat;
  cbObrat.ItemIndex := PozicijaObrata(dmCenikOdbitek.TekociObrat);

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

  NapolniSeznamCenikov;
  ShowModal;
//  Show;
end;

procedure TfrmIzbiraCenikOdbitek.FormCreate(Sender: TObject);
begin
  with cbObrat do
    begin
      Items.Assign(SeznamObratov);
      ItemIndex := 0;
      dmCenikOdbitek.TekociObrat := SifraObrataIzPozicije(0);
    end;
end;

procedure TfrmIzbiraCenikOdbitek.cbObratChange(Sender: TObject);
begin
  dmCenikOdbitek.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  NapolniSeznamCenikov;
end;

procedure TfrmIzbiraCenikOdbitek.NapolniSeznamCenikov;
begin
  sqlDatCenika.Close;
  sqlDatCenika.paramByName('Obrat').AsInteger:=dmCenikOdbitek.TekociObrat;
  sqlDatCenika.Open;
  sqlDatCenika.Last;

  PoazurirajGumbe;
end;

procedure TfrmIzbiraCenikOdbitek.PoazurirajGumbe;
var
  Omogoceno : Boolean;
begin
  Omogoceno := not (sqlDatCenika.EOF AND sqlDatCenika.BOF);
  btnKopiranje.Enabled := true {Omogoceno};
  btnBrisanje.Enabled := Omogoceno {AND PrivilegijOK};
  btnPrikaz.Enabled := Omogoceno;
end;

procedure TfrmIzbiraCenikOdbitek.FormShow(Sender: TObject);
begin
  if AppGlob.Privilegiji <> '' then begin
    if copy(AppGlob.Privilegiji,1,2) = 'XX' then
      PrivilegijOK := true
    else
      PrivilegijOK := false;
  end
  else
    PrivilegijOK := false;
end;

procedure TfrmIzbiraCenikOdbitek.btnPrikazClick(Sender: TObject);
begin
  if not BtnPrikaz.Enabled then Exit;

  dmCenikOdbitek.TekociDatum := sqlDatCenikaDAT_VELJ_OD.AsDateTime;

  frmCenikOdbitek.Prikaz;

  NapolniSeznamCenikov;
end;

procedure TfrmIzbiraCenikOdbitek.btnBrisanjeClick(Sender: TObject);
begin
  if btnBrisanje.Enabled then begin
    if Application.MessageBox(PChar(PrevedenTekst('Pobrišem izbrani cenik ?')),
                              PChar(PrevedenTekst('Brisanje cenika')),
                              MB_YESNO+MB_ICONQUESTION)= IDYES then
      if Application.MessageBox(PChar(PrevedenTekst('Program bo pobrisal izbrani cenik! Potrdi.   ')),
                                PChar(PrevedenTekst('Brisanje cenika')),
                                MB_YESNO+MB_ICONQUESTION)= IDYES then begin

        dmCenikOdbitek.TekociDatum := sqlDatCenikaDAT_VELJ_OD.AsDateTime;
        if Prevedi_prm then
          frmDelam.Prikaz(PrevedenTekst('Brisanje cijenovnika'))
        else
          frmDelam.Prikaz(PrevedenTekst('Brisanje cenika'));

        dmCenikOdbitek.PobrisiCenik(dmCenikOdbitek.TekociObrat,dmCenikOdbitek.TekociDatum);

        frmDelam.Zapri;
        NapolniSeznamCenikov;
      end;
  end;
end;

function TfrmIzbiraCenikOdbitek.PrecitajDatum(var Datum:TDateTime):Boolean;
var
  Dat : TDateTime;
begin
  Result := False;
  if frmCitanjeDatuma.PrecitajDatum(Dat) then
    if dmCenikOdbitek.DatumZeObstaja(Dat) then
      SplosnaNapaka('Takšen cenik že obstaja !')
    else
      begin
        Datum := Dat;
        Result := True;
      end;
end;

procedure TfrmIzbiraCenikOdbitek.btnNoviPrazniClick(Sender: TObject);
begin
  if PrecitajDatum(dmCenikOdbitek.TekociDatum) then begin
    frmCenikOdbitek.Prikaz;
    NapolniSeznamCenikov;
  end;
end;

procedure TfrmIzbiraCenikOdbitek.PrekopirajCenik(Obrat_Iz : Integer; Datum_Iz : TDateTime;
                                                 Obrat_V : Integer; Datum_V : TDateTime);
begin
  try
    dmSQL.Exec('INSERT INTO CENIK_ODBITEK ( '+
                 'select '+IntToStr(Obrat_V)+','+FormatSQLDate(Datum_V)+
                      ',VRSTA_STORITVE,STORITEV_ID,VALUTA_ID,CENA1,CENA2 '+
                  'from CENIK_ODBITEK '+
                 'where OBRAT_ID='+IntToStr(Obrat_Iz) +
                  ' and DAT_VELJ_OD='+FormatSQLDate(Datum_Iz) + ')', 'dbRecepc');
  except
  end;
end;

procedure TfrmIzbiraCenikOdbitek.btnKopiranjeClick(Sender: TObject);
var
  IzbraniObrat : Integer;
  IzbraniDatum : TDateTime;
  Tekst : string;
begin
  IzbraniObrat   := dmCenikOdbitek.TekociObrat;
  dmCenikOdbitek.TekociDatum := sqlDatCenikaDAT_VELJ_OD.AsDateTime;
  IzbraniDatum   := dmCenikOdbitek.TekociDatum;
  if Prevedi_prm then
    Tekst := 'Program èe prenjeti odabrani cijenovnik u novi cijenovnik. POTVRDI.  '
  else
    Tekst := 'Program bo prenesel izbrani cenik v novi cenik. Potrdi.  ';

  if frmIzbiraCenikOdbitekKopiranje.IzbiraCenika(IzbraniObrat,IzbraniDatum,True) then
    if PrecitajDatum(dmCenikOdbitek.TekociDatum) then
      if Application.MessageBox(PChar(PrevedenTekst(Tekst)),
                                PChar(PrevedenTekst('Kopiranje cenika')),
                                MB_YESNO+MB_ICONQUESTION)= IDYES then begin

        if Prevedi_prm then
          frmDelam.Prikaz(PrevedenTekst('Kopiranje cijenovnika'))
        else
          frmDelam.Prikaz(PrevedenTekst('Kopiranje cenika'));

        PrekopirajCenik(IzbraniObrat,IzbraniDatum, dmCenikOdbitek.TekociObrat,dmCenikOdbitek.TekociDatum);

        frmDelam.Zapri;

        frmCenikOdbitek.Prikaz;

        NapolniSeznamCenikov;
      end;
end;

end.
