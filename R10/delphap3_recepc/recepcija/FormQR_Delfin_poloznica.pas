unit FormQR_Delfin_poloznica;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, IniFiles;

type
  TQR_Delfin_Poloznica = class(TQuickRep)
    QRBand1: TQRBand;
    qrImeGosta: TQRLabel;
    qrNaslov: TQRLabel;
    qrKraj: TQRLabel;
    qrNamenPlacila: TQRLabel;
    qrPrNaziv: TQRLabel;
    qrPrNaslov: TQRLabel;
    qrPrKraj: TQRLabel;
    qrZnesek: TQRLabel;
    qrPrRacun_1: TQRLabel;
    qrPrReferenca: TQRLabel;
    qrSklic: TQRLabel;
    qrImeGosta2: TQRLabel;
    qrNaslov2: TQRLabel;
    qrKraj2: TQRLabel;
    qrNamenPlacila2: TQRLabel;
    qrPrNaziv2: TQRLabel;
    qrPrNaslov2: TQRLabel;
    qrPrKraj2: TQRLabel;
    qrPrReferenca2: TQRLabel;
    qrSklic2: TQRLabel;
    qrPrRacun2_1: TQRLabel;
    qrZnesek2: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    qrPrRacun_2: TQRLabel;
    qrPrRacun_3: TQRLabel;
    qrPrRacun_4: TQRLabel;
    qrPrRacun2_2: TQRLabel;
    qrPrRacun2_3: TQRLabel;
    qrPrRacun2_4: TQRLabel;
    procedure QR_Delfin_PoloznicaBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private

  public
    procedure TiskajDelfin_poloznica(Ime,Naslov,Kraj,Namen_placila,Znesek,Sklic,
              Naziv_firma, Naslov_firma, Kraj_firma, St_racuna_firma, Referenca_firma : string);

  end;

var
  QR_Delfin_Poloznica: TQR_Delfin_Poloznica;



implementation

uses Global_params, UnitKonvertSQL, DataSQL, AppGlob;

procedure TQR_Delfin_Poloznica.TiskajDelfin_poloznica(Ime, Naslov, Kraj, Namen_placila, Znesek, Sklic,
          Naziv_firma, Naslov_firma, Kraj_firma, St_racuna_firma, Referenca_firma : string);

begin

//if OutputBin_Izp_prm <> 0 then
//  QR_Obrazec_Morje.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

  try
    with QR_Delfin_poloznica do begin

        qrImeGosta.Caption := Ime;
        qrNaslov.Caption := Naslov;
        qrKraj.Caption := Kraj;
        qrNamenPlacila.Caption := Namen_placila;
        qrZnesek.Caption := LeftPadChr(Trim(Znesek),15,'*');
        qrSklic.Caption := Sklic;
        qrPrNaziv.Caption := Naziv_firma;  //'DELFIN HOTEL ZDUS';
        qrPrNaslov.Caption := Naslov_firma;  //'TOMAŽIÈEVA 10';
        qrPrKraj.Caption := Kraj_firma;  //'6310 IZOLA';
//        qrPrRacun.Caption := St_racuna_firma;  //'10100 - 0029024238';
        qrPrRacun_1.Caption := copy(St_racuna_firma,1,4);
        qrPrRacun_2.Caption := copy(St_racuna_firma,5,4);
        qrPrRacun_3.Caption := copy(St_racuna_firma,9,4);
        qrPrRacun_4.Caption := copy(St_racuna_firma,13,3);
        qrPrReferenca.Caption := Referenca_firma;  //'00';


        qrImeGosta2.Caption := Ime;
        qrNaslov2.Caption := Naslov;
        qrKraj2.Caption := Kraj;
        qrNamenPlacila2.Caption := Namen_placila;
        qrZnesek2.Caption := LeftPadChr(Trim(Znesek),15,'*');
        qrSklic2.Caption := Sklic;
        qrPrNaziv2.Caption := Naziv_firma;
        qrPrNaslov2.Caption := Naslov_firma;
        qrPrKraj2.Caption := Kraj_firma;
//        qrPrRacun2.Caption := St_racuna_firma;
        qrPrRacun2_1.Caption := copy(St_racuna_firma,1,4);
        qrPrRacun2_2.Caption := copy(St_racuna_firma,5,4);
        qrPrRacun2_3.Caption := copy(St_racuna_firma,9,4);
        qrPrRacun2_4.Caption := copy(St_racuna_firma,13,3);
        qrPrReferenca2.Caption := Referenca_firma;

    end;

    if PreviewPoloznica_prm then
      QR_Delfin_poloznica.Preview
    else
      QR_Delfin_poloznica.Print;

  except
    QR_Delfin_poloznica.Free;
    QR_Delfin_poloznica := nil;
  end;

end;


{$R *.DFM}


procedure TQR_Delfin_Poloznica.QR_Delfin_PoloznicaBeforePrint(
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

  QR_Delfin_Poloznica.Page.TopMargin  := Poloznica_left; //10;
  QR_Delfin_Poloznica.Page.LeftMargin := Poloznica_top;  //10;

  if PoloznicaZN_left <> 0 then begin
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
  end;
end;

end.
