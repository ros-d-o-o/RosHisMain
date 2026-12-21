unit FormIzpisDeliRac_U;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, quickrpt, Qrctrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRPDFFilt;

type
  TQRDeliRacForm = class(TForm)
    Glava_rac: TQRBand;
    OpisRac_Dobav: TQRLabel;
    QRLabel6: TQRLabel;
    QRDBTextRACUN_ID: TQRDBText;
    QRDBTextDAT_RAC: TQRDBText;
    QRDBTextBiva_od: TQRDBText;
    QRDBTextBiva_do: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape1: TQRShape;
    QRLabel13: TQRLabel;
    lblSoba: TQRLabel;
    lblStevilkeSob: TQRDBText;
    QuickReport: TQuickRep;
    Zaporedni: TQRLabel;
    ImeGosta_2: TQRLabel;
    ImeGosta_1: TQRLabel;
    OpisStorno: TQRLabel;
    Noga_rac: TQRBand;
    Pozdrav_1: TQRLabel;
    Pozdrav_2: TQRLabel;
    Pozdrav_3: TQRLabel;
    Pozdrav_4: TQRLabel;
    OpisGlava_1: TQRLabel;
    OpisGlava_2: TQRLabel;
    OpisGlava_3: TQRLabel;
    OpisGlava_4: TQRLabel;
    ZiroRac: TQRLabel;
    DavcStev: TQRLabel;
    OpisDobavnica: TQRLabel;
    sqlRacuni_tarife: TFDQuery;
    sqlRacuni_tarifeTARIFA_ID: TFloatField;
    sqlRacuni_tarifeNAZIV: TStringField;
    sqlRacuni_tarifeDAVEK_PROC: TFloatField;
    sqlRacuni_tarifeBRUTO: TFloatField;
    sqlRacuni_tarifeNeto: TFloatField;
    sqlRacuni_tarifeDavek: TFloatField;
    sqlRacuni_tarifeNazivTarife: TStringField;
    GlavaTarife: TQRBand;
    Detail_tarife: TQRSubDetail;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel1: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    NogaRacuna: TQRBand;
    lblPodpis: TQRLabel;
    lblReceptor: TQRLabel;
    ImeReceptorja_1: TQRLabel;
    Pozdrav_11: TQRLabel;
    Pozdrav_21: TQRLabel;
    Pozdrav_31: TQRLabel;
    Pozdrav_41: TQRLabel;
    Pozdrav_51: TQRLabel;
    Detail_stor: TQRBand;
    OpisStoritve: TQRLabel;
    ZnesekStoritve: TQRLabel;
    ZaPlacilo: TQRLabel;
    ZnesekRacuna: TQRLabel;
    OpisStoritve2: TQRLabel;
    ZnesekStoritve2: TQRLabel;
    OpisStoritve3: TQRLabel;
    ZnesekStoritve3: TQRLabel;
    OpisStoritve4: TQRLabel;
    ZnesekStoritve4: TQRLabel;
    Valuta: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    lblPIB: TQRLabel;
    lblPDU: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel2: TQRLabel;
    lblKrajIzdaje: TQRLabel;
    lblHotel: TQRLabel;
    lblImeHotela: TQRLabel;
    QRDBText25: TQRDBText;
    QRLabel27: TQRLabel;
    Slika1: TQRImage;
    Slika2: TQRImage;
    Slika: TQRImage;
    QRPDFFilter1: TQRPDFFilter;
    procedure ZaporedniPrint(sender: TObject; var Value: string);
    procedure QRDBTextBiva_doPrint(sender: TObject; var Value: string);
    procedure QRLabel18Print(sender: TObject; var Value: string);
    procedure ImeGosta_2Print(sender: TObject; var Value: string);
    procedure ImeGosta_1Print(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
    procedure Detail_storBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Detail_storAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure sqlRacuni_tarifeCalcFields(DataSet: TDataSet);
    procedure Detail_tarifeBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure lblStevilkeSobPrint(sender: TObject; var Value: String);
    procedure lblImeHotelaPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    Row : Integer;
    Koncni : boolean;
    JeStorno : boolean;
    procedure PostaviTarife;
  public
    { Public declarations }
  end;

var
  QRDeliRacForm: TQRDeliRacForm;

  procedure ObdelajIzpisDeliRacuna;


implementation

uses
  DataOdjava, DataStor_Cenik, FormDelitev, OdjavaGlob, Global_params, 
  UnitKonvertSQL, DataSQL, StrFunc, UnitListeREC, AppGlob;

{$R *.DFM}

procedure ObdelajIzpisDeliRacuna;
begin
  with QRDeliRacForm do begin
    try
      if PreviewRacun_prm OR (UpperCase(AppGlob.UporabniskoIme) = 'ROS') then
        QuickReport.Preview
      else
        QuickReport.Print;

    except
      SplosnaNapaka('Napaka pri izpisu raèuna! PONOVI IZPIS PREKO OBDELAVE!');
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;

    sqlRacuni_tarife.Close;
  end;
end;

procedure TQRDeliRacForm.PostaviTarife;
begin
  with dmOdjava do begin
    sqlRacuni_tarife.Close;
    sqlRacuni_tarife.SQL.Clear;

    if JeStorno then begin
      if Koncni then
        sqlRacuni_tarife.SQL.Add(KonvertSQL.Prevedi_SQL(
          'select RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,'+
                 'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as BRUTO '+
          'from RACUN_STORITVE,TARIFA '+
          'where RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
                'RACUN_STORITVE.STATUS=3 and '+
                'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) +
          ' group by RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC'))
      else
        sqlRacuni_tarife.SQL.Add(KonvertSQL.Prevedi_SQL(
          'select RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,'+
                 'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as BRUTO '+
          'from RACUN_STORITVE,TARIFA '+
          'where RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
                'RACUN_STORITVE.STATUS=3 and '+
                'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) +
          ' group by RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC'));
    end
    else begin
      if Koncni then
        sqlRacuni_tarife.SQL.Add(KonvertSQL.Prevedi_SQL(
          'select RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,'+
                 'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as BRUTO '+
          'from RACUN_STORITVE,TARIFA '+
          'where RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
                'RACUN_STORITVE.STATUS<>3 and '+
                'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) +
          ' group by RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC'))
      else
        sqlRacuni_tarife.SQL.Add(KonvertSQL.Prevedi_SQL(
          'select RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,'+
                 'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as BRUTO '+
          'from RACUN_STORITVE,TARIFA '+
          'where RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
                'RACUN_STORITVE.STATUS<>3 and '+
                'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) +
          ' group by RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC'));
    end;

    sqlRacuni_tarife.Prepare;
    sqlRacuni_tarife.Open;
  end;
end;

procedure TQRDeliRacForm.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);

