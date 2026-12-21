unit DataNapotnice;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  Wwdatsrc, Variants, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmNapotnice = class(TDataModule)
    sqlNapotnice: TFDQuery;
    dsNapotnice: TwwDataSource;
    sqlNapotniceNAPOTNICA_ID: TFloatField;
    sqlNapotniceSTATUS: TStringField;
    sqlNapotniceDAT_PREJEM: TDateTimeField;
    sqlNapotniceDAT_IZDAJE: TDateTimeField;
    sqlNapotnicePARTNER_ID: TFloatField;
    sqlNapotniceGOST_ID: TFloatField;
    sqlNapotniceNAZIV_OSEBA: TStringField;
    sqlNapotniceNAS_ULICA: TStringField;
    sqlNapotnicePOSTA_ID: TStringField;
    sqlNapotniceNAS_POSTA: TStringField;
    sqlNapotniceDRZAVA_ID: TFloatField;
    sqlNapotniceSPOL: TStringField;
    sqlNapotniceOPOMBA: TStringField;
    sqlNapotniceZZZS_ZDRAV: TStringField;
    sqlNapotniceSTAT_ZDRAV: TStringField;
    sqlNapotniceOPIS_ZDRAV: TStringField;
    sqlNapotnicePARTICIPAC: TStringField;
    sqlNapotniceSTEVILO_DNI: TStringField;
    sqlNapotniceDEL_FAKT_1: TStringField;
    sqlNapotniceDEL_FAKT_2: TStringField;
    sqlNapotniceDEL_FAKT_3: TStringField;
    sqlNapotniceKONC_FAKT: TStringField;
    sqlNapot_lista: TFDQuery;
    sqlNapot_listaNAPOTNICA_ID: TFloatField;
    sqlNapot_listaStatusNapot: TStringField;
    sqlNapot_listaNAZIV_OSEBA: TStringField;
    sqlNapot_listaPARTNER_ID: TFloatField;
    sqlNapot_listaNazivPartner: TStringField;
    sqlNapot_listaDAT_PREJEM: TDateTimeField;
    sqlNapot_listaDAT_IZDAJE: TDateTimeField;
    sqlNapot_listaNAS_ULICA: TStringField;
    sqlNapot_listaPOSTA_ID: TStringField;
    sqlNapot_listaNAS_POSTA: TStringField;
    sqlNapot_listaOznakaDrz: TStringField;
    sqlNapot_listaTipZdrav: TStringField;
    sqlNapot_listaOPOMBA: TStringField;
    sqlNapot_listaSTATUS: TStringField;
    sqlNapot_listaGOST_ID: TFloatField;
    sqlNapot_listaDRZAVA_ID: TFloatField;
    sqlNapot_listaZZZS_ZDRAV: TStringField;
    sqlNapot_listaSTEVILO_DNI: TStringField;
    sqlNapot_listaSPOL: TStringField;
    sqlNapot_listaOPIS_ZDRAV: TStringField;
    sqlNapot_listaSTAT_ZDRAV: TStringField;
    sqlNapot_listaPARTICIPAC: TStringField;
    sqlNapot_listaDEL_FAKT_1: TStringField;
    sqlNapot_listaDEL_FAKT_2: TStringField;
    sqlNapot_listaDEL_FAKT_3: TStringField;
    sqlNapot_listaKONC_FAKT: TStringField;
    dsNapot_lista: TwwDataSource;
    sqlNapot_listaRezervacija: TStringField;
    sqlNapotniceDAT_VELJAV: TDateTimeField;
    sqlNapot_listaDAT_VELJAV: TDateTimeField;
    sqlNapotniceSTANDARD: TStringField;
    sqlNapot_listaSTANDARD: TStringField;
    sqlNapot_listaNazivStandard: TStringField;
    sqlNapotniceDAT_ZDRAVNIK: TDateTimeField;
    sqlNapot_listaDAT_ZDRAVNIK: TDateTimeField;
    sqlNapotniceAMBULANTA: TStringField;
    sqlNapotniceOCE_STRM_ID: TFloatField;
    sqlNapot_listaAMBULANTA: TStringField;
    sqlNapot_listaOCE_STRM_ID: TFloatField;
    procedure sqlNapotniceNewRecord(DataSet: TDataSet);
    procedure sqlNapotniceBeforeDelete(DataSet: TDataSet);
    procedure sqlNapotniceBeforeCancel(DataSet: TDataSet);
    procedure sqlNapot_listaCalcFields(DataSet: TDataSet);
    procedure sqlNapotniceBeforeOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    AktivnaNapotnica:Integer;
    procedure IzpisNapotVWord;
  end;

