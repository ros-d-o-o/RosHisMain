unit FormDodajPripravaKartPrij;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Mask, StdCtrls, DBCtrls, Buttons, ExtCtrls, ComCtrls;

//{$DEFINE HIT_GOST}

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
    Label6: TLabel;
    EditUraOd: TMaskEdit;
    Label7: TLabel;
    EditUraDo: TMaskEdit;
    cbDP: TCheckBox;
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
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure dbeImeGostaChange(Sender: TObject);
    procedure cbDPClick(Sender: TObject);
    procedure EditUraOdExit(Sender: TObject);
    procedure EditUraDoExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Operacija : byte;
    StevSobe_old : integer;
  end;

var
  frmDodajPripravo: TfrmDodajPripravo;

implementation

uses DataKartPrij, Globals, UnitListeREC, Global_params, FormPripravaKartPrij,
  {$IFDEF HIT_GOST} HITosebe_API, {$ENDIF}
  DialogSpoli, DataGosti, DataSQL, FormStylesRcp;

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
    cbDP.Checked := false;
    cbDP.Visible := false;
    Label6.Visible := cbDP.Checked;
    EditUraOd.Visible := cbDP.Checked;
    Label7.Visible := cbDP.Checked;
    EditUraDo.Visible := cbDP.Checked;

    if Operacija = 0 then begin
      EditDatumOd.Text := DateToStr(Int(sqlPripravaKPDAT_PRI.AsDateTime));
      EditDatumDo.Text := DateToStr(Int(sqlPripravaKPDAT_ODH.AsDateTime));
      EditUraOd.Text   := TimeToStr(EncodeTime(12,0,0,0));
      EditUraDo.Text   := TimeToStr(EncodeTime(12,0,0,0));
      cbDP.Checked := false;
      cbDP.Visible := sqlPripravaKPIMEGOSTA.AsString = '';
      dbeGost_id.Enabled := true;
      dbeImeGosta.Enabled := true;
      ActiveControl := dbeImeGosta;
      pnlGlava.Caption := 'Dodajanje podatkov o gostu';
    end

    else if Operacija = 1 then begin
      EditDatumOd.Text := DateToStr(Int(sqlPripravaKPDAT_PRI.AsDateTime));
      EditDatumDo.Text := DateToStr(Int(sqlPripravaKPDAT_ODH.AsDateTime));

      if Frac(sqlPripravaKPDAT_PRI.AsDateTime) <> 0 then begin
        cbDP.Checked := true;
        cbDP.Visible := true;
        EditUraOd.Text := TimeToStr(Frac(sqlPripravaKPDAT_PRI.AsDateTime));
        EditUraDo.Text := TimeToStr(Frac(sqlPripravaKPDAT_ODH.AsDateTime));
      end;

      if sqlPripravaKPPRIJAVA_ID.Value <> 0 then begin
        dbeGost_id.Enabled := false;
        dbeImeGosta.Enabled := false;
        ActiveControl := dbeSoba;
      end
      else begin
        dbeGost_id.Enabled := true;
        dbeImeGosta.Enabled := true;
        ActiveControl := dbeImeGosta;
      end;

      pnlGlava.Caption := 'Spreminjanje podatkov o gostu';
    end;
  end;

  if HIT_GOST_prm AND ObvezenGost_prm then begin
    dbeImeGosta.ReadOnly := true;
  end;
end;

procedure TfrmDodajPripravo.EditDatumOdExit(Sender: TObject);
begin
  try
    with dmKartPrij do begin
      sqlPripravaKP['DAT_PRI'] := Int(StrToDate(EditDatumOd.Text));

      if cbDP.Checked then
        sqlPripravaKP['DAT_PRI'] := Int(StrToDate(EditDatumOd.Text)) +
                                    Frac(StrToTime(EditUraOd.Text));
    end;
  except
    ActiveControl := EditDatumOd;
  end;
end;

procedure TfrmDodajPripravo.EditDatumDoExit(Sender: TObject);
begin
  try
    with dmKartPrij do begin
      sqlPripravaKP['DAT_ODH'] := Int(StrToDate(EditDatumDo.Text));

      if cbDP.Checked then
        sqlPripravaKP['DAT_ODH'] := Int(StrToDate(EditDatumDo.Text)) +
                                    Frac(StrToTime(EditUraDo.Text));
    end;
  except
    ActiveControl := EditDatumDo;
  end;
end;