begin
  Row := 1;
  with dmOdjava do begin
    if OutputBin_Rac_prm <> 0 then
      QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Rac_prm);

    JeStorno := tblRacuni['STATUS'] = 3;
    if tblRacuni['STATUS'] = 3 then
      OpisStorno.Enabled := true
    else
      OpisStorno.Enabled := false;


    Koncni := tblRacuni['RACUN_ZAP'] = 0;

    if Recepcija_prm = 'GOLF' then begin
      OpisRac_Dobav.Caption := 'POTRDILO';
      ZaPlacilo.Caption := 'Znesek';
      QRLabel10.Enabled := false;
      QRLabel11.Enabled := false;
      QRLabel12.Enabled := false;
      OpisDobavnica.Enabled := false;
    end
    else begin
      PostaviTarife;

      if tblRacuni['TIP_PLACILO_ID']=1 {PlaciloZavezanec} then begin
        if (Recepcija_prm = 'ZDR_DOM') OR (Recepcija_prm = 'GARNI') then
          OpisDobavnica.Enabled := true
        else begin
          OpisRac_Dobav.Caption := Dobavnica_str;
          QRLabel10.Enabled := false;
          QRLabel11.Enabled := false;
          QRLabel12.Enabled := false;
          OpisDobavnica.Enabled := false;
        end;
      end
      else begin
        OpisRac_Dobav.Caption := 'RAÈUN';
        if Recepcija_prm <> 'ZDR_DOM' then begin
          QRLabel10.Enabled := true;
          QRLabel11.Enabled := true;
          QRLabel12.Enabled := true;
        end;
        OpisDobavnica.Enabled := false;
      end;
    end;
  end;

  if frmDelitev.rgVecRacunov.ItemIndex = 0 then begin
    OpisStoritve.Enabled := true;
    ZnesekStoritve.Enabled := true;
    OpisStoritve2.Enabled := true;
    ZnesekStoritve2.Enabled := true;
    OpisStoritve3.Enabled := true;
    ZnesekStoritve3.Enabled := true;
    OpisStoritve4.Enabled := true;
    ZnesekStoritve4.Enabled := true;
  end
  else begin
    OpisStoritve.Enabled := true;
    ZnesekStoritve.Enabled := true;
    OpisStoritve2.Enabled := false;
    ZnesekStoritve2.Enabled := false;
    OpisStoritve3.Enabled := false;
    ZnesekStoritve3.Enabled := false;
    OpisStoritve4.Enabled := false;
    ZnesekStoritve4.Enabled := false;
  end;
