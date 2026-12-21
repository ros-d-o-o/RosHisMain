unit FormRecpMain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Menus, ExtCtrls;

type
  TfrmRecpMain = class(TForm)
    StatusBar1: TStatusBar;
    btnPrijava: TButton;
    btnOdjava: TButton;
    btnRezervac: TButton;
    btnObracun: TButton;
    btnRecListe: TButton;
    MainMenu: TMainMenu;
    miPrijava: TMenuItem;
    miOdjava: TMenuItem;
    pnlReceptor: TPanel;
    Receptor: TLabel;
    btnStatistika: TButton;
    btnBelezke: TButton;
    procedure btnOdjavaClick(Sender: TObject);
    procedure btnObracunClick(Sender: TObject);
    procedure btnRecListeClick(Sender: TObject);
    procedure btnPrijavaClick(Sender: TObject);
    procedure miPrijavaClick(Sender: TObject);
    procedure miOdjavaClick(Sender: TObject);
    procedure UpostevajUporabnika;
    procedure FormShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnRezervacClick(Sender: TObject);
    procedure btnStatistikaClick(Sender: TObject);
    procedure btnBelezkeClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRecpMain: TfrmRecpMain;

implementation

uses DataPrijava, InitOdjava, InitObracun, InitStatistika,
     InitPrijava, InitRec_liste, Rezervacije, MenuRezv, InitBelezke,
  UnitKonvertSQL;

{$R *.DFM}

procedure TfrmRecpMain.btnOdjavaClick(Sender: TObject);
begin
  ZazeniOdjava;
end;

procedure TfrmRecpMain.btnObracunClick(Sender: TObject);
begin
  ZazeniObracun;
end;

procedure TfrmRecpMain.btnStatistikaClick(Sender: TObject);
begin
  ZazeniStatistiko;
end;

procedure TfrmRecpMain.btnRecListeClick(Sender: TObject);
begin
  ZazeniRec_liste;
end;

procedure TfrmRecpMain.btnPrijavaClick(Sender: TObject);
begin
  ZazeniPrijavo;
end;

procedure TfrmRecpMain.btnRezervacClick(Sender: TObject);
begin
  frmMenuRcp.ShowModal;
end;

procedure TfrmRecpMain.btnBelezkeClick(Sender: TObject);
begin
  ZazeniBelezke;
end;

procedure TfrmRecpMain.UpostevajUporabnika;
var
  Vidno : Boolean;

  function PrivilegijOK : boolean;
  begin
    Result := false;

    if dmPrijava.Privilegiji <> '' then
      Result := dmPrijava.Privilegiji[1] = 'X'
  end;

begin
  Vidno := dmPrijava.Uporabnik>0;

  if Vidno then
    Receptor.Caption := dmPrijava.tblPrijava['NAZIV']
  else
    Receptor.Caption := '';

  {miPrijava.Visible := not Vidno;}

  btnPrijava.Enabled := Vidno;
  btnOdjava.Enabled := Vidno;
  btnRezervac.Enabled := Vidno;
  btnObracun.Enabled := Vidno;
  btnRecListe.Enabled := Vidno;
  btnStatistika.Enabled := Vidno and PrivilegijOK;
  btnBelezke.Enabled := Vidno;
end;

procedure TfrmRecpMain.miPrijavaClick(Sender: TObject);
begin
  if dmPrijava.Prijava then
    UpostevajUporabnika;
end;

procedure TfrmRecpMain.miOdjavaClick(Sender: TObject);
begin
  dmPrijava.Odjava;
  UpostevajUporabnika;
end;

procedure TfrmRecpMain.FormShow(Sender: TObject);
begin
  Receptor.Caption := dmPrijava.tblPrijava['NAZIV'];
  UpostevajUporabnika;

  KonvertSQL.debug := false;
  KonvertSQL.Zapisi_SQL_Stavke_v_objekte;
end;

procedure TfrmRecpMain.FormActivate(Sender: TObject);
begin
  Screen.Cursor := crArrow;
end;

end.
