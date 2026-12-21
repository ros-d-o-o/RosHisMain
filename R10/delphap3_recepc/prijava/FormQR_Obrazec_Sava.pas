unit FormQR_Obrazec_Sava;

interface

uses Windows,Variants, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TQR_Obrazec_Sava = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    Podlaga: TQRImage;
    qrImeGosta: TQRLabel;
    qrNaslov: TQRLabel;
    qrKraj: TQRLabel;
    qrDrzava: TQRLabel;
    qrDrzavljan: TQRLabel;
    qrDat_roj: TQRLabel;
    qrTel: TQRLabel;
    qrEmail: TQRLabel;
    qrPriimekGosta: TQRLabel;
    qrGSM: TQRLabel;
    qrPrih: TQRLabel;
    qrOdh: TQRLabel;
    qrHotel: TQRLabel;
    qrSoba: TQRLabel;
    qrReceptor: TQRLabel;
    qrImeGosta_1: TQRLabel;
    qrPriimekGosta_1: TQRLabel;
    qrSpol_1: TQRLabel;
    qrDat_roj_1: TQRLabel;
    qrDrzavljan_1: TQRLabel;
    qrImeGosta_2: TQRLabel;
    qrPriimekGosta_2: TQRLabel;
    qrSpol_2: TQRLabel;
    qrDat_roj_2: TQRLabel;
    qrDrzavljan_2: TQRLabel;
    qrImeGosta_3: TQRLabel;
    qrPriimekGosta_3: TQRLabel;
    qrSpol_3: TQRLabel;
    qrDat_roj_3: TQRLabel;
    qrDrzavljan_3: TQRLabel;
    qrImeGosta_4: TQRLabel;
    qrPriimekGosta_4: TQRLabel;
    qrSpol_4: TQRLabel;
    qrDat_roj_4: TQRLabel;
    qrDrzavljan_4: TQRLabel;
    qrSporoc: TQRLabel;
    qrDatum: TQRLabel;
    qrDokum: TQRLabel;
    qrOdjava: TQRLabel;
    qrIdDokum: TQRLabel;
    qrM: TQRLabel;
    qrZ: TQRLabel;
  private

  public

  end;

var
  QR_Obrazec_Sava: TQR_Obrazec_Sava;

  procedure TiskajObrazec_Sava(G_id : Double; Drz_id,Obrat,Soba : integer; D_P,D_O : string;
                                Naziv,Naslov,Posta,Kraj,Drzava,Tel,Email,Spol,Room : string);

implementation

uses Global_params, UnitKonvertSQL, DataSQL, RecpWord, DialogGosti,
  DataGosti, Globals, DataKronologija, Appglob;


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
    Pot_PrijObrazec : string;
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
        qrDrzavljan_1.Caption := '';
        qrImeGosta_2.Caption := '';
        qrPriimekGosta_2.Caption := '';
        qrSpol_2.Caption := '';
        qrDat_roj_2.Caption := '';
        qrDrzavljan_2.Caption := '';
        qrImeGosta_3.Caption := '';
        qrPriimekGosta_3.Caption := '';
        qrSpol_3.Caption := '';
        qrDat_roj_3.Caption := '';
        qrDrzavljan_3.Caption := '';
        qrImeGosta_4.Caption := '';
        qrPriimekGosta_4.Caption := '';
        qrSpol_4.Caption := '';
        qrDat_roj_4.Caption := '';
        qrDrzavljan_4.Caption := '';

        qrDatum.Caption := FormatDateTime('dd.mm.yyyy',Date);

        {qrPonud_1.Caption := '';
        qrPonud_2.Caption := '';
        qrPonud_3.Caption := '';
        qrPonud_4.Caption := '';
        qrPonud_5.Caption := '';
        qrPonud_6.Caption := '';
        qrPonud_7.Caption := '';
        qrPonud_8.Caption := '';
        qrPonud_9.Caption := '';
        qrPonud_10.Caption := '';}

        JS := 0;
        Pot_PrijObrazec := '';

        if G_id <> 0 then begin
          dmsql.query('SELECT GOST.NAZIV,GOST.IME,GOST.PRIIMEK,GOST.SPOL, '+
                             'GOST.NAS_ULICA,GOST.NAS_POSTA,GOST.NAS_KRAJ, '+
                             'DRZ.NAZIV DRZAVA, DRZAV.NAZIV DRZAVLJAN, '+
                             'GOST.DAT_ROJSTVA,GOST.KRAJ_ROJSTVA,GOST.TEL,GOST.TEL_GSM,GOST.EMAIL, '+
                             'GOST.TIP_OS_DOK, GOST.ID_OS_DOK as DOKUMENT, '+
                             'GOST.SPOROCILA,GOST.DATUM_OBRAZEC, '+
                             'JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA, DRZ.PRIJ_OBRAZEC '+
                      ' FROM GOST,DRZAVA DRZ, DRZAVA DRZAV, JEZIKOVNA_SKUPINA '+
                      'WHERE DRZ.PRIVZET_JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '+
                       ' AND GOST.DRZAVA_ID = DRZ.DRZAVA_ID '+
                       ' AND GOST.DRZAVLJAN_ID = DRZAV.DRZAVA_ID '+
                       ' AND GOST.GOST_ID='+FloatToStr(G_id),'DBRECEPC');
          if not dmsql.Prazno then begin
            JS := dmsql.sql.fieldbyname('JEZIKOVNA_SKUPINA').AsInteger;
            Pot_PrijObrazec := dmsql.sql.fieldbyname('PRIJ_OBRAZEC').AsString;

            qrImeGosta.Caption := dmsql.sql.fieldbyname('IME').AsString;
            qrPriimekGosta.Caption := dmsql.sql.fieldbyname('PRIIMEK').AsString;
