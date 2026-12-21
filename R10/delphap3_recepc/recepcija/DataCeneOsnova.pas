unit DataCeneOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  Variants, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TElSeznamaCen = class
    Cena   : Double;
    Valuta : Integer;
    constructor Create(Ce:Double;Va:Integer);
  end;

  TSeznamCen = class(TList)
    procedure Clear;
    destructor Destroy;override;
    procedure Pristej(Sez:TSeznamCen);
    { !!! DELA SAMO ZA ENAKE SEZNAME !!! }
  end;

  TTransformProc = procedure(var Cena:Double) of object;

  TdmCeneOsnova = class(TDataModule)
    tblCene: TFDTable;
    tblCeneSES_CENIK_AI: TFloatField;
    tblCeneVALUTA_ID: TFloatField;
    tblCeneCENA: TFloatField;
    procedure dmCeneOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
  published
    procedure NoTransform(var Cena:Double);
  public
    { Public declarations }
    procedure PobrisiVseCene(Povezava:Integer);

    procedure PostaviCeno(Povezava,Valuta:Integer;Cena:Double);
    procedure PopraviCeno(Povezava,Valuta:Integer;Cena:Double);
    procedure SpremeniCeno(Povezava,Valuta:Integer;Faktor:Double);
    procedure BrisiCeno(Povezava,Valuta:Integer);

    function  CenaObstaja(Povezava,Valuta:Integer):Boolean;

    function  CenaStoritve(Povezava,Valuta:Integer):Double;

    { delo s cenami v isti tabeli }
    procedure KopirajTekocoCeno(NPovezava,NValuta:Integer;Transform:TTransformProc);
    procedure KopirajVseCene(Povezava,NPovezava:Integer;Transform:TTransformProc);
    procedure KopirajCeneEneValute(Povezava,Valuta,NPovezava,NValuta:Integer;Transform:TTransformProc);

    { delo s cenami v razlicnih tabelah }
    procedure KopirajTekocoCenoTabela(Tabela:TFDTable;NPovezava,NValuta:Integer;Transform:TTransformProc);
    procedure KopirajVseCeneTabela(Tabela:TFDTable;Povezava,NPovezava:Integer;Transform:TTransformProc);
    procedure KopirajCeneEneValuteTabela(Tabela:TFDTable;Povezava,Valuta,NPovezava,NValuta:Integer;Transform:TTransformProc);

    procedure NapolniSeznamValut(Povezava:Integer;Seznam:TList);
    procedure NapolniSeznamImenValut(Povezava:Integer;Seznam:TStringList);
    procedure NapolniSeznamCen(Povezava:Integer;Seznam:TSeznamCen);
    procedure NapolniSeznamCenZKolicino(Povezava:Integer;Seznam:TSeznamCen;Kol:Double);
    procedure NapolniSeznamCenTabela(Tabela:TFDTable;Povezava:Integer;Seznam:TSeznamCen);

    function DS_SestavaCene_JeOK(vs : integer) : boolean;
    function TestCeneOK(Id, vs, c_ai : integer) : boolean;
    procedure PoazurirajCeneSestavljeneStoritve(Povezava:Integer);
    procedure SpremeniCene(Povezava:Integer;Faktor:Double);
    { vse cene cenika poazurira za dolocen faktor }
  end;

var
  dmCeneOsnova: TdmCeneOsnova;

implementation

uses
  DataSestava, DataCeneSestave, DataValuteOsnova, RecpGlob, DataSQL, AppGlob, 
  Global_params, UnitKonvertSQL, UnitPrevod;

{$R *.DFM}

{ TElSeznamaCen }

constructor TElSeznamaCen.Create(Ce:Double;Va:Integer);
begin
  Cena   := Ce;
  Valuta := Va;
end;

{ TSeznamCen }

procedure TSeznamCen.Clear;
var
  I : Integer;
begin
  for I:=0 to Count-1 do
    TElSeznamaCen(Items[I]).Free;
  inherited Clear;
end;

destructor TSeznamCen.Destroy;
begin
  Clear;
  inherited Destroy;
end;

procedure TSeznamCen.Pristej(Sez:TSeznamCen);
var
  I : Integer;
begin
  if Count<>Sez.Count then Exit;
  for I:=0 to Count-1 do
    with TElSeznamaCen(Items[I]) do
      Cena := Cena+TElSeznamaCen(Sez.Items[I]).Cena;
end;

