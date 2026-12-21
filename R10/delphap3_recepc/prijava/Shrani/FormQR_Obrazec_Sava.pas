unit FormQR_Obrazec_Sava;

interface

uses Windows,Variants, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TQR_Obrazec_Sava = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    qrImeGosta: TQRLabel;
    qrNaslov: TQRLabel;
    qrKraj: TQRLabel;
    qrDrzava: TQRLabel;
    qrDrzavljan: TQRLabel;
    qrDat_roj: TQRLabel;
    qrKraj_roj: TQRLabel;
    qrTel: TQRLabel;
    qrEmail: TQRLabel;
    qrPriimekGosta: TQRLabel;
    qrSpol: TQRLabel;
    qrGSM: TQRLabel;
    qrSporoc: TQRLabel;
    qrDatSporoc: TQRLabel;
    qrPrih: TQRLabel;
    qrOdh: TQRLabel;
    qrHotel: TQRLabel;
    qrSoba: TQRLabel;
    qrReceptor: TQRLabel;
    qrImeGosta_1: TQRLabel;
    qrPriimekGosta_1: TQRLabel;
    qrSpol_1: TQRLabel;
    qrDat_roj_1: TQRLabel;
    qrKraj_roj_1: TQRLabel;
    qrDrzavljan_1: TQRLabel;
    qrImeGosta_2: TQRLabel;
    qrPriimekGosta_2: TQRLabel;
    qrSpol_2: TQRLabel;
    qrDat_roj_2: TQRLabel;
    qrKraj_roj_2: TQRLabel;
    qrDrzavljan_2: TQRLabel;
    qrImeGosta_3: TQRLabel;
    qrPriimekGosta_3: TQRLabel;
    qrSpol_3: TQRLabel;
    qrDat_roj_3: TQRLabel;
    qrKraj_roj_3: TQRLabel;
    qrDrzavljan_3: TQRLabel;
    qrImeGosta_4: TQRLabel;
    qrPriimekGosta_4: TQRLabel;
    qrSpol_4: TQRLabel;
    qrDat_roj_4: TQRLabel;
    qrKraj_roj_4: TQRLabel;
    qrDrzavljan_4: TQRLabel;
    qrPonud_1: TQRLabel;
    qrPonud_2: TQRLabel;
    qrPonud_3: TQRLabel;
    qrPonud_4: TQRLabel;
    qrPonud_5: TQRLabel;
    qrPonud_6: TQRLabel;
    qrPonud_7: TQRLabel;
    qrPonud_8: TQRLabel;
    qrPonud_9: TQRLabel;
    qrPonud_10: TQRLabel;
    Podlaga: TQRImage;
  private

  public

  end;

var
  QR_Obrazec_Sava: TQR_Obrazec_Sava;

  procedure TiskajObrazec_Sava(G_id : Double; Drz_id,Obrat,Soba : integer; D_P,D_O : string;
                                Naziv,Naslov,Posta,Kraj,Drzava,Tel,Email,Spol,Room : string);

implementation

uses Global_params, UnitKonvertSQL, DataSQL, RecpWord, DialogGosti,
  DataGosti, Globals;


procedure TiskajObrazec_Sava(G_id : Double; Drz_id,Obrat,Soba : integer; D_P,D_O : string;
                              Naziv,Naslov,Posta,Kraj,Drzava,Tel,Email,Spol,Room : string);
