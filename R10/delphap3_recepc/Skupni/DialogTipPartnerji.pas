unit DialogTipPartnerji;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls,
  wwdbedit, Wwdotdot, Wwdbcomb;

type
  TdlgTipPartnerji = class(TdlgOsnova)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    cbTipstrm: TwwDBComboBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgTipPartnerji: TdlgTipPartnerji;

implementation

uses DataTipPartnerji;

{$R *.DFM}

initialization
  RegisterClass(TdlgTipPartnerji);
end.
