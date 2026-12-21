unit FormGrafKreditor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Series, TeEngine, ExtCtrls, TeeProcs, Chart, DBChart, Db, ComCtrls, StdCtrls, 
  Buttons, TeeData, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmGrafKreditor = class(TForm)
    Chart: TDBChart;
    Series1: TBarSeries;
    Series2: TBarSeries;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    btnTiskaj: TBitBtn;
    sqlZasedenost: TFDQuery;
    Series3: TBarSeries;
    Series5: TBarSeries;
    Series7: TLineSeries;
    Series6: TLineSeries;
    Series4: TBarSeries;
    Series9: TBarSeries;
    Series8: TBarSeries;
    procedure FormShow(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    VidnaKapaciteta : boolean;
    Od_Partner,Do_Partner : LongInt;
    NazivPartner : string;
  end;

var
  frmGrafKreditor: TfrmGrafKreditor;

implementation

uses
  TeePrevi, FormPogoji, FormPlahtaKreditor, AppGlob, Global_params;

{$R *.DFM}

(*
select sum(decode(INVERT_KRED.OZNAKA,' Z',INVERT_KRED.ZAKUP,0)) as Zakup,
       sum(decode(INVERT_KRED.OZNAKA,'A-P',INVERT_KRED.KOLIKO_S,0)) as A_Pot,
       sum(decode(INVERT_KRED.OZNAKA,'A-n',INVERT_KRED.KOLIKO_S,0)) as A_Nepot,
       decode(sign( sum(decode(INVERT_KRED.OZNAKA,' Z',INVERT_KRED.ZAKUP,0)) -
                    sum(decode(INVERT_KRED.OZNAKA,'A-P',INVERT_KRED.KOLIKO_S,0)) -
                    sum(decode(INVERT_KRED.OZNAKA,'A-n',INVERT_KRED.KOLIKO_S,0)) ),
			  1,    sum(decode(INVERT_KRED.OZNAKA,' Z',INVERT_KRED.ZAKUP,0)) -
                    sum(decode(INVERT_KRED.OZNAKA,'A-P',INVERT_KRED.KOLIKO_S,0)) -
                    sum(decode(INVERT_KRED.OZNAKA,'A-n',INVERT_KRED.KOLIKO_S,0)),
			  0 )  as Neizkorisceno,
       sum(decode(INVERT_KRED.OZNAKA,'P',INVERT_KRED.KOLIKO_S,0)) as Potrjene,
       sum(decode(INVERT_KRED.OZNAKA,'n',INVERT_KRED.KOLIKO_S,0)) as Nepotrjene,
       INVERT_KRED.DATUM
from INVERT_KRED
where INVERT_KRED.DATUM >= :DOd and
      INVERT_KRED.DATUM <= :DDo and
      INVERT_KRED.PARTNER_ID >= :POd and
      INVERT_KRED.PARTNER_ID <= :PDo and
      INVERT_KRED.OBRAT_ID = :Obr
group by INVERT_KRED.DATUM
*)

procedure TfrmGrafKreditor.FormShow(Sender: TObject);
var
  Stavek : string;
begin
  if VidnaKapaciteta then
    Series7.Active := true
  else
    Series7.Active := false;

  if Recepcija_prm = 'HIT' then
    Stavek :=
        'select case when sum(Zakup_IA)>0 then sum(Zakup_IA) else 0 end as Zakup_IA, '+
        '       case when sum(Zakup_IM)>0 then sum(Zakup_IM) else 0 end as Zakup_IM, '+
        '       case when sum(Zakup)>0 then sum(Zakup) else 0 end as Zakup, '+
        '       sum(OcenaAlotma) as OcenaAlotma, sum(Alotma) as Alotma, '+
        '       0 as Neizkorisceno, '+
//        '       sum(Neizkorisceno) as Neizkorisceno, '+
        '       sum(Potrjene) as Potrjene, sum(Nepotrjene) as Nepotrjene, '+
        '       sum(Kapaciteta) as Kapaciteta, Datum '+
        'from ( '+
//        'select sum(case when PK.OZNAKA='''+' Z    '+''' and PARTNER_ID=2809 then PK.KOLIKO_S else 0 end) as Zakup_IA, '+
//        '       sum(case when PK.OZNAKA='''+' Z    '+''' and PARTNER_ID=36 then PK.KOLIKO_S else 0 end) as Zakup_IM, '+
//        '       sum(case when PK.OZNAKA='''+' Z    '+''' and PARTNER_ID<>2809 and PARTNER_ID<>36 then PK.KOLIKO_S else 0 end) as Zakup, '+
        'select sum(case when PK.OZNAKA='''+'Prosto'+''' and PARTNER_ID=901091 then case when PK.KOLIKO_S>400 then PK.KOLIKO_S-500 else PK.KOLIKO_S end else 0 end) as Zakup_IA, '+
        '       sum(case when PK.OZNAKA='''+'Prosto'+''' and PARTNER_ID=901092 then case when PK.KOLIKO_S>400 then PK.KOLIKO_S-500 else PK.KOLIKO_S end else 0 end) as Zakup_IM, '+
        '       sum(case when PK.OZNAKA='''+'Prosto'+''' and PARTNER_ID<>901091 and PARTNER_ID<>901092 then case when PK.KOLIKO_S>400 then PK.KOLIKO_S-500 else PK.KOLIKO_S end else 0 end) as Zakup, '+
        '       sum(decode(PK.OZNAKA,'''+' OA   '+''',PK.KOLIKO_S,0)) as OcenaAlotma, '+
        '       sum(decode(PK.OZNAKA,'''+'A     '+''',PK.KOLIKO_S,0)) as Alotma, '+
        '       decode(sign( sum(case when PK.OZNAKA='''+'Prosto'+''' then case when PK.KOLIKO_S>400 then PK.KOLIKO_S-500 else PK.KOLIKO_S end else 0 end) - '+
        '                    sum(decode(PK.OZNAKA,'''+'A     '+''',PK.KOLIKO_S,0)) ), '+
        '		        1, sum(case when PK.OZNAKA='''+'Prosto'+''' then case when PK.KOLIKO_S>400 then PK.KOLIKO_S-500 else PK.KOLIKO_S end else 0 end) - '+
        '                    sum(decode(PK.OZNAKA,'''+'A     '+''',PK.KOLIKO_S,0)), '+
//        '       decode(sign( sum(decode(PK.OZNAKA,'''+' Z    '+''',PK.KOLIKO_S,0)) - '+
//        '                    sum(decode(PK.OZNAKA,'''+'A     '+''',PK.KOLIKO_S,0)) ), '+
//        '		        1, sum(decode(PK.OZNAKA,'''+' Z    '+''',PK.KOLIKO_S,0)) - '+
//        '                    sum(decode(PK.OZNAKA,'''+'A     '+''',PK.KOLIKO_S,0)), '+
        '			  0 )  as Neizkorisceno, '+
        '       sum(decode(PK.OZNAKA,'''+'P     '+''',PK.KOLIKO_S,0)) as Potrjene, '+
        '       sum(decode(PK.OZNAKA,'''+'n     '+''',PK.KOLIKO_S,0)) as Nepotrjene, '+
        '       0 as Kapaciteta, '+
        '       PK.DATUM as Datum '+
        'from ('+
        frmPlahtaKreditor.StavekPK +
        ' ) PK  group by PK.DATUM '+
        'union '+
        'SELECT 0 as Zakup_IA,0 as Zakup_IM,0 as Zakup,0 as OcenaAlotma,0 as Alotma,0 as Neizkorisceno,0 as Potrjeno,0 as Nepotrjeno, '+
        '       SUM(INVERTI.KAPACITETA) Kapaciteta,INVERTI.DATUM as Datum '+
        'FROM INVERTI '+
        'WHERE INVERTI.PROSTOR_ID = 0 AND '+
        '      INVERTI.DATUM >= :DOd and '+
        '      INVERTI.DATUM <= :DDo and '+
        '      INVERTI.OBRAT_ID between :OdObr AND :DoObr '+
        'GROUP BY INVERTI.DATUM '+
        ') Kred '+
        'GROUP BY DATUM '
  else
    Stavek :=
        'select sum(Zakup) as Zakup, sum(OcenaAlotma) as OcenaAlotma, sum(Alotma) as Alotma, '+
        '       sum(Neizkorisceno) as Neizkorisceno, '+
        '       sum(Potrjene) as Potrjene, sum(Nepotrjene) as Nepotrjene, '+
        '       sum(Kapaciteta) as Kapaciteta, Datum '+
        'from ( '+
        'select sum(decode(PK.OZNAKA,'''+' Z    '+''',PK.KOLIKO_S,0)) as Zakup, '+
        '       sum(decode(PK.OZNAKA,'''+' OA   '+''',PK.KOLIKO_S,0)) as OcenaAlotma, '+
        '       sum(decode(PK.OZNAKA,'''+'A     '+''',PK.KOLIKO_S,0)) as Alotma, '+
        '       decode(sign( sum(decode(PK.OZNAKA,'''+' Z    '+''',PK.KOLIKO_S,0)) - '+
        '                    sum(decode(PK.OZNAKA,'''+'A     '+''',PK.KOLIKO_S,0)) ), '+
        '		        1, sum(decode(PK.OZNAKA,'''+' Z    '+''',PK.KOLIKO_S,0)) - '+
        '                    sum(decode(PK.OZNAKA,'''+'A     '+''',PK.KOLIKO_S,0)), '+
        '			  0 )  as Neizkorisceno, '+
        '       sum(decode(PK.OZNAKA,'''+'P     '+''',PK.KOLIKO_S,0)) as Potrjene, '+
        '       sum(decode(PK.OZNAKA,'''+'n     '+''',PK.KOLIKO_S,0)) as Nepotrjene, '+
        '       0 as Kapaciteta, '+
        '       PK.DATUM as Datum '+
        'from ('+
        frmPlahtaKreditor.StavekPK +
        ' ) PK  group by PK.DATUM '+
        'union '+
        'SELECT 0 as Zakup,0 as OcenaAlotma,0 as Alotma,0 as Neizkorisceno,0 as Potrjeno,0 as Nepotrjeno, '+
        '       SUM(INVERTI.KAPACITETA) Kapaciteta,INVERTI.DATUM as Datum '+
        'FROM INVERTI '+
        'WHERE INVERTI.PROSTOR_ID = 0 AND '+
        '      INVERTI.DATUM >= :DOd and '+
        '      INVERTI.DATUM <= :DDo and '+
        '      INVERTI.OBRAT_ID = :Obr '+
        'GROUP BY INVERTI.DATUM '+
        ') Kred '+
        'GROUP BY DATUM ';


  sqlZasedenost.SQL.Text := Stavek;

  if MSSql then begin
    sqlZasedenost.paramByName('obr').AsInteger:=frmPogoji.Obrat;
    sqlZasedenost.ParamByName('TipP').AsInteger := frmPlahtaKreditor.TipProstora;
  end
  else begin
    sqlZasedenost.paramByName('OdObr').AsInteger:=frmPlahtaKreditor.OdObrata;
    sqlZasedenost.paramByName('DoObr').AsInteger:=frmPlahtaKreditor.DoObrata;
    sqlZasedenost.ParamByName('OpId').AsInteger := frmPlahtaKreditor.rgOblika.ItemIndex;
  end;
  sqlZasedenost.ParamByName('DOd').AsDateTime := frmPogoji.DatumOd;
  sqlZasedenost.ParamByName('DDo').AsDateTime := frmPogoji.DatumDo;
  sqlZasedenost.ParamByName('OdKred').AsInteger := Od_Partner;
  sqlZasedenost.ParamByName('DoKred').AsInteger := Do_Partner;

  sqlZasedenost.Active := False;
  sqlZasedenost.Active := True;

  Chart.Title.Text.Clear;
  if VidnaKapaciteta then
    Chart.Title.Text.Add('GRAF ZASEDENOSTI KREDITORJEV')
  else
    Chart.Title.Text.Add('GRAF ZASEDENOSTI KREDITORJA  -  ' + NazivPartner);
  Chart.Title.Text.Add('Obrat: ' + frmPogoji.NazivObrata(frmPogoji.Obrat) +
                       '  - za obdobje od: ' + DateToStr(frmPogoji.DatumOd) +
                       ' do: ' + DateToStr(frmPogoji.DatumDo));
  Chart.Title.Text.Add(' ');
end;

procedure TfrmGrafKreditor.btnTiskajClick(Sender: TObject);
begin
  {TiskajGraf;}
  {Chart.PrintMargins:=DefaultPrintMargins;}
  {Chart.PrintMargins:=ProportionalPrint(Chart);}
  TeePreview(Self,Chart);
end;

end.
