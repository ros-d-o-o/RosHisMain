unit DialogTarife;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls;

type
  TdlgTarife = class(TdlgOsnova)
    Label1: TLabel;
    DBEditTarifa: TDBEdit;
    Label2: TLabel;
    DBEditOznaka: TDBEdit;
    Label3: TLabel;
    DBEditDavek: TDBEdit;
    Label4: TLabel;
    DBEditTip: TDBEdit;
    Label5: TLabel;
    DBEditLastnosti: TDBEdit;
    Label6: TLabel;
    DBEditNaziv: TDBEdit;
    Label7: TLabel;
    DBEdit1: TDBEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgTarife: TdlgTarife;

implementation

uses DataTarife;

{$R *.DFM}

initialization
  RegisterClass(TdlgTarife);
end.
