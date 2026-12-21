unit FormPovezave;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, ComCtrls, StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, DB, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPovezave = class(TForm)
    grdPovezave: TDBGrid;
    pnlGumbi: TPanel;
    BtnCancel: TBitBtn;
    sqlRac_prij_L: TFDQuery;
    sqlRac_prij_LPRIJAVA_ID: TFloatField;
    sqlRac_prij_LPRISTOP_ZAP: TFloatField;
    sqlRac_prij_LSTATUS: TFloatField;
    sqlRac_prij_LImeGosta: TStringField;
    dsRac_prij_L: TDataSource;
    btnGost: TBitBtn;
    btnSoba: TBitBtn;
    btnTiskaj: TBitBtn;
    BitBtn1: TBitBtn;
    sqlRac_prij_LSOBAGOSTA: TFloatField;
    procedure sqlRac_prij_LCalcFields(DataSet: TDataSet);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnGostClick(Sender: TObject);
    procedure btnSobaClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnTiskajClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    Racun_id : LongInt;
    function ListaPrazna : boolean;
    function BrisanjeJeMozno : boolean;
    procedure AktivirajPrijave;
    procedure PobrisiPovezanegaGosta;
    function KontrolaPosamicnihStoriteOK(Prijava : LongInt) : boolean;
    procedure PostaviAkontacijo_plac(Prijava : LongInt);
    procedure VstaviPovezanegaGosta;
    procedure VstaviGostePrekoSobe;
  public
    { Public declarations }
  end;

var
  frmPovezave: TfrmPovezave;

  procedure PrikaziPovezanePrijava(Racun : LongInt);

implementation

uses
  DataOdjava, DataSQL, OdjavaGlob, Global_params, UnitListeREC, UnitKonvertSQL, 
  FormQR_Povezave, UnitPrevod, DataKronologija, DataTecaji, Appglob,
  FormPlacila, FormStylesRcp;

{$R *.DFM}

procedure PrikaziPovezanePrijava(Racun : LongInt);
begin
  with frmPovezave do begin
    Racun_id := Racun;

    AktivirajPrijave;

    frmPovezave.ShowModal;

  end;
end;

procedure TfrmPovezave.sqlRac_prij_LCalcFields(DataSet: TDataSet);
begin
  sqlRac_prij_L['ImeGosta'] := NazivGosta_prijava(sqlRac_prij_LPRIJAVA_ID.AsInteger);
//  sqlRac_prij_L['SobaGosta'] := StevilkaSobeGosta(sqlRac_prij_LPRIJAVA_ID.AsInteger);
end;

procedure TfrmPovezave.AktivirajPrijave;
begin
  sqlRac_prij_L.Close;
  sqlRac_prij_L.paramByName('Rac').AsInteger:=Racun_id;
  sqlRac_prij_L.Open;
end;


function TfrmPovezave.ListaPrazna : boolean;
begin
  Result := sqlRac_prij_L.BOF AND sqlRac_prij_L.EOF;
end;

function TfrmPovezave.BrisanjeJeMozno : boolean;
begin
  Result := (sqlRac_prij_LPRISTOP_ZAP.AsInteger = 99) AND
            (sqlRac_prij_LSTATUS.AsInteger <> 99);

//Igor TB
  if Result AND dmOdjava.tblGostiTB1.Active AND dmOdjava.tblGostiTB1.Locate('prijava_id', sqlRac_prij_LPRIJAVA_ID.AsInteger, []) then
    Result := dmOdjava.tblGostiTB1.FieldByName('docnumber').AsString = '';
  if Result AND dmOdjava.tblGostiTB2.Active AND dmOdjava.tblGostiTB2.Locate('prijava_id', sqlRac_prij_LPRIJAVA_ID.AsInteger, []) then
    Result := dmOdjava.tblGostiTB2.FieldByName('docnumber').AsString = '';

end;

procedure TfrmPovezave.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    {VK_Escape : begin
                  Key := 0;
                  Close;
                end;}
    VK_Delete : if (not ReadOnly) AND (dmOdjava.tblRacuniSTATUS.AsInteger = 0) then begin
                  Key := 0;
                  if (not ListaPrazna) AND BrisanjeJeMozno then
                    PobrisiPovezanegaGosta;
                end;
    VK_Insert : if (not ReadOnly) AND (dmOdjava.tblRacuniSTATUS.AsInteger = 0) then begin
                  Key := 0;
                  {VstaviPovezanegaGosta;}
                  VstaviGostePrekoSobe;
                end;
  end;
