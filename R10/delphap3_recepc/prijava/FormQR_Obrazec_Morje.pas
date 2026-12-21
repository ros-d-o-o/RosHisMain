unit FormQR_Obrazec_Morje;

interface

uses Windows,Variants, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TQR_Obrazec_Morje = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRShape1: TQRShape;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRShape4: TQRShape;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRShape5: TQRShape;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRShape11: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel63: TQRLabel;
    QRShape17: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    qrImeGosta: TQRLabel;
    qrNaslov: TQRLabel;
    qrPosta: TQRLabel;
    qrKraj: TQRLabel;
    qrDrzava: TQRLabel;
    qrDrzavljan: TQRLabel;
    rqDat_roj: TQRLabel;
    qrKraj_roj: TQRLabel;
    qrTel: TQRLabel;
    qrEmail: TQRLabel;
    qrPrih: TQRLabel;
    qrOdh: TQRLabel;
    QRLabel64: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRMemo1: TQRMemo;
  private
    ImeDatoteke : string;
    GostNaziv, GostIme : string;
    GostJS : integer;
    procedure ObdelajKiosk(K_Parametri:Variant);
  public

  end;

var
  QR_Obrazec_Morje: TQR_Obrazec_Morje;

  procedure TiskajObrazec_Morje(G_id : Double; Drz_id : integer; D_P,D_O : string;
                                Ime,Naslov,Posta,Kraj,Drzava,Tel,Email,Spol,Room : string);

implementation

uses Global_params, UnitKonvertSQL, DataSQL, RecpWord, DialogGosti,
  FormIzbiraDokumenta, Globals, Appglob, UnitListeREC, DataKronologija,
  DialogKiosk;


procedure TQR_Obrazec_Morje.ObdelajKiosk(K_Parametri:Variant);
begin
  try
    if dlgKiosk = nil then begin
      dlgKiosk:=TdlgKiosk.create(self);
    end;

    dlgKiosk.ImeDatoteke := QR_Obrazec_Morje.ImeDatoteke;
    dlgKiosk.GostNaziv := QR_Obrazec_Morje.GostNaziv;
    dlgKiosk.GostIme := QR_Obrazec_Morje.GostIme;
    dlgKiosk.GostJS := QR_Obrazec_Morje.GostJS;
    dlgKiosk.Parametri := K_Parametri;
    dlgKiosk.ShowModal;

  finally
    dlgKiosk.Free;
    dlgKiosk:=Nil;
  end;
end;


procedure TiskajObrazec_Morje(G_id : Double; Drz_id : integer; D_P,D_O : string;
                              Ime,Naslov,Posta,Kraj,Drzava,Tel,Email,Spol,Room : string);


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

  procedure IzpisiObrazecWord;
  var
    Template,DokumentKoren,Dokument : string;
    JS : integer;

    function DolocitevVzorca : boolean;
    var
      Verzija : string;
    begin
      Result := false;

      if ImeObrazecWord_prm <> '' then begin
        Template      := FPotZaWord+'VZORCI\'+ImeObrazecWord_prm;
        DokumentKoren := FPotZaWord+'DOKUMENT\'+ImeObrazecWord_prm;
        Result := true;
      end
      else if ImeObrazecD_prm<>'' then begin
        Template      := FPotZaWord+'VZORCI\'+ImeObrazecD_prm+'.'+TipDokumenta_prm;
        DokumentKoren := FPotZaWord+'DOKUMENT\'+ImeObrazecD_prm;
        Result := true;
      end

      else if Kiosk_prm then begin
        Template      := '';
        DokumentKoren := FPotZaWord+'DOKUMENT\'+PredponaPOT_prm;
        Result := true;
      end

      else if GDPR_Obrazec_prm<>'' then begin
        Result := false;

        if IzbiraDokumenta(0, GDPR_Obrazec_prm,'.'+TipDokumenta_prm, FPotZaWord+'VZORCI\*.'+TipDokumenta_prm, Template, Verzija) then begin
          Template      := FPotZaWord+'VZORCI\'+Template;
          DokumentKoren := FPotZaWord+'DOKUMENT\'+PredponaPOT_prm;
          Result := true;
        end;

      end

      else begin
        Template      := FPotZaWord+'VZORCI\'+'PRIJAVNICA.'+TipDokumenta_prm;
        DokumentKoren := FPotZaWord+'DOKUMENT\'+'PRIJAVNICA';
        Result := true;
      end;

