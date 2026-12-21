unit FormQR_Sobarice_save;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Quickrep, StdCtrls, ExtCtrls, DB;

type
  TQRSobarice = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel3: TQRLabel;
    Datum_odhoda: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    Detail: TQRBand;
    Soba: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickReport;
    DetailGibanjeSoba: TQRDetailLink;
    dsGibanjeSoba: TDataSource;
    GibanjeSoba: TQRBand;
    SobaGosta: TQRDBText;
    NazivBivanja: TQRLabel;
    Drzava: TQRLabel;
    DatumPrih: TQRLabel;
    DatumOdh: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    RojsniDan: TQRLabel;
    QRLabel7: TQRLabel;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Datum_odhodaPrint(sender: TObject; var Value: string);
    procedure DetailBeforePrint(var PrintBand: Boolean);
    procedure QuickReportBeforePrint(var PrintReport: Boolean);
    procedure GibanjeSobaBeforePrint(var PrintBand: Boolean);
  private
    { Private declarations }
    OdSobe,DoSobe : LongInt;
  public
    { Public declarations }
  end;

var
  QRSobarice: TQRSobarice;

  procedure TiskajSobarice(Od_S, Do_S : LongInt);

implementation

uses DataListe, DataStoritve;

{$R *.DFM}

procedure TiskajSobarice(Od_S, Do_S : LongInt);
begin
  with QRSobarice do begin
    OdSobe := Od_S;
    DoSobe := Do_S;

    QuickReport.Preview;
  end;
end;

procedure TQRSobarice.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRSobarice.Datum_odhodaPrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRSobarice.DetailBeforePrint(var PrintBand: Boolean);
begin
  with dmListe do begin
    tblP_gib_pom.IndexFieldNames := 'OBRAT_ID;VRSTA_STORITVE;PROSTOR_ID;DAT_KON';
    tblP_gib_pom.SetRange([TekociObrat,Bivanje,tblProstor['PROSTOR_ID'],DatumOd],
                          [TekociObrat,Bivanje,tblProstor['PROSTOR_ID'],EncodeDate(3000,1,1)]);
    if tblP_gib_pom.Bof AND tblP_gib_pom.Eof then
      GibanjeSoba.Enabled := false
    else
      GibanjeSoba.Enabled := true;
  end;
  PrintBand := false;
end;

procedure TQRSobarice.QuickReportBeforePrint(var PrintReport: Boolean);
begin
  with dmListe do begin
    tblProstor.IndexFieldNames := 'OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID';
    tblProstor.SetRange([TekociObrat,0,OdSobe],[TekociObrat,0,DoSobe]);
  end;
end;

procedure TQRSobarice.GibanjeSobaBeforePrint(var PrintBand: Boolean);

  function ImaRojstniDan : boolean;
  var
    Y_g,M_g,D_g,
    Y_d,M_d,D_d : word;
  begin
    with dmListe do
      if tblGosti.Locate('GOST_ID',tblPrijave['GOST_ID'],[]) then begin

        DecodeDate(tblGostiDAT_ROJSTVA.value, Y_g,M_g,D_g);
        DecodeDate(DatumDo, Y_d,M_d,D_d);

        Result := (M_g = M_d) AND (D_g = D_d);
      end
      else
        Result := false;
  end;

begin
  with dmListe do begin
    if (tblP_gib_pom['STATUS'] <> 'S') AND
       (tblP_gib_pom['DAT_ZAC'] <= DatumDo) then begin
      PrintBand := true;

      tblPrijave.Locate('OBRAT_ID;PRIJAVA_ID',
                        VarArrayOf([TekociObrat,tblP_gib_pom['PRIJAVA_ID']]),[]);


      NazivBivanja.Caption := NazivStoritve(Bivanje,tblP_gib_pom['STORITEV_ID']);
      Drzava.Caption := tblPrijave['DrzavaGosta'];
      DatumPrih.Caption := DateToStr(tblPrijave['DAT_PRI']);
      DatumOdh.Caption := DateToStr(tblPrijave['DAT_ODH']);

      if ImaRojstniDan then
        RojsniDan.Caption := 'DA'
      else
        RojsniDan.Caption := '';
    end
    else
      PrintBand := false;
  end;
end;

end.
