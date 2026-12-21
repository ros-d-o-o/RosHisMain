unit FormZnekPopust;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, ExtCtrls, Mask, MipsComp, Vcl.Mask;

type
  TfrmZnekPopust = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edDni: TEdit;
    edNoci: TEdit;
    edVrednost: TMaskEdit;
    ImePopusta: TEdit;
    edPopust: TEdit;
    Label4: TLabel;
    edZnesPopust: TMaskEdit;
    orgDni: TEdit;
    orgNoci: TEdit;
    orgVrednost: TMaskEdit;
    Label5: TLabel;
    Label6: TLabel;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edPopustExit(Sender: TObject);
    procedure edDniExit(Sender: TObject);
    procedure edNociExit(Sender: TObject);
    procedure edZnesPopustExit(Sender: TObject);
  private
    { Private declarations }
    StatusPop, Oseb, Dni_1, Noci_1, Dni_2, Noci_2 : Integer;
    Vred_1, Vred_2, Dajat_1, Dajat_2, ProcPop, VredPop : Double;
    procedure IzracunajVredPop;
    procedure IzracunajVred_2;
  public
    { Public declarations }
    function IzracunajZneskovniPopust(Pop_id : Integer; Procent : Double; var Vrednost : Double) : boolean;
  end;

var
  frmZnekPopust: TfrmZnekPopust;

implementation

uses
  UnitListeREC, DataOdjava, DataSQL, UnitKonvertSQL;

{$R *.DFM}

procedure TfrmZnekPopust.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

function TfrmZnekPopust.IzracunajZneskovniPopust(Pop_id : Integer; Procent : Double; var Vrednost : Double) : boolean;
var
  Proc : Double;
begin
  with dmOdjava do begin
    edPopust.Text := '';
    edPopust.Text := '';
    StatusPop := 0;
    Oseb := 1;
    Dni_1  := 0;
    Noci_1 := 0;
    Vred_1 := 0;
    Dajat_1:= 0;

    dmSQL.Query('SELECT NAZIV,ODSTOTEK,STATUS FROM POPUST WHERE POPUST_ID='+IntToStr(Pop_id), 'dbRecepc');
    if (not dmSQL.Prazno) then begin
      ImePopusta.Text := dmSQL.SQL.FieldByName('NAZIV').AsString;

      if Procent<>0 then
        ProcPop := Procent
      else
        ProcPop := dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat;

      edPopust.Text := FloatToStr(ProcPop);

      StatusPop := dmSQL.SQL.FieldByName('STATUS').AsInteger;
    end;


    dmSQL.Query('select count(1) CNT from RACUN_PRIJAVE '+
                ' where STATUS<>3 and RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger), 'dbRecepc');
    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('CNT').AsInteger<>0) then
      Oseb := 1 + dmSQL.SQL.FieldByName('CNT').AsInteger
    else
      Oseb := 1;

    Dni_1 := Trunc(tblRacuniDATUM_DO.AsDateTime) - Trunc(tblRacuniDATUM_OD.AsDateTime);


    dmSQL.Query(KonvertSQL.Prevedi_SQL(
         'select SUM(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITVE.KOLICINA,0)) as NOCI, '+
                'SUM(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as VRED, '+
                'SUM(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_TAKSE) as TAKS '+
         'from RACUN_STORITVE,STORITEV '+
         'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE '+
          ' and RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID '+
          ' and RACUN_STORITVE.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
          ' and RACUN_STORITVE.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
          ' and nvl(STORITEV.POPUST_VRSTA,STORITEV.VRSTA_STORITVE)='+IntToStr(StatusPop)), 'dbRecepc');

    if (not dmSQL.Prazno) then begin
      Noci_1 := dmSQL.SQL.FieldByName('NOCI').AsInteger;
      Vred_1 := dmSQL.SQL.FieldByName('VRED').AsFloat;
      Dajat_1:= dmSQL.SQL.FieldByName('TAKS').AsFloat;
    end;


    orgDni.Text := IntToStr(Dni_1);
    edDni.Text := IntToStr(Dni_1);

    orgNoci.Text := IntToStr(Noci_1);
    edNoci.Text := IntToStr(Noci_1);

    orgVrednost.Text := FormatFloat('###,###,##0.00',Vred_1);
    edVrednost.Text := FormatFloat('###,###,##0.00',Vred_1);

    Dni_2  := Dni_1;
    Noci_2 := Noci_1;
    Vred_2 := Vred_1;
    Dajat_2:= Dajat_1;


    IzracunajVredPop;

    ActiveControl := edDni;

    Result := ShowModal = mrOK;

    if Result then
      Vrednost := VredPop;
  end;
end;

procedure TfrmZnekPopust.IzracunajVredPop;
begin
  VredPop := Round((Vred_2 - Dajat_2) * ProcPop) / 100;
  edZnesPopust.Text := FormatFloat('###,###,##0.00',VredPop);
  {edZnesPopust.Text := FloatToStr(VredPop);}
end;

procedure TfrmZnekPopust.IzracunajVred_2;
var
  PovpC, PovpT : double;
begin
  PovpC := Vred_1 / Noci_1;
  PovpT := Dajat_1 / Noci_1;
  Vred_2 := Round((PovpC - PovpT) * Noci_2 * 100) / 100;
  Dajat_2:= Round(PovpT * Noci_2 * 100) / 100;
  edVrednost.Text := FormatFloat('###,###,##0.00',Vred_2);
end;

procedure TfrmZnekPopust.edPopustExit(Sender: TObject);
begin
  ProcPop := StrToInt(edPopust.Text);
  IzracunajVredPop;
end;

procedure TfrmZnekPopust.edDniExit(Sender: TObject);
begin
  Dni_2  := StrToInt(edDni.Text);
  Noci_2 := Dni_2 * Oseb;
  edNoci.Text := IntToStr(Noci_2);
  IzracunajVred_2;
  IzracunajVredPop;
end;

procedure TfrmZnekPopust.edNociExit(Sender: TObject);
begin
  Noci_2  := StrToInt(edNoci.Text);
  Dni_2 := Trunc(Noci_2 / Oseb);
  edDni.Text := IntToStr(Dni_2);
  IzracunajVred_2;
  IzracunajVredPop;
end;

function BrisiZnakeIzNiza(Niz : string) : string;
var
  I : integer;
begin
  repeat
    I := Pos('.',Niz);
    if I>0 then
      System.Delete(Niz,I,1);
  until I=0;

  Result := Niz;
end;

procedure TfrmZnekPopust.edZnesPopustExit(Sender: TObject);
begin
  VredPop := StrToFloat(BrisiZnakeIzNiza(edZnesPopust.Text));
  edZnesPopust.Text := FormatFloat('###,###,##0.00',VredPop);
end;

end.
