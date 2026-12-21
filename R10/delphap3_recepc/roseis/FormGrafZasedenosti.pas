unit FormGrafZasedenosti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Series, TeEngine, ExtCtrls, TeeProcs, Chart, DBChart, Db, ComCtrls, StdCtrls, 
  Buttons, TeeData, TeeFunci;

type
  TfrmGrafZasedenosti = class(TForm)
    Chart: TDBChart;
    Series1: TBarSeries;
    Series2: TBarSeries;
    Series3: TBarSeries;
    Series4: TLineSeries;
    Series5: TLineSeries;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    btnTiskaj: TBitBtn;
    Series6: TLineSeries;
    Series7: TPointSeries;
    Series8: TBarSeries;
    cbZakup: TCheckBox;
    BitBtn2: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure cbZakupClick(Sender: TObject);
  private
    { Private declarations }
    procedure PostaviPodatke;
  public
    { Public declarations }
  end;

var
  frmGrafZasedenosti: TfrmGrafZasedenosti;

implementation

uses
  DataGrafZasedenosti, TeePrevi, FormPogoji, DataSQL, UnitPrevod, Global_params, 
  FormZpoTipih;

{$R *.DFM}

procedure TfrmGrafZasedenosti.FormShow(Sender: TObject);
begin
  if frmPogoji.Kategorija = 0 then begin
    cbZakup.Visible := ZakupChecked_prm;
    cbZakup.Checked := ZakupChecked_prm;
  end
  else begin
    cbZakup.Visible := false;
    cbZakup.Checked := false;
  end;

  PostaviPodatke;

end;

procedure TfrmGrafZasedenosti.PostaviPodatke;
var
  StSob, TipProstora : Integer;
  Proc : Double;
begin
  with dmGrafZasedenosti,frmPogoji do begin

    if frmPogoji.Kategorija = 0 then begin
      if cbZakup.Checked then begin
        TipProstora := FrmZpoTipih.PostaviTipProstora;
        dmGrafZasedenosti.sqlZasedenost.SQL.Text := dmGrafZasedenosti.sqlZas_Obr_Zakup.SQL.Text {+ ' ORDER BY INV.DATUM'};
        dmGrafZasedenosti.sqlZasedenost.ParamByName('Tip').AsInteger := TipProstora;
      end
      else
        dmGrafZasedenosti.sqlZasedenost.SQL.Text := dmGrafZasedenosti.sqlZas_Obrat.SQL.Text {+ ' ORDER BY DATUM'};

      dmGrafZasedenosti.sqlZasedenost.ParamByName('Obr').AsInteger := Obrat;
      dmGrafZasedenosti.sqlZasedenost.ParamByName('Kat').AsInteger := 0;
      dmGrafZasedenosti.sqlZasedenost.ParamByName('D_Od').AsDateTime := DatumOd;
      dmGrafZasedenosti.sqlZasedenost.ParamByName('D_Do').AsDateTime := DatumDo;
    end
    else begin
      dmGrafZasedenosti.sqlZasedenost.SQL.Text := dmGrafZasedenosti.sqlZas_Kategorija.SQL.Text;

      dmGrafZasedenosti.sqlZasedenost.ParamByName('Obr').AsInteger := Obrat;
      dmGrafZasedenosti.sqlZasedenost.ParamByName('Kat').AsInteger := Kategorija;
      dmGrafZasedenosti.sqlZasedenost.ParamByName('D_Od').AsDateTime := DatumOd;
      dmGrafZasedenosti.sqlZasedenost.ParamByName('D_Do').AsDateTime := DatumDo;
    end;

    sqlZasedenost.Active := False;
    sqlZasedenost.Active := True;

    StSob := 0;
    Proc  := 0;

    try
      sqlSumZaz.SQL.Text := 'select sum(Rezervirano+Zasedeno+Potrjeno) as Zasedeno, sum(Kapaciteta) as Kapaciteta, '+
                            'sum(Rezervirano+Zasedeno+Potrjeno) * 100 / sum(Kapaciteta) as Procent '+
                            ' from ( ' + sqlZasedenost.SQL.Text + ') a';

      sqlSumZaz.ParamByName('Obr').AsInteger := frmPogoji.Obrat;
      if cbZakup.Checked then begin
        TipProstora := FrmZpoTipih.PostaviTipProstora;
        sqlSumZaz.ParamByName('Tip').AsInteger := TipProstora;
      end;
      if frmPogoji.Kategorija = 0 then
        sqlSumZaz.ParamByName('Kat').AsInteger := 0
      else
        sqlSumZaz.ParamByName('Kat').AsInteger := frmPogoji.Kategorija;
      sqlSumZaz.ParamByName('D_Od').AsDateTime := frmPogoji.DatumOd;
      sqlSumZaz.ParamByName('D_Do').AsDateTime := frmPogoji.DatumDo;
      sqlSumZaz.Open;

      if not (sqlSumZaz.EOF AND sqlSumZaz.BOF) then begin
        StSob := sqlSumZaz.FieldByName('Zasedeno').AsInteger;
        Proc  := sqlSumZaz.FieldByName('Procent').AsFloat;
      end;
    except
    end;

    Chart.Title.Text.Clear;
    Chart.Title.Text.Add(PrevedenTekst('GRAF ZASEDENOSTI'));

    if frmPogoji.Kategorija = 0 then
      Chart.Title.Text.Add(PrevedenTekst('Obrat: ') + frmPogoji.NazivObrata(frmPogoji.Obrat) +
                           PrevedenTekst('   - za obdobje od: ') + DateToStr(frmPogoji.DatumOd) +
                           PrevedenTekst(' do: ') + DateToStr(frmPogoji.DatumDo))
    else
      Chart.Title.Text.Add(PrevedenTekst('Obrat: ') + frmPogoji.NazivObrata(frmPogoji.Obrat) +
                           PrevedenTekst('  -  ') + frmPogoji.NazivKategorije(frmPogoji.Kategorija) +
                           PrevedenTekst('   - za obdobje od: ') + DateToStr(frmPogoji.DatumOd) +
                           PrevedenTekst(' do: ') + DateToStr(frmPogoji.DatumDo));
    Chart.Title.Text.Add(PrevedenTekst('Skupno število zasedenih sob: ')+IntToStr(StSob)+';   '+
                         {'Število noèitev: '+IntToStr(0)+';   '+}
                         PrevedenTekst('Povpreèna zasedenost: ')+FormatFloat('##,###,##0.00', Proc) + ' %');
    Chart.Title.Text.Add(' ');
  end;
end;

procedure TfrmGrafZasedenosti.BitBtn2Click(Sender: TObject);
begin
  Chart.CopyToClipboardBitmap;
end;

procedure TfrmGrafZasedenosti.btnTiskajClick(Sender: TObject);
begin
  {TiskajGraf;}
  {Chart.PrintMargins:=DefaultPrintMargins;}
  {Chart.PrintMargins:=ProportionalPrint(Chart);}
  TeePreview(Self,Chart);
end;

procedure TfrmGrafZasedenosti.cbZakupClick(Sender: TObject);
begin
  PostaviPodatke;
end;

end.
