unit DialogOsebje;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls,
  wwdbedit, Wwdotdot, Wwdbcomb;

type
  TdlgOsebje = class(TdlgOsnova)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    dbNaziv: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    dbuser: TDBEdit;
    Label8: TLabel;
    edPriv: TDBEdit;
    btnGeslo: TSpeedButton;
    cbFunkcija: TwwDBComboBox;
    procedure dbuserExit(Sender: TObject);
    procedure btnGesloClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgOsebje: TdlgOsebje;

implementation

uses DataOsebje, DataPrijava, Globals;

{$R *.DFM}

procedure TdlgOsebje.dbuserExit(Sender: TObject);
begin
  inherited;
  if dmOsebje.tblOsebjeNAZIV.AsString='' then
     dmOsebje.tblOsebjeNAZIV.AsString:=dmOsebje.tblOsebjeUPORABNISKO_IME.AsString
end;

procedure TdlgOsebje.btnGesloClick(Sender: TObject);
begin
  inherited;
  dmPrijava.SpremembaGesla(True,True);
end;

procedure TdlgOsebje.FormShow(Sender: TObject);
begin
  inherited;
  if editPrivilegij then EdPriv.Visible:=True
  else EdPriv.Visible:=False;
end;

initialization
  RegisterClass(TdlgOsebje);
end.
