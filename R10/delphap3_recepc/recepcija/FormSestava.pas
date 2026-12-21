unit FormSestava;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGrids;

type
  TfrmSestava = class(TForm)
    grdSestava: TDBGrid;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    btnNova: TBitBtn;
    btnSprememba: TBitBtn;
    btnBrisanje: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    procedure btnNovaClick(Sender: TObject);
    procedure btnSpremembaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Prikaz(Vrsta,Sifra:Integer);
  end;

var
  frmSestava: TfrmSestava;

implementation

uses DataSestavaStoritve, FormIzbiraVrste, DataStoritve, DialogSestavaStoritve,
  DialogStoritve;

{$R *.DFM}

procedure TfrmSestava.Prikaz(Vrsta,Sifra:Integer);
begin
  dmSestavaStoritve.NastaviRange(Vrsta,Sifra);
  Show;
end;

procedure TfrmSestava.btnNovaClick(Sender: TObject);
var
  Vrsta : Integer;
begin
  frmIzbiraVrste.IzbiraVrsteStoritve(Vrsta);
  dmStoritve.TekocaVrstaStoritve := Vrsta;
  dlgSestavaStoritve.DodajanjeSestavine;
end;

procedure TfrmSestava.btnSpremembaClick(Sender: TObject);
begin
  with dmSestavaStoritve do
    begin
      dmStoritve.TekocaVrstaStoritve := tblSestavaStoritve['VRSTA_STORITVE'];
      dmStoritve.tblStoritve.Locate('STORITEV_ID',tblSestavaStoritve['STORITEV_ID'],[]);
    end;
  dlgSestavaStoritve.SpreminjanjeSestavine;
end;

end.
