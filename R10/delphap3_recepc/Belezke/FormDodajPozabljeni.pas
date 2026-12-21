unit FormDodajPozabljeni;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Mask, StdCtrls, DBCtrls, Buttons, ExtCtrls, ComCtrls;

type
  TfrmDodajPozabljeni = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    pnlGlava: TPanel;
    ScrollBox1: TScrollBox;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label2: TLabel;
    dbeSoba: TDBEdit;
    dbeImeGosta: TDBEdit;
    EditDatum: TMaskEdit;
    EditUra: TMaskEdit;
    dbeOpomba: TDBEdit;
    Label5: TLabel;
    DBMemo1: TDBMemo;
    Label6: TLabel;
    dbeImeDvignil: TDBEdit;
    Label7: TLabel;
    dbeImeIzdal: TDBEdit;
    Label8: TLabel;
    EditDatumIzd: TMaskEdit;
    EditUraIzd: TMaskEdit;
    procedure FormShow(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbeSobaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbeImeGostaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbeSobaExit(Sender: TObject);
    procedure EditDatumIzdExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Operacija : byte;
  end;

var
  frmDodajPozabljeni: TfrmDodajPozabljeni;

implementation

uses DataBelezke, UnitListeREC, UnitPrevod, FormStylesRcp;

{$R *.DFM}

procedure TfrmDodajPozabljeni.FormShow(Sender: TObject);
begin
  with dmBelezke do begin
    ScrollBox1.Enabled := true;
    BitBtn1.Enabled := true;

    EditDatumIzd.Text := '';
    EditUraIzd.Text := '';
    EditDatum.Text := DateToStr(Int(sqlPozabljeniDATUM_URA.AsDateTime));
    EditUra.Text := TimeToStr(Frac(sqlPozabljeniDATUM_URA.AsDateTime));
    if (sqlPozabljeniDATUMIZDAL.AsString <> '') AND
       (sqlPozabljeniDATUMIZDAL.AsString <> '30.12.1899') then begin
      EditDatumIzd.Text := DateToStr(Int(sqlPozabljeniDATUMIZDAL.AsDateTime));
      EditUraIzd.Text := TimeToStr(Frac(sqlPozabljeniDATUMIZDAL.AsDateTime));
    end;

    dbeImeIzdal.Enabled := (Operacija = 2) OR (sqlPozabljeniSTATUS.AsString = 'I');
    dbeImeDvignil.Enabled := (Operacija = 2) OR (sqlPozabljeniSTATUS.AsString = 'I');
    EditDatumIzd.Enabled := (Operacija = 2) OR (sqlPozabljeniSTATUS.AsString = 'I');
    EditUraIzd.Enabled := (Operacija = 2) OR (sqlPozabljeniSTATUS.AsString = 'I');

    if Operacija = 0 then begin
      ActiveControl := EditDatum;
      pnlGlava.Caption := PrevedenTekst('Dodajanje podatkov o pozabljenih predmetih');
    end
    else if Operacija = 1 then begin
      ActiveControl := dbeImeGosta;
      pnlGlava.Caption := PrevedenTekst('Spreminjanje podatkov o pozabljenih predmetih');
    end
    else begin
      ActiveControl := dbeImeIzdal;
      pnlGlava.Caption := PrevedenTekst('IZDAJA POZABLJENEGA PREDMETA');
    end;

    if sqlPozabljeniSTATUS.AsString = 'I' then begin
      ScrollBox1.Enabled := false;
      BitBtn1.Enabled := false;
      ActiveControl := BitBtn2;
    end
    else
      ScrollBox1.Enabled := true;

  end;
end;

procedure TfrmDodajPozabljeni.EditDatumExit(Sender: TObject);
begin
  with dmBelezke do
    sqlPozabljeniDATUM_URA.AsDateTime := Int(StrToDate(EditDatum.Text)) +
                                         Frac(StrToTime(EditUra.Text));
end;

procedure TfrmDodajPozabljeni.FormKeyPress(Sender: TObject; var Key: Char);
begin
 if ActiveControl = DBMemo1 then Exit;

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmDodajPozabljeni.dbeSobaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  Soba,Tip,Status, prijavaId : integer;
  st_gosta : double;
  Naziv,naslov,kraj,rojen,opomba : string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaVsehSob(dmBelezke.TekociObrat, 0, Soba,Tip,Status) then begin
                dmBelezke.sqlPozabljeniPROSTOR_ID.AsInteger := Soba;

                {if dmBelezke.sqlPozabljeniIMEGOSTA.AsString = '' then begin}
                  if ListaGostovSobeNaDan(dmBelezke.TekociObrat, Soba, Int(dmBelezke.sqlPozabljeniDATUM_URA.AsDateTime)-1,
                                          st_gosta,prijavaId, Naziv) then begin
                    dmBelezke.sqlPozabljeniIMEGOSTA.AsString := Naziv;
                    dmBelezke.sqlPozabljeniGOST_ID.Value := st_gosta;
                  end;

                  {if Status = 1 then begin
                    if ListaGostovSobe(dmBelezke.TekociObrat, Soba,
                                       st_gosta,naziv,naslov,kraj,rojen,opomba,prijavaId) then
                      dmBelezke.sqlPozabljeniIMEGOSTA.AsString := Naziv;
                  end
                  else begin
                    if ListaGostovSobePonovnaP(dmBelezke.TekociObrat, Soba,
                                       st_gosta,naziv,naslov,kraj,rojen,opomba,prijavaId) then
                      dmBelezke.sqlPozabljeniIMEGOSTA.AsString := Naziv;
                  end;}
                {end;}
              end;
            end;
  end;
end;

procedure TfrmDodajPozabljeni.dbeImeGostaKeyDown(Sender: TObject;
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
                dmBelezke.sqlPozabljeniIMEGOSTA.AsString := Naziv;
                dmBelezke.sqlPozabljeniGOST_ID.Value := st_gosta;

                if dmBelezke.sqlPozabljeniPROSTOR_ID.AsInteger = 0 then begin
                  dmBelezke.sqlPozabljeniPROSTOR_ID.AsInteger := SobaZadnjePrijaveGosta(st_gosta);
                end;
              end;
            end;
  end;
end;

procedure TfrmDodajPozabljeni.dbeSobaExit(Sender: TObject);
var
  Soba,Tip,Status, prijavaId : integer;
  st_gosta : double;
  Naziv,naslov,kraj,rojen,opomba : string;
begin
  Soba := dmBelezke.sqlPozabljeniPROSTOR_ID.AsInteger;

  if dmBelezke.sqlPozabljeniIMEGOSTA.AsString = '' then begin
    if ListaGostovSobeNaDan(dmBelezke.TekociObrat, Soba, Int(dmBelezke.sqlPozabljeniDATUM_URA.AsDateTime)-1,
                            st_gosta,prijavaId, Naziv) then begin
      dmBelezke.sqlPozabljeniIMEGOSTA.AsString := Naziv;
      dmBelezke.sqlPozabljeniGOST_ID.Value := st_gosta;
    end;

    {if StatusSobe(dmBelezke.TekociObrat, 0, Soba) = 1 then begin
      if ListaGostovSobe(dmBelezke.TekociObrat, Soba,
                         st_gosta,naziv,naslov,kraj,rojen,opomba,prijavaId) then
        dmBelezke.sqlPozabljeniIMEGOSTA.AsString := Naziv;
    end
    else begin
      if ListaGostovSobePonovnaP(dmBelezke.TekociObrat, Soba,
                         st_gosta,naziv,naslov,kraj,rojen,opomba,prijavaId) then
        dmBelezke.sqlPozabljeniIMEGOSTA.AsString := Naziv;
    end;}
  end;
end;

procedure TfrmDodajPozabljeni.EditDatumIzdExit(Sender: TObject);
begin
  with dmBelezke do
    sqlPozabljeniDATUMIZDAL.AsDateTime := Int(StrToDate(EditDatumIzd.Text)) +
                                          Frac(StrToTime(EditUraIzd.Text));
end;

end.
