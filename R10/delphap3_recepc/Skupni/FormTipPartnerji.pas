unit FormTipPartnerji;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls;

type
  TfrmTipPartnerji = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTipPartnerji: TfrmTipPartnerji;

implementation

uses DataTipPartnerji;

{$R *.DFM}

initialization
  RegisterClass(TfrmTipPartnerji);
end.
