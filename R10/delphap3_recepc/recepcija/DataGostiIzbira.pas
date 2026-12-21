unit DataGostiIzbira;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, wwidlg, wwDialog;

type
  TdmGostiIzbira = class(TDataModule)
    procedure dmGostiIzbiraCreate(Sender: TObject);
    procedure ListaGostovInitDialog(Dialog: TwwLookupDlg);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure PrikazVsebineGosta(Gost : double);
  end;

var
  dmGostiIzbira: TdmGostiIzbira;

implementation

uses
  DialogGosti, DataGosti, UnitListeREC, Globals, DialogDodatneStoritve, 
  Global_params, UnitPrevod;

{$R *.DFM}

procedure TdmGostiIzbira.dmGostiIzbiraCreate(Sender: TObject);
begin
  {if (Recepcija_prm <> 'HIT') AND (Recepcija_prm <> 'CATEZ') then
    tblGostiIzbira.Open; {HIT !!!}
end;

procedure TdmGostiIzbira.PrikazVsebineGosta(Gost : double);
var Obrat_save,Obrat:integer;
    st_gosta : double;
begin
  try
    if DlgDodatneStoritve = nil then begin
       DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
       Prevedi_formo(11, DlgDodatneStoritve);
    end;

    Obrat_save := TekociObrat;
    if Recepcija_prm='HIT' then
      Obrat := TekociObrat
    else
      Obrat := 0;
    st_gosta := Gost;
    if ListaPrijavGosta(Obrat,st_gosta,Tekocaprijava,TekociObrat) then begin
      {TekocaValuta:=VodilnaValuta_prm;
      DatumCenika  := DatumAktualnegaCenika(TekociObrat);}
      DlgDodatneStoritve.IzpisDodatnih:=False;
      DlgDodatneStoritve.Showmodal;
    end;
    TekociObrat := Obrat_save;

  finally
    DlgDodatneStoritve.Free;
    DlgDodatneStoritve:=Nil;
  end;
end;


procedure TdmGostiIzbira.ListaGostovInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.Caption := PrevedenTekst('Pregled gostov');
end;

end.
