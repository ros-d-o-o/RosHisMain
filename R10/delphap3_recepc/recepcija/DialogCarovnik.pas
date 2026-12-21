unit DialogCarovnik;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Buttons, ExtCtrls, Mask, DBCtrls, wwdbdatetimepicker;

type
  TdlgCarovnik = class(TForm)
    pnlGumbi: TPanel;
    btnPotrditev1: TBitBtn;
    BitBtn1: TBitBtn;
    StatusBar: TStatusBar;
    Label3: TLabel;
    Label4: TLabel;
    Label1: TLabel;
    edCena: TMaskEdit;
    Label2: TLabel;
    cbOhrani: TCheckBox;
    edVrsta: TEdit;
    edNaziv: TEdit;
    cbValute: TDBLookupComboBox;
    edDatumOd: TwwDBDateTimePicker;
    Label5: TLabel;
    procedure FormActivate(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function SpremembaCene(ID,Vrsta,Storitev:Integer;
                           var Cena:Double;var Valuta:Integer;var Ohrani:Boolean; var Datum : TDateTime):Boolean;
  end;

var
  dlgCarovnik: TdlgCarovnik;

implementation

uses DataCenik, DataCeneCenika, DataStoritveOsnova, DataValute, DataImena,
  DataValuteOsnova, DialogOsnova, Global_params;

{$R *.DFM}

function TdlgCarovnik.SpremembaCene(ID,Vrsta,Storitev:Integer;var Cena:Double;
                                    var Valuta:Integer;var Ohrani:Boolean; var Datum : TDateTime):Boolean;
begin
  Label5.Visible := ID = 1;
  edDatumOd.Visible := ID = 1;

  edVrsta.Text := dmImena.ImeVrste[Vrsta];
  edNaziv.Text := dmStoritveOsnova.ImeStoritve(Vrsta,Storitev);
  cbOhrani.Checked := true; {StoritevJeObrok(Vrsta) or StoritevJeDajatev(Vrsta);}
  cbOhrani.Visible := cbOhrani.Checked;
  cbValute.KeyValue := VodilnaValuta_prm;
  edDatumOd.date := Date;;

  ActiveControl := cbValute;
  {ActiveControl := edCena;
  edCena.SelectAll;}
  Result := ShowModal=mrOk;
  if Result then
    begin
      Cena := StrToFloat(Trim(edCena.Text));
      Ohrani := cbOhrani.Checked;
      Valuta := cbValute.KeyValue;
      Datum := edDatumOd.date;
    end;
end;

procedure TdlgCarovnik.FormActivate(Sender: TObject);
begin
  CreateCaret(Handle,0,10,0);
end;

procedure TdlgCarovnik.FormDeactivate(Sender: TObject);
begin
  CreateCaret(Handle,0,0,0);
end;

procedure TdlgCarovnik.FormCreate(Sender: TObject);
begin
  OnKeyPress := dlgOsnova.FormKeyPress;
end;

end.
