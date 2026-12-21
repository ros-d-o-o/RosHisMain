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
    cbTipPlacilo: TwwDBComboBox;
    procedure DBEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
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

procedure TdlgValute.DBEdit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
//  IF KEY=VK_F2 THEN

end;
initialization
  RegisterClass(TdlgValute);

end.