var
  dmNapotnice: TdmNapotnice;

implementation

uses
  UnitListeREC, DataAINapotnice, DataSQL, UnitKonvertSQL, FormIzbiraDokumenta, 
  Global_params, RecpWord, AppGlob, RecpGlob, DataStor_Cenik,
  FormDodajNapotnico;

{$R *.DFM}

procedure TdmNapotnice.sqlNapotniceNewRecord(DataSet: TDataSet);
begin
  sqlNapotnice['NAPOTNICA_ID'] := dmAINapotnice.NovaSifra('NAPOTNICA_ID');

  if RecpGlob.KontrolaPogOce_prm then begin
    if (Destinacija_prm<>-1) then
      sqlNapotnice['OCE_STRM_ID'] := Destinacija_prm
    else
      sqlNapotnice['OCE_STRM_ID'] := RecpGlob.OceObrat;
  end;

  sqlNapotnice['STATUS'] := '0';
  sqlNapotnice['DAT_PREJEM'] := Date;
  sqlNapotnice['DAT_IZDAJE'] := Date;
  sqlNapotnice['DAT_VELJAV'] := Date;
  sqlNapotnice['DRZAVA_ID'] := DrzavaDomaci_prm;
  sqlNapotnice['SPOL'] := 'M';

end;

procedure TdmNapotnice.sqlNapotniceBeforeDelete(DataSet: TDataSet);
begin
  dmAINapotnice.VrniSIfro('NAPOTNICA_ID',sqlNapotnice['NAPOTNICA_ID']);
end;

procedure TdmNapotnice.sqlNapotniceBeforeCancel(DataSet: TDataSet);
begin
  if DataSet.State=dsInsert then
    dmAINapotnice.VrniSIfro('NAPOTNICA_ID',sqlNapotnice['NAPOTNICA_ID']);
end;

procedure TdmNapotnice.sqlNapot_listaCalcFields(DataSet: TDataSet);
begin
  if sqlNapot_listaSTATUS.AsString = '0' then
    sqlNapot_listaStatusNapot.AsString := 'Odprta'
  else if sqlNapot_listaSTATUS.AsString = '2' then
    sqlNapot_listaStatusNapot.AsString := 'Vrnjena'
  else
    sqlNapot_listaStatusNapot.AsString := 'Zakljuèena';

  sqlNapot_listaNazivPartner.AsString := NazivPartnerja(sqlNapot_listaPARTNER_ID.AsInteger);

  sqlNapot_listaOznakaDrz.AsString := OznakaDrzave(sqlNapot_listaDRZAVA_ID.AsInteger);


