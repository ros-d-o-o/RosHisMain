unit DataCeneSestave;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataCeneOsnova, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmCeneSestave = class(TdmCeneOsnova)
    tblCeneVrsta: TStringField;
    tblCeneStoritev: TStringField;
    tblCeneKolicina: TFloatField;
    tblCeneIzpis: TStringField;
    tblCeneValuta: TStringField;
    dsCene: TDataSource;
    tblCeneCENIK_AI: TFloatField;
    procedure tblCeneNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure CeneCalcFields(DataSet: TDataSet);
    procedure KopirajCeneSestaveTabela(Tabela:TFDTable;
                                       Povezava,NPovezava,NCenikAI:Integer;
                                       Transform:TTransformProc);
    procedure KopirajTekocoCenoSestaveTabela(Tabela:TFDTable;
                                      NPovezava,NValuta,NCenikAI:Integer;
                                      Transform:TTransformProc);
  end;

var
  dmCeneSestave: TdmCeneSestave;

implementation

uses
  DataSestava, DataImena, DataValute, DataCenik;

{$R *.DFM}

procedure TdmCeneSestave.CeneCalcFields(DataSet: TDataSet);
begin
  inherited;
  tblCene['Vrsta'] := dmSestava.tblSestava['Naziv vrste'];
  tblCene['Storitev'] := dmSestava.tblSestava['Naziv storitve'];
  tblCene['Kolicina'] := dmSestava.tblSestava['Kolicina'];
  tblCene['Valuta']   := dmValute.ImeValute(tblCene['VALUTA_ID']);
  tblCene['Izpis'] := dmSestava.tblSestava['Naziv izpis'];
end;

procedure TdmCeneSestave.tblCeneNewRecord(DataSet: TDataSet);
begin
  inherited;
  tblCene['CENIK_AI'] := dmCenik.tblCenik['CENIK_AI'];
  tblCene['CENA'] := 0.0;
end;

procedure TdmCeneSestave.KopirajCeneSestaveTabela(Tabela:TFDTable;
                                                  Povezava,NPovezava,NCenikAI:Integer;
                                                  Transform:TTransformProc);
var
  Seznam   : TSeznamCen;
  I        : Integer;
begin
  { Cene prekopiramo v seznam }
  Seznam := TSeznamCen.Create;
  NapolniSeznamCenTabela(Tabela,Povezava,Seznam);
  { in jih nato insertiramo z novo vezno sifro }
  for I:=0 to Seznam.Count-1 do
    with TElSeznamaCen(Seznam[I]) do
      begin
        Transform(Cena);
        Tabela.Insert;
        Tabela['SES_CENIK_AI'] := NPovezava;
        Tabela['VALUTA_ID'] := Valuta;
        Tabela['CENA'] := Cena;
        Tabela['CENIK_AI'] := NCenikAI;
        Tabela.Post;
      end;
  { Seznam unicimo }
  Seznam.Free;
end;

procedure TdmCeneSestave.KopirajTekocoCenoSestaveTabela(Tabela:TFDTable;
                                            NPovezava,NValuta,NCenikAI:Integer;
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
  tblCene['CENIK_AI']  := NCenikAI;
  tblCene.Post;
end;

end.