procedure TfrmDodajPripravo.EditUraOdExit(Sender: TObject);
begin
  try
    with dmKartPrij do begin
      sqlPripravaKP['DAT_PRI'] := Int(StrToDate(EditDatumOd.Text)) +
                                  Frac(StrToTime(EditUraOd.Text));
    end;
  except
    ActiveControl := EditUraOd;
  end;
end;

procedure TfrmDodajPripravo.EditUraDoExit(Sender: TObject);
begin
  try
    with dmKartPrij do begin
      sqlPripravaKP['DAT_ODH'] := Int(StrToDate(EditDatumDo.Text)) +
                                  Frac(StrToTime(EditUraDo.Text));
    end;
  except
    ActiveControl := EditUraDo;
  end;
end;

procedure TfrmDodajPripravo.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  st_gosta : double;
  naziv,naslov,kraj,rojen,opomba:string;
  drzava:integer;
  spol : string;
  Soba,Tip,status,sifra:integer;
  OK : boolean;
begin
  case Key of
    VK_F2     : if (ActiveControl = dbeImeGosta) OR
                   (ActiveControl = dbeGost_id) then begin
                  if ListaVsehGostov(st_gosta,
                                     naziv,naslov,kraj,rojen,opomba,
                                     drzava,spol) then begin
                    dmKartPrij.sqlPripravaKP['IMEGOSTA'] := naziv;
                    if ObvezenGost_prm then begin
                      dmKartPrij.sqlPripravaKP['PRIJAVA_ID'] := st_gosta;
                      dmKartPrij.sqlPripravaKP['ST_KARTICE'] := FloatToStr(st_gosta);
                    end;
                    dbeImeGosta.Enabled := false;
                    ActiveControl := dbeSoba;
                  end;
                end

                else if ActiveControl = dbeSoba then begin
                  if frmPripravaKartPrij.TipSobe <> 0 then
                    OK := ListaSobTipa(TekociObrat,0,frmPripravaKartPrij.TipSobe, Soba,status)
                  else
                    OK := ListaVsehSob(TekociObrat,0, Soba,Tip,status);

                  if OK then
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
  G_id : Double;
  drzava:integer;
  spol,Dokum : string;
begin
  with dmKartPrij do begin
    if sqlPripravaKPPRIJAVA_ID.Value <> 0 then begin
      G_id := sqlPripravaKPPRIJAVA_ID.Value;
      if PodatkiGosta(sqlPripravaKPPRIJAVA_ID.Value,
                      naziv,priimek,ime,naslov,kraj,rojen,opomba,
                      drzava,spol,Dokum) then begin
        dmKartPrij.sqlPripravaKP['IMEGOSTA'] := naziv;
        sqlPripravaKPPRIJAVA_ID.Value := G_id;
        dmKartPrij.sqlPripravaKP['ST_KARTICE'] := FloatToStr(G_id);
        dbeImeGosta.Enabled := false;
        ActiveControl := dbeSoba;
      end
      else begin
        sqlPripravaKP['PRIJAVA_ID'] := Null;
        sqlPripravaKP['ST_KARTICE'] := Null;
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
var
  st_gosta : double;
  drzava,JS:LongInt;
  Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spol_g,Dokum,TipDok,IdDok:string;
  status : string;
  odobril : integer;
  DatRoj:TDateTime;
