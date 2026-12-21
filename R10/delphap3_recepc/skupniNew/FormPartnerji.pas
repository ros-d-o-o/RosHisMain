unit FormPartnerji;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, Grids, DBGrids, StdCtrls, DBCtrls, Buttons, ExtCtrls,
  ComCtrls;

type
  TfrmPartnerji = class(TfrmOsnova)
    procedure btnPrint2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPartnerji: TfrmPartnerji;

implementation

//uses DataPartnerji, ReportPartnerji;
uses DataPartnerji;

{$R *.DFM}

procedure TfrmPartnerji.btnPrint2Click(Sender: TObject);
begin
  inherited;
(*  try
    QRpartnerji:=TQRpartnerji.Create(Self);
    ReportPartnerji.QRpartnerji.Preview;
  Finally
    ReportPartnerji.QRpartnerji.Free;
    QRpartnerji:=Nil;
  end;
*)
end;

end.
