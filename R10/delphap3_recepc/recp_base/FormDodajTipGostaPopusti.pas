unit FormDodajTipGostaPopusti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Mask, Buttons, ExtCtrls, ComCtrls;

type
  TfrmDodajTG_P = class(TForm)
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
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit7: TDBEdit;
    Label3: TLabel;
    DBEdit8: TDBEdit;
    Label6: TLabel;
    Label8: TLabel;
    DBEdit9: TDBEdit;
    DBEdit10: TDBEdit;
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit1Exit(Sender: TObject);
    procedure DBEdit2Exit(Sender: TObject);
    procedure DBEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit9Exit(Sender: TObject);
    procedure DBEdit9KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    Operacija : byte;
  end;

var
  frmDodajTG_P: TfrmDodajTG_P;

implementation

uses DataTipiProstorov, UnitListeREC, FormTipGostaPopusti, Global_params,
  UnitPrevod;

{$R *.DFM}

procedure TfrmDodajTG_P.FormShow(Sender: TObject);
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

    if TG_TP_popust_prm = 1 then begin
      Label1.Caption := PrevedenTekst('Tip programa');
      Label7.Visible := false;
      DBEdit7.Visible := false;
    end;
  end;
end;

procedure TfrmDodajTG_P.FormKeyPress(Sender: TObject; var Key: Char);
begin
 {if ActiveControl = DBMemo1 then Exit;}

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmDodajTG_P.DBEdit1Exit(Sender: TObject);
var
  Naz : string;
  NacObrac,vrstacenik:integer;
begin
  if (ActiveControl=BitBtn2) then Exit;
  with dmTipiProstorov do
    if TG_TP_popust_prm = 1 then begin
      if (NazivTipaPrograma(sqlTG_PopustTIP_GOST_ID.AsInteger, vrstacenik) = '') AND 
         (sqlTG_PopustTIP_GOST_ID.AsInteger<>0) then
        ActiveControl := DBEdit1;
    end
    else begin
      if (NazivTipaGosta(sqlTG_PopustTIP_GOST_ID.AsInteger, NacObrac,vrstacenik) = '') AND
         (sqlTG_PopustTIP_GOST_ID.AsInteger<>0) then
        ActiveControl := DBEdit1;
    end;
end;

procedure TfrmDodajTG_P.DBEdit2Exit(Sender: TObject);
var
  procent:double;
begin
  if (ActiveControl=DBEdit1) OR (ActiveControl=BitBtn2) then Exit;
  with dmTipiProstorov do
    if NazivPopusta(0,sqlTG_PopustPOPUST_ID.AsInteger, procent) = '' then begin
      ActiveControl := DBEdit2;
    end;
end;

procedure TfrmDodajTG_P.DBEdit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sifra : integer;
  naziv : string;
begin
  with dmTipiProstorov do
    case key of
      VK_F2 : if TG_TP_popust_prm = 1 then begin
                if ListaTipovProgramov(0, sifra, naziv) then
                  sqlTG_PopustTIP_GOST_ID.AsInteger := sifra;
              end
              else begin
                if ListaTipovGosta(sifra, naziv) then
                  sqlTG_PopustTIP_GOST_ID.AsInteger := sifra;
              end;
    end;
end;

procedure TfrmDodajTG_P.DBEdit2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sifra : integer;
  naziv : string;
  odstotek : double;
begin
  with dmTipiProstorov do
    case key of
      VK_F2 : if ListaVsehPopustov(0,sifra, naziv,odstotek) then
                sqlTG_PopustPOPUST_ID.AsInteger := sifra;
    end;
end;

procedure TfrmDodajTG_P.DBEdit9Exit(Sender: TObject);
begin
  with dmTipiProstorov do begin
    if (ActiveControl=BitBtn2) OR (sqlTG_PopustOBRAT_ID.AsInteger = 0) then Exit;

    if NazivSTR_MEST(sqlTG_PopustOBRAT_ID.AsInteger) = '' then begin
      ActiveControl := DBEdit9;
    end;
  end;
end;

procedure TfrmDodajTG_P.DBEdit9KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sifra : integer;
  naziv : string;
begin
  with dmTipiProstorov do
    case key of
      VK_F2 : if ListaSTR_MEST(sifra, naziv) then
                sqlTG_PopustOBRAT_ID.AsInteger := sifra;
    end;
end;

end.
