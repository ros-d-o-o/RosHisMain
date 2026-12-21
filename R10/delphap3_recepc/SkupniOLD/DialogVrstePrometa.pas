unit DialogVrstePrometa;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls;

type
  TdlgVrstePrometa = class(TdlgOsnova)
    DbVrstaPrometa: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label1: TLabel;
    dbSkupinaPrometa: TDBEdit;
    Label5: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgVrstePrometa: TdlgVrstePrometa;

implementation

{$R *.DFM}

initialization
  RegisterClass(TdlgVrstePrometa);
end.
