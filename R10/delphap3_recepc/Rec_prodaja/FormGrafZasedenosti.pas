unit FormGrafZasedenosti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Series, TeEngine, ExtCtrls, TeeProcs, Chart, DBChart, Db, ComCtrls, StdCtrls, 
  Buttons, TeeData;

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
    Series6: TBarSeries;
    procedure FormShow(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmGrafZasedenosti: TfrmGrafZasedenosti;

implementation

uses
  DataSTRMOsnova, DataGrafZasedenosti, TeePrevi, FormPogoji;

{$R *.DFM}

procedure TfrmGrafZasedenosti.FormShow(Sender: TObject);
begin
  with dmGrafZasedenosti do begin
    sqlZasedenost.Active := False;
    sqlZasedenost.Active := True;

    Chart.Title.Text.Clear;
    Chart.Title.Text.Add('GRAF ZASEDENOSTI');
    Chart.Title.Text.Add('Obrat: ' + frmPogoji.SeznamObratov[frmPogoji.Obrat-1] +
                         '  - za obdobje od: ' + DateToStr(frmPogoji.DatumOd) +
                         ' do: ' + DateToStr(frmPogoji.DatumDo));
    Chart.Title.Text.Add(' ');
  end;
end;

procedure TfrmGrafZasedenosti.btnTiskajClick(Sender: TObject);
begin
  {TiskajGraf;}
  {Chart.PrintMargins:=DefaultPrintMargins;}
  {Chart.PrintMargins:=ProportionalPrint(Chart);}
  ChartPreview(Self,Chart);
end;

end.
