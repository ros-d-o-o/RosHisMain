unit DataGosti1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, Wwdatsrc, Wwquery, Wwtable, wwDialog, wwidlg, Wwintl, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmGosti = class(TdmOsnova)
    tblGosti: TFDQuery;
    dsGosti: TwwDataSource;
    tblGostiGOST_ID: TFloatField;
    tblGostiTIP_GOST: TStringField;
    tblGostiSTALNOST: TStringField;
    tblGostiNAZIV: TStringField;
    tblGostiSPOL: TStringField;
    tblGostiDAT_ROJSTVA: TDateTimeField;
    tblGostiEMSO: TStringField;
    tblGostiKRAJ_ROJSTVA: TStringField;
    tblGostiNAS_ULICA: TStringField;
    tblGostiNAS_POSTA: TStringField;
    tblGostiNAS_KRAJ: TStringField;
    tblGostiOBCINA_ID: TFloatField;
    tblGostiDRZAVA_ID: TFloatField;
    tblGostiPODJETJE: TStringField;
    tblGostiPOKLIC_ID: TStringField;
    tblGostiDEJAVNOST_ID: TStringField;
    tblGostiSTOPNJA_IZOB: TFloatField;
    tblGostiSTAN: TFloatField;
    tblGostiTIP_OS_DOK: TStringField;
    tblGostiID_OS_DOK: TStringField;
    tblGostiIZD_OS_DOK: TStringField;
    tblGostiDAT_IZD_OS_DOK: TDateTimeField;
    tblGostiDAT_VELJ_OS_DOK: TDateTimeField;
    tblGostiSPOROCILA: TStringField;
    tblGostiINTERES: TFloatField;
    tblGostiOPOMBA: TStringField;
    tblGostiSTEVILO_BIVANJ: TFloatField;
    tblGostiTEL: TStringField;
    tblGostiFAX: TStringField;
    tblGostiEMAIL: TStringField;
    tblGostiZZZSSTEV: TStringField;
    tblGostiTITULA: TStringField;
    tblGostiKREDIT_KARD: TStringField;
    tblGostiPRIPADNOST: TStringField;
    tblGostiPOPUST_ID: TFloatField;
    tblGostiODSTOTEK: TFloatField;
    tblGostiPRIIMEK: TStringField;
    tblGostiIME: TStringField;
    wwIntl1: TwwIntl;
    sqlVnesen: TFDQuery;
    sqlVnesenNAZIV: TStringField;
    sqlVnesenSTATUS: TStringField;
    sqlVnesenOZNAKA: TStringField;
    sqlVnesenNAS_KRAJ: TStringField;
    sqlVnesenNAS_ULICA: TStringField;
    sqlVnesenDAT_ROJSTVA: TDateTimeField;
    sqlVnesenOPOMBA: TStringField;
    sqlVnesenGOST_ID: TFloatField;
    sqlVnesenDRZAVA: TStringField;
    sqlVnesenDRZAVA_ID: TFloatField;
    sqlVnesenKRAJ_ROJSTVA: TStringField;
    sqlVnesenNAS_POSTA: TStringField;
    sqlVnesenPRIIMEK: TStringField;
    sqlVnesenIME: TStringField;
    ldVnesen: TwwLookupDialog;
    sqlVnesenSPOL: TStringField;
    tblStatusGosta: TFDQuery;
    sqlVnesenTIP_OS_DOK: TStringField;
    sqlVnesenID_OS_DOK: TStringField;
    procedure tblGostiBeforeOpen(DataSet: TDataSet);
    procedure dmOsnovaCreate(Sender: TObject);
    procedure tblGostiNewRecord(DataSet: TDataSet);
    procedure tblGostiBeforeEdit(DataSet: TDataSet);
    procedure tblGostiBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    aktivengost:Integer;
    function GostObstaja(Gost:Integer):Boolean;
    function PrikaziGosta(var Naziv,Priimek,Ime:string;var st_gosta,drzava_id:integer;var naslov,kraj,rojen,opomba,spol,Dokum:string):Boolean;
    procedure PostaviSteviloBivanj(st_gosta,koliko : integer);

    procedure RazbijPiimekImeGosta(Naziv : string; var Priimek,Ime : string);

  end;