//      Result := true;
    end;

    function Odstrani0A(const Niz:string):string;
    var
      I : Integer;
    begin
      Result := Niz;
      repeat
        I := Pos(#$0A,Result);
        if I>0 then
          System.Delete(Result,I,1);
      until I=0;
    end;

    procedure DolociPoljaInPosljiWord;
    var
      NazivG,ImeG,PriimekG,NaslovG,PostaG,KrajG,DrzavaG,DrzavljanG,Dat_rojG,Kraj_rojG,TelG,GsmG,EmailG,PrihG,OdhG, IdDok,StDok : string;
      PrijID, Soba, Regija, DatIzdal, DatVelja, Izdal, SpolG, EmsoG, TujaSifra, StatusG, Dat_clan : string;
      OK : boolean;
    begin
      OK := false;
      JS := 0;

      if G_id <> 0 then begin
        dmsql.query('SELECT GOST.NAZIV,GOST.IME,GOST.PRIIMEK,GOST.NAS_ULICA,GOST.NAS_POSTA,GOST.NAS_KRAJ, '+
                           'DRZ.NAZIV DRZAVA, DRZAV.NAZIV DRZAVLJAN, GOST.SPOL, GOST.EMSO, '+
                           'GOST.DAT_ROJSTVA,GOST.KRAJ_ROJSTVA,GOST.TEL,GOST.TEL_GSM,GOST.EMAIL, GOST.TIP_OS_DOK, GOST.ID_OS_DOK, '+
                           'gost.dat_izd_os_dok, gost.dat_velj_os_dok,  gost.IZD_OS_DOK, regija.naziv regija, '+
                           'gost.TUJA_SIFRA, STATUS_GOSTA.NAZIV STATUS_GOST, case when gost.STALNOST = 7 then gost.DATUM_CLAN end as DATUM_CLAN, JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '+
                    ' FROM GOST '+
                         ' left outer join STATUS_GOSTA on GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID '+
                         ' left outer join DRZAVA DRZ on GOST.DRZAVA_ID = DRZ.DRZAVA_ID '+
                         ' left outer join JEZIKOVNA_SKUPINA on DRZ.PRIVZET_JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '+
                         ' left outer join DRZAVA DRZAV on GOST.DRZAVLJAN_ID = DRZAV.DRZAVA_ID '+
                         ' left outer join POSTA on GOST.NAS_POSTA = POSTA.POSTA_ID '+
                         ' left outer join REGIJA on POSTA.REGIJA_ID = REGIJA.REGIJA_ID '+
                   ' WHERE GOST.GOST_ID='+FloatToStr(G_id),'DBRECEPC');

        if not dmsql.Prazno then begin
          JS := dmsql.sql.fieldbyname('JEZIKOVNA_SKUPINA').AsInteger;

          NazivG := dmsql.sql.fieldbyname('NAZIV').AsString;
          ImeG := dmsql.sql.fieldbyname('IME').AsString;
          PriimekG := dmsql.sql.fieldbyname('PRIIMEK').AsString;
          NaslovG := dmsql.sql.fieldbyname('NAS_ULICA').AsString;
          PostaG := dmsql.sql.fieldbyname('NAS_POSTA').AsString;
          KrajG := dmsql.sql.fieldbyname('NAS_KRAJ').AsString;
          DrzavaG := dmsql.sql.fieldbyname('DRZAVA').AsString;
          DrzavljanG := dmsql.sql.fieldbyname('DRZAVLJAN').AsString;
          Dat_rojG := DateToStr(dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime);
          Kraj_rojG := dmsql.sql.fieldbyname('KRAJ_ROJSTVA').AsString;
          TelG := dmsql.sql.fieldbyname('TEL').AsString;
          GsmG := dmsql.sql.fieldbyname('TEL_GSM').AsString;
          EmailG := dmsql.sql.fieldbyname('EMAIL').AsString;

          IdDok := dlgGosti.TIP_OS_DOK.GetComboDisplay(dmsql.sql.fieldbyname('TIP_OS_DOK').AsString);
          StDok := dmsql.sql.fieldbyname('ID_OS_DOK').AsString;

          Regija := dmsql.sql.fieldbyname('REGIJA').AsString;
          DatIzdal := dmsql.sql.fieldbyname('DAT_IZD_OS_DOK').AsString;
          DatVelja := dmsql.sql.fieldbyname('DAT_VELJ_OS_DOK').AsString;
          Izdal := dmsql.sql.fieldbyname('IZD_OS_DOK').AsString;

          SpolG := OznakaSpol(JS,dmsql.sql.fieldbyname('SPOL').AsString);
          EmsoG := dmsql.sql.fieldbyname('EMSO').AsString;

          TujaSifra := dmsql.sql.fieldbyname('TUJA_SIFRA').AsString;
          StatusG := dmsql.sql.fieldbyname('STATUS_GOST').AsString;
          Dat_clan := dmsql.sql.fieldbyname('DATUM_CLAN').AsString;


          PrihG := D_P;
          OdhG := D_O;

          Soba := Room;
          PrijID := '';

          OK := true;
        end;
      end;

      if OK then begin
        dmsql.query('select PRIJAVA.PRIJAVA_ID, PRIJAVA.ZAPORED_DT_ID, PREMESTITEV.PROSTOR_ID, PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH '+
                     ' from GOST,PRIJAVA,PREMESTITEV '+
                    ' where PREMESTITEV.STATUS = ''A''' +
                      ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                      ' and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
                      ' and PRIJAVA.PRIJAVLJEN=''D'''+
                      ' and PRIJAVA.GOST_ID = GOST.GOST_ID ' +
                      ' and GOST.GOST_ID='+FloatToStr(G_id),'DBRECEPC');

        if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('PRIJAVA_ID').AsInteger<>0) then begin
          Soba   := dmsql.sql.fieldbyname('PROSTOR_ID').AsString;
          PrijID := dmsql.sql.fieldbyname('ZAPORED_DT_ID').AsString;
          PrihG  := DateToStr(dmsql.sql.fieldbyname('DAT_PRI').AsDateTime);
          OdhG   := DateToStr(dmsql.sql.fieldbyname('DAT_ODH').AsDateTime);
        end;
      end;

      if not OK then begin
        dmsql.query('SELECT JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '+
                    ' FROM DRZAVA, JEZIKOVNA_SKUPINA '+
                    'WHERE DRZAVA.PRIVZET_JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '+
                     ' AND DRZAVA.DRZAVA_ID = ' + IntToStr(Drz_id),'DBRECEPC');
        if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('JEZIKOVNA_SKUPINA').AsInteger<>0) then
          JS := dmsql.sql.fieldbyname('JEZIKOVNA_SKUPINA').AsInteger;

        NazivG := Ime;
        ImeG := Ime;
        PriimekG := '';
        NaslovG := Naslov;
        PostaG := Posta;
        KrajG := Kraj;
        DrzavaG := Drzava;
        DrzavljanG := '';
        Dat_rojG := '';
        Kraj_rojG := '';
        TelG := Tel;
        GsmG := Tel;
        EmailG := Email;
        PrihG := D_P; {DateToStr(D_P);}
        OdhG := D_O; {DateToStr(D_O);}
        IdDok := '';
        StDok := '';
        Regija := '';
        DatIzdal := '';
        DatVelja := '';
        Izdal := '';

        SpolG := OznakaSpol(JS,Spol);
        EmsoG := '';

        TujaSifra := '';
        StatusG := '';
        Dat_clan := '';

        Soba := Room;
        PrijID := '';
      end;


      QR_Obrazec_Morje.GostNaziv := PriimekG;
      QR_Obrazec_Morje.GostIme := ImeG;
      QR_Obrazec_Morje.GostJS := JS;


