unit DialogNivo3;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, DBCtrls, Mask;

type
  TdlgNivo3 = class(TdlgOsnova)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    Label5: TLabel;
    DBEdit4: TDBEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgNivo3: TdlgNivo3;

implementation

uses DataNivo3;

{$R *.DFM}

end.
