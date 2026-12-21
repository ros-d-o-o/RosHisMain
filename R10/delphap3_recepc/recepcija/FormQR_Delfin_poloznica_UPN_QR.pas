unit FormQR_Delfin_poloznica_UPN_QR;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, IniFiles, dxGDIPlusClasses,
  QRQRBarcode, QRDMBarcode, jpeg, GIFImg, Types;

type
  TQR_Delfin_Poloznica_upn_qr = class(TQuickRep)
    QRBand1: TQRBand;
    QRLabel01: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    qr_ImeGosta: TQRLabel;
    qr_Naslov: TQRLabel;
    qr_Kraj: TQRLabel;
    QRSysData1: TQRSysData;
    qr_Rez_id: TQRLabel;
    QRMemo1: TQRMemo;
    QRBand2: TQRBand;
    QRImage2: TQRImage;
    qrImeGosta2: TQRLabel;
    qrNamenPlacila2: TQRLabel;
    qrImeGosta: TQRLabel;
    qrNaslov: TQRLabel;
    qrZnesek2: TQRLabel;
    QRLabel6: TQRLabel;
    qrNamenPlacila: TQRLabel;
    qrPrRacun2_1: TQRLabel;
    qrZnesek: TQRLabel;
    qrRokPlac: TQRLabel;
    QRLabel5: TQRLabel;
    qrPrRacun_1: TQRLabel;
    qrPrRacun_2: TQRLabel;
    qrPrRacun_3: TQRLabel;
    qrPrRacun_4: TQRLabel;
    qrSklic2: TQRLabel;
    qrPrReferenca: TQRLabel;
    qrSklic: TQRLabel;
    qrPrNaziv2: TQRLabel;
    qrPrNaslov2: TQRLabel;
    qrPrNaziv: TQRLabel;
    qrPrNaslov: TQRLabel;
    Slika: TQRImage;
    Slika1: TQRImage;
    qrKraj: TQRLabel;
    qrPrKraj: TQRLabel;
    qrNaslov2: TQRLabel;
    qrKraj2: TQRLabel;
    qrPrKraj2: TQRLabel;
    QRImage1: TQRImage;
    procedure QR_Delfin_PoloznicaBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private

  public
    procedure TiskajDelfin_poloznica(ID_izpisa : integer;
              Ime,Naslov,Kraj,Namen_placila,ZnesekStr,Sklic,
              Naziv_firma, Naslov_firma, Kraj_firma, St_racuna_firma, Referenca_firma,Tip_Prostora : string;
              RokPlac, Datum_od,Datum_do : TDateTime;
              Rez_id : integer;
              Znesek : double;
              Naziv_OS, Oddelek_OS, SM_sklic, NazivKateg : string);

  end;

var
  QR_Delfin_Poloznica_upn_qr: TQR_Delfin_Poloznica_upn_qr;



implementation

uses Global_params, UnitKonvertSQL, DataSQL, AppGlob, StrFunc, Service1,uServiceProvider,
  UnitPrevod;

procedure TQR_Delfin_Poloznica_upn_qr.TiskajDelfin_poloznica(ID_izpisa : integer;
          Ime, Naslov, Kraj, Namen_placila, ZnesekStr, Sklic,
          Naziv_firma, Naslov_firma, Kraj_firma, St_racuna_firma, Referenca_firma, Tip_Prostora : string;
          RokPlac, Datum_od,Datum_do : TDateTime;
          Rez_id : integer;
          Znesek : Double;
          Naziv_OS, Oddelek_OS, SM_sklic, NazivKateg : string);
var
  ws:Service1Soap;
  myqrkoda :UpnQrKodaIzNizaRsTp;

Jpg : TJPEGImage;
iStream: TMemoryStream;
Bytes : TByteDynArray;
afile: file of byte;
i:integer;
nizzanalog:string;



  Tekst : string;
  VsebinaQR : string;
  Presledek : string;
  Dolzina : integer;
begin