procedure TdmCeneOsnova.PobrisiVseCene(Povezava:Integer);
begin
  tblCene.SetRange([Povezava],[Povezava]);
  tblCene.First;
  while not tblCene.EOF do
    tblCene.Delete;
  tblCene.CancelRange;
end;

procedure TdmCeneOsnova.BrisiCeno(Povezava,Valuta:Integer);
begin
  if CenaObstaja(Povezava,Valuta) then
    tblCene.Delete;
end;

procedure TdmCeneOsnova.KopirajTekocoCeno(NPovezava,NValuta:Integer;
                                          Transform:TTransformProc);
begin
  KopirajTekocoCenoTabela(tblCene,NPovezava,NValuta,Transform);
end;

procedure TdmCeneOsnova.KopirajVseCene(Povezava,NPovezava:Integer;
                                       Transform:TTransformProc);
begin
  KopirajVseCeneTabela(tblCene,Povezava,NPovezava,Transform);
end;

procedure TdmCeneOsnova.KopirajCeneEneValute(Povezava,Valuta,
                                             NPovezava,NValuta:Integer;
                                             Transform:TTransformProc);
begin
  KopirajCeneEneValuteTabela(tblCene,Povezava,Valuta,NPovezava,NValuta,Transform);
end;

{ delo s cenami v razlicnih tabelah }

procedure TdmCeneOsnova.KopirajTekocoCenoTabela(Tabela:TFDTable;
                                                NPovezava,NValuta:Integer;
                                                Transform:TTransformProc);
var
  CurRec : array[0..100] of Char;
  Cena : Double;
begin
  Tabela.GetCurrentRecord(CurRec);
  Cena := Tabela['CENA'];
  Transform(Cena);
  tblCene.Append;
  Move(CurRec,tblCene.ActiveBuffer[0],tblCene.RecordSize);
  tblCene['SES_CENIK_AI']  := NPovezava;
  tblCene['VALUTA_ID'] := NValuta;
  tblCene['CENA']      := Cena;
  tblCene.Post;
end;

procedure TdmCeneOsnova.KopirajVseCeneTabela(Tabela:TFDTable;
                                             Povezava,NPovezava:Integer;
                                             Transform:TTransformProc);
var
  Seznam   : TSeznamCen;
  I        : Integer;
begin
  { Cene prekopiramo v seznam }
  Seznam := TSeznamCen.Create;
  NapolniSeznamCenTabela(Tabela,Povezava,Seznam);
  { in jih nato insertiramo z novo vezno sifro }
//  Tabela.CachedUpdates := True;
  for I:=0 to Seznam.Count-1 do
    with TElSeznamaCen(Seznam[I]) do
      begin
        Transform(Cena);
        Tabela.InsertRecord([NPovezava,Valuta,Cena]);
      end;
  { Seznam unicimo }
//  Tabela.DataBase.ApplyUpdates([Tabela]);
//  Tabela.CachedUpdates := False;
  Seznam.Free;
end;

procedure TdmCeneOsnova.KopirajCeneEneValuteTabela(Tabela:TFDTable;
                                                   Povezava,Valuta,
                                                   NPovezava,NValuta:Integer;
                                                   Transform:TTransformProc);
var
  Bookmark : TBookmarkStr;
begin
  Tabela.SetRange([Povezava,Valuta],[Povezava,Valuta]);
  Tabela.First;
  while not Tabela.EOF do
    begin
      Bookmark := Tabela.Bookmark;
      KopirajTekocoCenoTabela(Tabela,NPovezava,NValuta,Transform);
      Tabela.Bookmark := Bookmark;
      Tabela.Next;
    end;
end;

procedure TdmCeneOsnova.NoTransform(var Cena:Double);
begin
  { nic }
end;

procedure TdmCeneOsnova.NapolniSeznamValut(Povezava:Integer;Seznam:TList);
begin
  Seznam.Clear;
  tblCene.SetRange([Povezava],[Povezava]);
  tblCene.First;
  while not tblCene.EOF do
    begin
      Seznam.Add(Pointer(Integer(tblCene['VALUTA_ID'])));
      tblCene.Next;
    end;
  tblCene.CancelRange;
end;

procedure TdmCeneOsnova.NapolniSeznamImenValut(Povezava:Integer;Seznam:TStringList);
begin
  Seznam.Clear;
  tblCene.SetRange([Povezava],[Povezava]);
  tblCene.First;
  while not tblCene.EOF do
    begin
      Seznam.AddObject(dmValuteOsnova.ImeValute(tblCene['VALUTA_ID']),
                       TObject(Integer(tblCene['VALUTA_ID'])));
      tblCene.Next;
    end;
  tblCene.CancelRange;
