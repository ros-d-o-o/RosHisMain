unit FormRacunFaktura;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  ComCtrls, StdCtrls, ExtCtrls;

type
  TfrmRacunFaktura = class(TForm)
    pnlGlava: TPanel;
    cbObrat: TComboBox;
    btnAutoFakt: TButton;
    StatusBar1: TStatusBar;
    btnRocnoFakt: TButton;
    btnPregledFakt: TButton;
    procedure FormCreate(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure btnRocnoFaktClick(Sender: TObject);
    procedure btnPregledFaktClick(Sender: TObject);
    procedure btnAutoFaktClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRacunFaktura: TfrmRacunFaktura;

implementation

uses
  DataRacunFaktura, DataRec_init, OdjavaGlob, FireDAC.Stan.Error;

{$R *.DFM}

procedure TfrmRacunFaktura.FormCreate(Sender: TObject);
begin
  with cbObrat,dmRacFakt do
    begin
      Items.Clear;
      tblStrMesta.First;
      while not tblStrMesta.EOF do
        begin
          Items.Add(tblStrMesta['NAZIV']);
          tblStrMesta.Next;
        end;
      TekociObrat := dmRec_init.tblRec_initDEF_OBRAT.asInteger;
      ItemIndex := TekociObrat - 1;
    end;
end;

procedure TfrmRacunFaktura.cbObratChange(Sender: TObject);
begin
  dmRacFakt.TekociObrat := cbObrat.ItemIndex+1;
end;

procedure TfrmRacunFaktura.btnPregledFaktClick(Sender: TObject);
begin
  with dmRacFakt do begin
    wstblRacFakt.Refresh;
    ListaRacunFakture.Execute;
  end;
end;

{------------------------------------------------}

procedure ObdelajKopiranjeRacunaVFakturo;
var
  VredPopustov : Double;
  StatusPrenosa : String;
begin
  with dmRacFakt do begin
    if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                        VarArrayOf([tblRacuni_plac['RACUN_ID'],
                                    tblRacuni_plac['RACUN_ZAP']]),[]) then begin
      VredPopustov := tblRacuniVR_PROC_POPUST_1.AsFloat +
                      tblRacuniZNESEK_POPUST_1.AsFloat +
                      tblRacuniVR_PROC_POPUST_2.AsFloat +
                      tblRacuniZNESEK_POPUST_2.AsFloat +
                      tblRacuniVR_PROC_POPUST_3.AsFloat +
                      tblRacuniZNESEK_POPUST_3.AsFloat +
                      tblRacuniVR_PROC_POPUST_4.AsFloat +
                      tblRacuniZNESEK_POPUST_4.AsFloat;

      if (tblRacuniZNESEK_RACUNA.AsFloat - tblRacuniDOLG_RACUNA.AsFloat) =
         tblRacuni_placZNESEK.AsFloat then
        StatusPrenosa := 'D'
      else
        StatusPrenosa := 'N';
    end

    else begin
      VredPopustov := 0;
      StatusPrenosa := 'N';
    end;

    tblRacFakt.Insert;
    tblRacFakt['RACUN_ID'] := tblRacuni_plac['RACUN_ID'];
    tblRacFakt['RACUN_ZAP'] := tblRacuni_plac['RACUN_ZAP'];
    tblRacFakt['OBRAT_ID'] := TekociObrat;
    tblRacFakt['ZNESEK'] := tblRacuni_placZNESEK.Value;
    tblRacFakt['VRED_POPUST'] := VredPopustov;
    tblRacFakt['PARTNER_ID'] := tblRacuni_plac['PARTNER_ID'];
    tblRacFakt['PROVIZIJA'] := tblRacuni_plac['PROVIZIJA'];
    tblRacFakt['STATUS_PRENOS'] := StatusPrenosa;
    tblRacFakt['STATUS_FAKT'] := 'N';
    tblRacFakt['DATUM_PLAC'] := tblRacuni_plac['DATUM_PLAC'];
    try
      tblRacFakt.Post;
    except
      on EFDDBEngineException do tblRacFakt.Cancel;
    end; {try}
  end;
end;

{-----------------------------------------------------------}
procedure TfrmRacunFaktura.btnAutoFaktClick(Sender: TObject);
var
  ZacetniDatum : TDateTime;

  procedure PoisciZacetniDatum;
  begin
    with dmRacFakt do begin
      ZacetniDatum := 0;
      tblRacFakt.IndexFieldNames := 'OBRAT_ID;DATUM_PLAC';
      tblRacFakt.SetRange([TekociObrat],[TekociObrat]);
      tblRacFakt.Last;

      if not tblRacFakt.BOF then
        ZacetniDatum := tblRacFaktDATUM_PLAC.Value;
    end;
  end;

  procedure PrekopirajRacuneVFaktur;
  var
    KoncniDatum : TDateTime;
  begin
    with dmRacFakt do begin
      KoncniDatum := Now;

      tblRacuni_plac.IndexFieldNames := 'OBRAT_ID;DATUM_PLAC;TIP_PLACILO_ID;PARTNER_ID';
      tblRacuni_plac.SetRange([TekociObrat,ZacetniDatum],[TekociObrat,KoncniDatum]);
      tblRacuni_plac.First;

      while (not tblRacuni_plac.EOF) AND
            (tblRacuni_plac['OBRAT_ID'] = TekociObrat) AND
            (tblRacuni_plac['DATUM_PLAC'] >= ZacetniDatum) AND
            (tblRacuni_plac['DATUM_PLAC'] <= KoncniDatum) do begin

        if ((tblRacuni_plac['STATUS'] = 1) OR
            (tblRacuni_plac['STATUS'] = 2)) AND
           (tblRacuni_plac['DATUM_PLAC'] > ZacetniDatum) AND
           (tblRacuni_placPARTNER_ID.Value <> 0) then begin

          ObdelajKopiranjeRacunaVFakturo;
        end;

        tblRacuni_plac.Next;
      end;
      tblRacuni_plac.CancelRange;
    end;
  end;

begin
  if SporociloPotrdi('Priprava raèunov za fakturiranje?') then begin
    PoisciZacetniDatum;

    PrekopirajRacuneVFaktur;
  end;
end;

{--------------------------------------------------------------}
procedure TfrmRacunFaktura.btnRocnoFaktClick(Sender: TObject);
var
  Racun,Zapored,Pozicija : LongInt;
begin
  with dmRacFakt do
    if IzberiRacun(Racun,Zapored,Pozicija) then begin
      if SporociloPotrdi('Priprava raèuna za fakturiranje?') then begin
        if tblRacuni_plac.Locate('RACUN_ID;RACUN_ZAP;POZICIJA',
                                 VarArrayOf([Racun,Zapored,Pozicija]),[]) then begin
          ObdelajKopiranjeRacunaVFakturo;
        end;
      end;
    end;
end;


end.
