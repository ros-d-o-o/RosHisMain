unit FormDodajPripravaKartPrij;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Mask, StdCtrls, DBCtrls, Buttons, ExtCtrls, ComCtrls;

type
  TfrmDodajPripravo = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    pnlGlava: TPanel;
    ScrollBox1: TScrollBox;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    dbeSoba: TDBEdit;
    dbeImeGosta: TDBEdit;
    EditDatumOd: TMaskEdit;
    Label2: TLabel;
    EditDatumDo: TMaskEdit;
    dbeGost_id: TDBEdit;
    Label5: TLabel;
    dbeSkupina: TDBEdit;
    DBEdit3: TDBEdit;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbeGost_idExit(Sender: TObject);
    procedure dbeImeGostaExit(Sender: TObject);
    procedure dbeSobaExit(Sender: TObject);
    procedure dbeSkupinaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Operacija : byte;
  end;

var
  frmDodajPripravo: TfrmDodajPripravo;

implementation

uses DataKartPrij, UnitListeREC, Global_params;

{$R *.DFM}

procedure TfrmDodajPripravo.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmDodajPripravo.FormShow(Sender: TObject);
begin
  with dmKartPrij do begin
    if Operacija = 0 then begin
      EditDatumOd.Text := DateToStr(Int(sqlPripravaKPDAT_PRI.AsDateTime));
      EditDatumDo.Text := DateToStr(Int(sqlPripravaKPDAT_ODH.AsDateTime));
      dbeImeGosta.Enabled := true;
      ActiveControl := dbeImeGosta;
      pnlGlava.Caption := 'Dodajanje podatkov o gostu';
    end
    else if Operacija = 1 then begin
      EditDatumOd.Text := DateToStr(Int(sqlPripravaKPDAT_PRI.AsDateTime));
      EditDatumDo.Text := DateToStr(Int(sqlPripravaKPDAT_ODH.AsDateTime));

      if sqlPripravaKPPRIJAVA_ID.AsInteger <> 0 then begin
        dbeImeGosta.Enabled := false;
        ActiveControl := dbeSoba;
      end
      else begin
        dbeImeGosta.Enabled := true;
        ActiveControl := dbeImeGosta;
      end;

      pnlGlava.Caption := 'Spreminjanje podatkov o gostu';
    end;
  end;
end;

procedure TfrmDodajPripravo.EditDatumOdExit(Sender: TObject);
begin
  try
    with dmKartPrij do
      sqlPripravaKP['DAT_PRI'] := Int(StrToDate(EditDatumOd.Text));
  except
    ActiveControl := EditDatumOd;
  end;
end;

procedure TfrmDodajPripravo.EditDatumDoExit(Sender: TObject);
begin
  try
    with dmKartPrij do
      sqlPripravaKP['DAT_ODH'] := Int(StrToDate(EditDatumDo.Text));
  except
    ActiveControl := EditDatumDo;
  end;
end;

procedure TfrmDodajPripravo.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  st_gosta:integer;
  naziv,naslov,kraj,rojen,opomba:string;
  drzava:integer;
  spol : string;
  Soba,Tip,status,sifra:integer;
begin
  case Key of
    VK_F2     : if (ActiveControl = dbeImeGosta) OR
                   (ActiveControl = dbeGost_id) then begin
                  if ListaVsehGostov(st_gosta,
                                     naziv,naslov,kraj,rojen,opomba,
                                     drzava,spol) then begin
                    dmKartPrij.sqlPripravaKP['PRIJAVA_ID'] := st_gosta;
                    dmKartPrij.sqlPripravaKP['IMEGOSTA'] := naziv;
                    dbeImeGosta.Enabled := false;
                    ActiveControl := dbeSoba;
                  end;
                end

                else if ActiveControl = dbeSoba then begin
                  if ListaVsehSob(TekociObratPTT, Soba,Tip,status) then
                    dmKartPrij.sqlPripravaKP['PROSTOR_ID'] := Soba;
                end

                else if (ActiveControl = dbeSkupina) then begin
                  if ListaPartnerjev(sifra,naziv) then
                    dmKartPrij.sqlPripravaKP['PLACNIK_ID'] := sifra;
                end;
  end;
end;

procedure TfrmDodajPripravo.dbeGost_idExit(Sender: TObject);
var
  naziv,priimek,ime,naslov,kraj,rojen,opomba:string;
  drzava:integer;
  spol : string;
begin
  with dmKartPrij do begin
    if sqlPripravaKPPRIJAVA_ID.AsInteger <> 0 then begin
      if PodatkiGosta(sqlPripravaKPPRIJAVA_ID.AsInteger,
                      naziv,priimek,ime,naslov,kraj,rojen,opomba,
                      drzava,spol) then begin
        dmKartPrij.sqlPripravaKP['IMEGOSTA'] := naziv;
        dbeImeGosta.Enabled := false;
        ActiveControl := dbeSoba;
      end
      else begin
        sqlPripravaKP['PRIJAVA_ID'] := Null;
        ActiveControl := dbeGost_id;
      end;
    end
    else begin
      dbeImeGosta.Enabled := true;
      ActiveControl := dbeImeGosta;
    end;
  end;
end;

procedure TfrmDodajPripravo.dbeImeGostaExit(Sender: TObject);
begin
  if dmKartPrij.sqlPripravaKPIMEGOSTA.AsString = '' then
    ActiveControl := dbeImeGosta;
end;

procedure TfrmDodajPripravo.dbeSobaExit(Sender: TObject);
var
  tip,status,nadstropje : integer;
begin
  with dmKartPrij do begin
    if sqlPripravaKPPROSTOR_ID.AsInteger = 0 then
      ActiveControl := dbeSoba
    else begin
      if not SobaObstaja(TekociObratPTT,sqlPripravaKPPROSTOR_ID.AsInteger,
                         tip,status,nadstropje) then
        ActiveControl := dbeSoba;
    end;
  end;
end;

procedure TfrmDodajPripravo.dbeSkupinaExit(Sender: TObject);
begin
  with dmKartPrij do begin
    if sqlPripravaKPPLACNIK_ID.AsInteger <> 0 then
      if NazivPartnerja(sqlPripravaKPPLACNIK_ID.AsInteger) = '' then begin
        ActiveControl := dbeSkupina;
        sqlPripravaKP['PLACNIK_ID'] := Null;
      end;
  end;
end;

end.
