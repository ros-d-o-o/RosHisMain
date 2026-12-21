unit DataGosti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataGostiOsnova, Db, Wwdatsrc, Wwtable, wwidlg, Wwintl, Wwquery, wwDialog, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmGosti = class(TdmGostiOsnova)
    dsGosti: TwwDataSource;
    sqlVnesen: TFDQuery;
    ldVnesen: TwwLookupDialog;
    sqlVnesenGOST_ID: TFloatField;
    sqlVnesenNAZIV: TStringField;
    sqlVnesenNAS_ULICA: TStringField;
    sqlVnesenNAS_KRAJ: TStringField;
    sqlVnesenDAT_ROJSTVA: TDateTimeField;
    sqlVnesenOPOMBA: TStringField;
    sqlVnesenNAS_POSTA: TStringField;
    sqlVnesenKRAJ_ROJSTVA: TStringField;
    tblStatusGosta: TwwTable;
    sqlVnesenDRZAVA: TStringField;
    sqlVnesenDRZAVA_ID: TFloatField;
    sqlVnesenSTATUS: TStringField;
    sqlVnesenOZNAKA: TStringField;
    sqlVnesenPRIIMEK: TStringField;
    sqlVnesenIME: TStringField;
    procedure tblGostiNewRecord(DataSet: TDataSet);
    procedure tblGostiBeforeCancel(DataSet: TDataSet);
    procedure tblGostiBeforeDelete(DataSet: TDataSet);
    procedure dmOsnovaCreate(Sender: TObject);
    procedure tblGostiBeforeEdit(DataSet: TDataSet);
    procedure ldGostiInitDialog(Dialog: TwwLookupDlg);
    procedure ldGostiUserButton1Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure ldGostiUserButton2Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure ldVnesenInitDialog(Dialog: TwwLookupDlg);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    function PrikaziGosta(var Naziv,Priimek,Ime:string;var st_gosta,drzava_id:integer;var naslov,kraj,rojen,opomba:string):Boolean;
    procedure PostaviSteviloBivanj(st_gosta,koliko : integer);

    procedure PrikazListeGostov;
    procedure RazbijPiimekImeGosta(Naziv : string; var Priimek,Ime : string);
  end;

var
  dmGosti: TdmGosti;

implementation

uses
  Globals, DataAIOsnovaSeqRCP, DataSQL, Global_params, UnitKonvertSQL, 
  DialogGosti;

{$R *.DFM}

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

procedure TdmGosti.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov (npr. 'Sifra','Naziv') }
begin
  Seznam.Add('Priimek in ime=NAZIV');
end;

procedure TdmGosti.tblGostiNewRecord(DataSet: TDataSet);
begin
  inherited;
  {tukaj definiram vse tisto, kar se mora zapisati ob insert in že imam pripravljeno
   strmesto, ai, ...
   ostalo pa postavim na niè oz ''}
   TekociGost                        := dmAIOsnovaSeqRCP.NovaSifra('GOST_ID');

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
      (Recepcija_prm='PALACE') OR (Recepcija_prm = 'HIT') then begin
     tblGostiTip_gost.AsString         := 'T';
     tblGostiSpol.AsString             := 'M';
     tblGostiTip_os_dok.Asstring       := 'PL';
   end
   else begin
     tblGostiTip_gost.AsString         := 'D';
     tblGostiSpol.AsString             := 'M';
     tblGostiTip_os_dok.Asstring       := 'OI';
   end;

   tblGostiDat_rojstva.Value         := date;
   tblGostiKraj_rojstva.AsString     := '';
   tblGostiNas_ulica.AsString        := '';
   tblGostiNas_posta.AsString        := '';
   tblGostiNas_kraj.AsString         := '';
   tblGostiDrzava_id.AsInteger       := 1;
   tblGostiId_os_dok.AsString        := '';
   tblGostiIzd_os_dok.AsString       := '';
   tblGostiDat_izd_os_dok.value      := Date;
   tblGostiDat_velj_os_dok.value     := Date; {StrToDate('31.12.1999');}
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

procedure TdmGosti.tblGostiBeforeCancel(DataSet: TDataSet);
begin
  inherited;
  {if dmGosti.Tabela.State=dsInsert then
    dmAiOsnovaSeqRCP.VrniSifro('GOST_ID',TekociGost);}
end;


function TdmGosti.PrikaziGosta(var Naziv,Priimek,Ime:string;var st_gosta,drzava_id:integer;var naslov,kraj,rojen,opomba:string):Boolean;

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
        result:=true;
      end;
    end;
  end;
end;

procedure TdmGosti.tblGostiBeforeDelete(DataSet: TDataSet);
begin
  inherited;
  {dmAiOsnovaSeqRCP.VrniSifro('GOST_ID',TekociGost);}
end;

procedure TdmGosti.dmOsnovaCreate(Sender: TObject);
begin
  inherited;
  tblStatusGosta.Open;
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

procedure TdmGosti.PrikazListeGostov;
begin
  {tblGosti.Refresh;}
  sqlGosti.Open;

  ldGosti.Execute;
end;

procedure TdmGosti.ldGostiInitDialog(Dialog: TwwLookupDlg);
begin
  inherited;
  Dialog.wwDBGrid1.Font.Size:=10;
  Dialog.wwDBGrid1.Font.Style:=[];

  Dialog.wwDBGrid1.TitleFont.Size:=10;
  Dialog.wwDBGrid1.TitleFont.Style:=[];

  Dialog.wwIncrementalSearch1.Font.Size:=10;
  Dialog.wwIncrementalSearch1.Font.Style:=[];

  Dialog.SearchCharacterLabel.Font.Size:=10;
  Dialog.SearchCharacterLabel.Font.Style:=[];
end;

procedure TdmGosti.ldGostiUserButton1Click(Sender: TObject;
  LookupTable: TDataSet);
var Gost : String;
begin
  inherited;
  { novi gost}
  if dlgGosti.dodajanje then begin
    {Gost := dmGosti.tblGostiNAZIV.AsString;
    tblGostiIzbira.Refresh;
    tblGostiIzbira.wwFindKey([Gost]);}
  end;
end;

procedure TdmGosti.ldGostiUserButton2Click(Sender: TObject;
  LookupTable: TDataSet);
var GostID : LongInt;
    Gost : String;
begin
  inherited;
  { spreminjanje gost}
  {GostID := tblGostiIzbiraGOST_ID.AsInteger;
  dmGosti.tblGosti.Locate('GOST_ID',GostID,[]);}

  if dlgGosti.spreminjanje then begin
    {Gost := dmGosti.tblGostiNAZIV.AsString;
    tblGostiIzbira.Refresh;
    tblGostiIzbira.wwFindKey([Gost]);}
  end;
end;

procedure TdmGosti.ldVnesenInitDialog(Dialog: TwwLookupDlg);
begin
  inherited;
  Dialog.wwDBGrid1.Font.Size:=10;
  Dialog.wwDBGrid1.Font.Style:=[];

{  Dialog.wwDBGrid1.TitleFont.Size:=10; }
  Dialog.wwDBGrid1.TitleFont.Style:=[];

{  Dialog.wwIncrementalSearch1.Font.Size:=10; }
  Dialog.wwIncrementalSearch1.Font.Style:=[];

{  Dialog.SearchCharacterLabel.Font.Size:=10; }
  Dialog.SearchCharacterLabel.Font.Style:=[];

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


end.
