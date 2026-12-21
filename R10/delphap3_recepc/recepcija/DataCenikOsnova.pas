unit DataCenikOsnova;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, DataStoritveOsnova, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TelementSeznamaCenikov = class
    Datum : TDateTime;
    DatumDo : TDateTime;

    constructor Create(Dat,DatDo:TdateTime);
  end;

  TSeznamCenikov = class(TStringList)
  public
    Pogodba : Integer;
    Obrat   : Integer;

    constructor Create(Pog,Obr:Integer);
    destructor Destroy;override;
    procedure Napolni;
  end;

  TdmCenikOsnova = class(TDataModule)
    tblCenik: TFDTable;
    tblCenikPOGODBA_ID: TFloatField;
    tblCenikOBRAT_ID: TFloatField;
    tblCenikDAT_VELJ_OD: TDateTimeField;
    tblCenikVRSTA_STORITVE: TFloatField;
    tblCenikNAZIV: TStringField;
    tblCenikDAT_VELJ_DO: TDateTimeField;
    tblCenikCENIK_AI: TFloatField;
    tblCenikNazivVrste: TStringField;
    tblCenikSTORITEV_ID: TFloatField;
    tblCenikTT_VKLJUCENA: TFloatField;
    tblCenikWEB: TFloatField;
    procedure dmCenikOsnovaCreate(Sender: TObject);
    procedure tblCenikCalcFields(DataSet: TDataSet);
    procedure tblCenikNewRecord(DataSet: TDataSet);
    procedure tblCenikBeforeCancel(DataSet: TDataSet);
    procedure tblCenikBeforeDelete(DataSet: TDataSet);
    procedure tblCenikBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    function  GetCenikAI:Integer;
  public
    { Public declarations }
    procedure PobrisiCenik(Pogodba,Obrat:Integer;Datum:TdateTime);
    function PobrisiCeliCenik(Pogodba:Integer) : boolean;

    procedure KopirajCenik(Pogodba,Obrat:Integer;Datum:TdateTime;
                           NPogodba,NObrat:Integer;NDatum,NDatumDo:TdateTime);
    procedure KopirajCelPogCenik(Pogodba:Integer; NPogodba:Integer);
    procedure KopirajTekocoCeno(NPogodba,NObrat:Integer;NDatum,NDatumDo:TdateTime);
    procedure DopolniTekocoCeno(NSifraAI:Integer);
    { Za razliko od kopiranja, je osnovni zapis za ceno ze zgeneriran !!! }

    procedure KopirajTekocoStoritev(NPogodba,NObrat:Integer;NDatum,NDatumDo:TdateTime;VkljTT:Integer);
    procedure KopirajStoritve(NPogodba,NObrat:Integer;NDatum,NDatumDo:TdateTime);
    function  NajdiUstrezniCenik(Pogodba,Obrat:Integer;Datum:TDateTime;
                                 var NDatum:TDateTime):Boolean;
    procedure KorigirajCene(Pogodba,Obrat:Integer;Datum:TDateTime;
                            Vrsta,Storitev,Valuta:Integer;Razlika:Double;
                            OhraniCenoBivanja:Boolean);
    procedure SpremeniCene(Pogodba,Obrat:Integer;Datum:TDateTime;
                           Faktor:Double);
    { Spremeni vse cene za dolocen faktor za celi cenik }
    procedure SpremeniCeneEneValuteTekocega(Valuta:Integer;Faktor:Double);
    { Spremeni vse cene ene valute za dolocen faktor za tekoco vrstico cenika }
    procedure ObnoviNaziveVCeniku;
    property CenikAI : Integer read GetCenikAI;
  end;

var
  dmCenikOsnova: TdmCenikOsnova;

implementation

uses
  DataImena, DataCeneCenika, FinGlob, DataCenik, DataSestavaOsnova, 
  DataAICeniki, RecpGlob, DataSQL, Global_params, DataStor_Cenik, AppGlob, 
  UnitKonvertSQL, DataKronologija;

{$R *.DFM}

{ TelementSeznamaCenikov }

constructor TelementSeznamaCenikov.Create(Dat,DatDo:TdateTime);
begin
  Datum := Dat;
  DatumDo := DatDo;
