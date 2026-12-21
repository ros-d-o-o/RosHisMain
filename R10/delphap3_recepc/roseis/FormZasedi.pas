unit FormZasedi;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, DBCtrls, Db, Buttons, Mask, ExtCtrls, Grids, DBGrids, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmZasedi = class(TForm)
    Label1: TLabel;
    DataSource1: TDataSource;
    Label2: TLabel;
    tblR_pregled: TFDTable;
    DataSource2: TDataSource;
    DBLookupComboBox1: TDBLookupComboBox;
    DBLookupComboBox2: TDBLookupComboBox;
    Koliko: TEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    SpeedButton1: TSpeedButton;
    edZac: TMaskEdit;
    edkon: TMaskEdit;
    DBGrid1: TDBGrid;
    DBNavigator1: TDBNavigator;
    edTip: TEdit;
    edavansi: TEdit;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    tblR_pregledDATUM: TDateTimeField;
    tblR_pregledTIP_PROSTOR: TStringField;
    tblR_pregledPROSTOR_ID: TFloatField;
    tblR_pregledPROSTO: TFloatField;
    tblR_pregledTIP_PROSTO: TStringField;
    tblR_pregledZASEDENO: TFloatField;
    tblR_pregledKAPACITETA: TFloatField;
    tblR_pregledAVANS: TFloatField;
    tblR_pregledCENA: TFloatField;
    tblR_pregledPOPUST: TFloatField;
    SpeedButton4: TSpeedButton;
    procedure DBLookupComboBox1Exit(Sender: TObject);
    procedure DBLookupComboBox2Exit(Sender: TObject);
    procedure DBLookupComboBox3Exit(Sender: TObject);
    procedure KolikoExit(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure edZacExit(Sender: TObject);
    procedure edkonExit(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmZasedi: TfrmZasedi;

implementation

uses
  DataDQ;

{$R *.DFM}


var
zac, kon : tdatetime;
kol :Integer;
tip: string ;
avansi:Double;



procedure TfrmZasedi.DBLookupComboBox1Exit(Sender: TObject);
begin
//zac:=dmDQ.tblR_hotelDATUM.AsDateTime;
end;

procedure TfrmZasedi.DBLookupComboBox2Exit(Sender: TObject);
begin
//kon:=dmDQ.tblR_hotelDATUM.AsDateTime;
end;

procedure TfrmZasedi.DBLookupComboBox3Exit(Sender: TObject);
begin
//Tip:=dmDQ.tblR_hotelTIP_PROSTOR.aSsTRING;
end;

procedure TfrmZasedi.KolikoExit(Sender: TObject);
begin
Kol:=StrToInt(Koliko.Text);
end;

procedure TfrmZasedi.SpeedButton1Click(Sender: TObject);
begin
Kol:=StrToInt(Koliko.Text);
kon:=StrToDate(edkon.text);
zac:=StrToDate(edzac.text);
Tip:=edTip.text;
dmDQ.zasedi(zac,kon, tip, kol);
end;


procedure TfrmZasedi.edZacExit(Sender: TObject);
begin
zac:=StrToDate(edzac.text);
end;

procedure TfrmZasedi.edkonExit(Sender: TObject);
begin
kon:=StrToDate(edkon.text);
end;



procedure TfrmZasedi.SpeedButton2Click(Sender: TObject);
begin
Kol:=StrToInt(Koliko.Text);
kon:=StrToDate(edkon.text);
zac:=StrToDate(edzac.text);
Tip:=edTip.text;
avansi:=StrToFloat(edavansi.text);
dmDQ.avansi(zac,kon, tip, kol,avansi);
end;

procedure TfrmZasedi.SpeedButton3Click(Sender: TObject);
begin
  tblR_pregled.Active:=True;
  tblR_pregled.first;
  While not tblR_pregled.eof do Begin
    tblR_pregled.edit;
    IF tblR_PregledAVANS.Value < 10 then
       tblR_pregledAVANS.Value:=0;
    IF tblR_PregledCena.Value < 10 then
       tblR_pregledPopust.Value:=0;
    IF tblR_PregledAVANS.Value < 10 then
       tblR_pregledAVANS.Value:=0;
    tblR_pregled.post;
    tblR_pregled.next;
  end;
end;

procedure TfrmZasedi.SpeedButton4Click(Sender: TObject);
var a: string;
begin
  dmDQ.REZERV(a);
end;

end.
