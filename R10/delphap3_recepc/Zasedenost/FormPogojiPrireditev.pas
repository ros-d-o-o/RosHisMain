unit FormPogojiPrireditev;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls;

type
  TfrmPogojiPrireditev = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Lprireditev: TLabel;
    edEvent: TEdit;
    cbOpombe: TCheckBox;
    cbNaprave: TCheckBox;
    cbStoritve: TCheckBox;
    procedure edEventKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    function Izbira:Boolean;
  end;

var
  frmPogojiPrireditev: TfrmPogojiPrireditev;

implementation

uses UnitListeREC,FormSQL, DataSQL;

const Database_ime = 'DBRECEPC';

{$R *.DFM}


function TfrmPogojiPrireditev.Izbira:Boolean;
begin
  Result := ShowModal=mrOK;
End;


procedure TfrmPogojiPrireditev.edEventKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
Var Id_prireditve : Integer;
    Naziv : STring;

Function ListaPrireditev(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
begin
  if FormSQL.izbira('Prireditve','Event_id;Naziv',Database_ime,
           ['Event_id=SELECT EVENT_ID, NAZIV, DATUM, DATUM_DO, URA_ZAC, URA_POSTAVITVE, PARTNER_ID, GOST_ID, PLACNIK_ID, ST_GOSTOV, STR_MESTO_ID, PRODAJNIK_ID FROM EVENTGL;ORDER BY EVENT_ID;AND EVENT_ID LIKE ''$%'' ORDER BY EVENT_ID',
            'Naziv=SELECT NAZIV, EVENT_ID, DATUM, DATUM_DOM URA_ZAC, URA_POSTAVITVE, PARTNER_ID, GOST_ID, PLACNIK_ID, ST_GOSTOV, STR_MESTO_ID, PRODAJNIK_ID FROM EVENTGL;ORDER BY NAZIV;AND NAZIV LIKE ''$%'' ORDER BY NAZIV'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

begin
  case Key of
    VK_F2     : if ListaPrireditev(Id_Prireditve,Naziv) then begin
                  edEvent.Text := IntToStr(ID_Prireditve);
//                  TSBanka.Caption := Naziv;
//                  LBanka := Naziv;
                end;

end;
End;

end.