end;

{ TSeznamCenikov }

constructor TSeznamCenikov.Create(Pog,Obr:Integer);
begin
  inherited Create;
  Pogodba := Pog;
  Obrat   := Obr;
  Napolni;
end;

destructor TSeznamCenikov.Destroy;
{var
  i : Integer;}
begin
{  for i := 0 to Count-1 do
    TElementSeznamaCenikov(Objects[i]).Free; }
  inherited Destroy;
end;

procedure TSeznamCenikov.Napolni;
var
  OldDat,Dat,DatDo : TDateTime;
begin
  Clear;
  OldDat := 0.3333;
  if dmCenikOsnova=nil then Exit;
  if dmCenikOsnova.tblCenik.Database.IsSQLBased then
    begin
      dmSQL.Query('SELECT DISTINCT DAT_VELJ_OD,DAT_VELJ_DO FROM CENIK'#13+
                  'WHERE POGODBA_ID='+IntToStr(Pogodba)+
                  ' AND OBRAT_ID='+IntToStr(Obrat)+
                  ' ORDER BY DAT_VELJ_OD',dmCenikOsnova.tblCenik.ConnectionName);
      while not dmSQL.SQL.EOF do
        begin
          Dat := dmSQL.SQL.FieldByName('DAT_VELJ_OD').AsDateTime;
          DatDo := dmSQL.SQL.FieldByName('DAT_VELJ_DO').AsDateTime;
          if DatDo = EncodeDate(1899,12,30) then
            AddObject(FormatDateTime('dd.mm.yyyy',Dat)+'     --->',
                      TElementSeznamaCenikov.Create(Dat,DatDo))
          else
            {AddObject(FormatDateTime('ddd dd.mm.yyyy',Dat)+'  -  '+FormatDateTime('ddd dd.mm.yyyy',DatDo),
                      TElementSeznamaCenikov.Create(Dat,DatDo));}
            AddObject(FormatDateTime('dd.mm.yyyy',Dat)+'  -  '+FormatDateTime('dd.mm.yyyy',DatDo),
                      TElementSeznamaCenikov.Create(Dat,DatDo));
          dmSQL.SQL.Next;
        end;
    end
  else
    begin
      dmCenikOsnova.tblCenik.FindNearest([Pogodba,Obrat]);
      while not dmCenikOsnova.tblCenik.EOF and
        (dmCenikOsnova.tblCenikPOGODBA_ID.AsInteger = Pogodba) and
        (dmCenikOsnova.tblCenikOBRAT_ID.AsInteger = Obrat) do
        begin
          Dat := dmCenikOsnova.tblCenikDAT_VELJ_OD.AsDateTime;
          DatDo := dmCenikOsnova.tblCenikDAT_VELJ_DO.AsDateTime;
          if Dat=OldDat then
            Break
          else
            OldDat := Dat;
          if DatDo = EncodeDate(1899,12,30) then
            AddObject(FormatDateTime('dd.mm.yyyy',Dat)+'     --->',
                      TElementSeznamaCenikov.Create(Dat,DatDo))
          else
            AddObject(FormatDateTime('dd.mm.yyyy',Dat)+'  -  '+FormatDateTime('dd.mm.yyyy',DatDo),
                      TElementSeznamaCenikov.Create(Dat,DatDo));
          dmCenikOsnova.tblCenik.FindNearest([Pogodba,Obrat,Dat+1]);
        end;
    end;
end;


  function StoritevAktivna(C_AI : LongInt) : boolean;
  begin
    Result := false;

    if StopDelete_prm then begin
      dmSQL.Query('select PREMESTITEV.CENIK_AI '+
                  'from PREMESTITEV '+
                  'where PREMESTITEV.PRIJAVLJEN<>'+#39+'S'+#39+
                   ' and PREMESTITEV.VRSTA_STORITVE=3 '+
                   ' and PREMESTITEV.CENIK_AI='+IntToStr(C_AI), 'dbRecepc');
      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('CENIK_AI').AsInteger=C_AI) then
        Result := true;
    end;
  end;

procedure TdmCenikOsnova.PobrisiCenik(Pogodba,Obrat:Integer;Datum:TdateTime);
var
  StavekCai : string;
