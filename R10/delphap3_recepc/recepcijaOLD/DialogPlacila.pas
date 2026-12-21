unit DialogPlacila;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DIALOGOSNOVA, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls,
  wwdblook;

type
  TdlgPlacila = class(TdlgOsnova)
    pnlZnesek: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    DBLCombVrstaPlac: TDBLookupComboBox;
    edZnesek: TDBEdit;
    pnlPartner: TPanel;
    Label4: TLabel;
    DBEditPartner: TDBEdit;
    pnlStevilka: TPanel;
    Label5: TLabel;
    DBEditStevilka: TDBEdit;
    Label3: TLabel;
    DBEdit1: TDBEdit;
    DBLookupComboBox2: TDBLookupComboBox;
    btnPartner: TSpeedButton;
    edNazivPartnerja: TEdit;
    procedure FormActivate(Sender: TObject);
    procedure DBLCombVrstaPlacExit(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DBEditPartnerKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure btnPartnerClick(Sender: TObject);
    procedure DBEditPartnerExit(Sender: TObject);
  private
    { Private declarations }
    TipPart : Integer;
    procedure PostaviVidnostPanel;
    function KontrolaZneseka_OK(Sender: TObject) : boolean;
    function KontrolaPartner_OK(Sender: TObject) : boolean;
  public
    { Public declarations }
  end;

var
  dlgPlacila: TdlgPlacila;

implementation

uses DataPlacila, AppGlob, FrmPartnerOracle, DB,
  Global_params, DataPartner, DataGlaveRezervacij, UnitListeREC;

{$R *.DFM}

procedure TdlgPlacila.PostaviVidnostPanel;
var
  Metoda : LongInt;
begin
  with dmPlacila do begin
    if tblTipiPlacil.Locate('TIP_PLACILO_ID',tblPlacila['TIP_PLACILO_ID'],[]) then begin
      Metoda := tblTipiPlacilMETODA.AsInteger;
      TipPart := tblTipiPlacilTIP_PARTNER.AsInteger;
    end
    else begin
      Metoda := 1;
      TipPart := 0;
    end;

    case Metoda of
      1    : begin
               pnlStevilka.Visible := false;
               pnlPartner.Visible := false;
             end;
      2    : begin
               pnlPartner.Visible := false;
               pnlStevilka.Visible := true;
             end;
      else   begin
               pnlPartner.Visible := true;
               pnlStevilka.Visible := true;
               if tblPlacila.State = dsInsert then begin
                 if (TipPart <> TipKreditor_prm) AND (dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger<>0) then begin
                   tblPlacila['PARTNER_ID'] := dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger {StSkupine};
                   edNazivPartnerja.Text := NazivPartnerja(tblPlacilaPARTNER_ID.AsInteger);
                 end
                 else if tblPlacilaPARTNER_ID.AsInteger <> 0 then
                   tblPlacila['PARTNER_ID'] := 0;
               end;
             end;
    end;
  end;
end;

procedure TdlgPlacila.FormActivate(Sender: TObject);
begin
  inherited;
  if DataModule.Tabela.State = dsInsert then begin
    pnlStevilka.Visible := false;
    pnlPartner.Visible := false;
    ActiveControl := DBLCombVrstaPlac;
    DBLCombVrstaPlac.DropDown;
  end
  else begin
    PostaviVidnostPanel;
    ActiveControl := edZnesek;
    edZnesek.SelectAll;
  end;
end;

procedure TdlgPlacila.DBLCombVrstaPlacExit(Sender: TObject);
begin
  inherited;
  PostaviVidnostPanel;
end;

function TdlgPlacila.KontrolaZneseka_OK(Sender: TObject) : boolean;
begin
  Result := true;

  with dmPlacila do
    if (TipPart <> TipKreditor_prm) AND (tblPlacilaDEVIZNI_ZNESEK.AsFloat=0) then begin
      if Prevedi_prm then
        SplosnaNapaka('Iznos naplate nemože biti 0 !')
      else
        SplosnaNapaka('Znesek plaèila ne sme biti 0 !');
      dmPlacila.tblPlacilaDEVIZNI_ZNESEK.FocusControl;
      Result := false;
    end;
end;

function TdlgPlacila.KontrolaPartner_OK(Sender: TObject) : boolean;
begin
  Result := true;

  with dmPlacila do
    if pnlPartner.Visible AND (tblPlacilaPARTNER_ID.AsInteger = 0) then begin
      ActiveControl := DBEditPartner;
      Result := false;
    end;
end;

procedure TdlgPlacila.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);

  function Podatki_OK : boolean;
  begin
    Result := KontrolaZneseka_OK(Self) AND
              KontrolaPartner_OK(Self);
  end;

begin
  if (ModalResult=mrOk) and (not Podatki_OK) then
    CanClose := False
  else
    inherited;
end;

procedure TdlgPlacila.DBEditPartnerKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Partner : Integer;
begin
  if Key = VK_F2 then
    begin
      btnPartnerClick(Self);
      Key := 0;
    end
  else if Key = VK_F12 then
    begin
      if FrmPartnerSQL.IzbiraPartnerja(Partner) then
        dmPlacila.tblPlacila['PARTNER_ID'] := Partner;
      Key := 0;
    end;
end;

procedure TdlgPlacila.FormShow(Sender: TObject);
begin
  inherited;
  with dmPlacila do
    try
      edNazivPartnerja.Text := NazivPartnerja(tblPlacilaPARTNER_ID.AsInteger);
    except
    end;
end;

procedure TdlgPlacila.btnPartnerClick(Sender: TObject);
var Partner : LongInt;
begin
  with dmPartner,dmPlacila do
    if IzberiPartnerja(TipPart, Partner) then
      begin
        if tblPlacila.State=dsBrowse then
          tblPlacila.Edit;
        tblPlacilaPARTNER_ID.AsInteger := Partner;
        edNazivPartnerja.Text := wstblPartnerNAZIV.AsString;
        if pnlStevilka.Visible then
          ActiveControl := DBEditStevilka
        else
          ActiveControl := btnOK;
      end;
end;

procedure TdlgPlacila.DBEditPartnerExit(Sender: TObject);
begin
  edNazivPartnerja.Clear;
  if dmPlacila.PreveriPartnerja and
    (dmPlacila.tblPlacilaPARTNER_ID.AsInteger>0) then
    with dmPlacila do
      edNazivPartnerja.Text := NazivPartnerja(tblPlacilaPARTNER_ID.AsInteger);
end;

end.
