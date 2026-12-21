unit FormPrijava;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls, DataPrijavaOsnova;

type
  TfrmPrijava = class(TForm)
    Panel1: TPanel;
    StatusBar1: TStatusBar;
    btnOk: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    edUporabniskoIme: TEdit;
    edGeslo: TEdit;
    procedure btnOkClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    FStevecPonovitev  : Integer;
    FDataModule : TdmPrijavaOsnova;
  public
    { Public declarations }
    function Prijava(dm:TdmPrijavaOsnova):Boolean;
  end;

var
  MaxSteviloPonovitev : Integer = 5;

implementation

uses AppGlob, Global_params;

{$R *.DFM}

function TfrmPrijava.Prijava(dm:TdmPrijavaOsnova):Boolean;
begin
  FStevecPonovitev := 0;
  FDataModule := dm;
  edUporabniskoIme.Text := '';
  edGeslo.Text := '';
  ActiveControl := edUporabniskoIme;
  Result := ShowModal=mrOk;
end;

procedure TfrmPrijava.btnOkClick(Sender: TObject);
var
  Napaka : Integer;
begin
  Napaka := FDataModule.PrijaviUporabnika(Trim(edUporabniskoIme.Text),Trim(edGeslo.Text));
  if Napaka=0 then
    ModalResult := mrOk { OK }
  else
    begin
      Inc(FStevecPonovitev);
      if FStevecPonovitev>MaxSteviloPonovitev then
        ModalResult := mrCancel
      else
        begin
          MessageBeep(0);
          ModalResult := mrNone;
          if Napaka=1 then { napacno uporabnisko ime }
            begin
              SplosnaNapaka('Napaèno uporabniško ime !');
              edUporabniskoIme.Text := '';
              edGeslo.Text := '';
              ActiveControl := edUporabniskoIme;
            end
          else
            begin
              SplosnaNapaka('Napaèno geslo !');
              edGeslo.Text := '';
              ActiveControl := edGeslo;
            end;
        end;
    end;
end;

procedure TfrmPrijava.FormCreate(Sender: TObject);
begin
  Prevedi_formo(14, self);
end;

end.