begin
  if MsSql then
    StavekCai := 'select CENIK_AI from ('+
                   'select CENIK_AI '+
                    ' from CENIK '+
                   ' where POGODBA_ID = '+IntToStr(Pogodba) +
                     ' and OBRAT_ID = '+IntToStr(Obrat) +
                     ' and DAT_VELJ_OD = '+FormatSQLDate(Datum) +
                   ' union all '+
                   '(select distinct CENIK_AI '+
                              ' from PREMESTITEV '+
                             ' where VRSTA_STORITVE = 3 '+
                               ' and CENIK_AI in ( '+
                                    'select CENIK_AI '+
                                     ' from CENIK '+
                                    ' where POGODBA_ID = '+IntToStr(Pogodba) +
                                      ' and OBRAT_ID = '+IntToStr(Obrat) +
                                      ' and DAT_VELJ_OD = '+FormatSQLDate(Datum) + ')' +
                    'union '+
                    'select distinct CENIK_AI '+
                              ' from REZERV_STORITVE '+
                             ' where VRSTA_STORITVE = 3 '+
                               ' and CENIK_AI in ( '+
                                     'select CENIK_AI '+
                                      ' from CENIK '+
                                     ' where POGODBA_ID = '+IntToStr(Pogodba) +
                                       ' and OBRAT_ID = '+IntToStr(Obrat) +
                                       ' and DAT_VELJ_OD = '+FormatSQLDate(Datum) + ')' +
                    'union '+
                    'select distinct CENIK_AI '+
                              ' from RACUN_STORITVE '+
                             ' where VRSTA_STORITVE = 3 '+
                               ' and STATUS <> 3 '+
                               ' and CENIK_AI in ( '+
                                     'select CENIK_AI '+
                                      ' from CENIK '+
                                     ' where POGODBA_ID = '+IntToStr(Pogodba) +
                                       ' and OBRAT_ID = '+IntToStr(Obrat) +
                                       ' and DAT_VELJ_OD = '+FormatSQLDate(Datum) + ')' +
                   ')) c '+
                   ' group by CENIK_AI '+
                   ' having count(1) = 1'
  else
    StavekCai := 'select CENIK_AI '+
                  ' from CENIK '+
                 ' where POGODBA_ID = '+IntToStr(Pogodba) +
                   ' and OBRAT_ID = '+IntToStr(Obrat) +
                   ' and DAT_VELJ_OD = '+FormatSQLDate(Datum) +
                 ' minus '+
                 '( '+
                 ' select distinct CENIK_AI from PREMESTITEV where VRSTA_STORITVE=3 '+
                 ' union '+
                 ' select distinct CENIK_AI from REZERV_STORITVE where VRSTA_STORITVE=3 '+
                 ' union '+
                 ' select distinct CENIK_AI from RACUN_STORITVE where VRSTA_STORITVE=3 and STATUS<>3 '+
                 ' ) ';

  dmsql.exec(KonvertSQL.Prevedi_SQL('delete from CENIK_VR where SES_CENIK_AI in ('+StavekCai+')'), 'dbRecepc');
  dmsql.exec(KonvertSQL.Prevedi_SQL('delete from CENIK_SEST where CENIK_AI in ('+StavekCai+')'), 'dbRecepc');
  dmsql.exec(KonvertSQL.Prevedi_SQL('delete from CENIK_SESTAV_VR where CENIK_AI in ('+StavekCai+')'), 'dbRecepc');
  dmsql.exec(KonvertSQL.Prevedi_SQL('delete from CENIK where CENIK_AI in ('+StavekCai+')'), 'dbRecepc');

  dmKronologija.VpisiKronologijo(Obrat,AppGlob.Uporabnik,Now,
               'BRISANJE CENIKA - CENIK:'+IntToStr(Pogodba)+
                                ' Obrat:'+IntToStr(Obrat)+
                                ' Datum:'+DateToStr(Datum));


