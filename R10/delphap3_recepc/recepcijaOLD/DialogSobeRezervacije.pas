unit DialogSobeRezervacije;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls;

type
  TdlgSobeRezervacije = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    btnCancel: TBitBtn;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    Label3: TLabel;
    edGost: TDBEdit;
    edNazivGosta: TDBEdit;
    btnGost: TSpeedButton;
    cbFix: TCheckBox;
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnGostClick(Sender: TObject);
    procedure edNazivGostaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edGostExit(Sender: TObject);
    procedure edNazivGostaExit(Sender: TObject);
    procedure cbFixClick(Sender: TObject);
  private
    { Private declarations }
    procedure PoazurirajEnableNazivaGosta;
  public
    { Public declarations }
    procedure Spreminjanje;
    procedure Dodajanje;
  end;

var
  dlgSobeRezervacije: TdlgSobeRezervacije;

implementation

uses DataSobeRezervacije, DialogOsnova, DataGostiIzbira,
  AppGlob, DataGosti, Global_params, UnitListeREC;

{$R *.DFM}

procedure TdlgSobeRezervacije.Spreminjanje;
begin
  dmSobeRezervacije.sqlSobeRezervacije.Edit;
  ShowModal;
end;

procedure TdlgSobeRezervacije.Dodajanje;
begin
  { Smo ze v insert modu }
  ShowModal;
end;

procedure TdlgSobeRezervacije.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if ModalResult=mrOk then
    begin
      try
        dmSobeRezervacije.sqlSobeRezervacije.Post;
        CanClose := True;
      except
        CanClose := False;
        raise;
      end;
    end
  else
    dmSobeRezervacije.sqlSobeRezervacije.Cancel;
end;

procedure TdlgSobeRezervacije.FormShow(Sender: TObject);
begin
  ActiveControl := DBEdit2;
  PoazurirajEnableNazivaGosta;
  cbFix.Checked := dmSobeRezervacije.sqlSobeRezervacijeFIKSIRANA.AsInteger=1;
end;

procedure TdlgSobeRezervacije.cbFixClick(Sender: TObject);
begin
 dmSobeRezervacije.sqlSobeRezervacijeFIKSIRANA.AsInteger := Ord(cbFix.Checked);
end;

procedure TdlgSobeRezervacije.FormCreate(Sender: TObject);
begin
  OnKeyPress := dlgOsnova.FormKeyPress;
end;

procedure TdlgSobeRezervacije.btnGostClick(Sender: TObject);
var
  Gost : double;
  jezik,valuta : Integer;
  Naziv,naslov,kraj,rojen,opomba:string;
  drz_id:integer;
  spo:string;
begin
  with dmSobeRezervacije,dmGostiIzbira do
    begin
      if true{(Recepcija_prm = 'HIT') OR (Recepcija_prm = 'CATEZ')} then begin
        if ListaVsehGostov(Gost,Naziv,naslov,kraj,rojen,opomba,drz_id,spo) then begin
          sqlSobeRezervacije['GOST_ID'] := Gost;
          sqlSobeRezervacije['NAZIV_OSEBA'] := Naziv;
        end;
      end
      else begin
        if IzbiraGosta(Gost) then
          begin
            sqlSobeRezervacije['GOST_ID'] := Gost;
            sqlSobeRezervacije['NAZIV_OSEBA'] := tblGostiIzbiraNAZIV.AsString;
          end;
      end;
    end;
end;

procedure TdlgSobeRezervacije.edNazivGostaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      ActiveControl := edGost;
      btnGostClick(Self);
      Key := 0;
    end;
end;

procedure TdlgSobeRezervacije.edGostExit(Sender: TObject);

  function StevilkaGostaOK : boolean;
  begin
    with dmSobeRezervacije do begin
      Result := dmGosti.GostObstaja(sqlSobeRezervacijeGOST_ID.Value);
      if not Result then begin
        SplosnaNapaka('Napaèna številka gosta !');
        sqlSobeRezervacijeGOST_ID.FocusControl;
      end;
    end;
  end;

begin
  with dmSobeRezervacije do
    if (sqlSobeRezervacije['GOST_ID']<>Null) and StevilkaGostaOK then begin
      sqlSobeRezervacije['NAZIV_OSEBA'] := dmGosti.tblGostiNAZIV.AsString;
    end;
  PoazurirajEnableNazivaGosta;
end;

procedure TdlgSobeRezervacije.PoazurirajEnableNazivaGosta;
begin
  edNazivGosta.Enabled := dmSobeRezervacije.sqlSobeRezervacije['GOST_ID']=Null;
end;

procedure TdlgSobeRezervacije.edNazivGostaExit(Sender: TObject);
begin
  dmSobeRezervacije.sqlSobeRezervacijeNAZIV_OSEBA.AsString := Trim(dmSobeRezervacije.sqlSobeRezervacijeNAZIV_OSEBA.AsString);
end;

end.


