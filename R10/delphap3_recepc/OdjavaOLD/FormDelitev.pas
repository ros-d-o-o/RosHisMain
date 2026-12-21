unit FormDelitev;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, ComCtrls, StdCtrls, Buttons, ExtCtrls, Grids, MipsComp, Mask, 
  Vcl.Mask;

type
  TfrmDelitev = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    ScrollBox1: TScrollBox;
    Label1: TLabel;
    Label2: TLabel;
    edtOpisRacuna_1: TEdit;
    edtOpisRacuna_2: TEdit;
    edtOpisRacuna_3: TEdit;
    edtOpisRacuna_4: TEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    edtZnesek_1: TMaskEdit;
    edtZnesek_2: TMaskEdit;
    edtZnesek_3: TMaskEdit;
    edtZnesek_4: TMaskEdit;
    rgVecRacunov: TRadioGroup;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edtZnesek_1Exit(Sender: TObject);
    procedure edtZnesek_2Exit(Sender: TObject);
    procedure edtZnesek_3Exit(Sender: TObject);
  private
    { Private declarations }
    Znesek_1,Znesek_2,Znesek_3,Znesek_4 : Double;
  public
    { Public declarations }
    function DolociDelitevRacuna : boolean;
    procedure NapolniOpise;
  end;

var
  frmDelitev: TfrmDelitev;

implementation

uses
  DataOdjava, OdjavaGlob, Global_params, DataSQL, UnitKonvertSQL;

{$R *.DFM}

procedure TfrmDelitev.NapolniOpise;
var
  I : integer;
begin
  with dmOdjava do begin
    edtOpisRacuna_1.Text := '';
    edtZnesek_1.Text := '';
    edtOpisRacuna_2.Text := '';
    edtZnesek_2.Text := '';
    edtOpisRacuna_3.Text := '';
    edtZnesek_3.Text := '';
    edtOpisRacuna_4.Text := '';
    edtZnesek_4.Text := '';

    I := 0;

    dmSQL.Query(KonvertSQL.Prevedi_SQL(
                'select STORITEV.NAZIV, '+
                       'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                       'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek '+
           'from RACUN_STORITVE,STORITEV '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                 'RACUN_STORITVE.STATUS<>3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                 'RACUN_STORITVE.VRSTA_STORITVE=6 and ' +
                 'STORITEV.STS_AKT = 1 ' +
           ' group by STORITEV.NAZIV'), 'dbRecepc');

    while (not dmSQL.SQL.Eof) AND (I<4) do begin
      Inc(I);

      case I of
        1 : begin
              edtOpisRacuna_1.Text := dmSQL.SQL.FieldByName('NAZIV').AsString;
              edtZnesek_1.Text := dmSQL.SQL.FieldByName('ZNESEK').AsString;
            end;
        2 : begin
              edtOpisRacuna_2.Text := dmSQL.SQL.FieldByName('NAZIV').AsString;
              edtZnesek_2.Text := dmSQL.SQL.FieldByName('ZNESEK').AsString;
            end;
        3 : begin
              edtOpisRacuna_3.Text := dmSQL.SQL.FieldByName('NAZIV').AsString;
              edtZnesek_3.Text := dmSQL.SQL.FieldByName('ZNESEK').AsString;
            end;
        4 : begin
              edtOpisRacuna_4.Text := dmSQL.SQL.FieldByName('NAZIV').AsString;
              edtZnesek_4.Text := dmSQL.SQL.FieldByName('ZNESEK').AsString;
            end;
      end;

      dmSQL.SQL.Next;
    end;
  end;
end;

function TfrmDelitev.DolociDelitevRacuna : boolean;
begin
  with dmOdjava do begin
    edtOpisRacuna_1.Text := '';
    edtZnesek_1.Text := '';
    edtOpisRacuna_2.Text := '';
    edtZnesek_2.Text := '';
    edtOpisRacuna_3.Text := '';
    edtZnesek_3.Text := '';
    edtOpisRacuna_4.Text := '';
    edtZnesek_4.Text := '';

    BtnOK.Enabled := false;
    rgVecRacunov.ItemIndex := 0;
    rgVecRacunov.Visible := false;

    if Recepcija_prm='GOLF' then begin
      NapolniOpise;
      edtOpisRacuna_1.Enabled := true;
      edtZnesek_1.Enabled := true;
      edtOpisRacuna_2.Enabled := true;
      edtZnesek_2.Enabled := true;
      edtOpisRacuna_3.Enabled := true;
      edtZnesek_3.Enabled := true;
      edtOpisRacuna_4.Enabled := true;
      edtZnesek_4.Enabled := true;

      BtnOK.Enabled := true;

      ActiveControl := BtnOK;
    end
    else begin
      edtOpisRacuna_1.Text := TekstOpisRacuna_prm;
      edtZnesek_1.Text := FormatFloat('###,###,##0.00',tblRacuniPlacano.Value);

      ActiveControl := edtZnesek_1;
    end;

    Znesek_1 := tblRacuniPlacano.Value;
    Znesek_2 := 0;
    Znesek_3 := 0;
    Znesek_4 := 0;



    Result := ShowModal = mrOK;
  end;
