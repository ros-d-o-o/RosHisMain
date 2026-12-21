unit FormIzpisPlahta;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Qrctrls, quickrpt, Printers, Db, ExtCtrls;

type
  TFrmIzpisPlahta = class(TForm)
    QuickRep1: TQuickRep;
    PageHeader: TQRBand;
    PageFooter: TQRBand;
    QRSysData1: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    Datum: TQRLabel;
    Detail: TQRBand;
    Soba: TQRLabel;
    P1: TQRLabel;
    QRShape1: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    OdDatuma: TQRLabel;
    DoDatuma: TQRLabel;
    QRLabel6: TQRLabel;
    NazivObrata: TQRLabel;
    P2: TQRLabel;
    P3: TQRLabel;
    P4: TQRLabel;
    P5: TQRLabel;
    P6: TQRLabel;
    P7: TQRLabel;
    P8: TQRLabel;
    P9: TQRLabel;
    P10: TQRLabel;
    P11: TQRLabel;
    P12: TQRLabel;
    P13: TQRLabel;
    P14: TQRLabel;
    P15: TQRLabel;
    P16: TQRLabel;
    P17: TQRLabel;
    P18: TQRLabel;
    P19: TQRLabel;
    P20: TQRLabel;
    P21: TQRLabel;
    P22: TQRLabel;
    P23: TQRLabel;
    P24: TQRLabel;
    P25: TQRLabel;
    P26: TQRLabel;
    P30: TQRLabel;
    P29: TQRLabel;
    P28: TQRLabel;
    P27: TQRLabel;
    S1: TQRShape;
    N1: TQRShape;
    N2: TQRShape;
    N3: TQRShape;
    N4: TQRShape;
    N5: TQRShape;
    C1: TQRShape;
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure OdDatumaPrint(sender: TObject; var Value: String);
    procedure DoDatumaPrint(sender: TObject; var Value: String);
    procedure DatumPrint(sender: TObject; var Value: String);
    procedure NazivObrataPrint(sender: TObject; var Value: String);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure DetailAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    { Private declarations }
    Row : LongInt;
  public
    { Public declarations }
    procedure IzpisiPlahto;
  end;

var
  FrmIzpisPlahta: TFrmIzpisPlahta;

implementation

uses
  Globals, DialogPlahta, Global_params;

{$R *.DFM}

const
  WDan = 32;
  Levo = 60;

procedure TFrmIzpisPlahta.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  X,Status,Dan,Dni,ItiP,ID : Integer;
  Naziv,Ime : string;
  myLabel: TQRLabel;


  procedure ObdelajItiPolje;
  var
    Barva : TColor;
  begin
    myLabel := (self.FindComponent('P'+IntToStr(ItiP)) as TQRLabel);
    if myLabel <> nil then begin
      myLabel.Enabled := true;
      myLabel.Caption := Ime;
      myLabel.Left := Levo + ((Dan-1)*Wdan);
      myLabel.Width := (Dni * Wdan) - 1;

      if Status=1 then begin
        myLabel.Font.Size := 10;
        myLabel.Height := 15;
        myLabel.Font.Color := clRed;
        myLabel.Frame.Color := clRed;
        myLabel.Font.Style := [fsBold];
      end
      else if (Status in [2,3,4,5,6,7,8]) then begin
        if Status=2 then
          Barva := clLime{clGreen}
        else if Status=3 then
          Barva := clBlack
        else if Status=4 then
          Barva := clGreen
        else if Status=6 then
          Barva := clOlive
        else if Status=7 then
          Barva := clBlue
        else if Status=8 then
          Barva := clBlue
        else
          Barva := clYellow;

        myLabel.Font.Size := 8;
        myLabel.Height := 15;
        myLabel.Font.Color := Barva;
        myLabel.Frame.Color := Barva;
        myLabel.Font.Style := [fsBold,fsItalic];
      end;
    end;
  end;