var
  Priimek,Ime : string;

  function OznakaSpol(JS:integer;Spol:string) : string;
  begin
    if Spol='Z' then
      case JS of
        3 :  Result := 'F';
        4 :  Result := 'W';
        5 :  Result := 'F';
        else Result := 'Ž';
      end
    else
      Result := Spol;
  end;

  procedure IzpisiObrazecReport;
  var
    OK : boolean;
    Iti, JS : integer;
  begin
    if OutputBin_Izp_prm <> 0 then
      QR_Obrazec_Sava.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      with QR_Obrazec_Sava do begin

        OK := false;

        qrImeGosta_1.Caption := '';
        qrPriimekGosta_1.Caption := '';
        qrSpol_1.Caption := '';
        qrDat_roj_1.Caption := '';
        qrKraj_roj_1.Caption := '';
        qrDrzavljan_1.Caption := '';
        qrImeGosta_2.Caption := '';
        qrPriimekGosta_2.Caption := '';
        qrSpol_2.Caption := '';
        qrDat_roj_2.Caption := '';
        qrKraj_roj_2.Caption := '';
        qrDrzavljan_2.Caption := '';
        qrImeGosta_3.Caption := '';
        qrPriimekGosta_3.Caption := '';
        qrSpol_3.Caption := '';
        qrDat_roj_3.Caption := '';
        qrKraj_roj_3.Caption := '';
        qrDrzavljan_3.Caption := '';
        qrImeGosta_4.Caption := '';
        qrPriimekGosta_4.Caption := '';
        qrSpol_4.Caption := '';
        qrDat_roj_4.Caption := '';
        qrKraj_roj_4.Caption := '';
        qrDrzavljan_4.Caption := '';

        qrPonud_1.Caption := '';
        qrPonud_2.Caption := '';
        qrPonud_3.Caption := '';
        qrPonud_4.Caption := '';
        qrPonud_5.Caption := '';
        qrPonud_6.Caption := '';
        qrPonud_7.Caption := '';
        qrPonud_8.Caption := '';
        qrPonud_9.Caption := '';
        qrPonud_10.Caption := '';

        JS := 0;

        if G_id <> 0 then begin
          dmsql.query('SELECT GOST.NAZIV,GOST.IME,GOST.PRIIMEK,GOST.SPOL, '+
                             'GOST.NAS_ULICA,GOST.NAS_POSTA,GOST.NAS_KRAJ, '+
                             'DRZ.NAZIV DRZAVA, DRZAV.NAZIV DRZAVLJAN, '+
                             'GOST.DAT_ROJSTVA,GOST.KRAJ_ROJSTVA,GOST.TEL,GOST.FAX,GOST.EMAIL, '+
                             'GOST.SPOROCILA,GOST.DATUM_OBRAZEC, '+
                             'JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '+
                      ' FROM GOST,DRZAVA DRZ, DRZAVA DRZAV, JEZIKOVNA_SKUPINA '+
                      'WHERE DRZ.PRIVZET_JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '+
                       ' AND GOST.DRZAVA_ID = DRZ.DRZAVA_ID '+
                       ' AND GOST.DRZAVLJAN_ID = DRZAV.DRZAVA_ID '+
                       ' AND GOST.GOST_ID='+FloatToStr(G_id),'DBRECEPC');
          if not dmsql.Prazno then begin
            JS := dmsql.sql.fieldbyname('JEZIKOVNA_SKUPINA').AsInteger;

            qrImeGosta.Caption := dmsql.sql.fieldbyname('IME').AsString;
            qrPriimekGosta.Caption := dmsql.sql.fieldbyname('PRIIMEK').AsString;
            qrSpol.Caption := OznakaSpol(JS,dmsql.sql.fieldbyname('SPOL').AsString);
            qrNaslov.Caption := dmsql.sql.fieldbyname('NAS_ULICA').AsString;
            qrKraj.Caption := Trim(dmsql.sql.fieldbyname('NAS_POSTA').AsString + ' ' + dmsql.sql.fieldbyname('NAS_KRAJ').AsString);
            qrDrzava.Caption := dmsql.sql.fieldbyname('DRZAVA').AsString;
            qrDrzavljan.Caption := dmsql.sql.fieldbyname('DRZAVLJAN').AsString;
            qrDat_roj.Caption := DateToStr(dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime);
            qrKraj_roj.Caption := dmsql.sql.fieldbyname('KRAJ_ROJSTVA').AsString;
            qrTel.Caption := dmsql.sql.fieldbyname('FAX').AsString;
            qrGSM.Caption := dmsql.sql.fieldbyname('TEL').AsString;
            qrEmail.Caption := dmsql.sql.fieldbyname('EMAIL').AsString;
            if dmsql.sql.fieldbyname('SPOROCILA').AsString = 'D' then begin
              qrSporoc.Caption := 'x';
              qrDatSporoc.Caption := DateToStr(dmsql.sql.fieldbyname('DATUM_OBRAZEC').AsDateTime);
            end
            else begin
              qrSporoc.Caption := '';
              qrDatSporoc.Caption := '';
            end;
            qrPrih.Caption := D_P; {DateToStr(D_P);}
            qrOdh.Caption := D_O; {DateToStr(D_O);}
            qrHotel.Caption := TekociNazivObrata;
            qrSoba.Caption := Room;
            qrReceptor.Caption := TekociNazivOsebe;



            dmsql.query('select PRIJAVA.GOST_ID, GOST.NAZIV, GOST.IME, GOST.PRIIMEK, GOST.SPOL, '+
                               'GOST.DAT_ROJSTVA, GOST.KRAJ_ROJSTVA, DRZAVA.NAZIV DRZAVLJAN '+
                        ' from PREMESTITEV, PRIJAVA, GOST, DRZAVA '+
                        'where GOST.DRZAVLJAN_ID = DRZAVA.DRZAVA_ID '+
                         ' and PRIJAVA.GOST_ID = GOST.GOST_ID '+
                         ' and PRIJAVA.GOST_ID <> '+FloatToStr(G_id) +
                         ' and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
                         ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                         ' and PREMESTITEV.PRIJAVLJEN = ''D'''+
                         ' and PREMESTITEV.STATUS = ''A'''+
                         ' and PREMESTITEV.OBRAT_ID = ' + IntToStr(Obrat) +
                         ' and PREMESTITEV.PROSTOR_ID = ' + IntToStr(Soba),'DBRECEPC');
            Iti := 1;
            while (not dmsql.sql.EOF) AND (Iti<=4) do begin

              case Iti of
                1 : begin
                      qrImeGosta_1.Caption := dmsql.sql.fieldbyname('IME').AsString;
                      qrPriimekGosta_1.Caption := dmsql.sql.fieldbyname('PRIIMEK').AsString;
                      qrSpol_1.Caption := OznakaSpol(JS,dmsql.sql.fieldbyname('SPOL').AsString);
                      qrDat_roj_1.Caption := DateToStr(dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime);
                      qrKraj_roj_1.Caption := dmsql.sql.fieldbyname('KRAJ_ROJSTVA').AsString;
                      qrDrzavljan_1.Caption := dmsql.sql.fieldbyname('DRZAVLJAN').AsString;
                    end;
                2 : begin
                      qrImeGosta_2.Caption := dmsql.sql.fieldbyname('IME').AsString;
                      qrPriimekGosta_2.Caption := dmsql.sql.fieldbyname('PRIIMEK').AsString;
                      qrSpol_2.Caption := OznakaSpol(JS,dmsql.sql.fieldbyname('SPOL').AsString);
                      qrDat_roj_2.Caption := DateToStr(dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime);
                      qrKraj_roj_2.Caption := dmsql.sql.fieldbyname('KRAJ_ROJSTVA').AsString;
                      qrDrzavljan_2.Caption := dmsql.sql.fieldbyname('DRZAVLJAN').AsString;
                    end;
                3 : begin
                      qrImeGosta_3.Caption := dmsql.sql.fieldbyname('IME').AsString;
                      qrPriimekGosta_3.Caption := dmsql.sql.fieldbyname('PRIIMEK').AsString;
                      qrSpol_3.Caption := OznakaSpol(JS,dmsql.sql.fieldbyname('SPOL').AsString);
                      qrDat_roj_3.Caption := DateToStr(dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime);
                      qrKraj_roj_3.Caption := dmsql.sql.fieldbyname('KRAJ_ROJSTVA').AsString;
                      qrDrzavljan_3.Caption := dmsql.sql.fieldbyname('DRZAVLJAN').AsString;
                    end;
                4 : begin
                      qrImeGosta_4.Caption := dmsql.sql.fieldbyname('IME').AsString;
                      qrPriimekGosta_4.Caption := dmsql.sql.fieldbyname('PRIIMEK').AsString;
                      qrSpol_4.Caption := OznakaSpol(JS,dmsql.sql.fieldbyname('SPOL').AsString);
                      qrDat_roj_4.Caption := DateToStr(dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime);
                      qrKraj_roj_4.Caption := dmsql.sql.fieldbyname('KRAJ_ROJSTVA').AsString;
                      qrDrzavljan_4.Caption := dmsql.sql.fieldbyname('DRZAVLJAN').AsString;
                    end;
              end;

              dmsql.SQL.next;
              Inc(Iti);
            end;

            dmsql.query('select PONUDBA_ID from GOST_PONUDBE where GOST_ID='+FloatToStr(G_id),'DBRECEPC');
            while (not dmsql.sql.EOF) do begin

              case dmsql.sql.fieldbyname('PONUDBA_ID').AsInteger of
                1 : qrPonud_1.Caption := 'x';
                2 : qrPonud_2.Caption := 'x';
                3 : qrPonud_3.Caption := 'x';
                4 : qrPonud_4.Caption := 'x';
                5 : qrPonud_5.Caption := 'x';
                6 : qrPonud_6.Caption := 'x';
                7 : qrPonud_7.Caption := 'x';
                8 : qrPonud_8.Caption := 'x';
                9 : qrPonud_9.Caption := 'x';
                10: qrPonud_10.Caption := 'x';
              end;

              dmsql.SQL.next;
            end;


            OK := true;
          end;
        end;

        if not OK then begin
          dmsql.query('SELECT JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '+
                      ' FROM DRZAVA, JEZIKOVNA_SKUPINA '+
                      'WHERE DRZAVA.PRIVZET_JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '+
                       ' AND DRZAVA.DRZAVA_ID = ' + IntToStr(Drz_id),'DBRECEPC');
          if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('JEZIKOVNA_SKUPINA').AsInteger<>0) then
            JS := dmsql.sql.fieldbyname('JEZIKOVNA_SKUPINA').AsInteger;

          dmGosti.RazbijPiimekImeGosta(Naziv, Priimek,Ime);
          qrImeGosta.Caption := Ime;
          qrPriimekGosta.Caption := Priimek;
          qrSpol.Caption := OznakaSpol(JS,Spol);
          qrNaslov.Caption := Naslov;
          qrKraj.Caption := Trim(Posta + ' ' + Kraj);
          qrDrzava.Caption := Drzava;
          qrDrzavljan.Caption := '';
          qrDat_roj.Caption := '';
          qrKraj_roj.Caption := '';
          qrTel.Caption := '';
          qrGSM.Caption := Tel;
          qrEmail.Caption := Email;
          qrSporoc.Caption := '';
          qrDatSporoc.Caption := '';
          qrPrih.Caption := D_P; {DateToStr(D_P);}
          qrOdh.Caption := D_O; {DateToStr(D_O);}
          qrHotel.Caption := TekociNazivObrata;
          qrSoba.Caption := Room;
          qrReceptor.Caption := TekociNazivOsebe;
        end;
      end;

      if (JS in [4,5]) AND (SlikaObrazecT_prm <> '') then
        QR_Obrazec_Sava.Podlaga.Picture.LoadFromFile(SlikaObrazecT_prm)
      else if SlikaObrazecD_prm <> '' then
        QR_Obrazec_Sava.Podlaga.Picture.LoadFromFile(SlikaObrazecD_prm);

      QR_Obrazec_Sava.Preview;

    except
      QR_Obrazec_Sava.Free;
      QR_Obrazec_Sava := nil;
    end;
  end;


begin

    IzpisiObrazecReport;

end;

{$R *.DFM}

end.
