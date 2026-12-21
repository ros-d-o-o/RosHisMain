unit FormOpomba;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, DBCtrls;

type
  TfrmOpomba = class(TForm)
    Panel1: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    Panel2: TPanel;
    Label23: TLabel;
    edOpomba: TMemo;
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmOpomba: TfrmOpomba;

implementation

uses FormOdjava, UnitPrevod, DataOdjava;

{$R *.DFM}

procedure TfrmOpomba.FormShow(Sender: TObject);
begin
  frmOpomba.Top := frmOdjava.Top + frmOdjava.ScrolVsebina.Top + 53;
  frmOpomba.Left := frmOdjava.Left + frmOdjava.OpisR_D.Left + 20;
  Label23.Caption := PrevedenTekst('Opomba raèuna ob storniranju');
  dmOdjava.OpombaStorno := '';
  edOpomba.Text := '';
  ActiveControl := edOpomba;
end;

procedure TfrmOpomba.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  dmOdjava.OpombaStorno := ' ' + edOpomba.Text;
  CanClose := not ((ModalResult = mrOk) and (Trim(dmOdjava.OpombaStorno) = ''));
//  CanClose := not ((ModalResult = mrOk) and (dmOdjava.OpombaStorno = ''));
end;

end.