{ !!!!     RecpWord.PrintajDokument(Template,Dokument,
             VarArrayOf([ImeG,NaslovG,PostaG,KrajG,DrzavaG,DrzavljanG,Dat_rojG,Kraj_rojG,TelG,EmailG,
                         PrihG,OdhG,IdDok,StDok, Regija, DatIzdal, DatVelja, Izdal, Soba, PrijID
                        ]), 1); }

      if Kiosk_prm then
        QR_Obrazec_Morje.ObdelajKiosk(VarArrayOf([NazivG,NaslovG,PostaG,KrajG,DrzavaG,DrzavljanG,Dat_rojG,Kraj_rojG,TelG,EmailG,
                           PrihG,OdhG,IdDok,StDok, Regija, DatIzdal, DatVelja, Izdal, Soba, PrijID,
                           SpolG,EmsoG, ImeG, PriimekG, Date, GsmG, FloatToStr(G_id), TujaSifra, StatusG, Dat_clan,
                           NazivPoslovneEnote(Globals.TekociObrat), IntToStr(AppGlob.Uporabnik), AppGlob.UporabnikovNaziv
                          ]))
      else
        RecpWord.PokliciDokument(Template,Dokument,false,
               VarArrayOf([NazivG,NaslovG,PostaG,KrajG,DrzavaG,DrzavljanG,Dat_rojG,Kraj_rojG,TelG,EmailG,
                           PrihG,OdhG,IdDok,StDok, Regija, DatIzdal, DatVelja, Izdal, Soba, PrijID,
                           SpolG,EmsoG, ImeG, PriimekG, Date, GsmG, FloatToStr(G_id), TujaSifra, StatusG, Dat_clan,
                           NazivPoslovneEnote(Globals.TekociObrat), IntToStr(AppGlob.Uporabnik), AppGlob.UporabnikovNaziv
                          ]));
    end;

  begin
    if not DolocitevVzorca then
      Exit;

    Dokument := DokumentKoren;// + FloatToStr(G_id);  {dmOdjava.tblRacuniDOKUMENT_ID.AsString;}