(*
  dmCenikOsnova.tblCenik.SetRange([Pogodba,Obrat,Datum],[Pogodba,Obrat,Datum]);
  while not dmCenikOsnova.tblCenik.EOF do begin
    if (dmCenikOsnova.tblCenikVRSTA_STORITVE.AsInteger = 3) AND StoritevAktivna(dmCenikOsnova.tblCenikCENIK_AI.AsInteger) then
      dmCenikOsnova.tblCenik.Next
    else
      dmCenikOsnova.tblCenik.Delete;
  end;
  dmCenikOsnova.tblCenik.CancelRange;   *)
end;

function TdmCenikOsnova.PobrisiCeliCenik(Pogodba:Integer) : boolean;
begin
  Result := true;
  dmCenikOsnova.tblCenik.SetRange([Pogodba],[Pogodba]);
  while not dmCenikOsnova.tblCenik.EOF do begin
    if (dmCenikOsnova.tblCenikVRSTA_STORITVE.AsInteger = 3) AND StoritevAktivna(dmCenikOsnova.tblCenikCENIK_AI.AsInteger) then begin
      dmCenikOsnova.tblCenik.Next;
      Result := false;
    end
    else
      dmCenikOsnova.tblCenik.Delete;
  end;
  dmCenikOsnova.tblCenik.CancelRange;
end;

procedure TdmCenikOsnova.KopirajCenik(Pogodba,Obrat:Integer;Datum:TdateTime;
                                   NPogodba,NObrat:Integer;NDatum,NDatumDo:TdateTime);
var
  Bookmark : TBookmarkStr;
begin
  StopKronologija := true;
  dmCenikOsnova.tblCenik.SetRange([Pogodba,Obrat,Datum],[Pogodba,Obrat,Datum]);
  while not dmCenikOsnova.tblCenik.EOF do
    begin
      Bookmark := dmCenikOsnova.tblCenik.Bookmark;
      dmCenikOsnova.KopirajTekocoCeno(NPogodba,NObrat,NDatum,NDatumDo);
      dmCenikOsnova.tblCenik.Bookmark := Bookmark;
      dmCenikOsnova.tblCenik.Next;
    end;
  dmCenikOsnova.tblCenik.CancelRange;

  StopKronologija := false;

  dmKronologija.VpisiKronologijo(NObrat,AppGlob.Uporabnik,Now,
               'KOPIRANJE CENIKA - CENIK:'+IntToStr(Pogodba)+
                                ' Obrat:'+IntToStr(Obrat)+
                                ' Datum:'+DateToStr(Datum)+
                                ' --> CENIK:'+IntToStr(NPogodba)+
                                ' Obrat:'+IntToStr(NObrat)+
                                ' Datum:'+DateToStr(NDatum));

end;

procedure TdmCenikOsnova.KopirajCelPogCenik(Pogodba:Integer; NPogodba:Integer);
var
  Bookmark : TBookmarkStr;
  NObrat:Integer;
  NDatum,NDatumDo:TdateTime;
begin
  dmCenikOsnova.tblCenik.SetRange([Pogodba],[Pogodba]);
  while not dmCenikOsnova.tblCenik.EOF do
    begin
      Bookmark := dmCenikOsnova.tblCenik.Bookmark;
      NObrat := dmCenikOsnova.tblCenikOBRAT_ID.AsInteger;
      NDatum := dmCenikOsnova.tblCenikDAT_VELJ_OD.AsDateTime;
      NDatumDo := dmCenikOsnova.tblCenikDAT_VELJ_DO.AsDateTime;

      dmCenikOsnova.KopirajTekocoCeno(NPogodba,NObrat,NDatum,NDatumDo);
      dmCenikOsnova.tblCenik.Bookmark := Bookmark;
      dmCenikOsnova.tblCenik.Next;
    end;
  dmCenikOsnova.tblCenik.CancelRange;
end;

procedure TdmCenikOsnova.KorigirajCene(Pogodba,Obrat:Integer;Datum:TDateTime;
                                       Vrsta,Storitev,Valuta:Integer;Razlika:Double;
                                       OhraniCenoBivanja:Boolean);