end;

procedure TdmCeneOsnova.NapolniSeznamCen(Povezava:Integer;Seznam:TSeznamCen);
begin
  NapolniSeznamCenTabela(tblCene,Povezava,Seznam);
end;

procedure TdmCeneOsnova.NapolniSeznamCenZKolicino(Povezava:Integer;Seznam:TSeznamCen;Kol:Double);
begin
  Seznam.Clear;
  tblCene.SetRange([Povezava],[Povezava]);
  tblCene.First;
  while not tblCene.EOF do
    begin
      Seznam.Add(Pointer(TelSeznamaCen.Create(tblCeneCENA.AsFloat*Kol,tblCeneVALUTA_ID.AsInteger)));
      tblCene.Next;
    end;
  tblCene.CancelRange;
end;

procedure TdmCeneOsnova.NapolniSeznamCenTabela(Tabela:TFDTable;Povezava:Integer;Seznam:TSeznamCen);
begin
  Seznam.Clear;
  Tabela.SetRange([Povezava],[Povezava]);
  {Tabela.Refresh;}
  while not Tabela.EOF do
    begin
      Seznam.Add(Pointer(TelSeznamaCen.Create(Tabela['CENA'],Tabela['VALUTA_ID'])));
      Tabela.Next;
    end;
  Tabela.CancelRange;
end;

procedure TdmCeneOsnova.dmCeneOsnovaCreate(Sender: TObject);
begin
  tblCene.AfterPost := dmRecpGlob.CommitAfterPost; { doda Commit za vsaki post }
  tblCene.Active := True;
end;

function TdmCeneOsnova.CenaStoritve(Povezava,Valuta:Integer):Double;
begin
  if CenaObstaja(Povezava,Valuta) then
    Result := tblCeneCENA.AsFloat
  else
    Result := 0;
end;

function TdmCeneOsnova.CenaObstaja(Povezava,Valuta:Integer):Boolean;
begin
  Result := tblCene.Locate('SES_CENIK_AI;VALUTA_ID',VarArrayOf([Povezava,Valuta]),[]);
end;

procedure TdmCeneOsnova.PostaviCeno(Povezava,Valuta:Integer;Cena:Double);
begin
  {Cena := ZaokroziSIT(Cena);}
  if CenaObstaja(Povezava,Valuta) then
    begin
      tblCene.Edit;
      tblCeneCENA.AsFloat := Cena;
      tblCene.Post;
    end
  else
    begin
      tblCene.InsertRecord([Povezava,Valuta,Cena]);
    end;
end;

procedure TdmCeneOsnova.PopraviCeno(Povezava,Valuta:Integer;Cena:Double);
begin
  if CenaObstaja(Povezava,Valuta) then
    begin
      tblCene.Edit;
      tblCeneCENA.AsFloat := tblCeneCENA.AsFloat+Cena;
      tblCene.Post;
    end
  else
    begin
      tblCene.InsertRecord([Povezava,Valuta,Cena]);
    end;
end;

procedure TdmCeneOsnova.SpremeniCeno(Povezava,Valuta:Integer;Faktor:Double);
begin
  if CenaObstaja(Povezava,Valuta) then
    begin
      tblCene.Edit;
      tblCeneCENA.AsFloat := tblCeneCENA.AsFloat*Faktor;
      tblCene.Post;
    end;
end;

function TdmCeneOsnova.DS_SestavaCene_JeOK(vs : integer) : boolean;
begin
  if Recepcija_prm='PALACE' then
    Result := DS_SestavaCene_prm and (  (Copy(Recepc_Zdrav_prm,1,1)='Z') OR
                                        (Copy(Recepc_Zdrav_prm,1,1)='W') OR
                                        (vs<>6) )
  else
    Result := DS_SestavaCene_prm;
end;

function TdmCeneOsnova.TestCeneOK(Id, vs, c_ai : integer) : boolean;
var
  Tekst : string;
