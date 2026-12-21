unit FormQR_Izjava;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, AppGlob, StrFunc, Provider, BdeProv, 
  DBClient, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TQR_Izjava = class(TQuickRep)
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    sqlIzjava: TFDQuery;
    QRMemo1: TQRMemo;
    sqlIzjavaID: TFloatField;
    sqlIzjavaJEZIK_SK: TFloatField;
    sqlIzjavaNASLOV: TStringField;
    sqlIzjavaTEKST: TBlobField;
    procedure QR_IzjavaBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    TekstIzjave : string;
  public
    procedure TiskajIzjavo(izjava_id, JS_id : integer; Parametri:Variant);
  end;

var
  QR_Izjava: TQR_Izjava;

implementation

uses
  Global_params;

{$R *.DFM}

procedure TQR_Izjava.TiskajIzjavo(izjava_id, JS_id : integer; Parametri:Variant);
var
  I : integer;
begin
  sqlIzjava.Close;
  sqlIzjava.paramByName('ID_izjava').AsInteger := izjava_id;
  sqlIzjava.paramByName('JZ_izjava').AsInteger := JS_id;
  sqlIzjava.Open;

  if not (sqlIzjava.EOF AND sqlIzjava.BOF) then
    try
      TekstIzjave := sqlIzjava['TEKST'];
      if not VarIsNull(Parametri) then
        for I:=VarArrayLowBound(Parametri,1) to VarArrayHighBound(Parametri,1) do
          StrFunc.Replace(TekstIzjave,'#'+IntToZeroStr(I+1,2),Parametri[I],false);


      if TopMargin_prm <> 0 then
        Page.TopMargin := TopMargin_prm;

      if LeftMargin_prm <> 0 then
        Page.LeftMargin := LeftMargin_prm;

      if BottomMargin_prm <> 0 then
        Page.BottomMargin := BottomMargin_prm; {115;}

      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;

end;


procedure TQR_Izjava.QR_IzjavaBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRMemo1.Lines.Text := TekstIzjave;
end;

end.