begin
  with dmCenikOsnova do
    begin
      {tblCenik.IndexFieldNames := POGODBA_ID;OBRAT_ID;DAT_VELJ_OD;VRSTA_STORITVE;STORITEV_ID}
      tblCenik.SetRange([Pogodba,Obrat,Datum],[Pogodba,Obrat,Datum]);
      tblCenik.First;
      while not tblCenik.EOF do
        begin
          if (tblCenikVRSTA_STORITVE.AsInteger=Vrsta) and
             (tblCenikSTORITEV_ID.AsInteger=Storitev) then
            begin
              if dmCeneCenika.CenaObstaja(tblCenikCENIK_AI.AsInteger,Valuta) then
                dmCeneCenika.PopraviCeno(tblCenikCENIK_AI.AsInteger,Valuta,Razlika);
            end
          else if StoritevJeSestavljena(tblCenikVRSTA_STORITVE.AsInteger) then { sestavljena storitev }
            begin
              if dmSestavaOsnova.KorigirajCene(tblCenikCENIK_AI.AsInteger,
                                            Vrsta,Storitev,Valuta,
                                            Razlika,OhraniCenoBivanja) then
                { popraviti je potrebno ceno bivanja }
                dmCeneCenika.PopraviCeno(tblCenikCENIK_AI.AsInteger,Valuta,Razlika);
            end;
          dmCenikOsnova.tblCenik.Next;
        end;
      tblCenik.CancelRange;
    end;
end;

procedure TdmCenikOsnova.SpremeniCene(Pogodba,Obrat:Integer;Datum:TDateTime;
                                      Faktor:Double);
{ Spremeni vse cene za dolocen faktor za celotni cenik }
begin
  with dmCenikOsnova do
    begin
      tblCenik.SetRange([Pogodba,Obrat,Datum],[Pogodba,Obrat,Datum]);
      tblCenik.First;
      while not tblCenik.EOF do
        begin
          dmCeneCenika.SpremeniCene(tblCenikCENIK_AI.AsInteger,Faktor);
          if StoritevJeSestavljena(tblCenikVRSTA_STORITVE.AsInteger) then { sestavljena storitev }
            begin
              { if }dmSestavaOsnova.SpremeniCene(tblCenikCENIK_AI.AsInteger,Faktor){ then }
                { popraviti je potrebno ceno bivanja }
                { dmCeneCenika.PopraviCeno(tblCenikCENIK_AI.AsInteger,Valuta,-Razlika); }
            end;
          dmCenikOsnova.tblCenik.Next;
        end;
      tblCenik.CancelRange;
    end;
end;

procedure TdmCenikOsnova.SpremeniCeneEneValuteTekocega(Valuta:Integer;Faktor:Double);
{ Spremeni vse cene ene valute za dolocen faktor za tekoco vrstico cenika }
begin
  if dmCeneCenika.CenaObstaja(tblCenikCENIK_AI.AsInteger,Valuta) then
    dmCeneCenika.SpremeniCeno(tblCenikCENIK_AI.AsInteger,Valuta,Faktor);
  if StoritevJeSestavljena(tblCenikVRSTA_STORITVE.AsInteger) then { sestavljena storitev }
    dmSestavaOsnova.SpremeniCeneEneValute(tblCenikCENIK_AI.AsInteger,Valuta,Faktor);
end;

procedure TdmCenikOsnova.KopirajStoritve(NPogodba,NObrat:Integer;NDatum,NDatumDo:TDateTime);
begin
  dmStoritveOsnova.tblStoritve.First;
  while not dmStoritveOsnova.tblStoritve.EOF do
    begin
      dmCenikOsnova.KopirajTekocoStoritev(NPogodba,NObrat,NDatum,NDatumDo,Def_VkljucTT_prm);
      dmStoritveOsnova.tblStoritve.Next;
    end;
end;

procedure TdmCenikOsnova.KopirajTekocoCeno(NPogodba,NObrat:Integer;NDatum,NDatumDo:TdateTime);
var
  CurRec : array[0..1000] of Char;
  NSifraAI : Integer;
  SSifraAI : Integer;
  SestavljenaCena : Boolean;
