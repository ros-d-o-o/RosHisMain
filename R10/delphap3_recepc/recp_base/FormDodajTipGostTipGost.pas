unit FormDodajTipGostTipGost;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Mask, Buttons, ExtCtrls, ComCtrls;

type
  TfrmDodajTG_TG = class(TForm)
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
    DBEdit3: TDBEdit;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit7: TDBEdit;
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit1Exit(Sender: TObject);
    procedure DBEdit2Exit(Sender: TObject);
    procedure DBEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    Operacija : byte;
  end;

var
  frmDodajTG_TG: TfrmDodajTG_TG;

implementation

uses DataTipiProstorov, UnitListeREC, FormTipGostaPopusti, UnitPrevod;

{$R *.DFM}

procedure TfrmDodajTG_TG.FormShow(Sender: TObject);
begin
  with dmTipiProstorov do begin
    ScrollBox1.Enabled := true;
    BitBtn1.Enabled := true;

    if frmTipGostaPopusti.rgTipGosta.ItemIndex = 1 then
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
end;

procedure TfrmDodajTG_TG.FormKeyPress(Sender: TObject; var Key: Char);
begin
 {if ActiveControl = DBMemo1 then Exit;}

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmDodajTG_TG.DBEdit1Exit(Sender: TObject);
var
  NacObrac,vrstacenik:integer;
begin
  if (ActiveControl=BitBtn2) then Exit;
  with dmTipiProstorov do
    if NazivTipaGosta(sqlTG_TGTIP_GOST_ID.AsInteger, NacObrac,vrstacenik) = '' then begin
      ActiveControl := DBEdit1;
    end;
end;

procedure TfrmDodajTG_TG.DBEdit2Exit(Sender: TObject);
var
  NacObrac,vrstacenik:integer;
begin
  if (ActiveControl=DBEdit1) OR (ActiveControl=BitBtn2) then Exit;
  with dmTipiProstorov do
    if NazivTipaGosta(sqlTG_TGPTIP_GOST_ID.AsInteger, NacObrac,vrstacenik) = '' then begin
      ActiveControl := DBEdit2;
    end;
end;

procedure TfrmDodajTG_TG.DBEdit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sifra : integer;
  naziv : string;
begin
  with dmTipiProstorov do
    case key of
      VK_F2 : if ListaTipovGosta(sifra, naziv) then
                sqlTG_TGTIP_GOST_ID.AsInteger := sifra;
    end;
end;

procedure TfrmDodajTG_TG.DBEdit2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sifra : integer;
  naziv : string;
begin
  with dmTipiProstorov do
    case key of
      VK_F2 : if ListaTipovGosta(sifra, naziv) then
                sqlTG_TGPTIP_GOST_ID.AsInteger := sifra;
    end;
end;

end.