//            qrSpol.Caption := OznakaSpol(JS,dmsql.sql.fieldbyname('SPOL').AsString);
            if dmsql.sql.fieldbyname('SPOL').AsString = 'M' then begin
              qrM.Caption := 'x';
              qrZ.Caption := '';
            end
            else begin
              qrM.Caption := '';
              qrZ.Caption := 'x';
            end;
            qrNaslov.Caption := dmsql.sql.fieldbyname('NAS_ULICA').AsString;
            qrKraj.Caption := Trim(dmsql.sql.fieldbyname('NAS_POSTA').AsString + ' ' + dmsql.sql.fieldbyname('NAS_KRAJ').AsString);
            qrDrzava.Caption := dmsql.sql.fieldbyname('DRZAVA').AsString;
            qrDrzavljan.Caption := dmsql.sql.fieldbyname('DRZAVLJAN').AsString;
            qrDat_roj.Caption := DateToStr(dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime);
            qrIdDokum.Caption := dlgGosti.TIP_OS_DOK.GetComboDisplay(dmsql.sql.fieldbyname('TIP_OS_DOK').AsString);
            qrDokum.Caption := dmsql.sql.fieldbyname('DOKUMENT').AsString;
            qrTel.Caption := dmsql.sql.fieldbyname('TEL').AsString;
            qrGSM.Caption := dmsql.sql.fieldbyname('TEL_GSM').AsString;
            qrEmail.Caption := dmsql.sql.fieldbyname('EMAIL').AsString;
            if dmsql.sql.fieldbyname('SPOROCILA').AsString = 'O' then begin
              qrSporoc.Caption := '';
              qrOdjava.Caption := 'x';
            end
            else if dmsql.sql.fieldbyname('SPOROCILA').AsString = 'D' then begin
              qrSporoc.Caption := 'x';
              qrOdjava.Caption := '';
            end
            else begin
              qrSporoc.Caption := '';
              qrOdjava.Caption := '';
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
                      qrDrzavljan_1.Caption := dmsql.sql.fieldbyname('DRZAVLJAN').AsString;
                    end;
                2 : begin
                      qrImeGosta_2.Caption := dmsql.sql.fieldbyname('IME').AsString;
                      qrPriimekGosta_2.Caption := dmsql.sql.fieldbyname('PRIIMEK').AsString;
                      qrSpol_2.Caption := OznakaSpol(JS,dmsql.sql.fieldbyname('SPOL').AsString);
                      qrDat_roj_2.Caption := DateToStr(dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime);
                      qrDrzavljan_2.Caption := dmsql.sql.fieldbyname('DRZAVLJAN').AsString;
                    end;
                3 : begin
                      qrImeGosta_3.Caption := dmsql.sql.fieldbyname('IME').AsString;
                      qrPriimekGosta_3.Caption := dmsql.sql.fieldbyname('PRIIMEK').AsString;
                      qrSpol_3.Caption := OznakaSpol(JS,dmsql.sql.fieldbyname('SPOL').AsString);
                      qrDat_roj_3.Caption := DateToStr(dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime);
                      qrDrzavljan_3.Caption := dmsql.sql.fieldbyname('DRZAVLJAN').AsString;
                    end;
                4 : begin
                      qrImeGosta_4.Caption := dmsql.sql.fieldbyname('IME').AsString;
                      qrPriimekGosta_4.Caption := dmsql.sql.fieldbyname('PRIIMEK').AsString;
                      qrSpol_4.Caption := OznakaSpol(JS,dmsql.sql.fieldbyname('SPOL').AsString);
                      qrDat_roj_4.Caption := DateToStr(dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime);
                      qrDrzavljan_4.Caption := dmsql.sql.fieldbyname('DRZAVLJAN').AsString;
                    end;
              end;

              dmsql.SQL.next;
              Inc(Iti);
            end;

            {dmsql.query('select PONUDBA_ID from GOST_PONUDBE where GOST_ID='+FloatToStr(G_id),'DBRECEPC');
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
            end;}


            OK := true;
          end;
        end;

        if not OK then begin
          dmsql.query('SELECT JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA, DRZAVA.PRIJ_OBRAZEC '+
                      ' FROM DRZAVA, JEZIKOVNA_SKUPINA '+
                      'WHERE DRZAVA.PRIVZET_JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '+
                       ' AND DRZAVA.DRZAVA_ID = ' + IntToStr(Drz_id),'DBRECEPC');
          if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('JEZIKOVNA_SKUPINA').AsInteger<>0) then begin
            JS := dmsql.sql.fieldbyname('JEZIKOVNA_SKUPINA').AsInteger;
            Pot_PrijObrazec := dmsql.sql.fieldbyname('PRIJ_OBRAZEC').AsString;
          end;

          dmGosti.RazbijPiimekImeGosta(Naziv, Priimek,Ime);
          qrImeGosta.Caption := Ime;
          qrPriimekGosta.Caption := Priimek;
