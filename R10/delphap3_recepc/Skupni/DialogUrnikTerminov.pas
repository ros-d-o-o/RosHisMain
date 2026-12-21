unit DialogUrnikTerminov;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls;

type
  TdlgUrnikTerapij = class(TdlgOsnova)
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
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit7: TDBEdit;
    Label8: TLabel;
    DBEdit8: TDBEdit;
    Label9: TLabel;
    DBEdit9: TDBEdit;
    Label10: TLabel;
    DBEdit10: TDBEdit;
    Label11: TLabel;
    DBstat_ter: TDBEdit;
    Label12: TLabel;
    DBTerapevt: TDBEdit;
    Label13: TLabel;
    dbKazalter: TDBEdit;
    Label14: TLabel;
    DBPlacnik: TDBEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgUrnikTerapij: TdlgUrnikTerapij;

implementation

uses DataUrnikterminov, DataUrnikTerapij;

{$R *.DFM}

end.