//    Dokument := DokumentKoren + FloatToStr(G_id);  {dmOdjava.tblRacuniDOKUMENT_ID.AsString;}

//    QR_Obrazec_Morje.GostprijavaId := FloatToStr(G_id);
    QR_Obrazec_Morje.Imedatoteke:=DokumentKoren + FloatToStr(G_id)+'.pdf';

    if G_id <> 0 then
      dmKronologija.gdpr_gost(AppGlob.Uporabnik, G_id, 1, 'HIS', c_gdrp_gost_vpogled);

    DolociPoljaInPosljiWord;
  end;


  procedure IzpisiObrazecReport;
  var
    OK : boolean;
  begin
    if G_id <> 0 then
      dmKronologija.gdpr_gost(AppGlob.Uporabnik, G_id, 1, 'HIS', c_gdrp_gost_vpogled);

    if OutputBin_Izp_prm <> 0 then
      QR_Obrazec_Morje.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      with QR_Obrazec_Morje do begin

// Igor 20.11.2013 >>
        if Recepcija_prm='KRKA_ZDR' then
          QRMemo1.Lines.Text :=
        'Pridobljene osebne podatke bo družba Terme Krka, d. o. o., Novo mesto skrbno varovala in uporabljala samo interno. Varstvo osebnih podatkov je zagotovljeno po Zakonu o varstvu osebnih podatkov (Uradni list RS, št. 86/04).';
// Igor 20.11.2013 <<

        OK := false;

        if G_id <> 0 then begin
          dmsql.query('SELECT GOST.NAZIV,GOST.NAS_ULICA,GOST.NAS_POSTA,GOST.NAS_KRAJ, '+
                             'DRZ.NAZIV DRZAVA, DRZAV.NAZIV DRZAVLJAN, GOST.SPOL, GOST.EMSO, '+
                             'GOST.DAT_ROJSTVA,GOST.KRAJ_ROJSTVA,GOST.TEL,GOST.EMAIL '+
                      ' FROM GOST,DRZAVA DRZ, DRZAVA DRZAV '+
                      'WHERE GOST.DRZAVA_ID = DRZ.DRZAVA_ID '+
                       ' AND GOST.DRZAVLJAN_ID = DRZAV.DRZAVA_ID '+
                       ' AND GOST.GOST_ID='+FloatToStr(G_id),'DBRECEPC');
          if not dmsql.Prazno then begin
            qrImeGosta.Caption := dmsql.sql.fieldbyname('NAZIV').AsString;
            qrNaslov.Caption := dmsql.sql.fieldbyname('NAS_ULICA').AsString;
            qrPosta.Caption := dmsql.sql.fieldbyname('NAS_POSTA').AsString;
            qrKraj.Caption := dmsql.sql.fieldbyname('NAS_KRAJ').AsString;
            qrDrzava.Caption := dmsql.sql.fieldbyname('DRZAVA').AsString;
            qrDrzavljan.Caption := dmsql.sql.fieldbyname('DRZAVLJAN').AsString;
            rqDat_roj.Caption := DateToStr(dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime);
            qrKraj_roj.Caption := dmsql.sql.fieldbyname('KRAJ_ROJSTVA').AsString;
            qrTel.Caption := dmsql.sql.fieldbyname('TEL').AsString;
            qrEmail.Caption := dmsql.sql.fieldbyname('EMAIL').AsString;
            qrPrih.Caption := D_P; {DateToStr(D_P);}
            qrOdh.Caption := D_O; {DateToStr(D_O);}

            OK := true;
          end;
        end;

        if not OK then begin
          qrImeGosta.Caption := Ime;
          qrNaslov.Caption := Naslov;
          qrPosta.Caption := Posta;
          qrKraj.Caption := Kraj;
          qrDrzava.Caption := Drzava;
          qrDrzavljan.Caption := '';
          rqDat_roj.Caption := '';
          qrKraj_roj.Caption := '';
          qrTel.Caption := Tel;
          qrEmail.Caption := Email;
          qrPrih.Caption := D_P; {DateToStr(D_P);}
          qrOdh.Caption := D_O; {DateToStr(D_O);}
        end;
      end;

      QR_Obrazec_Morje.Preview;

    except
      QR_Obrazec_Morje.Free;
      QR_Obrazec_Morje := nil;
    end;
  end;


begin

  if ObrazecWord_prm then
    IzpisiObrazecWord

  else
    IzpisiObrazecReport;

end;

{$R *.DFM}

end.



