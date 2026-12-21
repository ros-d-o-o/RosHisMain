unit DialogOsebje;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, wwdbedit, Wwdotdot, Wwdbcomb, StdCtrls, Mask, DBCtrls,
  Buttons, ExtCtrls, ComCtrls;

type
  TdlgOsebje = class(TdlgOsnova)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label7: TLabel;
    dbuser: TDBEdit;
    Label2: TLabel;
    dbNaziv: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    cbFunkcija: TwwDBComboBox;
    DBEdit4: TDBEdit;
    Label4: TLabel;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label8: TLabel;
    edPriv: TDBEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgOsebje: TdlgOsebje;

implementation

uses dataOsebje;

{$R *.DFM}

end.
