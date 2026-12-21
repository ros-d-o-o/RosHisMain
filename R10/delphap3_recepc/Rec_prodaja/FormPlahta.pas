unit FormPlahta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  TeEngine, Series, TeeProcs, Chart, mxgraph, Grids, mxgrid, mxpivsrc,
  ExtCtrls;

type
  TfrmPlahta = class(TForm)
    dpPlacila: TDecisionPivot;
    grdPlacila: TDecisionGrid;
    procedure grdPlacilaDecisionDrawCell(Sender: TObject; Col,
      Row: Integer; var Value: String; var aFont: TFont;
      var aColor: TColor; AState: TGridDrawState;
      FDrawState: TDecisionDrawState);
    procedure grdPlacilaDecisionExamineCell(Sender: TObject; iCol, iRow,
      iSum: Integer; const ValueArray: TValueArray);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    {procedure PrikaziPodatkeOSobi(Datum:TDateTime;TipProstora,Prostor:Integer;const TipZasedenosti:string);}
  end;

var
  frmPlahta: TfrmPlahta;
  stsobe : Integer;

implementation

uses DataPlahta{, DialogGost, FormZaPrikaz, FormPogoji};

{$R *.DFM}


procedure TfrmPlahta.grdPlacilaDecisionDrawCell(Sender: TObject; Col,
  Row: Integer; var Value: String; var aFont: TFont; var aColor: TColor;
  AState: TGridDrawState; FDrawState: TDecisionDrawState);
{ 1 - nezasedeno
  2 - zasedeno
  3 - nepotrjena rezervacija
  4 - potrjena rezervacija }
begin
  if dsData in FDrawState then
    dmPlahta.DolociBarvoInNaziv(Value,aColor);
end;

procedure TfrmPlahta.grdPlacilaDecisionExamineCell(Sender: TObject; iCol,
  iRow, iSum: Integer; const ValueArray: TValueArray);
var
  I : Integer;
//  Spor : string;
  X,Y : SmallInt;
  Datum : TDateTime;
  Prostor : Integer;
  TipProstora : Integer;
  ProstorStr : string;
  TipZasedenosti : string;
  SubLevel : Integer;

begin
  X := ValPtr(ValueArray.List)^[0];
  Y := ValPtr(ValueArray.List)^[1];
  if (X<0) or (Y<0) then Exit;
  Datum := dmPlahta.dsPlahta.GetMemberAsVariant(0,X);
  ProstorStr := dmPlahta.dsPlahta.GetMemberAsVariant(1,Y);
  I := Pos('/',ProstorStr);
  Prostor := 0;
  TipProstora := 0;
  if I>0 then
    begin
      Prostor := StrToIntDef(Trim(System.Copy(ProstorStr,I+1,999)),0);
      TipProstora := StrToIntDef(Trim(System.Copy(ProstorStr,1,I-1)),0);
    end;

  TipZasedenosti := dmPlahta.dsPlahta.GetDataAsVariant(Y,X,SubLevel);
(*
  Spor := '';
  for I:=0 to ValueArray.Count-1 do
    begin
      Spor := Spor+IntToStr(ValPtr(ValueArray.List)^[I]);
      if I<ValueArray.Count-1 then
        Spor := Spor+',';
    end;
  ShowMessage('Col='+IntToStr(iCol)+' Row='+IntToStr(iRow)+#13+
              'Sum='+IntToStr(iSum)+' VACount='+IntToStr(ValueArray.Count)+#13+
              '('+Spor+')'+#13+
              'X='+IntToStr(X)+' Y='+IntToStr(Y)+#13+
              dmPlahta.dsPlahta.GetMemberAsString(0,X)+'-'+
              dmPlahta.dsPlahta.GetMemberAsString(1,Y));
  ShowMessage('Datum='+FormatDateTime('dd.mm.yyyy',Datum)+#13+
              'Soba='+IntToStr(Prostor));
*)
//  PrikaziPodatkeOSobi(Datum,TipProstora,Prostor,TipZasedenosti);
end;

