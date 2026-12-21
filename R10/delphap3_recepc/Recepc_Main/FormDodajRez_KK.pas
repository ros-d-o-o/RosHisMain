unit FormDodajRez_KK;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FormEmpty, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.ComCtrls, Vcl.Mask, Vcl.DBCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxDBEdit, vcl.wwdbedit, vcl.wwdotdot, vcl.wwdbcomb;

type
  TfrmDodajRez_KK = class(TfrmEmpty)
    Label1: TLabel;
    edZnesek: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    edPartner: TDBEdit;
    Label4: TLabel;
    cbVrstaRezKK: TwwDBComboBox;
    procedure edZnesekExit(Sender: TObject);
    procedure edPartnerEnter(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure edZnesekKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    ZnesekTmp : Double;
    procedure Obdelaj_ICE;
  public
    { Public declarations }
    function DodajanjePlacila : boolean;
    function SpreminjanjePlacila : boolean;
  end;

var
  frmDodajRez_KK: TfrmDodajRez_KK;

implementation

{$R *.dfm}

uses FormRez_KK, DataSQL, RecpGlob, Appglob, Global_params, UnitListeREC, DataKronologija;

procedure TfrmDodajRez_KK.Obdelaj_ICE;
var
  TipKartice,St_Slipa, AcqTransRef : String;
  St_Slipa_int : integer;
  OK : boolean;
begin

  frmDodajRez_KK.Enabled := false;

  dmKronologija.VpisiKronologijo(TekociObrat,AppGlob.Uporabnik,Now,
                   'VPIS REZERVACIJE KARTIÈNEGA PLAÈILA   '+
                   ' - P:'+IntToStr(frmRez_KK.sqlRez_KKPRIJAVA_ID.AsInteger)+
                   ' - '  +NazivGostaIzPrijave(frmRez_KK.sqlRez_KKPRIJAVA_ID.AsInteger) + ' - ' +
//                   tblRacuni_placNazivPlacila.Value+' '+
                   FormatFloat('###,###,##0.00',frmRez_KK.sqlRez_KKZNESEK.AsFloat));


  OK := false;
  if Obdelaj_SixPay_prm then begin
    St_Slipa_int := frmRez_KK.sqlRez_KKPRIJAVA_ID.AsInteger+frmRez_KK.sqlRez_KKPOZICIJA.AsInteger;
//      St_Slipa := IntToStr(St_Slipa_int);

    if frmRez_KK.sqlRez_KKACQTRANSREF.AsString = '' then
      OK := Rezerviraj_Kreditno_Kartico_SixPay(
                                               frmRez_KK.sqlRez_KKPRIJAVA_ID.AsInteger,
                                               St_Slipa_int,
                                               frmRez_KK.sqlRez_KKZNESEK.AsFloat, VodilnaValuta_prm,
                                               frmRez_KK.sqlRez_KKOSEBA_ID.AsInteger,
                                               TipKartice, St_Slipa, AcqTransRef)
    else
      OK := AdjustRez_Kreditno_Kartico_SixPay(
                                               frmRez_KK.sqlRez_KKPRIJAVA_ID.AsInteger,
                                               St_Slipa_int,
                                               frmRez_KK.sqlRez_KKZNESEK.AsFloat, VodilnaValuta_prm,
                                               frmRez_KK.sqlRez_KKOSEBA_ID.AsInteger,
                                               frmRez_KK.sqlRez_KKACQTRANSREF.AsString,
                                               TipKartice, St_Slipa, AcqTransRef);

//    OK := true;
//    TipKartice := 'VISA';
//    St_Slipa := '999';
  end;


  if OK then begin

    dmSQL.Query('select PARTNER.PARTNER_ID from PARTNER '+
                ' where PARTNER.SKLIC like '''+TipKartice+'''', 'dbRecepc');

    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger<>0) then begin
      frmRez_KK.sqlRez_KKPARTNER_ID.AsInteger := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
      frmRez_KK.sqlRez_KKSTEVILKA_RACUNA_EMA.AsInteger := StrToInt(St_Slipa);
      frmRez_KK.sqlRez_KKACQTRANSREF.AsString := AcqTransRef;

      frmDodajRez_KK.Enabled := true;
      BtnOKClick(Self);

    end
    else begin
      frmRez_KK.sqlRez_KKPARTNER_ID.AsInteger := 0; {9999;}
      frmRez_KK.sqlRez_KKSTEVILKA_RACUNA_EMA.AsInteger := StrToInt(St_Slipa);
      frmRez_KK.sqlRez_KKSTEVILKA.AsString := TipKartice;
      frmRez_KK.sqlRez_KKACQTRANSREF.AsString := AcqTransRef;

      frmDodajRez_KK.Enabled := true;
      BtnOKClick(Self);

    end;

    dmKronologija.VpisiKronologijo(TekociObrat,AppGlob.Uporabnik,Now,
                   'ODOBRENO REZERVIRANJE KARTIÈNEGA PLAÈILA   '+
                   ' - P:'+IntToStr(frmRez_KK.sqlRez_KKPRIJAVA_ID.AsInteger)+
                   ' - '  +NazivGostaIzPrijave(frmRez_KK.sqlRez_KKPRIJAVA_ID.AsInteger) + ' - ' +
//                   tblRacuni_placNazivPlacila.Value+' '+
                   FormatFloat('###,###,##0.00',frmRez_KK.sqlRez_KKZNESEK.AsFloat));

  end
  else begin
    frmDodajRez_KK.Enabled := true;
    ActiveControl := edZnesek;
  end;

  frmDodajRez_KK.Enabled := true;

end;

procedure TfrmDodajRez_KK.edPartnerEnter(Sender: TObject);
begin
  if Obdelaj_SixPay_prm AND (ActiveControl = edPartner) then
    Obdelaj_ICE;
end;

procedure TfrmDodajRez_KK.edZnesekExit(Sender: TObject);
begin
  if (ActiveControl=btnCancel) or (ActiveControl=cbVrstaRezKK) then Exit;

  if frmRez_KK.sqlRez_KKZNESEK.AsFloat <= 0 then begin
    ActiveControl := edZnesek;
  end
  else begin
    frmRez_KK.sqlRez_KKNETO_ZNESEK.AsFloat := frmRez_KK.sqlRez_KKZNESEK.AsFloat;
    frmRez_KK.sqlRez_KKDEVIZNI_ZNESEK.AsFloat := frmRez_KK.sqlRez_KKZNESEK.AsFloat;
    frmRez_KK.sqlRez_KKDEVIZNI_NETO_ZNESEK.AsFloat := frmRez_KK.sqlRez_KKZNESEK.AsFloat;
  end;
end;

procedure TfrmDodajRez_KK.edZnesekKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_Escape : if BtnCancel.Enabled then begin
                  BtnCancelClick(Self);
                end;
  end;
end;

procedure TfrmDodajRez_KK.FormShow(Sender: TObject);
begin
  if cbVrstaRezKK.CanFocus then
    cbVrstaRezKK.SetFocus;
//  if edZnesek.CanFocus then
//    edZnesek.SetFocus;
end;

procedure TfrmDodajRez_KK.btnCancelClick(Sender: TObject);
begin
  Close;
  ModalResult := mrCancel;
end;

procedure TfrmDodajRez_KK.btnOkClick(Sender: TObject);

  function KontrolaPartner_OK : boolean;
  var
    sifra:integer;
    naziv:string;
  begin
    Result := true;

    if (frmRez_KK.sqlRez_KKPARTNER_ID.AsInteger = 0) then begin

      if ListaKredKartic(sifra, naziv) then begin
        frmRez_KK.sqlRez_KKPARTNER_ID.AsInteger := sifra;
      end
      else begin
        edPartner.SetFocus;
        Result := false;
      end;
    end;
  end;


  function Podatki_OK : boolean;
  begin
    Result := KontrolaPartner_OK;
  end;

begin
  BtnOk.SetFocus;
  if Podatki_OK then begin
    Close;
    ModalResult := mrOK;
  end;
end;

function TfrmDodajRez_KK.DodajanjePlacila : boolean;
begin
  Caption := 'Dodajanje plaèila';
  Result := false;
  ZnesekTmp := frmRez_KK.sqlRez_KKZNESEK.AsFloat;

  edZnesek.ReadOnly := false;
  edPartner.Enabled := true;

  if ShowModal = mrOK then begin

    frmRez_KK.sqlRez_KK.Post;
    Result := true;

  end
  else
    frmRez_KK.sqlRez_KK.Cancel;
end;

function TfrmDodajRez_KK.SpreminjanjePlacila : boolean;
begin
  Caption := 'Spreminjanje plaèila';
  Result := false;
  ZnesekTmp := frmRez_KK.sqlRez_KKZNESEK.AsFloat;

  edZnesek.ReadOnly := true;
  edPartner.Enabled := false;

  if ShowModal = mrOK then begin

    frmRez_KK.sqlRez_KK.Post;
    Result := true;

  end
  else
    frmRez_KK.sqlRez_KK.Cancel;
end;


end.