begin
  if HIT_GOST_prm AND ObvezenGost_prm then begin
{$IFDEF HIT_GOST}
    if dmKartPrij.sqlPripravaKPPRIJAVA_ID.Value=0 then begin

      status := '';
      odobril := 0;
      if dmKartPrij.sqlPripravaKPREZERVACIJA_ID.AsInteger <> 0 then begin

        dmsql.query('select STATUS_GOSTA, OSEBA_ID_STAT from REZERV_DOLOCILA '+
                     'where REZERVACIJA_ID = '+IntToStr(dmKartPrij.sqlPripravaKPREZERVACIJA_ID.AsInteger) +
                      ' and DOLOCILO_ID = '+IntToStr(dmKartPrij.sqlPripravaKPDOLOCILO_ID.AsInteger),'DBRECEPC');
        if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('STATUS_GOSTA').AsString = '') then begin
          status := dmsql.sql.fieldbyname('STATUS_GOSTA').AsString;
          odobril := dmsql.sql.fieldbyname('OSEBA_ID_STAT').AsInteger;
        end;
      end;

      if HIT_GOST_OK(0, status,odobril) then begin
        dmKartPrij.sqlPripravaKPPRIJAVA_ID.Value := dmGosti.aktivengost;
        if PodatkiGosta(dmKartPrij.sqlPripravaKPPRIJAVA_ID.Value,
                        Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,
                        drzava,spol_g,Dokum) then begin
          dmKartPrij.sqlPripravaKP['IMEGOSTA'] := naziv;
          dmKartPrij.sqlPripravaKP['ST_KARTICE'] := FloatToStr(dmKartPrij.sqlPripravaKPPRIJAVA_ID.Value);
          {frmDodajPripravo.Refresh;}
          ActiveControl := dbeImeGosta;
        end
        else begin
          dmKartPrij.sqlPripravaKP['PRIJAVA_ID'] := Null;
          dmKartPrij.sqlPripravaKP['ST_KARTICE'] := Null;
          ActiveControl := dbeImeGosta;
          dbeImeGosta.SelectAll;
        end;
      end
      else begin
        ActiveControl := dbeImeGosta;
        dbeImeGosta.SelectAll;
      end;
    end;
{$ENDIF}
  end

  else begin
    if dmKartPrij.sqlPripravaKPIMEGOSTA.AsString = '' then begin
      ActiveControl := dbeImeGosta;
    end
    else begin

      if (dmKartPrij.sqlPripravaKPPRIJAVA_ID.Value=0) AND dbeImeGosta.Enabled then begin
        Naziv:=Trim(dmKartPrij.sqlPripravaKPIMEGOSTA.AsString);
        if dmGosti.PrikaziGosta(Naziv,Priimek,Ime,st_gosta,drzava,JS,naslov,kraj,rojen,opomba,spol_g,Dokum,TipDok,IdDok,DatRoj) then begin
          dmKartPrij.sqlPripravaKPIMEGOSTA.AsString:=Naziv;
          if ObvezenGost_prm then begin
            dmKartPrij.sqlPripravaKPPRIJAVA_ID.Value:=st_gosta;
            dmKartPrij.sqlPripravaKP['ST_KARTICE'] := FloatToStr(st_gosta);
          end;
          dbeImeGosta.Enabled := false;
        end

        else if ObvezenGost_prm then begin
         {DrzavaId:=Drz_id_rez;}
          DlgSpoli.Top := frmDodajPripravo.Top + ScrollBox1.Top + dbeImeGosta.Top + dbeImeGosta.Height + 26;
          DlgSpoli.Left := frmDodajPripravo.Left + dbeGost_id.Left - 50;
          DlgSpoli.Oblika := 0;
          if DlgSpoli.showmodal=mrOK then begin
            dbeImeGosta.Enabled := true;
          end
          else begin
            ActiveControl := dbeImeGosta;
            dbeImeGosta.SelectAll;
          end;
        end;

      end;
    end;
  end;
end;

procedure TfrmDodajPripravo.dbeSobaExit(Sender: TObject);
var
  tip,status,nadstropje : integer;
  Lega : string;
begin
  with dmKartPrij do begin
    if (ActiveControl = dbeImeGosta) OR (ActiveControl = dbeGost_id) then Exit;

    if sqlPripravaKPPROSTOR_ID.AsInteger = 0 then
      ActiveControl := dbeSoba
    else begin
      if not SobaObstaja(TekociObrat,0,sqlPripravaKPPROSTOR_ID.AsInteger,
                         tip,status,nadstropje,Lega) then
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

procedure TfrmDodajPripravo.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if ModalResult <> mrCancel then
    with dmKartPrij do begin
      if sqlPripravaKPIMEGOSTA.AsString = '' then begin
        sqlPripravaKPIMEGOSTA.FocusControl;
        CanClose := false;
      end
      else if sqlPripravaKPPROSTOR_ID.AsInteger = 0 then begin
        sqlPripravaKPPROSTOR_ID.FocusControl;
        CanClose := false;
      end;
    end;
end;

procedure TfrmDodajPripravo.dbeImeGostaChange(Sender: TObject);
begin
  {try
    dmKartPrij.sqlPripravaKP['PRIJAVA_ID'] := Null;
  except
  end;}
end;

procedure TfrmDodajPripravo.cbDPClick(Sender: TObject);
begin
  Label6.Visible := cbDP.Checked;
  EditUraOd.Visible := cbDP.Checked;
  Label7.Visible := cbDP.Checked;
  EditUraDo.Visible := cbDP.Checked;
end;

end.


