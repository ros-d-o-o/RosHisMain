unit DialogEmere;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls,
  wwdbedit, Wwdotdot, Wwdbcomb;

type
  TdlgEmere = class(TdlgOsnova)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    cbEM: TwwDBComboBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgEmere: TdlgEmere;

implementation

uses DataEmere;

{$R *.DFM}

initialization
  RegisterClass(TdlgEmere);
end.