begin
  SSifraAI := tblCenik['CENIK_AI']; { stara sifra }
  SestavljenaCena := StoritevJeSestavljenaExt(tblCenikVRSTA_STORITVE.AsInteger,
                                              tblCenikSTORITEV_ID.AsInteger);
  tblCenik.GetCurrentRecord(CurRec);
  tblCenik.Append;
  NSifraAI := tblCenik['CENIK_AI'];
  Move(CurRec,tblCenik.ActiveBuffer[0],tblCenik.RecordSize);
  tblCenik['POGODBA_ID']  := NPogodba;
  tblCenik['OBRAT_ID']    := NObrat;
  tblCenik['DAT_VELJ_OD'] := NDatum;
  tblCenik['DAT_VELJ_DO'] := NDatumDo;
  tblCenik['CENIK_AI']    := NSifraAI;
  tblCenik.Post;
  if SestavljenaCena then
    dmSestavaOsnova.KopirajSestavo(SSifraAI,NSifraAI);
  with dmCeneCenika do
    KopirajVseCeneTabela(tblCene,SSifraAI,NSifraAI,NoTransform);
end;

procedure TdmCenikOsnova.DopolniTekocoCeno(NSifraAI:Integer);
{ Za razliko od kopiranja, je osnovni zapis za ceno ze zgeneriran !!! }
var
  SestavljenaCena : Boolean;
  SSifraAI : Integer;
begin
  SSifraAI := tblCenik['CENIK_AI']; { stara sifra }
  SestavljenaCena := StoritevJeSestavljenaExt(tblCenikVRSTA_STORITVE.AsInteger,
                                              tblCenikSTORITEV_ID.AsInteger);
  if SestavljenaCena then
    dmSestavaOsnova.KopirajSestavo(SSifraAI,NSifraAI);

   with dmCeneCenika do
     KopirajVseCeneTabela(tblCene,SSifraAI,NSifraAI,NoTransform);

  if tblCenikVRSTA_STORITVE.AsInteger = 3 then
    dmCeneCenika.PoazurirajCeneSestavljeneStoritve(NSifraAI);

end;

procedure TdmCenikOsnova.KopirajTekocoStoritev(NPogodba,NObrat:Integer;NDatum,NDatumDo:TdateTime;VkljTT:Integer);
begin
  with dmCenikOsnova do
    if (dmStoritveOsnova.tblStoritve['VRSTA_STORITVE'] >=3) {AND
       (dmStoritveOsnova.tblStoritve['VRSTA_STORITVE'] < 8)} then begin
      tblCenik.Insert;
      tblCenik['VRSTA_STORITVE'] := dmStoritveOsnova.tblStoritve['VRSTA_STORITVE'];
      tblCenik['STORITEV_ID'] := dmStoritveOsnova.tblStoritve['STORITEV_ID'];
      tblCenik['NAZIV'] := dmStoritveOsnova.tblStoritve['NAZIV'];
      tblCenik['POGODBA_ID']  := NPogodba;
      tblCenik['OBRAT_ID']    := NObrat;
      tblCenik['DAT_VELJ_OD'] := NDatum;
      tblCenik['DAT_VELJ_DO'] := NDatumDo;
      if tblCenikVRSTA_STORITVE.AsInteger=3 then
        tblCenik['TT_VKLJUCENA'] := VkljTT;
      if tblCenikVRSTA_STORITVE.AsInteger<>4 then
        tblCenik['WEB'] := CenikJeWEB(NPogodba)
      else
        tblCenik['WEB'] := 0;
      tblCenik.Post;
    end;
end;

procedure TdmCenikOsnova.dmCenikOsnovaCreate(Sender: TObject);
begin
  tblCenik.AfterPost := dmRecpGlob.CommitAfterPost; { doda Commit za vsaki post }
  tblCenik.Active := True;
end;

procedure TdmCenikOsnova.tblCenikCalcFields(DataSet: TDataSet);
begin
  tblCenik['Naziv vrste'] := dmImena.ImeVrste[tblCenikVRSTA_STORITVE.AsInteger];
end;

procedure TdmCenikOsnova.tblCenikNewRecord(DataSet: TDataSet);
begin
  tblCenikVRSTA_STORITVE.AsInteger := 0;
  tblCenikSTORITEV_ID.AsInteger  := 0;;
  tblCenikNAZIV.AsString         := '';
  tblCenikDAT_VELJ_DO.AsDateTime := 0;
  tblCenikCENIK_AI.AsInteger     := dmAICeniki.NovaSifra('CENIK_AI');