var
  dmGosti: TdmGosti;

implementation

uses
  Globals, DataAIOsnovaSeqRCP, DataSQL, Global_params, UnitKonvertSQL, 
  DialogGosti, AppGlob, DataKronologija;

{$R *.DFM}

function TdmGosti.GostObstaja(Gost:Integer):Boolean;
begin
  Result := false;
  if Gost=0 then Exit;

  aktivengost:=Gost;
  tblgosti.Close;
  tblgosti.Open;

  Result := tblGostiGOST_ID.AsInteger = Gost;
end;

procedure TdmGosti.PostaviSteviloBivanj(st_gosta,koliko : integer);
var
  Stavek,NovaVrednost : string;
begin
  { decode(decode(S_B,null,k,S_B+k),-1,0, decode(S_B,null,k,S_B+k)) }

  NovaVrednost := 'decode(STEVILO_BIVANJ,null,'+IntToStr(koliko)+
                          ',STEVILO_BIVANJ+'+IntToStr(koliko)+')';
  Stavek := 'update GOST set STEVILO_BIVANJ=decode('+NovaVrednost+',-1,0,'+NovaVrednost+')'+
            ' where GOST_ID='+IntToStr(st_gosta);
  Stavek := KonvertSQL.Prevedi_SQL(Stavek);

  dmsql.exec(Stavek,'DBRECEPC');
end;



procedure TdmGosti.tblGostiBeforeOpen(DataSet: TDataSet);
begin
  inherited;
  tblGosti.ParamByName('TekociGost').AsInteger:=aktivenGost;
end;

procedure TdmGosti.dmOsnovaCreate(Sender: TObject);
begin
{ spremeni

  try
    dmSql.Query('SELECT PRIIMEK FROM GOST','DBRECEPC');
    IF NOT DMSQL.PRAZNO THEN Begin
      aktivengost:=0;
      tblgosti.Open;
      tblStatusGosta.Open;
      EXIT;
    end;
  except
  end;
  TRY
    if oracle then
      dmsql.exec('ALTER TABLE GOST ADD (PRIIMEK varchar2(40) null, IME varchar2(40) null)','DBRECEPC');
    if MSSQL then
      dmsql.exec('ALTER TABLE GOST ADD PRIIMEK varchar(40) null, IME varchar(40) null','DBRECEPC');
  except
  end;  }

  aktivengost:=0;
  tblgosti.Open;
  tblStatusGosta.Open;
end;