(*procedure TfrmPlahta.PrikaziPodatkeOSobi(Datum:TDateTime;TipProstora,Prostor:Integer;const TipZasedenosti:string);
const
 SQL1 = 'SELECT PREMESTITEV.PRIJAVA_ID,'#13+
        '       GOST.NAZIV,'#13+
        '       DRZAVA.OZNAKA,'#13+
        '       PARTNER.NAZIV,'#13+
        '       PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH,'#13+
        '       STORITEV.NAZIV'#13+
        'FROM PREMESTITEV, PRIJAVA, GOST, DRZAVA, PARTNER, STORITEV'#13+
        'WHERE'#13+
        ' ( ( PREMESTITEV.OBRAT_ID =:Obrat ) AND'#13+
        '   ( PREMESTITEV.VRSTA_STORITVE = 3 ) AND'#13+
        '   ( PREMESTITEV.PRIJAVLJEN = ''D'' ) AND'#13+
        '   ( PREMESTITEV.STATUS = ''A'' ) AND'#13+
        '   ( PREMESTITEV.PROSTOR_ID =:Soba )  )'#13+
        '  AND'#13+
        ' ( PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID )'#13+
        '  AND'#13+
        ' ( PRIJAVA.GOST_ID = GOST.GOST_ID )'#13+
        '  AND'#13+
        ' ( GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID )'#13+
        '  AND'#13+
        ' ( PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) )'#13+
        '  AND'#13+
        ' ( ( PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID ) AND'#13+
        '   ( STORITEV.VRSTA_STORITVE = 3 ) )';

 SQL2 = 'SELECT Dol.REZERVACIJA_ID ,'#13+
        '       Dol.DOLOCILO_ID ,'#13+
        '       Dol.NAZIV_OSEBA,'#13+
        '       Dol.DATUM_ZAC ,'#13+
        '       Dol.DATUM_KON ,'#13+
        '       Dol.STATUS'#13+
        'FROM REZERV_DOLOCILA Dol, REZERV_PROSTORI Sobe'#13+
        'WHERE'#13+
        '  ( Dol.REZERVACIJA_ID = Sobe.REZERVACIJA_ID )'#13+
        '  AND'#13+
        '  ( Dol.DOLOCILO_ID = Sobe.DOLOCILO_ID )'#13+
        '  AND'#13+
        '  ( Dol.OBRAT_ID = :Obrat )'#13+
        '  AND'#13+
        '  ( Dol.DATUM_ZAC <= :Datum1 ) AND ( Dol.DATUM_KON >= :Datum2 )'#13+
        '  AND'#13+
        '  ( Sobe.PROSTOR_ID = :Soba)';

 SQL3 = 'SELECT Dol.REZERVACIJA_ID ,'#13+
        '       Dol.DOLOCILO_ID ,'#13+
        '       Dol.NAZIV_OSEBA,'#13+
        '       Dol.DATUM_ZAC ,'#13+
        '       Dol.DATUM_KON ,'#13+
        '       Dol.STATUS,'#13+
        '       Dol.KOLIKO_OSEB,'#13+
        '       Dol.KORISTI_OSEB'#13+
        'FROM REZERV_DOLOCILA Dol'#13+
        'WHERE'#13+
        '  ( Dol.OBRAT_ID = :Obrat )'#13+
        '  AND'#13+
        '  ( Dol.DATUM_ZAC <= :Datum1 ) AND ( Dol.DATUM_KON >= :Datum2 )'#13+
        '  AND'#13+
        '  ( Dol.KORISTI_OSEB < Dol.KOLIKO_OSEB)'#13+
        '  AND'#13+
        '  ( Dol.TIP_PROSTORA = :Tip)';

var
  Polje1 : array[0..1] of Variant;
  Polje2 : array[0..3] of Variant;
begin
//  ShowMessage('Datum='+FormatDateTime('dd.mm.yyyy',Datum)+#13+
//              'Soba='+IntToStr(Prostor)+#13+
//              'Tip zasedenosti='+TipZasedenosti);
  if TipZasedenosti='1' then
     { prosta }
  else if TipZasedenosti='2' then
    begin
      Polje1[0] := frmPogoji.Obrat;
      Polje1[1] := Prostor;
      frmZaPrikaz.Prikaz(SQL1,'Gostje v sobi '+IntToStr(Prostor),
                         'Prijava;Naziv;Oznaka;Naziv 1;Zaèetek;Konec;Storitev',Polje1);
    end
  else if (TipZasedenosti='3') or (TipZasedenosti='6') then { fizicno rezervirana/potrjena soba }
    begin
      Polje2[0] := frmPogoji.Obrat;
      Polje2[1] := Datum;
      Polje2[2] := Datum;
      Polje2[3] := Prostor;
      frmZaPrikaz.Prikaz(SQL2,'Fizièna rezervacija sobe '+IntToStr(Prostor),
                         'Rezervacija;Doloèilo;Gost;Zaèetek;Konec;S',Polje2);
    end
  else { virtualno rezervirana soba }
    begin
      Polje2[0] := frmPogoji.Obrat;
      Polje2[1] := Datum;
      Polje2[2] := Datum;
      Polje2[3] := TipProstora;
      frmZaPrikaz.Prikaz(SQL3,'Rezervacija tipa sobe '+IntToStr(TipProstora),
                         'Rezervacija;Doloèilo;Gost;Zaèetek;Konec;S;Oseb;Koristi',Polje2);
    end;

  {premestitev where soba_id=soba, vrsta_storitve=3, status=a, datum in dat_zacin dat_kon, }
  {dobim listo gostov v sobi ==> forma ki jih v gridu prikaže}
//   stsobe:=Prostor;
//   dlgGosti.show;
end;    *)

procedure TfrmPlahta.FormShow(Sender: TObject);
begin
dmPlahta.dqPlahta.close;
dmPlahta.dqPlahta.open;
end;

end.
