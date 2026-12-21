unit DialogSestavaStoritve;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogStoritveOsnova, StdCtrls, Buttons, Mask, ComCtrls, DBCtrls,
  ExtCtrls;

type
  TdlgSestavaStoritve = class(TdlgStoritveOsnova)
  private
    { Private declarations }
    procedure btnPotrditev1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  public
    { Public declarations }
    { Public declarations }
    procedure DodajanjeSestavine;
    procedure SpreminjanjeSestavine;
  end;

var
  dlgSestavaStoritve: TdlgSestavaStoritve;

implementation

uses DataStoritve, DataSestavaStoritve, FinGlob, FormStoritveIzbira;

{$R *.DFM}

procedure TdlgSestavaStoritve.DodajanjeSestavine;
begin
  fldKolicina.Text := '1';
  cbIzpis.ItemIndex := 1;
  if IzvediOperacijo(2) then
    with FdmStoritve do
      dmSestavaStoritve.PoazurirajSestavoStoritve(0,
                                          tblStoritve['VRSTA_STORITVE'],
                                          tblStoritve['STORITEV_ID'],
                                          StrToFloat(fldKolicina.Text),
                                          cbIzpis.ItemIndex);
end;

procedure TdlgSestavaStoritve.SpreminjanjeSestavine;
begin
  with dmSestavaStoritve do
    begin
      fldKolicina.Text := FormatFloat('',tblSestavaStoritve['KOL']);
      cbIzpis.ItemIndex := tblSestavaStoritve['IZPIS_DANE'];
    end;
  if IzvediOperacijo(3) then
    with FdmStoritve do
      dmSestavaStoritve.PoazurirajSestavoStoritve(1,
                                          tblStoritve['VRSTA_STORITVE'],
                                          tblStoritve['STORITEV_ID'],
                                          StrToFloat(fldKolicina.Text),
                                          cbIzpis.ItemIndex);
end;

procedure TdlgSestavaStoritve.btnPotrditev1Click(Sender: TObject);
begin
  with FdmStoritve do
    if FVrstaOperacije=2 then { insert }
      begin
        if dmSestavaStoritve.StoritevZeObstaja(tblStoritve['VRSTA_STORITVE'],tblStoritve['STORITEV_ID']) then
          begin
            SplosnaNapaka('Podana storitev je ze navedena !');
            ModalResult := mrNone;
            Exit;
          end;
      end
    else  { update }
      begin
        if dmSestavaStoritve.StoritevJePodvojena(tblStoritve['VRSTA_STORITVE'],tblStoritve['STORITEV_ID']) then
          begin
            SplosnaNapaka('Podana storitev je ze navedena !');
            ModalResult := mrNone;
            Exit;
          end;
      end;
end;

procedure TdlgSestavaStoritve.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Vrsta,Sifra : Integer;
begin
  if Shift=[] then
    begin
      if Key=VK_F3 then
        begin
          Vrsta := FdmStoritve.tblStoritve['VRSTA_STORITVE'];
          if frmStoritveIzbira.IzbiraStoritve([Vrsta],Vrsta,Sifra) then
            begin
              FdmStoritve.tblStoritve['STORITEV_ID'] := Sifra;
              fldSifraExit(fldSifra);
            end;
          Key := 0;
        end;
    end;
end;

end.