end;

procedure TQRDeliRacForm.ZaporedniPrint(sender: TObject; var Value: string);
begin
  with dmOdjava do
    if tblRacuniRACUN_ZAP.value <> 0 then
      Value := '/ ' + IntToStr(tblRacuni['RACUN_ZAP'])
    else
      Value := '';
end;

procedure TQRDeliRacForm.QRDBTextBiva_doPrint(sender: TObject;
  var Value: string);
begin
  with dmOdjava do
    if tblRacuni['RACUN_ZAP'] = 0 then
      Value := dmOdjava.tblRacuni['DATUM_DO'];
end;

procedure TQRDeliRacForm.QRLabel18Print(sender: TObject; var Value: string);
begin
  {Value := dmOdjava.ImeTekoceOsebe;}
  Value := NazivOsebja(dmOdjava.tblRacuni['OSEBA_ID']);
end;

procedure TQRDeliRacForm.ImeGosta_1Print(sender: TObject; var Value: string);
var
  Titula : string;
begin
  if ((Recepcija_prm = 'BLED_GHT')OR(Recepcija_prm = 'PALACE')OR(Recepcija_prm = 'HIT')OR(Recepcija_prm='CATEZ')OR(Recepcija_prm='LARIX') OR(Recepcija_prm = 'UNIOR')OR(Recepcija_prm = 'OLIMJE')OR(Recepcija_prm = 'KRKA_ZDR')OR(Recepcija_prm='DELFIN')OR(Recepcija_prm='ADRIA')) AND
     (dmOdjava.tblRacuniImeGosta.AsString = dmOdjava.ImeGosta_1) then begin
    Titula := Trim(TitulaGosta(dmOdjava.tblRacuniGOST_ID.Value));

    if Titula <> '' then
      Value := Titula + '  ' + dmOdjava.ImeGosta_1
    else
      Value := dmOdjava.ImeGosta_1;
  end
  else
    Value := dmOdjava.ImeGosta_1;
end;

procedure TQRDeliRacForm.ImeGosta_2Print(sender: TObject;
  var Value: string);
begin
  Value := dmOdjava.ImeGosta_2;
end;

procedure TQRDeliRacForm.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
var
  Naslednji : boolean;
