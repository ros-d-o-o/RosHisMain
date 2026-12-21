unit DialogSpoli;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, ExtCtrls, Mask;

type
  TDlgSpoli = class(TForm)
    pnlButtons: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    Label1: TLabel;
    okno: TComboBox;
    Label13: TLabel;
    DRZAVA: TEdit;
    Drzava_id: TEdit;
    Label3: TLabel;
    EditDatum: TMaskEdit;
    Label2: TLabel;
    edKraj: TEdit;
    procedure btnOkClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure oknoExit(Sender: TObject);
    procedure oknoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Drzava_idChange(Sender: TObject);
    procedure Drzava_idKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Drzava_idExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure edKrajExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Oblika : Integer;
  end;

var
  DlgSpoli: TDlgSpoli;

implementation

uses Globals, Global_params, UnitListeREC, UnitPrevod;

{$R *.DFM}


procedure TDlgSpoli.btnOkClick(Sender: TObject);
begin
  if okno.text='Moški' then Tekocispol:='M' else TekociSpol:='Z';
end;

procedure TDlgSpoli.FormActivate(Sender: TObject);
begin
  Label1.Visible := Oblika <> 1;
  okno.Visible := Oblika <> 1;
  Label3.Visible := Oblika <> 1;
  EditDatum.Visible := Oblika <> 1;
  Label2.Visible := (Oblika <> 1) AND GlokadaKrajRoj_prm;
  edKraj.Visible := (Oblika <> 1) AND GlokadaKrajRoj_prm;

  if Oblika = 1 then begin
    Label13.Top := 10;
    Drzava_id.Top := 6;
    DRZAVA.Top := 6;
    DlgSpoli.Height := 125;

    activecontrol:=Drzava_id;
  end
  else begin
    Label13.Top := 40;
    Drzava_id.Top := 36;
    DRZAVA.Top := 36;

    if GlokadaKrajRoj_prm then
      DlgSpoli.Height := 195
    else
      DlgSpoli.Height := 170;

    activecontrol:=okno;
  end;


  if (Recepcija_prm='KAMP') OR (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='PALACE') OR (Recepcija_prm='LARIX') OR (Recepcija_prm = 'HIT') OR (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='OLIMJE') OR(Recepcija_prm='CATEZ')OR(Recepcija_prm='DELFIN')OR(Recepcija_prm='FDRIA') then
    okno.ItemIndex:=0
  else
    okno.ItemIndex:=1;
  Drzava_id.Text := IntToStr(DrzavaId);
  {DatRojen := date;
  EditDatum.Text := DateToStr(DatRojen);}
  EditDatum.Text := '  .  .    ';
  KrajRojen := '';
  edKraj.Text := '';
end;

procedure TDlgSpoli.oknoExit(Sender: TObject);
begin
  if okno.text='Moški' then Tekocispol:='M' else TekociSpol:='Z';
end;

procedure TDlgSpoli.oknoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 {if Key=VK_RETURN then activecontrol:=btnOK;}
end;

procedure TDlgSpoli.Drzava_idChange(Sender: TObject);
begin
  drzava.text:='';
end;

procedure TDlgSpoli.Drzava_idKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaDrzav(sifra,naziv) then begin
                DrzavaId := sifra;
                Drzava_id.Text := IntToStr(sifra);
                Drzava.text:=naziv;
              end;
            end;
  end;
end;

procedure TDlgSpoli.Drzava_idExit(Sender: TObject);
var st,err,jezik,valuta:integer;
begin
  val(Drzava_id.text,st,err);
  if (err=0) then begin
    Drzava.text:=NazivDrzave(st,jezik,valuta);
    if(Drzava.text='')then begin
      MessageDlg(PrevedenTekst('Vnešena številka države ne obstaja!'),mtError,[mbOk],0);
      ActiveControl:=Drzava_id;
      Drzava_id.SelectAll;
    end
    else
      DrzavaId := st;
  end else begin
    MessageDlg(PrevedenTekst('Vnešeni znaki niso število!'),mtError,[mbOk],0);
    ActiveControl:=Drzava_id;
    Drzava_id.SelectAll;
  end;
end;

procedure TDlgSpoli.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TDlgSpoli.FormCreate(Sender: TObject);
begin
  {if (Recepcija_prm='KAMP') OR (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='PALACE') then begin}
    Label13.Visible := true;
    Drzava_id.Visible := true;
    DRZAVA.Visible := true;
  {end
  else begin
    Label13.Visible := false;
    Drzava_id.Visible := false;
    DRZAVA.Visible := false;
  end;}
end;

procedure TDlgSpoli.EditDatumExit(Sender: TObject);
begin
  if ActiveControl=Drzava_id then Exit;

  try
    DatRojen := Int(StrToDate(EditDatum.Text));
  except
    if ObvezenRojen_prm then
      activecontrol:=EditDatum
    else
      DatRojen := 0;
  end;
end;

procedure TDlgSpoli.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var
  Datum : TDateTime;
begin
  if (ModalResult <> mrCancel) AND (Oblika<>1) then
    try
      if (Drzava_id.Text = '') OR (Drzava_id.Text = '0') then begin
        activecontrol:=Drzava_id;
        CanClose := false;
        Exit;
      end;

      if GlokadaKrajRoj_prm AND GlokadaKrajRojHitri_prm and (edKraj.Text='') then begin
        activecontrol:=edKraj;
        CanClose := false;
        Exit;
      end;

      Datum := Int(StrToDate(EditDatum.Text));
      if Datum >= Date then begin
        activecontrol:=EditDatum;
        CanClose := false;
      end;
    except
      if ObvezenRojen_prm then begin
        activecontrol:=EditDatum;
        CanClose := false;
      end
      else
        DatRojen := 0;
    end;
end;

procedure TDlgSpoli.edKrajExit(Sender: TObject);
begin
  if GlokadaKrajRoj_prm AND GlokadaKrajRojHitri_prm and (edKraj.Text='') then
    activecontrol:=edKraj
  else
    KrajRojen := edKraj.Text;
end;

end.
