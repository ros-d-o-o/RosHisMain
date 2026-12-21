unit FormDodajProstor_telefon;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Mask, Buttons, ExtCtrls, ComCtrls;

type
  TfrmDodajSoba_tel = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    pnlGlava: TPanel;
    ScrollBox1: TScrollBox;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit7: TDBEdit;
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit1Exit(Sender: TObject);
    procedure DBEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    Operacija : byte;
  end;

var
  frmDodajSoba_tel: TfrmDodajSoba_tel;

implementation

uses UnitListeREC, FormProstor_telefon, UnitPrevod, FormStylesRcp;

{$R *.DFM}

procedure TfrmDodajSoba_tel.FormShow(Sender: TObject);
begin
  ScrollBox1.Enabled := true;
  BitBtn1.Enabled := true;

  if frmProstor_telefon.rgSoba.ItemIndex = 1 then
    ActiveControl := DBEdit2
  else
    ActiveControl := DBEdit1;

  if Operacija = 0 then begin
    pnlGlava.Caption := PrevedenTekst('Dodajanje podatkov');
  end
  else if Operacija = 1 then begin
    pnlGlava.Caption := PrevedenTekst('Spreminjanje podatkov');
  end;
end;

procedure TfrmDodajSoba_tel.FormKeyPress(Sender: TObject; var Key: Char);
begin
 {if ActiveControl = DBMemo1 then Exit;}

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmDodajSoba_tel.DBEdit1Exit(Sender: TObject);
var
  Tip,status,nadstropje:integer;
  Lega : string;
begin
  if (ActiveControl=BitBtn2) then Exit;

  with frmProstor_telefon do
    if not SobaObstaja(sqlSoba_telOBRAT_ID.AsInteger,sqlSoba_telVRSTA_PROSTORA.AsInteger,sqlSoba_telPROSTOR_ID.AsInteger,
                       Tip,status,nadstropje,Lega) then begin
      ActiveControl := DBEdit1;
    end;
end;

procedure TfrmDodajSoba_tel.DBEdit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Soba,Tip,status : integer;
begin
  with frmProstor_telefon do
    case key of
      VK_F2 : if ListaVsehSob(sqlSoba_telOBRAT_ID.AsInteger,0,Soba,Tip,status) then
                sqlSoba_telPROSTOR_ID.AsInteger := Soba;
    end;
end;

end.