begin
  if frmDelitev.rgVecRacunov.ItemIndex = 0 then begin
  {if Recepcija_prm = 'GOLF' then begin}
    if Row=1 then
      MoreData := frmDelitev.edtOpisRacuna_1.Text <> ''
    else
      MoreData := false;
    Exit;
  end;

  case Row of
    1 : begin
          MoreData := frmDelitev.edtOpisRacuna_1.Text <> '';
          Naslednji := frmDelitev.edtOpisRacuna_2.Text <> '';
        end;
    2 : begin
          MoreData := frmDelitev.edtOpisRacuna_2.Text <> '';
          Naslednji := frmDelitev.edtOpisRacuna_3.Text <> '';
        end;
    3 : begin
          MoreData := frmDelitev.edtOpisRacuna_3.Text <> '';
          Naslednji := frmDelitev.edtOpisRacuna_4.Text <> '';
        end;
    4 : begin
          MoreData := frmDelitev.edtOpisRacuna_4.Text <> '';
          Naslednji := false;
        end;
  end;
end;

procedure TQRDeliRacForm.Detail_storBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Znes : Double;
begin
  if frmDelitev.rgVecRacunov.ItemIndex = 0 then begin
  {if Recepcija_prm = 'GOLF' then begin}
    OpisStoritve.Caption := frmDelitev.edtOpisRacuna_1.Text;
    ZnesekStoritve.Caption := frmDelitev.edtZnesek_1.Text;
    OpisStoritve2.Caption := frmDelitev.edtOpisRacuna_2.Text;
    ZnesekStoritve2.Caption := frmDelitev.edtZnesek_2.Text;
    OpisStoritve3.Caption := frmDelitev.edtOpisRacuna_3.Text;
    ZnesekStoritve3.Caption := frmDelitev.edtZnesek_3.Text;
    OpisStoritve4.Caption := frmDelitev.edtOpisRacuna_4.Text;
    ZnesekStoritve4.Caption := frmDelitev.edtZnesek_4.Text;

    Znes := 0;
    if frmDelitev.edtZnesek_1.Text <> '' then
      Znes := Znes + Str2Float(frmDelitev.edtZnesek_1.Text);

    if frmDelitev.edtZnesek_2.Text <> '' then
      Znes := Znes + Str2Float(frmDelitev.edtZnesek_2.Text);

    if frmDelitev.edtZnesek_3.Text <> '' then
      Znes := Znes + Str2Float(frmDelitev.edtZnesek_3.Text);

    if frmDelitev.edtZnesek_4.Text <> '' then
      Znes := Znes + Str2Float(frmDelitev.edtZnesek_4.Text);


    ZnesekRacuna.Caption := FormatFloat('###,###,##0.00',Znes);
  end
  else begin

    case Row of
      1 : begin
            OpisStoritve.Caption := frmDelitev.edtOpisRacuna_1.Text;
            ZnesekStoritve.Caption := frmDelitev.edtZnesek_1.Text;
            ZnesekRacuna.Caption := frmDelitev.edtZnesek_1.Text
          end;
      2 : begin
            OpisStoritve.Caption := frmDelitev.edtOpisRacuna_2.Text;
            ZnesekStoritve.Caption := frmDelitev.edtZnesek_2.Text;
            ZnesekRacuna.Caption := frmDelitev.edtZnesek_2.Text
          end;
      3 : begin
            OpisStoritve.Caption := frmDelitev.edtOpisRacuna_3.Text;
            ZnesekStoritve.Caption := frmDelitev.edtZnesek_3.Text;
            ZnesekRacuna.Caption := frmDelitev.edtZnesek_3.Text
          end;
      4 : begin
            OpisStoritve.Caption := frmDelitev.edtOpisRacuna_4.Text;
            ZnesekStoritve.Caption := frmDelitev.edtZnesek_4.Text;
            ZnesekRacuna.Caption := frmDelitev.edtZnesek_4.Text
          end;
    end;
  end;

  Inc(Row);
end;

procedure TQRDeliRacForm.Detail_storAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  {if VidenPozdrav_prm then begin
    Pozdrav_1.Enabled := true;
    Pozdrav_2.Enabled := true;
    Pozdrav_3.Enabled := true;
    Pozdrav_4.Enabled := true;
  end
  else begin
    Pozdrav_1.Enabled := false;
    Pozdrav_2.Enabled := false;
    Pozdrav_3.Enabled := false;
    Pozdrav_4.Enabled := false;
  end;}
end;

