unit DialogValute;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls,
  wwdbedit, Wwdotdot, Wwdbcomb;

type
  TdlgValute = class(TdlgOsnova)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    wwDBComboBox1: TwwDBComboBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgValute: TdlgValute;

implementation

uses DataValute;

{$R *.DFM}

end.
