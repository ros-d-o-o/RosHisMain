unit FormZasedenostSobe;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, StdCtrls, Buttons, ExtCtrls, wwdbdatetimepicker, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmZasedenostSobe = class(TForm)
    grdPodatki: TStringGrid;
    Panel1: TPanel;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    Label1: TLabel;
    edDatumOd: TwwDBDateTimePicker;
    edDatumDo: TwwDBDateTimePicker;
    Label2: TLabel;
    sqlTipiObr: TFDQuery;
    sqlTipiObrTIP_PROSTOR_ID: TFloatField;
    sqlTipiObrNAZIV: TStringField;
    sqlTipiObrKAPACITETA: TFloatField;
    sqlTipiObrKAPACITETA_L: TFloatField;
    sqlTipiObrOBRAT_ID: TFloatField;
    ScrollBox1: TScrollBox;
    Edit1: TEdit;
    Edit2: TEdit;
    edDni: TEdit;
    Label3: TLabel;
    procedure FormActivate(Sender: TObject);
    procedure grdPodatkiEnter(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edDniChange(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
  private
    { Private declarations }
    StDni : Integer;
  public
    { Public declarations }
    procedure PostaviPodatkeInPregled;
    procedure OsveziPodatkeInPrikaz(Obr : integer; D_od,D_do : TDateTime);
    procedure PostaviPregled;
  end;

var
  frmZasedenostSobe: TfrmZasedenostSobe;

implementation

uses
  Globals, UnitListeREC, Global_params, DataSQL, AppGlob, StrFunc, DialogPlahta, 
  UnitPrevod;

{$R *.DFM}

procedure TfrmZasedenostSobe.FormActivate(Sender: TObject);
begin
  ActiveControl := grdPodatki;

  PostaviPregled;

end;

procedure TfrmZasedenostSobe.PostaviPregled;
var
  Row, X1,X2 : LongInt;
  Kapac, KapacSkup,ProstoSkup : LongInt;
  Naziv : string;

  procedure ObdelajTipProstora(CurrTip : integer);
  var
    x,y : integer;
    Prosto : integer;
    SobaOK : boolean;

    procedure PreveriPrebukiran;
    var
      I, N_prebuk : integer;
    begin
      N_prebuk := 0;

      for I:=0 to dlgPlahta.SeznamPrebukiran.Count-1 do
        with TElPrebukiran(dlgPlahta.SeznamPrebukiran.Items[I]) do begin
          if (Datum >= frmZasedenostSobe.edDatumOd.Date) AND
             (Datum <  frmZasedenostSobe.edDatumDo.Date) AND
             (TipSobe = CurrTip) then begin
            if Kol>N_prebuk then
              N_prebuk := Kol;
          end;
        end;

      Prosto := Prosto - N_prebuk;
    end;

  begin
    Prosto := 0;

    with dlgPlahta do begin
      for y:=FixRow to mreza.rowcount-1 do begin

        if (copy(mreza.cells[0,y],1,2) = IntToZeroStr(CurrTip,2)) then begin

          SobaOK := true;
          for x:=X1 to X2 do begin
            if TPodatkiCelice(mreza.Objects[x,y]).status <> 0 then begin
              SobaOK := false; Break;
            end;
          end;

          if SobaOK then
            Inc(Prosto);
        end;
      end;

      if (Prosto=0) AND CheckPrebukiran_prm then
        PreveriPrebukiran;

      Inc(Row);
      grdPodatki.RowCount := Row + 1;
      grdPodatki.Cells[1,Row] := IntToStr(CurrTip);
      grdPodatki.Cells[2,Row] := Naziv;
      grdPodatki.Cells[3,Row] := IntToStr(Kapac);
      grdPodatki.Cells[4,Row] := IntToStr(Prosto);

      ProstoSkup := ProstoSkup + Prosto;
    end;
  end;

  procedure PostaviX1X2;
  var
    I : Integer;
  begin
    with dlgPlahta do begin
      if frmZasedenostSobe.edDatumDo.Date <= frmZasedenostSobe.edDatumOd.Date then
        frmZasedenostSobe.edDatumDo.Date := frmZasedenostSobe.edDatumOd.Date + 1;

      X1 := 1;
      X2 := mreza.colcount-1;

      try
        for I:=1 to mreza.colcount-1 do begin
          if Integer(mreza.Objects[I,0]) = frmZasedenostSobe.edDatumOd.Date then
            X1 := I;
          if Integer(mreza.Objects[I,0]) = frmZasedenostSobe.edDatumDo.Date-1 then
            X2 := I;
        end;
      except
      end;
    end;
  end;

  procedure PostaviSkupaj;
  begin
    Edit1.Text := IntToStr(KapacSkup);
    Edit2.Text := IntToStr(ProstoSkup);
  end;

begin
  with dlgPlahta do begin

    if cbLezisca.Checked then
      frmZasedenostSobe.Caption := PrevedenTekst('Prikaz prostih ležišè')
    else
      frmZasedenostSobe.Caption := PrevedenTekst('Prikaz prostih sob');

    Row := 0;
    grdPodatki.RowCount := 2;
    grdPodatki.Cells[1,1] := '';
    grdPodatki.Cells[2,1] := '';
    grdPodatki.Cells[3,1] := '';
    grdPodatki.Cells[4,1] := '';

    PostaviX1X2;

    KapacSkup := 0;
    ProstoSkup:= 0;

    if sqlTipiObrOBRAT_ID.AsInteger <> Globals.TekociObrat then begin
      sqlTipiObr.Close;
      sqlTipiObr.paramByName('obrat').AsInteger:=TekociObrat;
      sqlTipiObr.paramByName('datum').AsDateTime:=frmZasedenostSobe.edDatumOd.date;
      sqlTipiObr.Open;
    end;

    sqlTipiObr.First;
    while not sqlTipiObr.EOF do begin

      Naziv := sqlTipiObrNAZIV.AsString;
      if cbLezisca.Checked then
        Kapac := sqlTipiObrKAPACITETA.AsInteger * sqlTipiObrKAPACITETA_L.AsInteger
      else
        Kapac := sqlTipiObrKAPACITETA.AsInteger;
      KapacSkup := KapacSkup + Kapac;

      ObdelajTipProstora(sqlTipiObrTIP_PROSTOR_ID.AsInteger);

      sqlTipiObr.Next;
    end;

    PostaviSkupaj;

    frmZasedenostSobe.Height := 96 + ((grdPodatki.RowCount-1) * 18);
  end;
end;

procedure TfrmZasedenostSobe.PostaviPodatkeInPregled;
var
  Osvezi : boolean;
begin
  Osvezi := false;
  if dlgPlahta.Datum_Od > edDatumOd.Date then begin
    dlgPlahta.Datum_Od := edDatumOd.Date;
    dlgPlahta.edDatumOd.Text := DateToStr(dlgPlahta.Datum_Od);
    Osvezi := true;
  end;

  if dlgPlahta.Datum_Do < edDatumDo.Date then begin
    dlgPlahta.Datum_Do := edDatumDo.Date;
    dlgPlahta.edDatumDo.Text := DateToStr(dlgPlahta.Datum_Do);
    Osvezi := true;
  end;

  if Osvezi then
    dlgPlahta.PostaviPlahto(false);

  PostaviPregled;
end;

procedure TfrmZasedenostSobe.OsveziPodatkeInPrikaz(Obr : integer; D_od,D_do : TDateTime);
var
  Osvezi : boolean;
begin
  Osvezi := false;

  edDatumOd.Date := D_od;
  edDatumDo.Date := D_do;

  if frmZasedenostSobe.edDatumDo.Date <= frmZasedenostSobe.edDatumOd.Date then
    frmZasedenostSobe.edDatumDo.Date := frmZasedenostSobe.edDatumOd.Date + 1;

  StDni := Trunc(edDatumDo.date) - Trunc(edDatumOd.date);
  edDni.Text := IntToStr(StDni);

  if dlgPlahta.Datum_Od > edDatumOd.Date then begin
    dlgPlahta.Datum_Od := edDatumOd.Date;
    dlgPlahta.edDatumOd.Text := DateToStr(dlgPlahta.Datum_Od);
    Osvezi := true;
  end;

  if dlgPlahta.Datum_Do < edDatumDo.Date then begin
    dlgPlahta.Datum_Do := edDatumDo.Date;
    dlgPlahta.edDatumDo.Text := DateToStr(dlgPlahta.Datum_Do);
    Osvezi := true;
  end;

  if Obr <> TekociObrat then begin
    TekociObrat := Obr;
    dlgPlahta.OsveziObrat;
    Osvezi := true;
  end;

  if Osvezi then
    dlgPlahta.PostaviPlahto(false);

  PostaviPregled;
end;

procedure TfrmZasedenostSobe.grdPodatkiEnter(Sender: TObject);
begin
  PostaviPodatkeInPregled;
end;

procedure TfrmZasedenostSobe.FormShow(Sender: TObject);
begin
{  grdPodatki.ColWidths[0] := 10;
  grdPodatki.ColWidths[1] := 35;
  grdPodatki.ColWidths[2] := 180;
  grdPodatki.ColWidths[3] := 46;
  grdPodatki.ColWidths[4] := 46;}
  grdPodatki.ColWidths[0] := 8;
  grdPodatki.ColWidths[1] := 30;
  grdPodatki.ColWidths[2] := 130;
  grdPodatki.ColWidths[3] := 42;
  grdPodatki.ColWidths[4] := 42;
  grdPodatki.Cells[1,0] := PrevedenTekst('Šifra');
  grdPodatki.Cells[2,0] := PrevedenTekst('Tip prostora');
  grdPodatki.Cells[3,0] := PrevedenTekst('Kapac.');
  grdPodatki.Cells[4,0] := PrevedenTekst('Prosto');

  grdPodatki.RowCount := 2;
  grdPodatki.Cells[1,1] := '';
  grdPodatki.Cells[2,1] := '';
  grdPodatki.Cells[3,1] := '';
  grdPodatki.Cells[4,1] := '';

  Edit1.Text := '';
  Edit2.Text := '';

  if (dlgPlahta.Datum_Od+1)=Date then
    edDatumOd.date := dlgPlahta.Datum_Od+1
  else
    edDatumOd.date := dlgPlahta.Datum_Od;
  edDatumDo.date := dlgPlahta.Datum_Do;

  if frmZasedenostSobe.edDatumDo.Date <= frmZasedenostSobe.edDatumOd.Date then
    frmZasedenostSobe.edDatumDo.Date := frmZasedenostSobe.edDatumOd.Date + 1;

  StDni := Trunc(edDatumDo.date) - Trunc(edDatumOd.date);
  edDni.Text := IntToStr(StDni);


  sqlTipiObr.Close;
  sqlTipiObr.paramByName('obrat').AsInteger:=TekociObrat;
  sqlTipiObr.paramByName('datum').AsDateTime:=edDatumOd.date;
  sqlTipiObr.Open;

  frmZasedenostSobe.Top := dlgPlahta.Top + dlgPlahta.Mreza.Top + 60;
  frmZasedenostSobe.Left := dlgPlahta.Left + dlgPlahta.Width - frmZasedenostSobe.Width - 10;
  frmZasedenostSobe.Width := 270;
//  frmZasedenostSobe.Width := 320;
//  frmZasedenostSobe.Width := 350;
end;

procedure TfrmZasedenostSobe.edDniChange(Sender: TObject);
var
  C : integer;
begin
  try
    Val(edDni.Text,StDni,C);
    if C=0 then
      edDatumDo.date := edDatumOd.date + StDni;
  except
  end;
end;

procedure TfrmZasedenostSobe.edDatumOdExit(Sender: TObject);
begin
  if frmZasedenostSobe.edDatumDo.Date <= frmZasedenostSobe.edDatumOd.Date then
    frmZasedenostSobe.edDatumDo.Date := frmZasedenostSobe.edDatumOd.Date + 1;

  StDni := Trunc(edDatumDo.date) - Trunc(edDatumOd.date);
  edDni.Text := IntToStr(StDni);
end;

end.