procedure TQRDeliRacForm.FormCreate(Sender: TObject);
var
  Year, Month, Day : Word;

  procedure DolociOpisGlave;
  begin
    try
      if Recepcija_prm = 'LARIX' then begin
        OpisGlava_1.Caption := '';
        OpisGlava_2.Caption := 'HIT Alpinea, Družba za turizem, d.d.';
        OpisGlava_3.Caption := 'Borovška 99, 4280 Kranjska Gora';
        OpisGlava_4.Caption := 'S L O V E N I J A';
      end
      else begin
        dmSQL.Query('select NAZIV1,NAZIV2,NAZIV3,NAZIV4 '+
                    'from INI_PRINTER', 'dbRecepc');

        if not dmSQL.SQL.Eof then begin
          OpisGlava_1.Caption := dmSQL.SQL.FieldByName('NAZIV1').AsString;
          OpisGlava_2.Caption := dmSQL.SQL.FieldByName('NAZIV2').AsString;
          OpisGlava_3.Caption := dmSQL.SQL.FieldByName('NAZIV3').AsString;
          OpisGlava_4.Caption := dmSQL.SQL.FieldByName('NAZIV4').AsString;
        end;
      end;
      OpisGlava_1.Enabled := true;
      OpisGlava_2.Enabled := true;
      OpisGlava_3.Enabled := true;
      OpisGlava_4.Enabled := true;
    except
    end;
  end;