begin
  Result := true;

  if DS_SestavaCene_JeOK(vs) AND (vs>=5) then begin
    dmSQL.Query(KonvertSQL.Prevedi_SQL(
                'select CENIK_VR.CENA, CENIK_SESTAV_VR.CENA as CENA_S '+
                 ' from CENIK_VR, CENIK_SESTAV_VR '+
                ' where CENIK_VR.SES_CENIK_AI = CENIK_SESTAV_VR.CENIK_AI(+) '+
                  ' and CENIK_VR.SES_CENIK_AI = '+IntToStr(c_ai)), tblCene.ConnectionName);

    if (dmSQL.SQL.FieldByName('CENA').AsFloat <> 0) AND (dmSQL.SQL.FieldByName('CENA_S').Value = null) then begin

      Tekst := 'Cena storitve ni skladna: '+#13+
               '     Cena paketa = ' + FormatFloat('###,###,##0.00',dmSQL.SQL.FieldByName('CENA').AsFloat) +#13+
               '     Cene sestavin = 0'+#13+#13;

      if Id = 1 then begin
        Tekst := Tekst + 'Potrebna je sestava paketa s cenami!';
        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      end
      else begin
        Tekst := Tekst + 'Ali osvežimo cena pakata?';
        Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes;
      end;
    end;
  end;
end;

procedure TdmCeneOsnova.PoazurirajCeneSestavljeneStoritve(Povezava:Integer);
var
  Vsote,Vrstica : TSeznamCen;
  I : Integer;
  Kol : Double;
begin
  if tblCene.Database.IsSQLBased then
    begin
      { pobrisemo stare cene }
//      dmSQL.Exec('DELETE FROM '+tblCene.TableName+' WHERE SES_CENIK_AI='+IntToStr(Povezava),
//                 tblCene.ConnectionName);
      { pobrisemo stare cene }
      tblCene.SetRange([Povezava],[Povezava]);
      while not tblCene.EOF do
        tblCene.Delete;
      tblCene.CancelRange;
      dmSQL.Query('SELECT VALUTA_ID,SUM(KOLICINA*CENA) "Cena" FROM CENIK_SEST,CENIK_SESTAV_VR'#13+
                  'WHERE CENIK_SEST.CENIK_AI='+IntToStr(Povezava)+
                  ' AND CENIK_SEST.SES_CENIK_AI=CENIK_SESTAV_VR.SES_CENIK_AI'#13+
                  'GROUP BY VALUTA_ID',tblCene.ConnectionName);
      while not dmSQL.SQL.EOF do
        begin
          PostaviCeno(Povezava,dmSQL.SQL.FieldByName('VALUTA_ID').AsInteger,
                      dmSQL.SQL.FieldByName('Cena').AsFloat);
          dmSQL.SQL.Next;
        end;
    end
  else
    begin
      { pobrisemo stare cene }
      tblCene.SetRange([Povezava],[Povezava]);
      while not tblCene.EOF do
        tblCene.Delete;
      tblCene.CancelRange;
      Vsote := TSeznamCen.Create;
      Vrstica := TSeznamCen.Create;
      try
        dmSestava.tblSestava.SetRange([Povezava],[Povezava]);
        dmSestava.tblSestava.First;
        if not dmSestava.tblSestava.EOF then
          begin
            Kol := dmSestava.tblSestavaKOLICINA.AsFloat;
            dmCeneSestave.NapolniSeznamCenZKolicino(dmSestava.tblSestava['SES_CENIK_AI'],Vsote,Kol);
            dmSestava.tblSestava.Next;
          end;
        while not dmSestava.tblSestava.EOF do
          begin
            Kol := dmSestava.tblSestavaKOLICINA.AsFloat;
            dmCeneSestave.NapolniSeznamCenZKolicino(dmSestava.tblSestava['SES_CENIK_AI'],Vrstica,Kol);
            Vsote.Pristej(Vrstica);
            dmSestava.tblSestava.Next;
          end;
        for I:=0 to Vsote.Count-1 do
          with TElSeznamaCen(Vsote.Items[I]) do
            begin
              PostaviCeno(Povezava,Valuta,Cena);
            end;
      finally
        Vsote.Free;
        Vrstica.Free;
        dmSestava.tblSestava.CancelRange;
      end;
  end;
end;

procedure TdmCeneOsnova.SpremeniCene(Povezava:Integer;Faktor:Double);
{ vse cene cenika poazurira za dolocen faktor }
begin
  tblCene.SetRange([Povezava],[Povezava]);
  while not tblCene.EOF do
    begin
      tblCene.Edit;
      tblCeneCENA.AsFloat := tblCeneCENA.AsFloat*Faktor;
      tblCene.Post;
      tblCene.Next;
    end;
  tblCene.CancelRange;
end;

end.