end;

procedure TdmCenikOsnova.tblCenikBeforeCancel(DataSet: TDataSet);
begin
  if tblCenik.State = dsInsert then
    dmAICeniki.VrniSifro('CENIK_AI',tblCenikCENIK_AI.AsInteger);
end;

function TdmCenikOsnova.GetCenikAI:Integer;
begin
  Result := tblCenikCENIK_AI.AsInteger;
end;

function TdmCenikOsnova.NajdiUstrezniCenik(Pogodba,Obrat:Integer;
                          Datum:TDateTime;var NDatum:TDateTime):Boolean;
var
  Seznam : TSeznamCenikov;
  i : Integer;
begin
  Result := False;
  Seznam := TSeznamCenikov.Create(Pogodba,Obrat);
  try
    i:= Seznam.Count-1;
    while (i>=0) and (Result = False) do
      begin
        NDatum := TElementSeznamaCenikov(Seznam.Objects[i]).Datum;
        if NDatum<=Datum then
          Result := True
        else
          Dec(i);
      end;
    for i := 0 to Seznam.Count-1 do
      TElementSeznamaCenikov(Seznam.Objects[i]).Free;
  finally
    Seznam.Free;
  end;
end;

procedure TdmCenikOsnova.ObnoviNaziveVCeniku;

procedure PopraviNaziv;
begin
  tblCenik.Edit;
  tblCenikNAZIV.AsString := dmStoritveOsnova.ImeStoritve(
     tblCenikVRSTA_STORITVE.AsInteger,tblCenikSTORITEV_ID.AsInteger);
  tblCenik.Post;
end;

begin
  if Application.MessageBox('  Potrdi obnovitev nazivov storitev v cenikih?   ' ,'Obnovitev nazivov',
                              MB_YESNO+MB_ICONQUESTION)= IDYES then begin
    StopKronologija := true;
    tblCenik.First;
    while not tblCenik.EOF do
      begin
        PopraviNaziv;
        tblCenik.Next;
      end;
    StopKronologija := false;
  end;
end;

procedure TdmCenikOsnova.tblCenikBeforeDelete(DataSet: TDataSet);
begin
  dmAICeniki.VrniSifro('CENIK_AI',tblCenikCENIK_AI.AsInteger);
  if StoritevJeSestavljenaExt(tblCenikVRSTA_STORITVE.AsInteger,
                              tblCenikSTORITEV_ID.AsInteger) then { sestavljena storitev }
    dmSestavaOsnova.PobrisiSestavo(tblCenikCENIK_AI.AsInteger);
  dmCeneCenika.PobrisiVseCene(tblCenikCENIK_AI.AsInteger);
end;

procedure TdmCenikOsnova.tblCenikBeforePost(DataSet: TDataSet);
begin
  if StopKronologija then
    Exit;

  if tblCenik.State = dsInsert then
    dmKronologija.VpisiKronologijo(tblCenikOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                 'VPIS STORITVE CENIKA -  CENIK:'+ IntToStr(tblCenikPOGODBA_ID.AsInteger)+
                                        ' Datum:'+ DateToStr(tblCenikDAT_VELJ_OD.AsDateTime)+
                                       ' - STOR:'+ IntToStr(tblCenikVRSTA_STORITVE.AsInteger)+'/'+
                                                   IntToStr(tblCenikSTORITEV_ID.AsInteger)+' '+
                                                   tblCenikNAZIV.AsString)
  else
    dmKronologija.VpisiKronologijo(tblCenikOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                 'SPREMEMBA STORITVE CENIKA - CENIK:'+ IntToStr(tblCenikPOGODBA_ID.AsInteger)+
                                            ' Datum:'+ DateToStr(tblCenikDAT_VELJ_OD.AsDateTime)+' - '+
                                                       DateToStr(tblCenikDAT_VELJ_DO.AsDateTime)+' '+
                                           ' - STOR:'+ IntToStr(tblCenikVRSTA_STORITVE.AsInteger)+'/'+
                                                       IntToStr(tblCenikSTORITEV_ID.AsInteger)+' '+
                                                       tblCenikNAZIV.AsString)
end;

end.