//  if sqlNapot_listaZZZS_ZDRAV.AsString = 'N' then
//    sqlNapot_listaTipZdrav.AsString := 'nadomestno'
//  else if sqlNapot_listaZZZS_ZDRAV.AsString = 'D' then
//    sqlNapot_listaTipZdrav.AsString := 'nadaljevanje'
//  else if sqlNapot_listaZZZS_ZDRAV.AsString = 'A' then
//    sqlNapot_listaTipZdrav.AsString := 'ambulantno'
//  else if sqlNapot_listaZZZS_ZDRAV.AsString = 'Z' then
//    sqlNapot_listaTipZdrav.AsString := 'V V I'
//    {sqlNapot_listaTipZdrav.AsString := 'zdraviliško'}
//  else
//    sqlNapot_listaTipZdrav.AsString := '---';

  sqlNapot_listaTipZdrav.AsString := frmDodajNapotnico.cbZZZS_zdrav.GetComboDisplay(sqlNapot_listaZZZS_ZDRAV.AsString);



  sqlNapot_listaNazivStandard.AsString := NazivZDR_Standard(sqlNapot_listaSTANDARD.AsString);

  {if sqlNapot_listaSTATUS.AsString <> '0' then begin}
    dmSQL.Query(KonvertSQL.Prevedi_SQL(
                'select distinct REZERVACIJA.REZERVACIJA_ID '+
                'from REZERVACIJA, REZERV_DOLOCILA '+
                'where REZERVACIJA.REZERVACIJA_ID=REZERV_DOLOCILA.REZERVACIJA_ID '+
                 ' and nvl(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'S'+#39+
                 ' and REZERVACIJA.NAS_ZNAK='+#39+IntToStr(sqlNapot_listaNAPOTNICA_ID.AsInteger)+#39),'dbRecepc');

    if not dmSQL.Prazno then begin
      while not dmSQL.SQL.EOF do begin
        sqlNapot_listaRezervacija.AsString := sqlNapot_listaRezervacija.AsString +
                                              IntToStr(dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger);
        dmSQL.SQL.Next;
        if not dmSQL.SQL.EOF then
          sqlNapot_listaRezervacija.AsString := sqlNapot_listaRezervacija.AsString +', ';
      end;
    end;
  {end;}
end;

procedure TdmNapotnice.sqlNapotniceBeforeOpen(DataSet: TDataSet);
begin
  sqlNapotnice.ParamByName('Napot').AsInteger := AktivnaNapotnica;
end;

procedure TdmNapotnice.IzpisNapotVWord;
var
  Template,DokumentKoren,Dokument : string;
  GoGa,Nag : string;
  
  function DolocitevVzorca : boolean;
  var
    Verzija : string;
  begin
    Result := false;

    if IzbiraDokumenta(0, 'NAP','.'+TipDokumenta_prm,FPotZaWord+'VZORCI\NAP*.'+TipDokumenta_prm,Template, Verzija) then begin
      Template      := FPotZaWord+'VZORCI\'+Template;
      {DokumentKoren := FPotZaWord+'DOKUMENT\POT';}
      DokumentKoren := FPotZaWord+'DOKUMENT\'+PredponaNAP_prm;
      {Dokument := FPotZaWord+'DOKUMENT\POT'+IntToStr(Rez);}
      Result := true;
    end;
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
    JS, Firma_id : integer;
    Titula,Nagovor,OP1,Destinac: string;
    Naz_rac,Naz_rez : widestring;
  begin
    if PodajPodatkeIzDrzave(sqlNapot_listaDRZAVA_ID.AsInteger,
                            sqlNapot_listaSPOL.AsString,
                            JS,Titula,Nagovor) then begin
      GoGa := Titula;
      Nag := Nagovor;

    end
    else begin
      if sqlNapot_listaSPOL.AsString='M' then
        begin
          GoGa := 'Gospod';
          Nag  := 'Spoštovani gospod';
        end
      else
        begin
          GoGa := 'Gospa';
          Nag  := 'Spoštovana gospa';
        end;
      JS := 1;
    end;

    Destinac := '';
    try
      dmSQL.Query('select DESTINACIJA_ID,NAZIV,FIRMA from DESTINACIJE '+
                  ' where DESTINACIJA_ID = '+IntToStr(sqlNapot_listaOCE_STRM_ID.AsInteger), 'dbRecepc');
      if not dmSQL.Prazno then begin
        Destinac := dmSQL.SQL.FieldByName('NAZIV').AsString;
        Firma_id := dmSQL.SQL.FieldByName('FIRMA').AsInteger;
      end;
    except
    end;
    PodajTujeNaziveStoritve(Firma_id,JS,87,sqlNapot_listaOCE_STRM_ID.AsInteger, Naz_rac,Naz_rez);
    if Naz_rez<>'' then
      Destinac := Naz_rez
    else if Naz_rac<>'' then
      Destinac := Naz_rac;


    OP1 := Odstrani0A(sqlNapot_listaOPOMBA.AsString);


    RecpWord.PokliciDokument(Template,Dokument, false,
           VarArrayOf([sqlNapot_listaNAZIV_OSEBA.AsString,
                       sqlNapot_listaNAS_ULICA.AsString,
                       sqlNapot_listaPOSTA_ID.AsString+' '+sqlNapot_listaNAS_POSTA.AsString,
                       Nag,GoGa,
                       IntToStr(sqlNapot_listaNAPOTNICA_ID.AsInteger),
                       sqlNapot_listaNazivPartner.AsString,
                       FormatDateTime('dd.mm.yyyy',sqlNapot_listaDAT_PREJEM.AsDateTime),
                       FormatDateTime('dd.mm.yyyy',sqlNapot_listaDAT_IZDAJE.AsDateTime),
                       FormatDateTime('dd.mm.yyyy',sqlNapot_listaDAT_VELJAV.AsDateTime),
                       OP1,
                       sqlNapot_listaTipZdrav.AsString,
                       sqlNapot_listaNazivStandard.AsString,
                       sqlNapot_listaSTEVILO_DNI.AsString,
                       NazivOsebja(AppGlob.Uporabnik),
                       FormatDateTime('dd.mm.yyyy',sqlNapot_listaDAT_ZDRAVNIK.AsDateTime),
                       FormatDateTime('h:nn',sqlNapot_listaDAT_ZDRAVNIK.AsDateTime),
                       FormatDateTime('dd.mm.yyyy',Date),
                       Destinac
                       ]));

  end;

begin
  if not DolocitevVzorca then
    Exit;

  Dokument := DokumentKoren + IntToStr(sqlNapot_listaNAPOTNICA_ID.AsInteger);

  DolociPoljaInPosljiWord;
end;

end.
