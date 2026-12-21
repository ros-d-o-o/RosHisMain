unit FormOpombaKK;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit;

type
  TfrmOpombaKK = class(TForm)
    Panel1: TPanel;
    pnlGumbi: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    Label3: TLabel;
    edTekst: TcxTextEdit;
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function PodajOpomboKK(var Opomba : string) : boolean;
  end;

var
  frmOpombaKK: TfrmOpombaKK;

implementation

{$R *.dfm}

procedure TfrmOpombaKK.FormShow(Sender: TObject);
begin
  edTekst.Text := '';
  if edTekst.canfocus then
    edTekst.setfocus;
end;

function TfrmOpombaKK.PodajOpomboKK(var Opomba : string) : boolean;
begin
  Result := frmOpombaKK.ShowModal = mrOK;

  if Result then
    Opomba := Trim(edTekst.Text)
  else
    Opomba := '';
end;

procedure TfrmOpombaKK.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := not ((ModalResult = mrOk) and (Trim(edTekst.Text) = ''));
end;

end.
