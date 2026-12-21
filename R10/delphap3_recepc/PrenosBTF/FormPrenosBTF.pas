unit FormPrenosBTF;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TfrmPrenosBTF = class(TForm)
    btnPrenosPartner: TButton;
    btnPrenosGost: TButton;
    procedure btnPrenosPartnerClick(Sender: TObject);
    procedure btnPrenosGostClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrenosBTF: TfrmPrenosBTF;

implementation

uses FormPrenosPartner, FormPrenosGost;

{$R *.DFM}

procedure TfrmPrenosBTF.btnPrenosPartnerClick(Sender: TObject);
begin
  frmPrenosPartner.ShowModal;
end;

procedure TfrmPrenosBTF.btnPrenosGostClick(Sender: TObject);
begin
  frmPrenosGost.ShowModal;
end;

end.