//if OutputBin_Izp_prm <> 0 then
//  QR_Obrazec_Morje.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

  try
    with QR_Delfin_poloznica_upn_qr do begin

      QRLabel01.Enabled := Recepcija_prm = 'DELFIN';
      QRLabel2.Enabled := Recepcija_prm = 'DELFIN';
      QRSysData1.Enabled := Recepcija_prm = 'DELFIN';
      qr_Rez_id.Enabled := Recepcija_prm = 'DELFIN';
      QRLabel4.Enabled := Recepcija_prm = 'DELFIN';
      QRLabel9.Enabled := Recepcija_prm = 'DELFIN';
      QRLabel10.Enabled := Recepcija_prm = 'DELFIN';
      QRLabel8.Enabled := Recepcija_prm = 'DELFIN';


      slika.Enabled := False;
      slika1.Enabled := False;

    // slika v glavi
      if GSlikaZaGlavo <> '' then begin
        slika.top := GSlikaRacTop;
        if GSlikaRacTop_upn <> 0 then
          slika.Top   := GSlikaRacTop_upn;

        slika.Left:= GSlikaRacLevo;
        if GSlikaRacLevo_upn <> 0 then
          slika.Left  := GSlikaRacLevo_upn;

        slika.Picture.LoadFromFile(GSlikaZaGlavo);
        slika.enabled := True;
      end
    // slika na raèunu
      else if GSlikaZaRacun <> '' then begin
        slika1.Top   := GSlikaRacTop;
        if GSlikaRacTop_upn <> 0 then
          slika1.Top   := GSlikaRacTop_upn;

        slika1.Left  := GSlikaRacLevo;
        if GSlikaRacLevo_upn <> 0 then
          slika1.Left  := GSlikaRacLevo_upn;

        Slika1.Width := GSlikaRacWidth;
        Slika1.Height:= GSlikaRacHeight;
        slika1.Picture.LoadFromFile(GSlikaZaRacun);
        slika1.enabled := True;
      end;


  {  // slika v glavi
      if GSlikaZaGlavo = '' then begin
        slika.Enabled := False;
        QRLabel01.Enabled := true;
        QRLabel2.Enabled := true;
      end else begin
        slika.enabled := True;
        QRLabel01.Enabled := false;
        QRLabel2.Enabled := false;
      end; }

      if slika.enabled or slika1.enabled then begin
        QRLabel01.Enabled := false;
        QRLabel2.Enabled := false;
      end;


        qr_ImeGosta.Caption := Ime;
        qr_Naslov.Caption := Naslov;
        qr_Kraj.Caption := Kraj;
        qr_Rez_id.Caption := 'Rezervacija št.: ' + IntToStr(Rez_id);

        dmSQL.Query('select TEKST from REC_IZPISI '+
                    ' where ID = '+IntToStr(ID_izpisa), 'dbRecepc');
        if not dmSQL.Prazno then
          Tekst := dmSQL.SQL.FieldByName('TEKST').AsString
        else
          Tekst := QRMemo1.Lines.Text;
// Zeljko 12.05.2023 >>
        StrFunc.Replace(Tekst,'$179',SM_sklic,false);
        StrFunc.Replace(Tekst,'#06',IntToStr(Rez_id),false);
        StrFunc.Replace(Tekst,'$191',NazivKateg,false);
// Zeljko 12.05.2023 >>

        StrFunc.Replace(Tekst,'#07',Tip_Prostora,false);
        StrFunc.Replace(Tekst,'#09',FormatDateTime('dd.mm.yyyy',Datum_od),false);
        StrFunc.Replace(Tekst,'#10',FormatDateTime('dd.mm.yyyy',Datum_do),false);
        StrFunc.Replace(Tekst,'#57',Trim(ZnesekStr),false);
        if RokPlac = 0 then
          StrFunc.Replace(Tekst,'#18','?',false)
        else
          StrFunc.Replace(Tekst,'#18',FormatDateTime('dd.mm.yyyy',RokPlac),false);
// Igor 02.10.2013 >>
        StrFunc.Replace(Tekst,'#34',Naziv_OS,false);
        StrFunc.Replace(Tekst,'#47',Oddelek_OS,false);
// Igor 02.10.2013 <<

        QRMemo1.Lines.Text := Tekst;


//------------- položnica -----------------

        if RokPlac = 0 then
          qrRokPlac.Caption := ''
        else
          qrRokPlac.Caption := FormatDateTime('dd.mm.yyyy',RokPlac);

        qrImeGosta.Caption := Ime;
        qrNaslov.Caption := Naslov;
        qrKraj.Caption := Kraj;
        qrNamenPlacila.Caption := Namen_placila;
        if Trim(ZnesekStr) <> '' then
          qrZnesek.Caption := '***'+Trim(ZnesekStr)
        else
          qrZnesek.Caption := '';
        qrPrNaziv.Caption := Naziv_firma;  //'DELFIN HOTEL ZDUS';
        qrPrNaslov.Caption := Naslov_firma;
        qrPrKraj.Caption := Kraj_firma;
