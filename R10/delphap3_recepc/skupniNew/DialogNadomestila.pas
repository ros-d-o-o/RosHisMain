unit DialogNadomestila;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls;

type
  TdlgNadomestila = class(TdlgOsnova)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgNadomestila: TdlgNadomestila;

implementation

uses DataNadomestila;

{$R *.DFM}

end.
