unit FormTujNaziv;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls, ComCtrls;

type
  TfrmTujNaziv = class(TForm)
    StatusBar1: TStatusBar;
    DBEdit1: TDBEdit;
    fldTujNaziv: TDBEdit;
    DBText1: TDBText;
    Label1: TLabel;
    DBEdit2: TDBEdit;
    Label2: TLabel;
    Label3: TLabel;
    Panel1: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    procedure Dokoncaj;
  public
    { Public declarations }
    procedure Spreminjanje;
    procedure Dodajanje;
  end;

var
  frmTujNaziv: TfrmTujNaziv;

implementation

uses DataJezikovneSkupine, DataStoritve, DataNazivi, DialogOsnova;

{$R *.DFM}

procedure TfrmTujNaziv.Spreminjanje;
begin
  dmNazivi.tblNazivi.Edit;
  Dokoncaj;
end;

procedure TfrmTujNaziv.Dodajanje;
begin
  with dmNazivi,dmStoritve do
    begin
      tblNazivi.Insert;
      tblNazivi['JEZIKOVNA_SKUPINA'] := TekocaJS;
      tblNazivi['VRSTA_STORITVE'] := tblStoritve['VRSTA_STORITVE'];
      tblNazivi['STORITEV_ID'] := tblStoritve['STORITEV_ID'];
    end;
  Dokoncaj;
end;

procedure TfrmTujNaziv.Dokoncaj;
begin
  ActiveControl := fldTujNaziv;
  if ShowModal=mrOk then
    begin
      dmNazivi.tblNazivi.Post;
      dmStoritve.tblStoritve.Refresh;
    end
  else
    dmNazivi.tblNazivi.Cancel;
end;

procedure TfrmTujNaziv.FormKeyPress(Sender: TObject; var Key: Char);
begin
  dlgOsnova.FormKeyPress(Sender,Key);
end;

end.
