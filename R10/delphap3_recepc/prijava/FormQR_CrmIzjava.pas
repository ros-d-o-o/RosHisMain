unit FormQR_CrmIzjava;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, QRCtrls, QuickRpt, DB, ExtCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmCrmIzjava = class(TForm)
    QuickRep1: TQuickRep;
    sqlIzjava: TFDQuery;
    sqlIzjavaID: TFloatField;
    sqlIzjavaJEZIK_SK: TFloatField;
    sqlIzjavaNASLOV: TStringField;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRMemo1: TQRMemo;
    Slika1: TQRImage;
    Slika2: TQRImage;
    sqlIzjavaTEKST: TMemoField;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    TekstIzjave : string;
  public
    { Public declarations }
    procedure TiskajIzjavo(izjava_id, JS_id : integer; Parametri:Variant);
  end;

var
  frmCrmIzjava: TfrmCrmIzjava;

implementation

uses
  StrFunc, Global_params, Appglob;

{$R *.dfm}

procedure TfrmCrmIzjava.TiskajIzjavo(izjava_id, JS_id : integer; Parametri:Variant);
var
  I : integer;
begin
  sqlIzjava.Close;
  sqlIzjava.paramByName('ID_izjava').AsInteger := izjava_id;
  sqlIzjava.paramByName('JZ_izjava').AsInteger := JS_id;
  sqlIzjava.Open;

  if not (sqlIzjava.EOF AND sqlIzjava.BOF) then
    try
      TekstIzjave := sqlIzjavaTEKST.AsString;
      if not VarIsNull(Parametri) then
        for I:=VarArrayLowBound(Parametri,1) to VarArrayHighBound(Parametri,1) do
          StrFunc.Replace(TekstIzjave,'#'+IntToZeroStr(I+1,2),Parametri[I],false);


      if TopMargin_prm <> 0 then
        QuickRep1.Page.TopMargin := TopMargin_prm + 20;

     // if LeftMargin_prm <> 0 then
     //   QuickRep1.Page.LeftMargin := LeftMargin_prm;

      if BottomMargin_prm <> 0 then
        QuickRep1.Page.BottomMargin := BottomMargin_prm; {115;}

      QuickRep1.Preview;

    except
      QuickRep1.Free;
      QuickRep1 := nil;
    end;

end;

procedure TfrmCrmIzjava.FormCreate(Sender: TObject);
begin
// slika na raèunu
  if (GSlikaZaRacun <> '') and (FileExists(GSlikaZaRacun)) then begin
    slika1.Top   := GSlikaRacTop;
    slika1.Left  := GSlikaRacLevo;
    Slika1.Width := GSlikaRacWidth;
    Slika1.Height:= GSlikaRacHeight;
    slika1.Picture.LoadFromFile(GSlikaZaRacun);
    slika1.enabled := True;
  end;

// slika na raèunu 2
  if (GSlikaZaRacun2 <> '') and (FileExists(GSlikaZaRacun2)) then begin
    slika2.Top   := GSlikaRacTop2;
    slika2.Left  := GSlikaRacLevo2;
    Slika2.Width := GSlikaRacWidth2;
    Slika2.Height:= GSlikaRacHeight2;
    slika2.Picture.LoadFromFile(GSlikaZaRacun2);
    slika2.enabled := True;
  end;
end;

procedure TfrmCrmIzjava.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRMemo1.Lines.Text := TekstIzjave;
end;

end.