end;

procedure TfrmPovezave.PobrisiPovezanegaGosta;
var
  Prijava_id : LongInt;
  Tekst : string;
begin
  if Prevedi_prm then
    Tekst := 'Potvrdi brisanje vezanog gosta'
  else
    Tekst := 'Potrdi brisanje povezanega gosta';

  if Application.MessageBox(PChar(PrevedenTekst(Tekst)), PChar(PrevedenTekst('Brisanje')),
                            MB_ICONINFORMATION+MB_YESNO) = IDYES then begin
    Prijava_id := sqlRac_prij_LPRIJAVA_ID.AsInteger;
    dmSQL.Exec('delete RACUN_PRIJAVE where RACUN_ID='+IntToStr(dmOdjava.StRacuna_1)+
                                     ' and PRIJAVA_ID='+IntToStr(Prijava_id), 'dbRecepc');
    if dmOdjava.Deljeni then
      dmSQL.Exec('delete RACUN_PRIJAVE where RACUN_ID='+IntToStr(dmOdjava.StRacuna_2)+
                                       ' and PRIJAVA_ID='+IntToStr(Prijava_id), 'dbRecepc');

    with dmOdjava do
      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                       'BRISANJE POVEZ.GOSTA-RAÈUN - R:'+
                       IntToStr(Racun_id)+
                       ' - P:'+IntToStr(Prijava_id)+
                       ' - '  +NazivGosta_prijava(Prijava_id) +
                       ';  nosilec - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                       ' - '  +ImeGosta_1);

    dmOdjava.PostaviStoritvePrijaveVRacun(Prijava_id,true,false, 0);

//Igor TB
    if dmOdjava.tblGostiTB1.Active AND dmOdjava.tblGostiTB1.Locate('prijava_id', Prijava_id, []) then
      dmOdjava.tblGostiTB1.Delete;
    if dmOdjava.tblGostiTB2.Active AND dmOdjava.tblGostiTB2.Locate('prijava_id', Prijava_id, []) then
      dmOdjava.tblGostiTB2.Delete;


    AktivirajPrijave;
  end;
end;


function TfrmPovezave.KontrolaPosamicnihStoriteOK(Prijava : LongInt) : boolean;
var
  OK : boolean;

  function KontrolaStoritevPrijave : boolean;
  var
    Params : array[0..0] of Variant;
  begin
    Result := true;

    Params[0] := Prijava;
    dmSQL.QueryPrm(KonvertSQL.Prevedi_SQL(
                'select PREMESTITEV_ID from PREMESTITEV'+
                ' where PRIJAVA_ID=:P_id'+
                  {' and VRSTA_STORITVE>='+IntToStr(Dodatne)+}
                  ' and NAC_OBR_STORITEV=1'+
                  ' and ( ((VRSTA_STORITVE=4 OR OBLIKA_STORITVE=1) AND (CENA_SIT<>0 or CENA_VLT<>0) AND Trunc(DAT_ZAC)<>Trunc(DAT_KON) ) OR '+
                  '       (VRSTA_STORITVE>4 AND (KOLICINA*CENA_SIT<>0 or KOLICINA*CENA_VLT<>0) ) ) '+
                  ' and IZPIS_DANE = 0'+
                  ' and RACUN_ZAP_PLACILO is Null'), 'dbRecepc', Params);

    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('PREMESTITEV_ID').AsInteger<>0) then
      Result := false;    {!!!!!}

  end;

var
  Tekst : string;
  Je_ZDR : boolean;
  ZDR_id : integer;