//        qrPrNaslov.Caption := Naslov_firma;  //'TOMAŽIÈEVA 10';
//        qrPrKraj.Caption := Kraj_firma;  //'6310 IZOLA';
//        qrPrRacun.Caption := St_racuna_firma;  //'10100 - 0029024238';
        qrPrRacun_1.Caption := copy(St_racuna_firma,1,4);
        qrPrRacun_2.Caption := copy(St_racuna_firma,5,4);
        qrPrRacun_3.Caption := copy(St_racuna_firma,9,4);
        qrPrRacun_4.Caption := copy(St_racuna_firma,13,3);
        qrPrReferenca.Caption := Referenca_firma;  //'00';
        qrSklic.Caption := Sklic;


        qrImeGosta2.Caption := Ime;
        qrNaslov2.Caption := Naslov;
        qrKraj2.Caption := Kraj;
        qrNamenPlacila2.Caption := Namen_placila;
        if Trim(ZnesekStr) <> '' then
          qrZnesek2.Caption := '***'+Trim(ZnesekStr)
        else
          qrZnesek2.Caption := '';
        qrPrNaziv2.Caption := Naziv_firma;
        qrPrNaslov2.Caption := Naslov_firma;
        qrPrKraj2.Caption := Kraj_firma;
//        qrPrRacun2.Caption := St_racuna_firma;
        qrPrRacun2_1.Caption := 'SI56 '+copy(St_racuna_firma,1,4)+' '+
                                        copy(St_racuna_firma,5,4)+' '+
                                        copy(St_racuna_firma,9,4)+' '+
                                        copy(St_racuna_firma,13,3);
//        qrPrRacun2_2.Caption := copy(St_racuna_firma,5,4);
//        qrPrRacun2_3.Caption := copy(St_racuna_firma,9,4);
//        qrPrRacun2_4.Caption := copy(St_racuna_firma,13,3);
        qrSklic2.Caption := Referenca_firma + ' ' + Sklic;


// ---- QR ---------------

//        VsebinaQR = 'UPNQR\n\n\n\n\nJanez Novak\nDunajska ulica 1\n1000 Ljubljana\n' +
//                    '00000008105\n\n\nRENT\nPlaèilo najemnine za marec 2017\n01.04.2017\n' +
//                    'SI56020170014356205\nSI121234567890120\nRentaCar d.o.o.\nPohorska ulica 22\n' +
//                    '2000 Maribor\n201\n';

//        VsebinaQR :=  'UPNQR\n\n\n\n\n' +
//                      Copy(Ime,1,33) + '\n' +
//                      Copy(Naslov,1,33) + '\n' +
//                      Copy(Kraj,1,33) + '\n' +
//                      LeftPadChr(FloatToStr(StrToFloat(Znesek) * 100),11,'0') + '\n' +
//                      '\n\n' +
//                      'ADVA' + '\n' +
//                      Copy(Namen_placila,1,42) + '\n' +
//                      qrRokPlac.Caption + '\n' +
//                      'SI56'+St_racuna_firma + '\n' +
//                      Referenca_firma + Copy(Sklic,1,22) + '\n' +
//                      Copy(Naziv_firma,1,33) + '\n' +
//                      Copy(Naslov_firma,1,33) + '\n' +
//                      Copy(Kraj_firma,1,33) + '\n';
//
//        VsebinaQR := VsebinaQR + LeftPadChr(IntToStr(Length(VsebinaQR)-19),3,'0') + '\n';
//
//        Presledek := '';
////        Presledek := (411 - Length(VsebinaQR) - 20);
//        Presledek := PadChr(Presledek, (411 - Length(VsebinaQR) - 20), ' ');
//
//
//        VsebinaQR := VsebinaQR;// + Presledek;



        VsebinaQR :=  'UPNQR'+#10#10#10#10#10 +
                      Copy(Ime,1,33) + #10 +
                      Copy(Naslov,1,33) + #10 +
                      Copy(Kraj,1,33) + #10 +
                      LeftPadChr(IntToStr(Round(Znesek * 100)),11,'0') + #10 +
                      #10#10 +
                      'ADVA' + #10 + //Chr(10) +
                      Copy(Namen_placila,1,42) + #10 +
                      qrRokPlac.Caption + #10 +
                      'SI56'+St_racuna_firma + #10 +
                      Referenca_firma + Copy(Sklic,1,22) + #10 +
                      Copy(Naziv_firma,1,33) + #10 +
                      Copy(Naslov_firma,1,33) + #10 +
                      Copy(Kraj_firma,1,33) + #10;

