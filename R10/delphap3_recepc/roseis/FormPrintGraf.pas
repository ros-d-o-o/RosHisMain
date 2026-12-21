unit FormPrintGraf;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  TeeProcs, TeEngine, Chart, DBChart, QrTee, Qrctrls, quickrpt, ExtCtrls,
  Series;

type
  TFrmPrintGraf = class(TForm)
    QuickRep1: TQuickRep;
    PageFooter: TQRBand;
    QRSysData1: TQRSysData;
    Detail: TQRBand;
    QRDBChart1: TQRDBChart;
    QRGrafZasedenosti: TQRChart;
    Series1: TBarSeries;
    Series2: TBarSeries;
    Series3: TBarSeries;
    Series4: TLineSeries;
    Series5: TLineSeries;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPrintGraf: TFrmPrintGraf;

  procedure TiskajGraf;

implementation

uses DataGrafZasedenosti;

{$R *.DFM}

procedure TiskajGraf;
begin
  with FrmPrintGraf do begin

    {QRGrafZasedenosti.Chart := Graf.Chart;}
    {QRDBChart1.SeriesList := Graf.SeriesList;}

    try
      {QRprinter.Cleanup;
      QuickRep1.Prepare;}
      QuickRep1.Preview;
      {QRprinter.Cleanup;}
    except
      {QRprinter.Cleanup;}
    end;

  end;
end;

end.
