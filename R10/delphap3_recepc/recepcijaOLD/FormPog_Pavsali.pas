unit FormPog_Pavsali;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  ComCtrls, ExtCtrls, Buttons, Db, Wwdatsrc, Wwquery, Grids, DBGrids, StdCtrls, 
  Mask, MipsComp, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, 
  Vcl.Mask;

type
  TfrmPog_Pavsali = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    sqlPavsali: TFDQuery;
    dsPavsali: TwwDataSource;
    DBGrid1: TDBGrid;
    Panel3: TPanel;
    btnCancel: TBitBtn;
    Label7: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    StatusBar1: TStatusBar;
    SkupniPavsal: TMaskEdit;
    SkupniZnesek: TMaskEdit;
    SkupniOdprto: TMaskEdit;
    sqlPavsaliPOGODBA_ID: TFloatField;
    sqlPavsaliVREDNOST: TFloatField;
    sqlPavsaliRACUN_ID: TFloatField;
    sqlPavsaliNAZIV_GOST: TStringField;
    sqlPavsaliTIP_PLACILO: TStringField;
    sqlPavsaliPLACNIK: TStringField;
    sqlPavsaliZNESEK: TFloatField;
    sqlPavsaliPOPUST: TFloatField;
    sqlPavsaliPLACANO: TFloatField;
    sqlPavsaliDATUM_PLAC: TDateTimeField;
    sqlPavsaliDATUM_OD: TDateTimeField;
    sqlPavsaliDATUM_DO: TDateTimeField;
    Label3: TLabel;
    SkupniPopust: TMaskEdit;
    Label4: TLabel;
    SkupniPlacano: TMaskEdit;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    ZnsekPavsal, ZnesekSkup,PopustSkup,PlacanoSkup : Double;
    procedure DolociZnesekSkupaj;
    procedure IzisiRacun;
  public
    { Public declarations }
  end;

var
  frmPog_Pavsali: TfrmPog_Pavsali;

implementation

uses
  DataPogodbe, DataSQL, DataKronologija, UnitListeREC, Global_params, 
  OdjavaGlob, UnitPrevod;

{$R *.DFM}

procedure TfrmPog_Pavsali.DolociZnesekSkupaj;
begin
  ZnsekPavsal := 0;
  ZnesekSkup := 0;
  PopustSkup := 0;
  PlacanoSkup := 0;

  sqlPavsali.First;
  sqlPavsali.DisableControls;

  while not sqlPavsali.Eof do begin

    ZnsekPavsal := sqlPavsaliVREDNOST.AsFloat;
    ZnesekSkup := ZnesekSkup + sqlPavsaliZNESEK.AsFloat;
    PopustSkup := PopustSkup + sqlPavsaliPOPUST.AsFloat;
    PlacanoSkup := PlacanoSkup + sqlPavsaliPLACANO.AsFloat;

    sqlPavsali.Next;
  end;

  SkupniPavsal.Text := FormatFloat('###,###,##0.00',ZnsekPavsal);
  SkupniZnesek.Text := FormatFloat('###,###,##0.00',ZnesekSkup);
  SkupniPopust.Text := FormatFloat('###,###,##0.00',PopustSkup);
  SkupniPlacano.Text := FormatFloat('###,###,##0.00',PlacanoSkup);
  SkupniOdprto.Text := FormatFloat('###,###,##0.00',ZnsekPavsal-ZnesekSkup);

  sqlPavsali.First;
  sqlPavsali.EnableControls;
end;

procedure TfrmPog_Pavsali.FormShow(Sender: TObject);
begin
  sqlPavsali.Close;
  sqlPavsali.paramByName('Pog').AsInteger := dmPogodbe.tblPogodbePOGODBA_ID.AsInteger;
  sqlPavsali.Open;

  DolociZnesekSkupaj;
end;

procedure TfrmPog_Pavsali.IzisiRacun;
begin
end;

end.