procedure TdmGosti.tblGostiNewRecord(DataSet: TDataSet);
begin
  inherited;
  TekociGost  := dmAIOsnovaSeqRCP.NovaSifra('GOST_ID');
  aktivengost := TekociGost;

  tblGostiNAZIV.ReadOnly := false;
  tblGostiPRIIMEK.ReadOnly := false;
  tblGostiIME.ReadOnly := false;
  tblGostiSPOL.ReadOnly := false;
  tblGostiDAT_ROJSTVA.ReadOnly := false;
  tblGostiNAS_ULICA.ReadOnly := false;
  tblGostiNAS_POSTA.ReadOnly := false;
  tblGostiNAS_KRAJ.ReadOnly := false;

  tblGostiGost_id.AsInteger         := TekociGost;
  if Recepcija_prm='ZDR_DOM' then begin
    tblGostiStalnost.AsString         := '2';
    tblGostiSporocila.AsString        := 'D';
  end
  else if Recepcija_prm='DOBRNA' then begin
    tblGostiStalnost.AsString         := '1';
    tblGostiSporocila.AsString        := 'D';
  end
  else begin
    tblGostiStalnost.AsString         := '1';
    tblGostiSporocila.AsString        := 'N';
  end;
  {tblGostiStalnost.AsString         := 'P';}
  tblGostiNaziv.AsString            := '';
  tblGostiPRIIMEK.AsString          := '';
  tblGostiIME.AsString              := '';

  if (Recepcija_prm='KAMP') OR (Recepcija_prm='GOLF') OR (Recepcija_prm='BLED_GHT') OR
     (Recepcija_prm='PALACE') then begin
    tblGostiTip_gost.AsString         := 'T';
    tblGostiSpol.AsString             := 'M';
    tblGostiTip_os_dok.Asstring       := 'PL';
  end
  else if (Recepcija_prm = 'HIT') then begin
    tblGostiTip_gost.AsString         := 'T';
    tblGostiSpol.AsString             := 'M';
    tblGostiTip_os_dok.Asstring       := 'OI';
    tblGostiDrzava_id.AsInteger       := 0;
  end
  else begin
    tblGostiTip_gost.AsString         := 'D';
    tblGostiSpol.AsString             := 'M';
    tblGostiTip_os_dok.Asstring       := 'OI';
  end;

  {tblGostiDat_rojstva.Value         := date;}
  tblGostiKraj_rojstva.AsString     := '';
  tblGostiNas_ulica.AsString        := '';
  tblGostiNas_posta.AsString        := '';
  tblGostiNas_kraj.AsString         := '';
  tblGostiId_os_dok.AsString        := '';
  tblGostiIzd_os_dok.AsString       := '';
  tblGostiDat_izd_os_dok.value      := Date;
  {tblGostiDat_velj_os_dok.value     := Date; {StrToDate('31.12.1999');}
  tblGostiOpomba.AsString           := '';
  tblGostiObcina_id.AsInteger       := 0;
  tblGostiEMSO.AsString             := '';
  tblGostiPodjetje.AsString         := '';
  tblGostiPoklic_id.AsString        := '';
  tblGostiDejavnost_id.AsString     := '';
  tblGostiStopnja_izob.AsInteger    := 0;
  tblGostiStan.AsInteger            := 0;
  tblGostiInteres.AsInteger         := 0;
  tblGostiSTEVILO_BIVANJ.AsInteger  := 0;
end;

function TdmGosti.PrikaziGosta(var Naziv,Priimek,Ime:string;var st_gosta,drzava_id:integer;var naslov,kraj,rojen,opomba,spol,Dokum:string):Boolean;

  procedure PostaviPolja;
  begin
    sqlVnesenDRZAVA.Visible := false;

    if Recepcija_prm='GOLF' then begin
      sqlVnesenNAS_ULICA.Visible := false;
      sqlVnesenNAS_KRAJ.Visible := false;
      sqlVnesenDAT_ROJSTVA.Visible := false;
      sqlVnesenOPOMBA.Visible := false;
      sqlVnesenDRZAVA.Visible := true;
      sqlVnesenDRZAVA.DisplayLabel := 'Klub';

      sqlVnesenNAZIV.DisplayWidth := 40;
      sqlVnesenDRZAVA.DisplayWidth := 40;
    end;
  end;

begin
  result:=false;
  if naziv='' then begin
    if GostObstaja(st_gosta) then begin
      Naziv  :=tblGostiNaziv.asstring;
      Priimek:=tblGostiPriimek.AsString;
      Ime    :=tblGostiIme.AsString;
      st_gosta:=tblGostiGost_id.asinteger;
      drzava_id:=tblGostiDrzava_id.asinteger;
      naslov:=tblGostiNas_ulica.asstring;
      kraj:=tblGostiNas_posta.asstring+' '+tblGostiNas_kraj.asstring;
      rojen:=tblGostiDat_rojstva.asstring+' '+tblGostiKraj_rojstva.asstring;
      Opomba:=tblGostiOpomba.asstring;
      Spol:=tblGostiSpol.asstring;
      Dokum:=tblGostiTIP_OS_DOK.AsString+' '+tblGostiID_OS_DOK.AsString;
      result:=true;
    end;
  end else begin
    st_gosta:=0;
    sqlVnesen.Close;
    sqlVnesen.ParamByName('ime').AsString:=naziv;
    sqlVnesen.Open;
    if not((sqlVnesen.BOF)and(sqlVnesen.EOF)) then begin
      PostaviPolja;
      if ldVnesen.execute then begin
        Naziv  :=sqlVnesenNaziv.asstring;
        Priimek:=sqlVnesenPriimek.AsString;
        Ime    :=sqlVnesenIme.AsString;
        st_gosta:=sqlVnesenGost_id.asinteger;
        drzava_id:=sqlVnesenDrzava_id.asinteger;
        naslov:=sqlVnesenNas_ulica.asstring;
        kraj:=sqlVnesenNas_posta.asstring+' '+sqlVnesenNas_kraj.asstring;
        rojen:=sqlVnesenDat_rojstva.asstring+' '+sqlVnesenKraj_rojstva.asstring;
        Opomba:=sqlVnesenOpomba.asstring;
        Spol:=sqlVnesenSpol.asstring;
        Dokum:=sqlVnesenTIP_OS_DOK.AsString+' '+sqlVnesenID_OS_DOK.AsString;
        result:=true;
      end;
    end;
  end;
end;

procedure TdmGosti.tblGostiBeforeEdit(DataSet: TDataSet);
begin
  inherited;

  if KontrolaZZZS_prm then
    if Trim(tblGosti.FieldByName('ZZZSSTEV').AsString) <> '' then begin
      tblGostiNAZIV.ReadOnly := true;
      tblGostiPRIIMEK.ReadOnly := true;
      tblGostiIME.ReadOnly := true;
      tblGostiSPOL.ReadOnly := true;
      tblGostiDAT_ROJSTVA.ReadOnly := true;
      tblGostiNAS_ULICA.ReadOnly := true;
      tblGostiNAS_POSTA.ReadOnly := true;
      tblGostiNAS_KRAJ.ReadOnly := true;
    end
    else begin
      tblGostiNAZIV.ReadOnly := false;
      tblGostiPRIIMEK.ReadOnly := false;
      tblGostiIME.ReadOnly := false;
      tblGostiSPOL.ReadOnly := false;
      tblGostiDAT_ROJSTVA.ReadOnly := false;
      tblGostiNAS_ULICA.ReadOnly := false;
      tblGostiNAS_POSTA.ReadOnly := false;
      tblGostiNAS_KRAJ.ReadOnly := false;
    end;

end;

procedure TdmGosti.RazbijPiimekImeGosta(Naziv : string; var Priimek,Ime : string);
var
  N,N1 : LongInt;
  P_I_gosta, SubIme : string;
begin
  P_I_gosta := Trim(Naziv);

  N := Pos(' ',P_I_gosta);
  if N > 0 then begin
    if N <= 4 then begin
      SubIme := Copy(P_I_gosta,N+1,Length(P_I_gosta)-N+1);
      N1 := Pos(' ',SubIme);
      if N1 > 0 then
        N := N + N1;
    end;
    Priimek := Copy(P_I_gosta,1,N-1);
    Ime     := Copy(P_I_gosta,N+1,Length(P_I_gosta)-N+1);
  end
  else  begin
    Priimek := P_I_gosta;
    Ime     := '';
  end;
end;

procedure TdmGosti.tblGostiBeforePost(DataSet: TDataSet);
begin
  inherited;
  if tblGosti.State = dsInsert then
    dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'VPIS GOSTA          -G:'+IntToStr(TekociGost)+' -'+tblGostiNAZIV.AsString)
  else
    dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'SPREMINJANJE GOSTA  -G:'+IntToStr(TekociGost)+' -'+tblGostiNAZIV.AsString);

end;

end.