//          qrSpol.Caption := OznakaSpol(JS,Spol);
          if Spol = 'M' then begin
            qrM.Caption := 'x';
            qrZ.Caption := '';
          end
          else begin
            qrM.Caption := '';
            qrZ.Caption := 'x';
          end;
          qrNaslov.Caption := Naslov;
          qrKraj.Caption := Trim(Posta + ' ' + Kraj);
          qrDrzava.Caption := Drzava;
          qrDrzavljan.Caption := '';
          qrDat_roj.Caption := '';
          qrIdDokum.Caption := '';
          qrDokum.Caption := '';
          qrTel.Caption := '';
          qrGSM.Caption := Tel;
          qrEmail.Caption := Email;
          qrSporoc.Caption := '';
          {qrDatSporoc.Caption := '';}
          qrPrih.Caption := D_P; {DateToStr(D_P);}
          qrOdh.Caption := D_O; {DateToStr(D_O);}
          qrHotel.Caption := TekociNazivObrata;
          qrSoba.Caption := Room;
          qrReceptor.Caption := TekociNazivOsebe;
        end;
      end;

      if Pot_PrijObrazec <> '' then
        QR_Obrazec_Sava.Podlaga.Picture.LoadFromFile(Pot_PrijObrazec)
      else if (JS in [4,5]) AND (SlikaObrazecT_prm <> '') then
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
  if G_id <> 0 then
    dmKronologija.gdpr_gost(AppGlob.Uporabnik, G_id, 1, 'HIS', c_gdrp_gost_vpogled);

  if (G_id<>0) AND (Obrat<>0) AND (Soba<>0) then begin
    dmsql.query('select P.PRIJAVA_ID, P.GOST_ID '+
                 ' from PREMESTITEV PR, PRIJAVA P '+
                ' where P.PRIJAVA_ID = PR.PRIJAVA_ID '+
                  ' AND PR.VRSTA_STORITVE = 3 '+
                  ' AND PR.PRIJAVLJEN = ''D'''+
                  ' AND PR.STATUS = ''A'''+
                  ' AND PR.OBRAT_ID = ' + IntToStr(Obrat) +
                  ' AND PR.PROSTOR_ID = ' + IntToStr(Soba) +
                ' order by P.PRIJAVA_ID','DBRECEPC');
    if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('GOST_ID').AsFloat<>0) AND (dmsql.sql.fieldbyname('GOST_ID').AsFloat<>G_id)then
      G_id := dmsql.sql.fieldbyname('GOST_ID').AsFloat;
  end;


  IzpisiObrazecReport;

end;

{$R *.DFM}

end.