begin
  if Dokument_id_prm then begin
    QRDBText25.Enabled := true;
    QRDBText25.Top := 112;
    QRLabel27.Enabled := true;
    QRLabel27.Top := 112;
    QRDBTextRACUN_ID.Left := 190;
    QRDBTextRACUN_ID.Font.Size := 8;
    Zaporedni.Left := 237;
    Zaporedni.Font.Size := 8;
  end
  else begin
    QRDBText25.Enabled := false;
    QRLabel27.Enabled := false;
  end;

  OpisGlava_1.Enabled := false;
  OpisGlava_2.Enabled := false;
  OpisGlava_3.Enabled := false;
  OpisGlava_4.Enabled := false;
  lblKrajIzdaje.Enabled := false;
  Pozdrav_11.Enabled := false;
  Pozdrav_21.Enabled := false;
  Pozdrav_31.Enabled := false;
  Pozdrav_41.Enabled := false;
  Pozdrav_51.Enabled := false;

  QRLabel28.Enabled := Prevedi_prm AND (SIT_str='EUR');
  QRLabel32.Enabled := Prevedi_prm AND (SIT_str='EUR');
  QRLabel33.Enabled := Prevedi_prm AND (SIT_str='EUR');
  lblPIB.Enabled := Prevedi_prm AND (SIT_str='EUR');
  lblPDU.Enabled := Prevedi_prm AND (SIT_str='EUR');
  QRLabel34.Enabled := Prevedi_prm AND (SIT_str='EUR');

  QRLabel2.Enabled := false;

  if Recepcija_prm = 'UNIOR' then begin
    QuickReport.Page.TopMargin := 40;
    QuickReport.Page.LeftMargin := 33;
    Noga_rac.Enabled := false;
  end
  else if Recepcija_prm = 'GOLF' then begin
    QuickReport.Page.TopMargin := 13{40};
    QuickReport.Page.LeftMargin := 33;
    OpisGlava_1.Enabled := false;
    OpisGlava_2.Enabled := false;
    OpisGlava_3.Enabled := false;
    OpisGlava_4.Enabled := false;
    ZiroRac.Enabled := false;
    DavcStev.Enabled := false;

    lblSoba.Enabled := false;
    lblStevilkeSob.Enabled := false;

    {GlavaTarife.Enabled := false;
    Detail_tarife.Enabled := false;}

    Noga_rac.Enabled := false;
    Pozdrav_11.Enabled := true;
    Pozdrav_21.Enabled := true;
    Pozdrav_31.Enabled := true;
    Pozdrav_41.Enabled := true;
    Pozdrav_51.Enabled := true;

    QRLabel2.Enabled := false;
    DecodeDate(Date, Year, Month, Day);
    QRLabel2.Caption := 'Bon velja do konca sezone ' + IntToStr(Year) + '.  '+
                        'Valid through year ' + IntToStr(Year) + '.';
  end
  else if Recepcija_prm = 'GARNI' then begin
    QuickReport.Page.TopMargin := 35;
    QuickReport.Page.LeftMargin := 28;

    ZiroRac.Enabled := true;
    ZiroRac.Caption := 'Trans. raèun: 90672-0000000352';
    DavcStev.Enabled := true;
    lblKrajIzdaje.Enabled := true;
    lblKrajIzdaje.Caption := 'Kraj izdaje: MARIBOR';
    lblKrajIzdaje.Font.Size := 10;
    lblKrajIzdaje.Font.Style := [fsItalic];

    Noga_rac.Enabled := true;
    DolociOpisGlave;
  end
  else if (Recepcija_prm = 'BLED_GHT')OR(Recepcija_prm = 'PALACE')OR(Recepcija_prm = 'OLIMJE')OR(Recepcija_prm = 'KRKA_ZDR')OR(Recepcija_prm='DELFIN')OR(Recepcija_prm='ADRIA') then begin
    QuickReport.Page.TopMargin := 13{40};
    QuickReport.Page.LeftMargin := 33;
    OpisGlava_1.Enabled := false;
    OpisGlava_2.Enabled := false;
    OpisGlava_3.Enabled := false;
    OpisGlava_4.Enabled := false;

    ZiroRac.Enabled := false;
    DavcStev.Enabled := false;

    Noga_rac.Enabled := false;
    Pozdrav_11.Enabled := false;
    Pozdrav_21.Enabled := false;
    Pozdrav_31.Enabled := false;
    Pozdrav_41.Enabled := false;
    Pozdrav_51.Enabled := false;

    { FONT TARIFE }
    Detail_tarife.Height := 12;
    Detail_tarife.Font.Size := 6;
    Detail_tarife.Font.Style := [];


  end
  else if Recepcija_prm = 'LARIX' then begin
    if OpisGlava_prm then begin
      DolociOpisGlave;

      ZiroRac.Enabled := true;
      DavcStev.Enabled := true;
      DavcStev.Caption := 'ID ŠT: SI39467481';
      ZiroRac.Caption := 'Telefon ( 04 ) 588 41 00';
    end;

    Pozdrav_11.Enabled := true;
    Pozdrav_21.Enabled := true;
    Pozdrav_31.Enabled := true;
    Pozdrav_41.Enabled := true;
    Pozdrav_41.Caption := 'Grazie, arrivederci!';
    Pozdrav_51.Enabled := false;
    Noga_rac.Enabled := false;
  end
  else if (Recepcija_prm = 'HIT') then begin
    QuickReport.Page.TopMargin := 13{40};
    QuickReport.Page.LeftMargin := 33;
    OpisGlava_1.Enabled := false;
    OpisGlava_2.Enabled := false;
    OpisGlava_3.Enabled := false;
    OpisGlava_4.Enabled := false;

    ZiroRac.Enabled := false;
    DavcStev.Enabled := false;

    Noga_rac.Enabled := false;
    Pozdrav_11.Enabled := false;
    Pozdrav_21.Enabled := false;
    Pozdrav_31.Enabled := false;
    Pozdrav_41.Enabled := false;
    Pozdrav_51.Enabled := false;

    { FONT TARIFE }
    Detail_tarife.Height := 12;
    Detail_tarife.Font.Size := 6;
    Detail_tarife.Font.Style := [];

  end
  else begin
    QuickReport.Page.TopMargin := 65;
    QuickReport.Page.LeftMargin := 28;
    Noga_rac.Enabled := true;
  end;

  if TopMargin_prm <> 0 then
    QuickReport.Page.TopMargin := TopMargin_prm;

  if LeftMargin_prm <> 0 then
    QuickReport.Page.LeftMargin := LeftMargin_prm;

  if BottomMargin_prm <> 0 then
    QuickReport.Page.BottomMargin := BottomMargin_prm; {115;}

  slika.Enabled := False;
  slika1.Enabled := False;
  slika2.Enabled := False;