end;

procedure TfrmDelitev.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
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

procedure TfrmDelitev.edtZnesek_1Exit(Sender: TObject);
var
  Znesek : Double;
begin
  if Recepcija_prm='GOLF' then Exit;
  try
    Znesek := StrToFloat(BrisiZnakeIzNiza(edtZnesek_1.Text));
    edtZnesek_1.Text := FormatFloat('###,###,##0.00',Znesek);

    Znesek_1 := Znesek;

    if ABS(Znesek_1 - dmOdjava.tblRacuniPlacano.Value) > 0.001 then begin
      edtOpisRacuna_2.Enabled := true;
      edtZnesek_2.Enabled := true;
      edtOpisRacuna_2.Text := TekstOpisRacuna_prm;
      edtZnesek_2.Text := FormatFloat('###,###,##0.00',dmOdjava.tblRacuniPlacano.Value-Znesek_1);

      rgVecRacunov.Visible := true;

      ActiveControl := edtZnesek_2;
    end
    else begin
      edtOpisRacuna_2.Text := '';
      edtZnesek_2.Text := '';
      edtOpisRacuna_3.Text := '';
      edtZnesek_3.Text := '';
      edtOpisRacuna_4.Text := '';
      edtZnesek_4.Text := '';
      edtOpisRacuna_2.Enabled := false;
      edtZnesek_2.Enabled := false;
      edtOpisRacuna_3.Enabled := false;
      edtZnesek_3.Enabled := false;
      edtOpisRacuna_4.Enabled := false;
      edtZnesek_4.Enabled := false;

      rgVecRacunov.Visible := false;

      BtnOK.Enabled := true;
      ActiveControl := BtnOK;
    end;

  except
    Znesek := 0;
    ActiveControl := edtZnesek_1;
    SplosnaNapaka('Vnešeni niz znakov ni pravilna vrednost!');
  end;
end;

procedure TfrmDelitev.edtZnesek_2Exit(Sender: TObject);
var
  Znesek : Double;
begin
  if Recepcija_prm='GOLF' then Exit;
  try
    Znesek := StrToFloat(BrisiZnakeIzNiza(edtZnesek_2.Text));
    edtZnesek_2.Text := FormatFloat('###,###,##0.00',Znesek);

    Znesek_2 := Znesek;

 //   if (Znesek_1 + Znesek_2 ) <> dmOdjava.tblRacuniPlacano.Value then begin
    if ABS((Znesek_1 + Znesek_2 ) - dmOdjava.tblRacuniPlacano.Value) > 0.001 then begin
      edtOpisRacuna_3.Enabled := true;
      edtZnesek_3.Enabled := true;
      edtOpisRacuna_3.Text := TekstOpisRacuna_prm;
      edtZnesek_3.Text := FormatFloat('###,###,##0.00',dmOdjava.tblRacuniPlacano.Value-(Znesek_1+Znesek_2));
      ActiveControl := edtZnesek_3;
    end
    else begin
      edtOpisRacuna_3.Text := '';
      edtZnesek_3.Text := '';
      edtOpisRacuna_4.Text := '';
      edtZnesek_4.Text := '';
      edtOpisRacuna_3.Enabled := false;
      edtZnesek_3.Enabled := false;
      edtOpisRacuna_4.Enabled := false;
      edtZnesek_4.Enabled := false;

      BtnOK.Enabled := true;
      ActiveControl := BtnOK;
    end;

  except
    Znesek := 0;
    ActiveControl := edtZnesek_2;
    SplosnaNapaka('Vnešeni niz znakov ni pravilna vrednost!');
  end;
end;

procedure TfrmDelitev.edtZnesek_3Exit(Sender: TObject);
var
  Znesek : Double;
begin
  if Recepcija_prm='GOLF' then Exit;
  try
    Znesek := StrToFloat(BrisiZnakeIzNiza(edtZnesek_3.Text));
    edtZnesek_3.Text := FormatFloat('###,###,##0.00',Znesek);

    Znesek_3 := Znesek;

    if ABS((Znesek_1 + Znesek_2 + Znesek_3) - dmOdjava.tblRacuniPlacano.Value) > 0.001 then begin
      edtOpisRacuna_4.Enabled := true;
      edtOpisRacuna_4.Text := TekstOpisRacuna_prm;
      edtZnesek_4.Text := FormatFloat('###,###,##0.00',dmOdjava.tblRacuniPlacano.Value-(Znesek_1+Znesek_2+Znesek_3));
      Znesek_4 := dmOdjava.tblRacuniPlacano.Value-(Znesek_1+Znesek_2+Znesek_3);
    end
    else begin
      edtOpisRacuna_4.Text := '';
      edtZnesek_4.Text := '';
      edtOpisRacuna_4.Enabled := false;
      edtZnesek_4.Enabled := false;
    end;

    BtnOK.Enabled := true;
    ActiveControl := BtnOK;

  except
    Znesek := 0;
    ActiveControl := edtZnesek_3;
    SplosnaNapaka('Vnešeni niz znakov ni pravilna vrednost!');
  end;
end;

end.