begin
  with dmOdjava do
    if (Hotelski_prosti = 0) then begin

      OK := true;
      Je_ZDR := false;
      ZDR_id := 0;

      OK := KontrolaStoritevPrijave;

      if OK then begin
        OK := KontrolaStoritev_ZDR_Prijave(TekociObrat,Prijava, ZDR_id);
        Je_ZDR := not OK;
      end;

      if not OK then begin
        if Je_ZDR then begin
          if Prevedi_prm then
            Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' nije platio usluge ZDRAVSTVO. Prekid obrade raèuna')
          else begin
            case ZDR_id of
              1 :  Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' ima nezakljuèene WELLNESS-1 storitve. Prekinitev');
              2 :  Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' ima nezakljuèene WELLNESS-2 storitve. Prekinitev');
              else Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' ima nezakljuèene ZDRAVSTVENE storitve. Prekinitev');
            end;
          end;
        end
        else begin
          if Prevedi_prm then
            Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' nije platio odvojene dodatne usluge. Prekid obrade raèuna')
          else
            Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' ima neplaèane posamiène storitve. Prekinitev');
        end;

        if PrekiniNPL_Prosti_prm AND (dmOdjava.TipRacuna=0) then begin
          Application.MessageBox(PChar(Tekst+'!'),
                                 PChar(PrevedenTekst('Napaka')),
                                 MB_ICONHAND+MB_OK);

          Result := false;
        end
        else begin
          if Application.MessageBox(PChar(Tekst+'?'),
                                    PChar(PrevedenTekst('Napaka')),MB_ICONHAND+MB_YESNO) = IDYES then begin
            Result := false;
          end
          else
            Result := true;
        end;
      end
      else
        Result := true;
    end
    else
      Result := true;
end;

procedure TfrmPovezave.PostaviAkontacijo_plac(Prijava : LongInt);
var
  Znesek,NetoZnesek,TecajAkont : Double;
  Zavezanec : integer;
  ZnesekStr,NetoZnesekStr,TecajStr,Tekst : string;

  function TipPlacilaOK : boolean;
  begin
    Result := true;

    with dmOdjava do
      if (Zavezanec <> -1) then begin
        if Zavezanec <> Placilo_Zavezanec(sqlAkontacija['TIP_PLACILO_ID']) then begin
          Result := false;
          if Prevedi_prm then
            SplosnaNapaka('AKONTACIJU NIJE MOGUÈE PODJELITE MEÐU RAÈUNOM I DOSTAVNICU!')
          else
            SplosnaNapaka('AKONTACIJE NI MOŽNO DELITI MED DAVÈNIM ZAVEZANCEM IN NEZAVEZANCEM!'+#13#10+#13#10+
                          'Raèun je potrebno sestaviti kot deljeni raèun in roèno dodati preostali del akontacije!');
        end;
      end
      else
        Zavezanec := Placilo_Zavezanec(sqlAkontacija['TIP_PLACILO_ID']);
  end;