// slika v glavi
  if (GSlikaZaGlavo <> '') and (FileExists(GSlikaZaGlavo)) then begin
    slika.top := GSlikaRacTop;
    slika.Left:= GSlikaRacLevo;
    slika.Picture.LoadFromFile(GSlikaZaGlavo);
    slika.enabled := True;
  end;

// slika na raèunu
  if (GSlikaZaRacun <> '') and (FileExists(GSlikaZaRacun))  then begin
    slika1.Top   := GSlikaRacTop;
    slika1.Left  := GSlikaRacLevo;
    Slika1.Width := GSlikaRacWidth;
    Slika1.Height:= GSlikaRacHeight;
    slika1.Picture.LoadFromFile(GSlikaZaRacun);
    slika1.enabled := True;
  end;

// slika na raèunu 2
  if (GSlikaZaRacun2 <> '') and (FileExists(GSlikaZaRacun2))  then begin
    slika2.Top   := GSlikaRacTop2;
    slika2.Left  := GSlikaRacLevo2;
    Slika2.Width := GSlikaRacWidth2;
    Slika2.Height:= GSlikaRacHeight2;
    slika2.Picture.LoadFromFile(GSlikaZaRacun2);
    slika2.enabled := True;
  end;

//Igor 17.034.2013 >>
  if TRR_prm<>'' then begin
    ZiroRac.Caption := TRR_prm;
    ZiroRac.Enabled := true;
  end;

  if IDST_prm<>'' then begin
    DavcStev.Caption := IDST_prm;
    DavcStev.Enabled := true;
  end;

 { if EMAIL_prm<>'' then begin
    lblE_mail.Caption := EMAIL_prm;
    lblE_mail.Enabled := true;
  end; }
//Igor 17.034.2013 <<



  Valuta.Caption := SIT_str;
end;

procedure TQRDeliRacForm.sqlRacuni_tarifeCalcFields(DataSet: TDataSet);
var
  TujiNaziv : string;
begin
  sqlRacuni_tarife['Neto'] := sqlRacuni_tarifeBRUTO.AsFloat /
                             (100 + sqlRacuni_tarifeDAVEK_PROC.AsFloat) * 100;
  sqlRacuni_tarife['Davek'] := sqlRacuni_tarifeBRUTO.AsFloat - sqlRacuni_tarifeNeto.AsFloat;

  if JezikovnaSkupina_prm AND (dmOdjava.tblRacuniJEZIK_SK.AsInteger>1) then begin
    TujiNaziv := TujiNazivStoritve(dmOdjava.tblRacuniJEZIK_SK.AsInteger, Tarife,
                                   sqlRacuni_tarifeTARIFA_ID.AsInteger);
    if TujiNaziv <> '' then
      sqlRacuni_tarife['NazivTarife'] := TujiNaziv
    else
      sqlRacuni_tarife['NazivTarife'] := sqlRacuni_tarifeNAZIV.AsString;
  end
  else
    sqlRacuni_tarife['NazivTarife'] := sqlRacuni_tarifeNAZIV.AsString;
end;

procedure TQRDeliRacForm.Detail_tarifeBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := DDV_prm;

  if sqlRacuni_tarife['DAVEK_PROC'] = null then
    QRLabel1.Enabled := false
  else
    QRLabel1.Enabled := true;
end;

procedure TQRDeliRacForm.lblStevilkeSobPrint(sender: TObject;
  var Value: String);
begin
  Value := Stev_OznakaSobe(dmOdjava.tblRacuniOBRAT_ID.AsInteger,dmOdjava.tblRacuniPROSTOR_ID.AsInteger);
end;

procedure TQRDeliRacForm.lblImeHotelaPrint(sender: TObject;
  var Value: String);
begin
  Value := NazivObrata(dmOdjava.tblRacuniOBRAT_ID.AsInteger);
end;

end.



