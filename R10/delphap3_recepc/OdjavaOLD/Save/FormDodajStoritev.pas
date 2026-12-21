unit FormDodajStoritev;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, ComCtrls, Buttons, ExtCtrls, wwdbdatetimepicker;

type
  TfrmDodajStor = class(TForm)
    ScrollBox1: TScrollBox;
    Label3: TLabel;
    DBEditKOLICINA: TDBEdit;
    Label4: TLabel;
    DBEditCENA: TDBEdit;
    StatusBar1: TStatusBar;
    Label5: TLabel;
    DBEditZNESEK: TDBEdit;
    Label6: TLabel;
    DBEditNaivStor: TDBEdit;
    pnlGumbi: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    edProcent: TEdit;
    Label7: TLabel;
    lblCrta: TLabel;
    Panel1: TPanel;
    Label12: TLabel;
    edtDatStart: TwwDBDateTimePicker;
    procedure FormActivate(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure DBEditKOLICINAExit(Sender: TObject);
    procedure DBEditCENAExit(Sender: TObject);
    procedure edProcentExit(Sender: TObject);
  private
    { Private declarations }
    Cena_org : double;
  public
    { Public declarations }
    DodajanjeDS : boolean;
  end;

var
  frmDodajStor: TfrmDodajStor;

implementation

uses DataOdjava, DataTecaji, OdjavaGlob, Global_params, DataPrijava;

{$R *.DFM}

procedure TfrmDodajStor.FormActivate(Sender: TObject);
var
  Ozn : string;
begin
  with dmOdjava do begin
    {if tblRacuni_stor['CENA_SIT'] <> 0 then
      DBEditCENA.Enabled := false
    else
      DBEditCENA.Enabled := true;}

    if (Recepcija_prm = 'GOLF') AND (tblRacuni_storVRSTA_STORITVE.AsInteger=5) then begin
      Panel1.Visible := true;
      Panel1.Enabled := true;
      frmDodajStor.Height := 284;
    end
    else begin
      Panel1.Visible := false;
      Panel1.Enabled := false;
      frmDodajStor.Height := 253;
    end;


    if DodajanjeDS then begin
      Ozn := dmTecaji.VrniOznakoValute(tblRacuni_storVALUTA_ID.AsInteger);
      Label1.Caption := Ozn;
      Label2.Caption := Ozn;
      DBEditCENA.DataField := 'CENA_VLT';
      DBEditZNESEK.DataField := 'ZnesekStor_VLT';

      Cena_org := dmOdjava.tblRacuni_storCENA_VLT.AsFloat;
      edProcent.Visible := false;
      Label7.Visible := false;
      lblCrta.Visible := false;
    end
    else begin
      Label1.Caption := SIT_str;
      Label2.Caption := SIT_str;
      DBEditCENA.DataField := 'CENA_SIT';
      DBEditZNESEK.DataField := 'ZnesekStoritve';
      Cena_org := dmOdjava.tblRacuni_storCENA_SIT.AsFloat;
      edProcent.Text := '100';

      if (Recepcija_prm = 'HIT') OR (Recepcija_prm = 'OLIMJE')OR (Recepcija_prm='LARIX')OR(Recepcija_prm='CATEZ') then begin
        edProcent.Visible := true;
        Label7.Visible := true;
        lblCrta.Visible := true;
      end
      else begin
        edProcent.Visible := false;
        Label7.Visible := false;
        lblCrta.Visible := false;
      end;
    end;

    ActiveControl := DBEditKOLICINA;
    DBEditKOLICINA.SelectAll;
  end;
end;

procedure TfrmDodajStor.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

function PrivilegijOK : boolean;
begin
  Result := true;

  if Prioriteta_prm then begin
    Result := false;

    if dmPrijava.Privilegiji <> '' then
      Result := dmPrijava.Privilegiji[1] = 'X'
  end;
end;

procedure TfrmDodajStor.DBEditKOLICINAExit(Sender: TObject);
begin
  try
    dmOdjava.tblRacuni_storKOLICINA.AsFloat := Int(dmOdjava.tblRacuni_storKOLICINA.AsFloat);
    if dmOdjava.tblRacuni_storKOLICINA.AsFloat = 0 then begin
      if not SporociloPotrdi('Izbrana kolièina storitve je " 0 ". Nadaljujem?') then
        ActiveControl := DBEditKOLICINA
      else begin
        if DBEditCENA.Enabled then begin
          ActiveControl := DBEditCENA;
          DBEditCENA.SelectAll;
        end
        else begin
          ActiveControl := BtnOK;
        end;
      end;
    end
    else if (dmOdjava.tblRacuni_storKOLICINA.AsFloat < 0) AND (not PrivilegijOK) then begin
      SplosnaNapaka('Negativna vrednost ni dovoljena');
      ActiveControl := DBEditKOLICINA;
    end;
  except
  end;
end;

procedure TfrmDodajStor.DBEditCENAExit(Sender: TObject);
var
  Procent : Double;
begin
  if (DodajanjeDS AND (dmOdjava.tblRacuni_storCENA_VLT.AsFloat = 0)) OR
     ((not DodajanjeDS) AND (dmOdjava.tblRacuni_storCENA_SIT.AsFloat = 0)) then begin
    if not SporociloPotrdi('Izbrana cena storitve je " 0 ". Nadaljujem?') then begin
      ActiveControl := DBEditCENA;
      Exit;
    end;
  end
  else if ( (DodajanjeDS AND (dmOdjava.tblRacuni_storCENA_VLT.AsFloat < 0)) OR
            ((not DodajanjeDS) AND (dmOdjava.tblRacuni_storCENA_SIT.AsFloat < 0)) ) AND (not PrivilegijOK) then begin
    SplosnaNapaka('Negativna vrednost ni dovoljena');
    ActiveControl := DBEditCENA;
    Exit;
  end;


  if not DodajanjeDS then begin
    if Cena_org <> 0 then
      Procent := dmOdjava.tblRacuni_storCENA_SIT.AsFloat * 100 / Cena_org
    else
      Procent := 0;

    edProcent.Text := FloatToStr(Procent);
  end;
end;

procedure TfrmDodajStor.edProcentExit(Sender: TObject);
var
  Procent : Double;
begin
  try
    Procent := StrToFloat(edProcent.Text);

    dmOdjava.tblRacuni_storCENA_SIT.AsFloat := Cena_org * Procent / 100;
  except
    SplosnaNapaka('Napaèna vrednost');
    ActiveControl := edProcent;
  end;
end;

end.