//        VsebinaQR :=  'UPNQR'+#13#10#13#10#13#10#13#10#13#10 +
//                      Copy(Ime,1,33) + #13#10 +
//                      Copy(Naslov,1,33) + #13#10 +
//                      Copy(Kraj,1,33) + #13#10 +
//                      LeftPadChr(FloatToStr(StrToFloat(Znesek) * 100),11,'0') + #13#10 +
//                      #13#10#13#10 +
//                      'ADVA' + #13#10 + //Chr(10) +
//                      Copy(Namen_placila,1,42) + #13#10 +
//                      qrRokPlac.Caption + #13#10 +
//                      'SI56'+St_racuna_firma + #13#10 +
//                      Referenca_firma + Copy(Sklic,1,22) + #13#10 +
//                      Copy(Naziv_firma,1,33) + #13#10 +
//                      Copy(Naslov_firma,1,33) + #13#10 +
//                      Copy(Kraj_firma,1,33) + #13#10;
//

//        Dolzina := Length('UPNQR') +
//                   Length(Copy(Ime,1,33)) +
//                   Length(Copy(Naslov,1,33)) +
//                   Length(Copy(Kraj,1,33)) +
//                   Length(LeftPadChr(IntToStr(Round(Znesek * 100)),11,'0')) +
//                   Length('ADVA') +
//                   Length(Copy(Namen_placila,1,42)) +
//                   Length(qrRokPlac.Caption) +
//                   Length('SI56'+St_racuna_firma) +
//                   Length(Referenca_firma + Copy(Sklic,1,22)) +
//                   Length(Copy(Naziv_firma,1,33)) +
//                   Length(Copy(Naslov_firma,1,33)) +
//                   Length(Copy(Kraj_firma,1,33));

//        VsebinaQR := VsebinaQR + LeftPadChr(IntToStr(Dolzina+19),3,'0') + '\n';//+ #13#10;
//
        VsebinaQR := VsebinaQR + LeftPadChr(IntToStr(Length(VsebinaQR)),3,'0') + #10;
//        VsebinaQR := VsebinaQR + LeftPadChr(IntToStr(Length(VsebinaQR)-19),3,'0') + #10;

//        Presledek := '';
//        Presledek := PadChr(Presledek, (411 - ( Dolzina + 3 + 20)), ' ');
//
//        VsebinaQR := VsebinaQR + Presledek;


//      QRQRBarcode1.BarcodeText := VsebinaQR;
    //  QRDMBarcode1.Text := VsebinaQR;


//      if ws=nil then
//        ws:=GetService1Soap;


//nizzanalog:='UPNQR\n\n\n\n\nJanez Novak\nDunajska ulica 1\n1000 Ljubljana\n00000008105\n\n\nRENT\nPlaèilo najemnine za marec 2017\n01.04.2017\nSI56020170014356205\nSI121234567890120\nRentaCar d.o.o.\nPohorska ulica 22\n2000 Maribor\n201\n';
//nizzanalog:=nizzanalog.Replace('\n','#$A');
      myqrkoda:=uServiceProvider.ClientSvc.Service.UpnQrKodaIzNiza(VsebinaQR,385);



//myqrkoda:=ws.UpnQrKodaIzNiza('UPNQR\n\n\n\n\nJanez Novak\nDunajska ulica 1\n1000 Ljubljana\n00000008105\n\n\nRENT\nPlaèilo najemnine za marec 2017\n01.04.2017\nSI56020170014356205\nSI121234567890120\nRentaCar d.o.o.\nPohorska ulica 22\n2000 Maribor\n201\n',77);

// metoda z datoteko (slika v file)
//   AssignFile(afile, 'testfile1.jpg');
//    ReWrite(afile); // kreiramo prazen file
//    setlength(Bytes,Length(myqrkoda.Koda)); // kreiramo array
//    Bytes:=myqrkoda.Koda; // postavimo pointer
//    BlockWrite(afile, Bytes[0], Length(myqrkoda.Koda));  // preberimo celo vsebino datoteke in jo zapipemo v file
//    CloseFile(afile);

// metoda z memory stream (slika v memory)
  iStream := TMemoryStream.Create;
  iStream.Write(myqrkoda.Koda[0], Length(myqrkoda.Koda)); // zapišemop vsebino v stream
  iStream.Position := 0; // to je obvezno da postavimo stream na zaèetek !!
  try
    Jpg := TJPEGImage.Create;
