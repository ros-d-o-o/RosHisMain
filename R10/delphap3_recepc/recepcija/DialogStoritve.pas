unit DialogStoritve;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogStoritveOsnova, StdCtrls, Buttons, ComCtrls, Mask, DBCtrls,
  ExtCtrls, wwdbdatetimepicker;

type
  TdlgStoritve = class(TdlgStoritveOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgStoritve: TdlgStoritve;

implementation

uses DataStor_kriterij;

{$R *.DFM}

end.