begin
  if PlahtaOznakaTip_prm <> 0 then
    Soba.Caption := Copy(dlgPlahta.Mreza.cells[0,Row],PlahtaOznakaTip_prm+1,Length(dlgPlahta.Mreza.cells[0,Row])-PlahtaOznakaTip_prm)
  else
    Soba.Caption := dlgPlahta.Mreza.cells[0,Row];

  if dlgPlahta.cbLezisca.Checked then begin
    if Integer(dlgPlahta.Mreza.Objects[0,Row]) = Integer(dlgPlahta.Mreza.Objects[0,Row-1]) then
      C1.Enabled := false
    else
      C1.Enabled := true;
  end;

  P1.Enabled := false;
  P2.Enabled := false;
  P3.Enabled := false;
  P4.Enabled := false;
  P5.Enabled := false;
  P6.Enabled := false;
  P7.Enabled := false;
  P8.Enabled := false;
  P9.Enabled := false;
  P10.Enabled := false;
  P11.Enabled := false;
  P12.Enabled := false;
  P13.Enabled := false;
  P14.Enabled := false;
  P15.Enabled := false;
  P16.Enabled := false;
  P17.Enabled := false;
  P18.Enabled := false;
  P19.Enabled := false;
  P20.Enabled := false;
  P21.Enabled := false;
  P22.Enabled := false;
  P23.Enabled := false;
  P24.Enabled := false;
  P25.Enabled := false;
  P26.Enabled := false;
  P27.Enabled := false;
  P28.Enabled := false;
  P29.Enabled := false;
  P30.Enabled := false;

  N1.Left := Levo+8 + ((1*7) - (DayOfWeek(dlgPlahta.Datum_Od)-1) ) * Wdan;
  N2.Left := Levo+8 + ((2*7) - (DayOfWeek(dlgPlahta.Datum_Od)-1) ) * Wdan;
  N3.Left := Levo+8 + ((3*7) - (DayOfWeek(dlgPlahta.Datum_Od)-1) ) * Wdan;
  N4.Left := Levo+8 + ((4*7) - (DayOfWeek(dlgPlahta.Datum_Od)-1) ) * Wdan;
  N5.Left := Levo+8 + ((5*7) - (DayOfWeek(dlgPlahta.Datum_Od)-1) ) * Wdan;

  ItiP := 0;
  X := 1;

  repeat
    while (TPodatkiCelice(dlgPlahta.Mreza.Objects[X,Row]).status = 0) AND (X<dlgPlahta.Mreza.ColCount-1) AND (X<=31) do
      Inc(X);

    if (X<dlgPlahta.Mreza.ColCount-1) AND (X<=31) then begin

      Inc(ItiP);
      Dan := X;
      Status := TPodatkiCelice(dlgPlahta.Mreza.Objects[X,Row]).Status;
      Naziv := TPodatkiCelice(dlgPlahta.Mreza.Objects[X,Row]).Naziv;

      if dlgPlahta.cbLezisca.Checked AND (Row>1) then begin
        if TPodatkiCelice(dlgPlahta.Mreza.Objects[X,Row]).Naziv = TPodatkiCelice(dlgPlahta.Mreza.Objects[X,Row-1]).Naziv then
          Ime := ''
        else
          Ime := TPodatkiCelice(dlgPlahta.Mreza.Objects[X,Row]).Naziv;
      end
      else
        Ime := TPodatkiCelice(dlgPlahta.Mreza.Objects[X,Row]).Naziv;

      Dni := 0;
      while (TPodatkiCelice(dlgPlahta.Mreza.Objects[X,Row]).Status = Status) AND
            (TPodatkiCelice(dlgPlahta.Mreza.Objects[X,Row]).Naziv = Naziv) AND (X<dlgPlahta.Mreza.ColCount-1) AND (X<=31) do begin
        Inc(X);
        Inc(Dni);
      end;

      if (TPodatkiCelice(dlgPlahta.Mreza.Objects[X,Row]).Status = Status) AND
         (TPodatkiCelice(dlgPlahta.Mreza.Objects[X,Row]).Naziv = Naziv) AND
         ((X>=dlgPlahta.Mreza.ColCount-1) OR (X>31)) then begin
        Inc(Dni);
      end;

      ObdelajItiPolje;


    end;

  until (X>=dlgPlahta.Mreza.ColCount-1) OR (X>31);
end;

procedure TFrmIzpisPlahta.IzpisiPlahto;
begin
  with QuickRep1 do
    try
      Preview;
    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
end;



procedure TFrmIzpisPlahta.DatumPrint(sender: TObject; var Value: String);
var
  X : Integer;
  OpisDatum : String;
  Year, Month, Day: Word;

  function FormatDan(Vrednost : word; Dolzina : Integer) : string;
  var
    L : Integer;
  begin
    Result := IntToStr(Vrednost) + '.';

    L := Length(Result);
    if L>Dolzina then
      SetLength(Result,Dolzina)
    else if L<Dolzina then
      Result := Result+StringOfChar(' ',Dolzina-L);
  end;

begin
  OpisDatum := '';

  for X := 1 to dlgPlahta.Mreza.ColCount-1 do begin
    if X>31 then Break;

    DecodeDate(Integer(dlgPlahta.Mreza.Objects[X,0]), Year, Month, Day);
    OpisDatum := OpisDatum + FormatDan(Day,4);
  end;

  Value := OpisDatum;
end;

procedure TFrmIzpisPlahta.OdDatumaPrint(sender: TObject;
  var Value: String);
begin
  Value := DateToStr(dlgPlahta.Datum_Od);
end;

procedure TFrmIzpisPlahta.DoDatumaPrint(sender: TObject;
  var Value: String);
begin
  Value := DateToStr(dlgPlahta.Datum_Do);
end;

procedure TFrmIzpisPlahta.NazivObrataPrint(sender: TObject;
  var Value: String);
begin
  Value := TekociNazivObrata;
end;

procedure TFrmIzpisPlahta.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  Row := dlgPlahta.FixRow;
end;

procedure TFrmIzpisPlahta.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  if (Row < dlgPlahta.Mreza.RowCount) {AND
     (dlgPlahta.Mreza.Cells[1,Row] <> '')} then begin
    MoreData := true;
  end
  else
    MoreData := false;

end;

procedure TFrmIzpisPlahta.DetailAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  Inc(Row);
end;

end.