//    Jpg.LoadFromFile('testfile1.jpg');
//    QRImage1.Picture.Assign(Jpg);
    try
      Jpg.LoadFromStream(iStream);
//      Jpg.SaveToFile('test1.jpg');
      QRImage1.Picture.Assign(Jpg);
    finally
      Jpg.Free;
    end;
  finally
    iStream.Free;
  end;


// -------------------------------


    end;

    if PreviewPoloznica_prm then
      QR_Delfin_poloznica_upn_qr.Preview
    else
      QR_Delfin_poloznica_upn_qr.Print;

  except
    on E:exception do begin
      Showmessage('NAPAKA: ' + E.message);
      QR_Delfin_poloznica_upn_qr.Free;
      QR_Delfin_poloznica_upn_qr := nil;
    end;
  end;

end;


{$R *.DFM}


procedure TQR_Delfin_Poloznica_upn_qr.QR_Delfin_PoloznicaBeforePrint(
  Sender: TCustomQuickRep; var PrintReport: Boolean);
begin
  if IniFileName<>'' then
    begin
      with TIniFile.Create(IniFileName) do
        begin
          Poloznica_Font_size  := ReadInteger('PARAMETRI','POLOZNICA FONT SIZE',10);
          Poloznica_left       := ReadInteger('PARAMETRI','POLOZNICA LEFT',10);
          Poloznica_top        := ReadInteger('PARAMETRI','POLOZNICA TOP',10);
          Poloznica_UPN_Height := ReadInteger('PARAMETRI','POLOZNICA UNP VISINA',384);
          PoloznicaZN_left     := ReadInteger('PARAMETRI','POLOZNICA ZN LEFT',0);
          PoloznicaVP_left     := ReadInteger('PARAMETRI','POLOZNICA VP LEFT',0);
          PoloznicaT1_left     := ReadInteger('PARAMETRI','POLOZNICA T1 LEFT',0);
          PoloznicaT2_left     := ReadInteger('PARAMETRI','POLOZNICA T2 LEFT',0);
          PoloznicaT3_left     := ReadInteger('PARAMETRI','POLOZNICA T3 LEFT',0);
          PoloznicaT4_left     := ReadInteger('PARAMETRI','POLOZNICA T4 LEFT',0);
          PoloznicaRF_left     := ReadInteger('PARAMETRI','POLOZNICA RF LEFT',0);
          PoloznicaSK_left     := ReadInteger('PARAMETRI','POLOZNICA SK LEFT',0);
        end;
    end;

  QRBand1.Font.Size := Poloznica_Font_size;

  QR_Delfin_Poloznica_upn_qr.Page.TopMargin  := Poloznica_top;  //10;
  QR_Delfin_Poloznica_upn_qr.Page.LeftMargin := Poloznica_left; //10;
  QR_Delfin_Poloznica_upn_qr.QRBand2.Height := Poloznica_UPN_Height; //384

{  if PoloznicaZN_left <> 0 then begin
    qrZnesek.Left := PoloznicaZN_left;
    qrZnesek2.Left := PoloznicaZN_left;
  end;
  if PoloznicaVP_left <> 0 then begin
    QRLabel1.Left := PoloznicaVP_left;
    QRLabel2.Left := PoloznicaVP_left;
  end;
  if PoloznicaT1_left <> 0 then begin
    qrPrRacun_1.Left := PoloznicaT1_left;
    qrPrRacun2_1.Left := PoloznicaT1_left;
  end;
  if PoloznicaT2_left <> 0 then begin
    qrPrRacun_2.Left := PoloznicaT2_left;
    qrPrRacun2_2.Left := PoloznicaT2_left;
  end;
  if PoloznicaT3_left <> 0 then begin
    qrPrRacun_3.Left := PoloznicaT3_left;
    qrPrRacun2_3.Left := PoloznicaT3_left;
  end;
  if PoloznicaT4_left <> 0 then begin
    qrPrRacun_4.Left := PoloznicaT4_left;
    qrPrRacun2_4.Left := PoloznicaT4_left;
  end;
  if PoloznicaRF_left <> 0 then begin
    qrPrReferenca.Left := PoloznicaRF_left;
    qrPrReferenca.Left := PoloznicaRF_left;
  end;
  if PoloznicaSK_left <> 0 then begin
    qrSklic.Left := PoloznicaSK_left;
    qrSklic.Left := PoloznicaSK_left;
  end;  }
end;

end.