begin
  with dmOdjava do begin
    {DateTimeToString(NowStr, 'dd.mm.yyyy hh:nn:ss' , Now);}
    if (tblRacuni['TIP_PLACILO_ID'] <> Null) then
      Zavezanec := tblRacuni['TIP_PLACILO_ID']
    else
      Zavezanec := -1;

    try
      sqlAkontacija.Close;
      sqlAkontacija.SQL.Clear;
      sqlAkontacija.SQL.Add('select * from RACUNI_PLACILA '+
                            'where RACUN_ID=0 and RACUN_ZAP=0 and STATUS<>3 and DATUM_UPDATE is not NULL '+
                             ' and (REZERVACIJA_ID in (select distinct REZERVACIJA_ID '+
                                                       ' from PRIJAVA '+
                                                      ' where PRIJAVA_ID = '+IntToStr(Prijava)+')'+
                               ' or REZERVACIJA_ID = -'+IntToStr(Prijava)+')');
      sqlAkontacija.Open;

      while not sqlAkontacija.EOF do begin

        if TipPlacilaOK then begin
          if sqlAkontacija['VALUTA_ID'] = VodilnaValuta_prm then begin
            TecajAkont := 1;
            Znesek := sqlAkontacija['DEVIZNI_ZNESEK'];
            NetoZnesek := sqlAkontacija['DEVIZNI_NETO_ZNESEK'];
          end
          else begin
            TecajAkont := dmTecaji.VrniTec(Date,1, sqlAkontacija['VALUTA_ID']);
            if EuroAktiven_prm then begin  { euro - teèajnica }
              Znesek := ZaokroziSIT(sqlAkontacija['DEVIZNI_ZNESEK'] / TecajAkont);
              NetoZnesek := ZaokroziSIT(sqlAkontacija['DEVIZNI_NETO_ZNESEK'] / TecajAkont);
            end
            else begin
              Znesek := ZaokroziSIT(sqlAkontacija['DEVIZNI_ZNESEK'] * TecajAkont);
              NetoZnesek := ZaokroziSIT(sqlAkontacija['DEVIZNI_NETO_ZNESEK'] * TecajAkont);
            end;
          end;


          str(Znesek:13:2,ZnesekStr);
          str(NetoZnesek:13:2,NetoZnesekStr);
          str(TecajAkont:15:5,TecajStr);

          if DelovniNalogVsaPlacila_prm AND (dmOdjava.DelovniNalogPog<>0) then
            dmSQL.Exec('update RACUNI_PLACILA set RACUN_ID='+IntToStr(tblRacuni['RACUN_ID'])+
                                               ', RACUN_ZAP='+IntToStr(tblRacuni['RACUN_ZAP'])+
                                               ', OBRAT_ID='+IntToStr(tblRacuni['OBRAT_ID'])+
                                               ', DATUM_PLAC='+FormatSQLDateTime(Now) +
                                               ', POZICIJA='+IntToStr(NovaPozicija_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'])) +
                                               ', ZNESEK='+ZnesekStr +
                                               ', NETO_ZNESEK='+NetoZnesekStr +
                                               ', TECAJ='+TecajStr +
                                               ', STAT_NALOG='+IntToStr(DelovniNalogPog) +
                       ' where RACUN_ID=0 and RACUN_ZAP=0 and '+
                              'POZICIJA='+IntToStr(sqlAkontacija['POZICIJA']), 'dbRecepc')
          else
            dmSQL.Exec('update RACUNI_PLACILA set RACUN_ID='+IntToStr(tblRacuni['RACUN_ID'])+
                                               ', RACUN_ZAP='+IntToStr(tblRacuni['RACUN_ZAP'])+
                                               ', OBRAT_ID='+IntToStr(tblRacuni['OBRAT_ID'])+
                                               ', DATUM_PLAC='+FormatSQLDateTime(Now) +
                                               ', POZICIJA='+IntToStr(NovaPozicija_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'])) +
                                               ', ZNESEK='+ZnesekStr +
                                               ', NETO_ZNESEK='+NetoZnesekStr +
                                               ', TECAJ='+TecajStr +
                       ' where RACUN_ID=0 and RACUN_ZAP=0 and '+
                              'POZICIJA='+IntToStr(sqlAkontacija['POZICIJA']), 'dbRecepc');
        end;

        sqlAkontacija.Next;
      end;
      sqlAkontacija.Close;

      dmSQL.Query('select PLACILO.ZAVEZANEC from RACUNI_PLACILA,PLACILO '+
                   'where RACUNI_PLACILA.TIP_PLACILO_ID=PLACILO.TIP_PLACILO_ID '+
                    ' and RACUNI_PLACILA.RACUN_ID='+IntToStr(tblRacuni['RACUN_ID'])+
                    ' and RACUNI_PLACILA.RACUN_ZAP='+IntToStr(tblRacuni['RACUN_ZAP']), 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('ZAVEZANEC').Value <> Null) then
        tblRacuni['TIP_PLACILO_ID'] := dmSQL.SQL.FieldByName('ZAVEZANEC').AsInteger;

    except
      if Prevedi_prm then
        Tekst := 'Greška kot kontrole akontacije!'
      else
        Tekst := 'Napaka pri kontroli akontacije!';

      SplosnaNapaka(Tekst);
    end;

  end;
end;

procedure TfrmPovezave.VstaviPovezanegaGosta;
var
  Gost_id : double;
  Prijava_id : LongInt;
  Enoti, OK : boolean;

  function PrijavaOK : boolean;
  begin
    Result := false;
    with dmOdjava do begin
      if dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger <> TekociObrat then
        SplosnaNapaka('Gost je prijavljen v drugem obratu!')
      else begin
        Prijava_id := dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger;
        Result := true;
      end;
    end;
  end;

  function PrijavaObstaja : boolean;
  begin
    Result := false;

    with dmOdjava do begin
      dmSQL.Query('select PRIJAVA_ID,OBRAT_ID from PRIJAVA '+
                  'where PRIJAVLJEN='+#39+'D'+#39+
                   ' and GOST_ID='+FloatToStr(Gost_id), 'dbRecepc');
      dmSQL.SQL.Last;
      if (not dmSQL.Prazno) then begin          { prijava obstaja }
        Result := PrijavaOK;
      end

      else if Hotelski_prosti = 1 then begin         { poisci neprijavljenega gosta }
        dmSQL.Query('select PRIJAVA_ID,OBRAT_ID from PRIJAVA '+
                    'where PRIJAVLJEN='+#39+'N'+#39+
                     ' and GOST_ID='+FloatToStr(Gost_id), 'dbRecepc');
        dmSQL.SQL.Last;
        if (not dmSQL.Prazno) then begin          { prijava obstaja }
          Result := PrijavaOK;
        end;
      end;
    end;
  end;

  function Gost_OK : boolean;
  begin
    Result := true;
    with dmOdjava do begin
      if Hotelski_prosti = 0 then
        Gost_id := wsqlGostiGOST_ID.Value
      else
        Gost_id := 0; //wstblGostiGOST_ID.Value; IAN_FD_FIX

      Result := Gost_id <> 0;
    end;
  end;

  procedure IzberiGostaHIT;
  var
    st_gosta : double;
    drzava:integer;
    naziv,naslov,kraj,rojen,opomba,spol:string;
  begin
    if ListaVsehGostov(st_gosta,naziv,naslov,kraj,rojen,opomba,drzava,spol) then begin
      Gost_id := st_gosta;
      OK := PrijavaObstaja;
    end;
  end;

begin
  with dmOdjava do begin
    if PosameznaStoritev then
      Exit;

    Enoti := false;
//    Enoti := Recepcija_prm = 'HIT';
    OK := false;

    if {((Recepcija_prm = 'HIT') OR (Recepcija_prm = 'CATEZ') OR (Recepcija_prm = 'PALACE') OR (Recepcija_prm = 'BLED_GHT')) AND} (Hotelski_prosti <> 0) then begin
      IzberiGostaHIT;
    end

    else begin
      if Hotelski_prosti = 0 then begin
        wsqlGosti.Close;
        wsqlGosti.paramByName('OdObr').AsInteger:=TekociObrat;
        wsqlGosti.paramByName('DoObr').AsInteger:=TekociObrat;
        wsqlGosti.Open;
        ListaGostov.LookupTable := wsqlGosti;
      end
      else begin
        {
        wstblGosti.Refresh;
        ListaGostov.LookupTable := wstblGosti;
        IAN_FD_FIX
        }
      end;

      OK := ListaGostov.Execute AND Gost_OK AND PrijavaObstaja;

      wsqlGosti.Close;
    end;

    if OK then
      if (not PrijavaJeNosilec(Prijava_id)) AND
         (not PrijavaJePovezana(Prijava_id)) AND
         DodatnaKontrolaPovezave(Prijava_id) AND
         KontrolaPosamicnihStoriteOK(Prijava_id) then begin

        VpisiPovezavo(Racun_id,Prijava_id);
        dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                         'VPIS POVEZ.GOSTA-RAÈUN - R:'+
                         IntToStr(Racun_id)+
                         ' - P:'+IntToStr(Prijava_id)+
                         ' - '  +NazivGosta_prijava(Prijava_id) +
                         ';  nosilec - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1);

        if (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='HIT') then
          KontrolaTipGostaPrijavi(Prijava_id,Enoti);

        PostaviStoritvePrijaveVRacun(Prijava_id,true,true, 0);

        PostaviAkontacijo_plac(Prijava_id);

        VpisiPovezavoPrijava_odjava(Racun_id,Prijava_id, true);

        AktivirajPrijave;
      end;
  end;
end;

procedure TfrmPovezave.VstaviGostePrekoSobe;
var
  Prijava_id,Soba : LongInt;
  Enoti : boolean;

  function DatumiUsklajeni : boolean;
  var
    Tekst : string;
  begin
    Result := true;

    with dmOdjava do
      if (Int(tblRacuniDATUM_DO.AsDateTime) = Date) AND (not PosameznaStoritev) then begin

        dmSQL.Query('select DAT_PRI,DAT_ODH from PRIJAVA where OBRAT_ID='+IntToStr(TekociObrat)+
                    ' and PRIJAVA_ID='+IntToStr(Prijava_id), 'dbRecepc');

        if Int(dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime) = Date then
          Result := false;

        if Result then begin
          if (Int(tblRacuniBivaDo.AsDateTime) <> Int(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime)) then begin

            if Prevedi_prm then
              Tekst := PrevedenTekst('Gost ') +
                       NazivGosta_prijava(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger) +
                       PrevedenTekst('ima razlièit datum odlazka. Dali sastavim raèun i za ovog gosta?')
            else
              Tekst := PrevedenTekst('Gost ') +
                       NazivGosta_prijava(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger) +
                       PrevedenTekst(' ima razlièen datum odhoda. Ali sestavim raèun tudi za tega gosta?');
            Result := NapakaPotrdi(Tekst);
          end;
        end;

      end;
  end;

begin
  with dmOdjava do begin
    if PosameznaStoritev then
      Exit;

    Enoti := false;
//    Enoti := Recepcija_prm = 'HIT';
    wstblProstori.Close;
    wstblProstori.paramByName('Obr').AsInteger:=TekociObrat;
    wstblProstori.Open;
    if ListaZasedenihSob.Execute AND (wstblProstoriPROSTOR_ID.Value <> 0) then begin
      Soba := wstblProstori['PROSTOR_ID'];

      sqlPrijave_v_sobi.Close;
      sqlPrijave_v_sobi.paramByName('Obrat').AsInteger:=TekociObrat;
      sqlPrijave_v_sobi.paramByName('Soba').AsInteger:=Soba;
      sqlPrijave_v_sobi.Open;

      while not sqlPrijave_v_sobi.EOF do begin

        Prijava_id := sqlPrijave_v_sobiPRIJAVA_ID.AsInteger;

        if tblRacuniPRIJAVA_ID.AsInteger <> Prijava_id then begin

          if (not PrijavaJeNosilec(Prijava_id)) AND
             (not PrijavaJePovezana(Prijava_id)) AND DatumiUsklajeni AND
             DodatnaKontrolaPovezave(Prijava_id) AND
             KontrolaPosamicnihStoriteOK(Prijava_id) then begin

            VpisiPovezavo(Racun_id,Prijava_id);
            dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                             'VPIS POVEZ.GOSTA-RAÈUN - R:'+
                             IntToStr(Racun_id)+
                             ' - P:'+IntToStr(Prijava_id)+
                             ' - '  +NazivGosta_prijava(Prijava_id) +
                             ';  nosilec - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1);

            if (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='HIT') then
              KontrolaTipGostaPrijavi(Prijava_id,Enoti);

            PostaviStoritvePrijaveVRacun(Prijava_id,true,true, 0);

            PostaviAkontacijo_plac(Prijava_id);

            VpisiPovezavoPrijava_odjava(Racun_id,Prijava_id, true);
          end;

        end;
        sqlPrijave_v_sobi.Next;
      end;

      AktivirajPrijave;
    end;

    sqlPrijave_v_sobi.Close;
    wstblProstori.Close;
  end;
end;

procedure TfrmPovezave.btnGostClick(Sender: TObject);
begin
  if (not ReadOnly) AND (dmOdjava.tblRacuniSTATUS.AsInteger = 0) then
    VstaviPovezanegaGosta;
end;

procedure TfrmPovezave.btnSobaClick(Sender: TObject);
begin
  if (not ReadOnly) AND (dmOdjava.tblRacuniSTATUS.AsInteger = 0) then
    VstaviGostePrekoSobe;
end;

procedure TfrmPovezave.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  sqlRac_prij_L.Close;
end;

procedure TfrmPovezave.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Povezave = nil then begin
      QR_Povezave:=TQR_Povezave.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Povezave');
      Prevedi_formo(16, QR_Povezave);
    end;

    QR_Povezave.TiskajPovezave(dmOdjava.tblRacuniRACUN_ID.AsInteger,dmOdjava.tblRacuniRACUN_ZAP.AsInteger,dmOdjava.tblRacuniHOTEL_PROST.AsInteger, 1);

  finally
    QR_Povezave.Free;
    QR_Povezave:=Nil;
  end;
end;

procedure TfrmPovezave.BitBtn1Click(Sender: TObject);
begin
  try
    if QR_Povezave = nil then begin
      QR_Povezave:=TQR_Povezave.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Povezave');
      Prevedi_formo(16, QR_Povezave);
    end;

    QR_Povezave.TiskajPovezave(dmOdjava.tblRacuniRACUN_ID.AsInteger,dmOdjava.tblRacuniRACUN_ZAP.AsInteger,dmOdjava.tblRacuniHOTEL_PROST.AsInteger, 2);

  finally
    QR_Povezave.Free;
    QR_Povezave:=Nil;
  end;
end;

end.
