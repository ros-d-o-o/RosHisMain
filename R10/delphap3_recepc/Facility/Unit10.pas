unit Unit10;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TForm10 = class(TForm)
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form10: TForm10;

implementation

uses Facility1_wsdl;

{$R *.dfm}

procedure TForm10.Button1Click(Sender: TObject);
var

 ws : ISvcROS;
 Frezervacija : ReservationTp;
 Fodgovor : ResponseType;
 Fnapaka : string;

Begin

  ws:=GetISvcROS;
  Frezervacija:=ReservationTp.create;
  Frezervacija.FDults:='test';

  Fodgovor:=ResponseType2.create;
  Fodgovor:=GetISvcROS.FacilitySiReservation(Frezervacija);
  ShowMessage(Fodgovor.fault);  //èe je '' je ok  .. èe ni prazen javbui napako in veš da ni knjiženo


end;

end.
