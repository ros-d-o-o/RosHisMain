unit FormQR_Delfin_poloznica_upn;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, IniFiles;

type
  TQR_Delfin_Poloznica_upn = class(TQuickRep)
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
    QRLabel1: TQRLabel;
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
    procedure QR_Delfin_PoloznicaBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private

  public
    procedure TiskajDelfin_poloznica(ID_izpisa : integer;
              Ime,Naslov,Kraj,Namen_placila,Znesek,Sklic,
              Naziv_firma, Naslov_firma, Kraj_firma, St_racuna_firma, Referenca_firma,Tip_Prostora : string;
              RokPlac, Datum_od,Datum_do : TDateTime;
              Rez_id : integer;
              Naziv_OS, Oddelek_OS, SM_sklic, NazivKateg : string);

  end;

var
  QR_Delfin_Poloznica_upn: TQR_Delfin_Poloznica_upn;



implementation

uses Global_params, UnitKonvertSQL, DataSQL, AppGlob, StrFunc;

procedure TQR_Delfin_Poloznica_upn.TiskajDelfin_poloznica(ID_izpisa : integer;
          Ime, Naslov, Kraj, Namen_placila, Znesek, Sklic,
          Naziv_firma, Naslov_firma, Kraj_firma, St_racuna_firma, Referenca_firma, Tip_Prostora : string;
          RokPlac, Datum_od,Datum_do : TDateTime;
          Rez_id : integer;
          Naziv_OS, Oddelek_OS, SM_sklic, NazivKateg : string);
var
  Tekst : string;
begin

//if OutputBin_Izp_prm <> 0 then
//  QR_Obrazec_Morje.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

  try
    with QR_Delfin_poloznica_upn do begin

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
        StrFunc.Replace(Tekst,'#57',Trim(Znesek),false);
        if RokPlac = 0 then
          StrFunc.Replace(Tekst,'#18','?',false)
        else
          StrFunc.Replace(Tekst,'#18',FormatDateTime('dd.mm.yyyy',RokPlac),false);
// Igor 02.10.2013 >>
        StrFunc.Replace(Tekst,'#34',Naziv_OS,false);
        StrFunc.Replace(Tekst,'#47',Oddelek_OS,false);
// Igor 02.10.2013 <<

        QRMemo1.Lines.Text := Tekst;


        if RokPlac = 0 then
          qrRokPlac.Caption := ''
        else
          qrRokPlac.Caption := FormatDateTime('dd.mm.yyyy',RokPlac);

        qrImeGosta.Caption := Ime;
        qrNaslov.Caption := Naslov + ', ' + Kraj;
//        qrKraj.Caption := Kraj;
        qrNamenPlacila.Caption := Namen_placila;
        if Trim(Znesek) <> '' then
          qrZnesek.Caption := '***'+Trim(Znesek)
        else
          qrZnesek.Caption := '';
        qrPrNaziv.Caption := Naziv_firma;  //'DELFIN HOTEL ZDUS';
        qrPrNaslov.Caption := Naslov_firma + ', ' + Kraj_firma;
//        qrPrNaslov.Caption := Naslov_firma;  //'TOMAŽIÈEVA 10';
//        qrPrKraj.Caption := Kraj_firma;  //'6310 IZOLA';
//        qrPrRacun.Caption := St_racuna_firma;  //'10100 - 0029024238';
        qrPrRacun_1.Caption := copy(St_racuna_firma,1,4);
        qrPrRacun_2.Caption := copy(St_racuna_firma,5,4);
        qrPrRacun_3.Caption := copy(St_racuna_firma,9,4);
        qrPrRacun_4.Caption := copy(St_racuna_firma,13,3);
        qrPrReferenca.Caption := Referenca_firma;  //'00';
        qrSklic.Caption := Sklic;


        qrImeGosta2.Caption := Ime + ', ' + Naslov + ', ' + Kraj;
//        qrNaslov2.Caption := Naslov;
//        qrKraj2.Caption := Kraj;
        qrNamenPlacila2.Caption := Namen_placila;
        if Trim(Znesek) <> '' then
          qrZnesek2.Caption := '***'+Trim(Znesek)
        else
          qrZnesek2.Caption := '';
        qrPrNaziv2.Caption := Naziv_firma;
        qrPrNaslov2.Caption := Naslov_firma + ', ' + Kraj_firma;
//        qrPrKraj2.Caption := Kraj_firma;
//        qrPrRacun2.Caption := St_racuna_firma;
        qrPrRacun2_1.Caption := 'SI56 '+copy(St_racuna_firma,1,4)+' '+
                                        copy(St_racuna_firma,5,4)+' '+
                                        copy(St_racuna_firma,9,4)+' '+
                                        copy(St_racuna_firma,13,3);
//        qrPrRacun2_2.Caption := copy(St_racuna_firma,5,4);
//        qrPrRacun2_3.Caption := copy(St_racuna_firma,9,4);
//        qrPrRacun2_4.Caption := copy(St_racuna_firma,13,3);
        qrSklic2.Caption := Referenca_firma + ' ' + Sklic;

    end;

    if PreviewPoloznica_prm then
      QR_Delfin_poloznica_upn.Preview
    else
      QR_Delfin_poloznica_upn.Print;

  except
    QR_Delfin_poloznica_upn.Free;
    QR_Delfin_poloznica_upn := nil;
  end;

end;


{$R *.DFM}


procedure TQR_Delfin_Poloznica_upn.QR_Delfin_PoloznicaBeforePrint(
  Sender: TCustomQuickRep; var PrintReport: Boolean);
begin
  if IniFileName<>'' then
    begin
      with TIniFile.Create(IniFileName) do
        begin
          Poloznica_Font_size  := ReadInteger('PARAMETRI','POLOZNICA FONT SIZE',10);
          Poloznica_left       := ReadInteger('PARAMETRI','POLOZNICA LEFT',10);
          Poloznica_top        := ReadInteger('PARAMETRI','POLOZNICA TOP',10);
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

  QR_Delfin_Poloznica_upn.Page.TopMargin  := Poloznica_top;  //10;
  QR_Delfin_Poloznica_upn.Page.LeftMargin := Poloznica_left; //10;
  QR_Delfin_Poloznica_upn.QRBand2.Height := Poloznica_UPN_Height; //384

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
