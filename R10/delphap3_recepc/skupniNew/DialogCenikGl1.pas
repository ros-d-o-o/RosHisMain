unit DialogCenikGl1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, DBCtrls,
  wwdbdatetimepicker, Mask;

type
  TdlgCebnikGl1 = class(TdlgOsnova)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    wwDBDateTimePicker1: TwwDBDateTimePicker;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBMemo1: TDBMemo;
    Label5: TLabel;
    Label6: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgCebnikGl1: TdlgCebnikGl1;

implementation

uses DataCenikGl;

{$R *.DFM}

end.
