unit dialogKonti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, wwdbedit, Wwdotdot,
  Wwdbcomb, Mask, DBCtrls;

type
  TdlgKonti = class(TdlgOsnova)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label6: TLabel;
    DBEdit3: TDBEdit;
    cbSK: TwwDBComboBox;
    cbSM: TwwDBComboBox;
    cbVIR: TwwDBComboBox;
    cbDEV: TwwDBComboBox;
    cbBD: TwwDBComboBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgKonti: TdlgKonti;

implementation

uses DataKonti;

{$R *.DFM}

end.
