unit FormVingPremesti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Mask;

type
  TfrmVingPremesti = class(TForm)
    ScrollBox1: TScrollBox;
    Label1: TLabel;
    EditIme: TEdit;
    Label2: TLabel;
    EditSoba_old: TEdit;
    Label3: TLabel;
    EditSoba_new: TEdit;
    Label4: TLabel;
    EditOdDatum: TMaskEdit;
    EditDoDatum: TMaskEdit;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    EditUraOd: TMaskEdit;
    EditUraDo: TMaskEdit;
    Label5: TLabel;
    Label6: TLabel;
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function PodatkiPremestitve(ID : byte; ImeGosta : string;
                                var Soba_old,Soba_new : integer;
                                var Datum_od,Datum_do : TDateTime) : boolean;
  end;

var
  frmVingPremesti: TfrmVingPremesti;

implementation

{$R *.DFM}

function TfrmVingPremesti.PodatkiPremestitve(ID : byte; ImeGosta : string;
                                             var Soba_old,Soba_new : integer;
                                             var Datum_od,Datum_do : TDateTime) : boolean;
begin
  EditIme.Text := ImeGosta;
  EditSoba_old.Text := IntToStr(Soba_old);
  EditSoba_new.Text := IntToStr(Soba_new);
  EditOdDatum.Text := DateToStr(Int(Datum_od));
  EditDoDatum.Text := DateToStr(Int(Datum_do));
  EditUraOd.Text := TimeToStr(Datum_od);
  EditUraDo.Text := TimeToStr(Datum_do);

  if ID = 1 then begin
    EditUraDo.Text := TimeToStr(EncodeTime(13,0,0,0));
    Label2.Caption := 'Prejšnja soba';
    Label3.Visible := true;
    EditSoba_new.Visible := true;
    ActiveControl := EditSoba_old;
  end
  else begin
    Label2.Caption := 'Številka sobe';
    Label3.Visible := false;
    EditSoba_new.Visible := false;
    ActiveControl := EditDoDatum;
  end;

  if ShowModal = mrOK then begin
    Result := true;
    Soba_old := StrToInt(EditSoba_old.Text);
    Soba_new := StrToInt(EditSoba_new.Text);
    Datum_od := Int(StrToDate(EditOdDatum.Text)) +
                Frac(StrToTime(EditUraOd.Text));
    Datum_do := Int(StrToDate(EditDoDatum.Text)) +
                Frac(StrToTime(EditUraDo.Text));
  end
  else
    Result := false;
end;

procedure TfrmVingPremesti.FormActivate(Sender: TObject);
begin
  {ActiveControl := EditSoba_old;}
end;

end.
