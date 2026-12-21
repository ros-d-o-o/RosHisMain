unit FormDodajSporocila;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Mask, Buttons, ExtCtrls, ComCtrls;

type
  TfrmDodajSporocila = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    pnlGlava: TPanel;
    ScrollBox1: TScrollBox;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    dbeSoba: TDBEdit;
    dbeImeGosta: TDBEdit;
    EditDatum: TMaskEdit;
    EditUra: TMaskEdit;
    DBMemo1: TDBMemo;
    procedure FormShow(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbeImeGostaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbeSobaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbeSobaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Operacija : byte;
  end;

var
  frmDodajSporocila: TfrmDodajSporocila;

implementation

uses DataBelezke, UnitListeREC, UnitPrevod, FormStylesRcp;

{$R *.DFM}

procedure TfrmDodajSporocila.FormShow(Sender: TObject);
begin
  with dmBelezke do begin
    ScrollBox1.Enabled := true;
    BitBtn1.Enabled := true;

    if Operacija = 0 then begin
      EditDatum.Text := DateToStr(Int(sqlSporocilaDATUM_URA.AsDateTime));
      EditUra.Text := TimeToStr(Frac(sqlSporocilaDATUM_URA.AsDateTime));
      ActiveControl := dbeImeGosta;
      pnlGlava.Caption := PrevedenTekst('Dodajanje sporoèila');
    end
    else if Operacija = 1 then begin
      EditDatum.Text := DateToStr(Int(sqlSporocilaDATUM_URA.AsDateTime));
      EditUra.Text := TimeToStr(Frac(sqlSporocilaDATUM_URA.AsDateTime));
      ActiveControl := dbeImeGosta;
      pnlGlava.Caption := PrevedenTekst('Spreminjanje sporoèila');
    end
    else begin
      EditDatum.Text := DateToStr(Int(sqlSporocilaDATUM_URA.AsDateTime));
      EditUra.Text := TimeToStr(Frac(sqlSporocilaDATUM_URA.AsDateTime));
      ActiveControl := DBMemo1;
      pnlGlava.Caption := PrevedenTekst('IZDAJA SPOROÈILA');
    end;

    if sqlSporocilaSTATUS.AsString = 'I' then begin
      ScrollBox1.Enabled := false;
      BitBtn1.Enabled := false;
      ActiveControl := BitBtn2;
    end
    else
      ScrollBox1.Enabled := true;
  end;
end;

procedure TfrmDodajSporocila.EditDatumExit(Sender: TObject);
begin
  with dmBelezke do
    sqlSporocilaDATUM_URA.AsDateTime := Int(StrToDate(EditDatum.Text)) +
                                        Frac(StrToTime(EditUra.Text));
end;

procedure TfrmDodajSporocila.FormKeyPress(Sender: TObject; var Key: Char);
begin
 if ActiveControl = DBMemo1 then Exit;

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmDodajSporocila.dbeImeGostaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  st_gosta : double;
  drzava:integer;
  Naziv,naslov,kraj,rojen,opomba,spol:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaVsehGostov(st_gosta, Naziv, naslov,kraj,rojen,opomba,drzava,spol) then begin
                dmBelezke.sqlSporocilaIMEGOSTA.AsString := Naziv;

                if dmBelezke.sqlSporocilaPROSTOR_ID.AsInteger = 0 then begin
                  dmBelezke.sqlSporocilaPROSTOR_ID.AsInteger := SobaZadnjePrijaveGosta(st_gosta);
                end;
              end;
            end;
  end;
end;

procedure TfrmDodajSporocila.dbeSobaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Soba,Tip,Status, prijavaId : integer;
  st_gosta : double;
  Naziv,naslov,kraj,rojen,opomba : string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaVsehSob(dmBelezke.TekociObrat, 0, Soba,Tip,Status) then begin
                dmBelezke.sqlSporocilaPROSTOR_ID.AsInteger := Soba;

                if dmBelezke.sqlSporocilaIMEGOSTA.AsString = '' then begin
                  if Status = 1 then begin
                    if ListaGostovSobe(dmBelezke.TekociObrat, Soba,
                                       st_gosta,naziv,naslov,kraj,rojen,opomba,prijavaId) then
                      dmBelezke.sqlSporocilaIMEGOSTA.AsString := Naziv;
                  end
                  else begin
                    if ListaGostovSobePonovnaP(dmBelezke.TekociObrat, Soba,
                                       st_gosta,naziv,naslov,kraj,rojen,opomba,prijavaId) then
                      dmBelezke.sqlSporocilaIMEGOSTA.AsString := Naziv;
                  end;
                end;
              end;
            end;
  end;
end;

procedure TfrmDodajSporocila.dbeSobaExit(Sender: TObject);
var
  Soba,Tip,Status, prijavaId : integer;
  st_gosta : double;
  Naziv,naslov,kraj,rojen,opomba : string;
begin
  Soba := dmBelezke.sqlSporocilaPROSTOR_ID.AsInteger;

  if dmBelezke.sqlSporocilaIMEGOSTA.AsString = '' then begin
    if StatusSobe(dmBelezke.TekociObrat, 0, Soba) = 1 then begin
      if ListaGostovSobe(dmBelezke.TekociObrat, Soba,
                         st_gosta,naziv,naslov,kraj,rojen,opomba,prijavaId) then
        dmBelezke.sqlSporocilaIMEGOSTA.AsString := Naziv;
    end
    else begin
      if ListaGostovSobePonovnaP(dmBelezke.TekociObrat, Soba,
                         st_gosta,naziv,naslov,kraj,rojen,opomba,prijavaId) then
        dmBelezke.sqlSporocilaIMEGOSTA.AsString := Naziv;
    end;
  end;
end;

end.
